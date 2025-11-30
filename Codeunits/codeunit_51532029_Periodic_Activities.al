#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532029 "Periodic Activities"
{

    trigger OnRun()
    var
        DailyLoansInterestBuffer: Record "Daily Loans Interest Buffer";
    begin
        GenerateDailyInterest(DailyLoansInterestBuffer);
    end;

    var
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        JBatch: Code[20];
        AcctType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        BalAccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        TransType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        JournalPosting: Codeunit "Journal Posting";
        AccNo: Code[20];
        BalAccNo: Code[20];
        Amt: Decimal;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes";
        iEntryNo: Integer;
        Genrating: label 'Validating advice';
        intProgressTotal: Integer;
        TimeProgress: Time;
        SendSMS: Codeunit SendSms;
        AlreadyPostedErr: label 'This transaction Has already been posted';
        GD1: Code[20];
        GD2: Code[20];
        NoOfRecsProgress: Integer;
        NoOfProgressed: Integer;


    procedure CreateItDuePeriods(IntPeriod: Record "Interest Due Period")
    var
        AccountingPeriod: Record "Interest Due Period";
        InvtSetup: Record "Inventory Setup";
        NoOfPeriods: Integer;
        PeriodLength: DateFormula;
        FiscalYearStartDate: Date;
        FiscalYearStartDate2: Date;
        FirstPeriodStartDate: Date;
        LastPeriodStartDate: Date;
        FirstPeriodLocked: Boolean;
        i: Integer;
        Text000: label 'The new Interest period begins before an existing interest period, so the new year will be closed automatically.\\';
        Text001: label 'Do you want to create and close the interest period?';
        Text002: label 'Once you create the new interest period you cannot change its starting date.\\';
        Text003: label 'Do you want to create the interest period?';
        Text004: label 'It is only possible to create new interest period before or after the existing ones.';
    begin
        with IntPeriod do begin
            AccountingPeriod."Interest Due Date" := FiscalYearStartDate;
            AccountingPeriod.TestField("Interest Due Date");

            if AccountingPeriod.Find('-') then begin
                FirstPeriodStartDate := AccountingPeriod."Interest Due Date";
                FirstPeriodLocked := AccountingPeriod."Date Locked";
                if (FiscalYearStartDate < FirstPeriodStartDate) and FirstPeriodLocked then
                    if not
                       Confirm(
                         Text000 +
                         Text001)
                    then
                        exit;
                if AccountingPeriod.Find('+') then
                    LastPeriodStartDate := AccountingPeriod."Interest Due Date";
            end else
                if not
                   Confirm(
                     Text002 +
                     Text003)
                then
                    exit;

            FiscalYearStartDate2 := FiscalYearStartDate;

            for i := 1 to NoOfPeriods + 1 do begin
                if (FiscalYearStartDate <= FirstPeriodStartDate) and (i = NoOfPeriods + 1) then
                    exit;

                if (FirstPeriodStartDate <> 0D) then
                    if (FiscalYearStartDate >= FirstPeriodStartDate) and (FiscalYearStartDate < LastPeriodStartDate) then
                        Error(Text004);

                AccountingPeriod.Init;
                AccountingPeriod."Interest Due Date" := FiscalYearStartDate;
                AccountingPeriod."Interest Calcuation Date" := FiscalYearStartDate;
                AccountingPeriod.Validate("Interest Due Date");
                if (i = 1) or (i = NoOfPeriods + 1) then begin
                    AccountingPeriod."New Fiscal Year" := true;
                    InvtSetup.Get;
                    AccountingPeriod."Average Cost Calc. Type" := InvtSetup."Average Cost Calc. Type";
                    AccountingPeriod."Average Cost Period" := InvtSetup."Average Cost Period";
                end;
                if (FirstPeriodStartDate = 0D) and (i = 1) then
                    AccountingPeriod."Date Locked" := true;
                if (AccountingPeriod."Interest Due Date" < FirstPeriodStartDate) and FirstPeriodLocked then begin
                    AccountingPeriod.Closed := true;
                end;
                if not AccountingPeriod.Find('=') then
                    AccountingPeriod.Insert;
                FiscalYearStartDate := CalcDate(PeriodLength, FiscalYearStartDate);

            end;
            AccountingPeriod.Get(FiscalYearStartDate2);
            AccountingPeriod.UpdateAvgItems(0);
        end;
    end;


    procedure PostEntries(InterestBufferBillAndAccrue: Record "Interest Header")
    var
        PeriodicActivities: Codeunit "Periodic Activities";
        members: Record Members;
        GenBatches: Record "Gen. Journal Batch";
        PDate: Date;
        LoanType: Record "Product Factory";
        PostDate: Date;
        LineNo: Integer;
        DocNo: Code[20];
        GenJournalLine: Record "Gen. Journal Line";
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        EndDate: Date;
        DontCharge: Boolean;
        JBatch: Code[10];
        Jtemplate: Code[10];
        CustLedger: Record "Interest Due Period";
        AccountingPeriod: Record "Interest Due Period";
        FiscalYearStartDate: Date;
        "ExtDocNo.": Text[30];
        InterestDue: Decimal;
        LoansInterest: Record "Loans Interest";
        GeneratesuccMSG: label 'Interest Posted Successfully';
        AlreadyPostedErr: label 'This transaction Has already been posted';
        NoTemplateErr: label 'Ensure the Loans Template is set up in Cash Office Setup';
        NoBatchErr: label 'Ensure the Loans Batch is set up in the Cash Office Setup';
        DailyLoansInterestBuffer: Record "Daily Loans Interest Buffer";
    begin
        with InterestBufferBillAndAccrue
          do begin
            if Posted = true then
                Error(AlreadyPostedErr);

            Temp.Get(UserId);

            Jtemplate := Temp."Bills Template";
            JBatch := Temp."Bills Batch";

            if Jtemplate = '' then begin
                Error(NoTemplateErr);
            end;
            if JBatch = '' then begin
                Error(NoBatchErr)
            end;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            LoansInterest.Reset;
            LoansInterest.SetRange(LoansInterest.No, "No.");
            LoansInterest.SetRange(Posted, false);
            if LoansInterest.Find('-') then begin
                repeat
                    //LoansInterest.CALCFIELDS(LoansInterest."Total Interest");
                    if LoansInterest."Monthly Repayment" <> 0 then
                      //IF LoansInterest."Total Interest"<>0 THEN
                      //IF LoansInterest."Interest Amount"<>0 THEN
                      begin
                        //INTEREST
                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Posting Date" := "Posting Date";
                        GenJournalLine.Description := Description;
                        GenJournalLine."Account Type" := LoansInterest."Account Type";
                        GenJournalLine."Account No." := LoansInterest."Account No";
                        GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Due";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Document No." := "Document No.";
                        //LoansInterest.CALCFIELDS(LoansInterest."Total Interest");
                        GenJournalLine."Shortcut Dimension 1 Code" := LoansInterest."Shortcut Dimension 1 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code" := LoansInterest."Shortcut Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine.Amount := LoansInterest."Interest Bill";//LoansInterest."Total Interest";//LoansInterest."Interest Amount";
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := LoansInterest."Bal. Account No.";
                        GenJournalLine."Loan No" := LoansInterest."Loan No.";
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                    end;
                    //LoansInterest.CALCFIELDS(LoansInterest."Total Repayment");
                    // IF LoansInterest."Total Repayment"{LoansInterest."Repayment Amount"}<>0 THEN
                    if LoansInterest."Monthly Repayment" <> 0 then begin
                        LineNo := LineNo + 1000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Posting Date" := "Posting Date";
                        GenJournalLine.Description := Description;
                        GenJournalLine."Account Type" := LoansInterest."Account Type";
                        GenJournalLine."Account No." := LoansInterest."Account No";
                        GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Document No." := "Document No.";
                        //LoansInterest.CALCFIELDS(LoansInterest."Total Repayment");
                        GenJournalLine."Shortcut Dimension 1 Code" := LoansInterest."Shortcut Dimension 1 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code" := LoansInterest."Shortcut Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");

                        GenJournalLine.Amount := LoansInterest."Repayment Bill";//LoansInterest."Total Repayment";//LoansInterest."Repayment Amount";
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := LoansInterest."Bill Account";//LoansInterest."Bal. Account No.";
                        GenJournalLine."Loan No" := LoansInterest."Loan No.";
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                        //BILLS
                    end;

                    //Appraisal--Start
                    if LoansInterest."Monthly Repayment" <> 0 then begin
                        LineNo := LineNo + 1000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Posting Date" := "Posting Date";
                        GenJournalLine.Description := Description;
                        GenJournalLine."Account Type" := LoansInterest."Account Type";
                        GenJournalLine."Account No." := LoansInterest."Account No";
                        GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Appraisal;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Document No." := "Document No.";
                        //LoansInterest.CALCFIELDS(LoansInterest."Total Repayment");
                        GenJournalLine."Shortcut Dimension 1 Code" := LoansInterest."Shortcut Dimension 1 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code" := LoansInterest."Shortcut Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");

                        GenJournalLine.Amount := LoansInterest."Appraisal Amount";
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        if LoanType.Get(LoansInterest."Loan Product type") then begin
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            GenJournalLine."Bal. Account No." := LoanType."Loan Appraisal Income Acc.";
                            LoanType.TestField(LoanType."Loan Appraisal Income Acc.");
                        end;
                        GenJournalLine."Loan No" := LoansInterest."Loan No.";
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                    end;
                    //Appraisal --END;

                    //Post New
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    if GenJournalLine.Find('-') then begin
                        Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                    end;

                    LoansInterest.Transferred := true;
                    LoansInterest.Posted := true;
                    LoansInterest.Modify;
                    Commit;
                    DailyLoansInterestBuffer.SetRange("Loan No.", LoansInterest."Loan No.");
                    if DailyLoansInterestBuffer.Find('-') then begin
                        repeat

                            //Post New
                            DailyLoansInterestBuffer.Posted := true;
                            DailyLoansInterestBuffer.Transferred := true;
                            DailyLoansInterestBuffer.Modify;
                            Commit;
                        until DailyLoansInterestBuffer.Next = 0;
                    end;
                until LoansInterest.Next = 0;
            end;


            //  LoansInterest.MODIFYALL(LoansInterest.Transferred,TRUE);
            //  LoansInterest.MODIFYALL(LoansInterest.Posted,TRUE);
            Posted := true;
            "Posted By" := UserId;
            "Posting Date" := Today;
            Modify;
            //Close Interest Period
            /*
            IF AccountingPeriod.GET("Interest Due Date") THEN
              BEGIN
                AccountingPeriod.Closed:=TRUE;
                AccountingPeriod."Closed by User":=USERID;
                AccountingPeriod."Closing Date Time":=TODAY;
                AccountingPeriod.MODIFY;
                END;
                */
            Message(GeneratesuccMSG);
        end;

    end;


    procedure GenerateMonthlyInterestandBills(InterestBuffer: Record "Interest Header")
    var
        Loans: Record Loans;
        LoanType: Record "Product Factory";
        Gnljnline: Record "Gen. Journal Line";
        LineNo: Integer;
        DocNo: Code[20];
        PDate: Date;
        "Document No.": Code[20];
        InterestHeader: Record "Interest Header";
        LoansInterest: Record "Loans Interest";
        LoanAmount: Decimal;
        CustMember: Record "Credit Accounts";
        CurrDate: Date;
        FirstMonthDate: Date;
        CurrMonth: Date;
        MidDate: Date;
        EndDate: Date;
        LastMonthDate: Date;
        FirstDay: Date;
        FirstDate: Date;
        IntCharged: Decimal;
        Principle: Decimal;
        AlreadyPostedErr: label 'This transaction Is Already posted';
        DailyLoansInterest: Record "Daily Loans Interest Buffer";
        Members: Record Members;
        Memb: Record Members;
        diaProgress: Dialog;
        intProgress: Integer;
        timProgress: Time;
        intProgressI: Integer;
        intProgressTotal: Integer;
        GeneratingDividends: label 'Generating Interest :';
        Counter1: Integer;
        Counter2: Integer;
        ToDateS: Text;
        DateFilter: Text;
        SuspendedInterestAccounts: Record "Suspended Interest Accounts";
        InterestDuePeriod: Record "Interest Due Period";
        MonthDays: Integer;
        InterestRate: Decimal;
    begin
        /*WITH InterestBuffer
          DO BEGIN
            IF Posted=TRUE THEN
              ERROR(AlreadyPostedErr);
            TESTFIELD("Document No.");
            TESTFIELD("Interest Due Date");
            TESTFIELD(Description);
            TESTFIELD("Posting Date");
           // TESTFIELD("Start Date");
            TESTFIELD("End Date");
            InterestDuePeriod.GET("Interest Due Date");
            IntCharged:=0;
            Principle:=0;
        intProgressI := 0;
        MonthDays:=0;
        Counter1 := 0;
        //Sum Up Daily Entries
        diaProgress.OPEN(GeneratingDividends+'@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@',intProgress);
          EVALUATE(ToDateS,FORMAT("End Date"));
          DateFilter:='..'+ToDateS;
          MonthDays:=((CALCDATE ('CM', InterestDuePeriod."Interest Due Date"))-InterestDuePeriod."Interest Due Date")+1;
        Loans.RESET;
        Loans.SETRANGE(Loans.Posted,TRUE);
        Loans.SETFILTER(Loans."Date Filter",DateFilter);
        //Loans.SETRANGE(Loans."Compute Interest Due on Postin",Loans."Compute Interest Due on Postin"::"Pro-rata");
        IF Loans.FIND('-') THEN
        BEGIN
          Counter2:=Loans.COUNT;
        REPEAT
        Loans.CALCFIELDS("Outstanding Balance","Outstanding Interest","Outstanding Bills");
          IF (Loans."Outstanding Balance"+Loans."Outstanding Interest")>0 THEN
          BEGIN
            IF Loans."Loan Account"<>'' THEN
              BEGIN
          Counter1 += 1;
          diaProgress.UPDATE(1,ROUND((Counter1/Counter2),1,'>')*100);
            LoanType.GET(Loans."Loan Product Type");
            //Calculate Interest
            //MBUSO
        
          //IF LoanTyp
           IF Loans."Interest Calculation Method"=Loans."Interest Calculation Method"::"Straight Line"  THEN
          IntCharged:= Loans."Approved Amount"*((Loans.Interest)/1200)
          ELSE
          IntCharged:= Loans."Outstanding Balance"*((Loans.Interest)/1200);
            {
            DailyLoansInterest.RESET;
            DailyLoansInterest.SETCURRENTKEY(DailyLoansInterest."Loan No.",DailyLoansInterest.Transferred);
            DailyLoansInterest.SETRANGE(DailyLoansInterest.Transferred,FALSE);
            DailyLoansInterest.SETRANGE(DailyLoansInterest."Loan No.",Loans."Loan No.");
            //DailyLoansInterest.SETRANGE(DailyLoansInterest."Interest Date","Start Date","End Date");
            DailyLoansInterest.SETRANGE(DailyLoansInterest.Posted,FALSE);
            DailyLoansInterest.CALCSUMS("Interest Amount","Repayment Amount","Monthly Repayment");
            IntCharged:=DailyLoansInterest."Interest Amount";
            Principle:=DailyLoansInterest."Repayment Amount";
            // IF DailyLoansInterest.FIND('-') THEN
            //  BEGIN
            //    IntCharged:=0;
            //    Principle:=0;
            //    REPEAT
            //      IntCharged+=DailyLoansInterest."Interest Amount";
            //      UNTIL DailyLoansInterest.NEXT=0;
            //    END;
                //MESSAGE('Interest %1, Princ %2',IntCharged,Principle);
                }
                  IF (LoansInterest.No="Document No.") AND (LoansInterest."Loan No."=Loans."Loan No.")
                           THEN LoansInterest.DELETE;
        
                         LoansInterest.INIT;
                          LoansInterest.No:= "No.";
                          LoansInterest."Loan No.":=Loans."Loan No.";
                          LoansInterest.TESTFIELD(LoansInterest."Loan No.");
                          LoansInterest."Account Type":=LoansInterest."Account Type"::Credit;
                          LoansInterest."Account No":=Loans."Loan Account";
                          LoansInterest.TESTFIELD(LoansInterest."Account No");
                          LoansInterest."Interest Date":="Posting Date";//TODAY;
                          LoansInterest."Issued Date":=Loans."Disbursement Date";
        
        
        {
                          IF FORMAT(LoanType."Grace Period - Interest")<>'' THEN
                            BEGIN
                              IF CALCDATE(LoanType."Grace Period - Interest",Loans."Disbursement Date")<=TODAY THEN
                              LoansInterest."Interest Bill":=IntCharged ELSE
                              LoansInterest."Interest Bill":=0;
                            END ELSE
                            BEGIN
                                LoansInterest."Interest Bill":=IntCharged;
                            END;
        
                          IF Loans."Outstanding Balance">(Loans.Repayment-IntCharged) THEN
                          Principle:=(Loans.Repayment-IntCharged) ELSE
                          Principle:=Loans."Outstanding Balance";
                          LoansInterest."Repayment Amount":=Loans.Repayment;
                          IF (Principle+Loans."Outstanding Bills")>Loans."Outstanding Balance" THEN
                          Principle:=Loans."Outstanding Balance"-Loans."Outstanding Bills";
        
                          IF FORMAT(LoanType."Grace Period - Principle")<>'' THEN
                            BEGIN
                              IF CALCDATE(LoanType."Grace Period - Principle",Loans."Disbursement Date")<=TODAY THEN
                                LoansInterest."Repayment Bill":=(Principle) ELSE
                                LoansInterest."Repayment Bill":=0;
                            END ELSE
                            BEGIN
                            IF Loans."Outstanding Balance"<Principle THEN
                                LoansInterest."Repayment Bill":=Principle ELSE //Loans.Repayment
                                LoansInterest."Repayment Bill":=Loans."Outstanding Balance";
                            END;
        
             }
                                            //Grace Period Interest
                          IF FORMAT(LoanType."Grace Period - Interest")<>'' THEN
                            BEGIN
                              IF CALCDATE(LoanType."Grace Period - Interest",Loans."Disbursement Date")<=TODAY THEN
                              LoansInterest."Interest Bill":=IntCharged ELSE
                              LoansInterest."Interest Bill":=0;
                            END ELSE
                            BEGIN
                                LoansInterest."Interest Bill":=IntCharged;
                            END;
        
                          IF Loans."Outstanding Balance">((Loans."Loan Principle Repayment"+Loans."Loan Interest Repayment")-IntCharged) THEN
                            Principle:=((Loans."Loan Principle Repayment"+Loans."Loan Interest Repayment")-IntCharged)
                          ELSE
                            Principle:=Loans."Outstanding Balance";
        
                          IF (Principle+Loans."Outstanding Bills")>Loans."Outstanding Balance" THEN
                            Principle:=Loans."Outstanding Balance"-Loans."Outstanding Bills";
                          LoansInterest."Repayment Amount":=Principle;
        
                          IF FORMAT(LoanType."Grace Period - Principle")<>'' THEN
                            BEGIN
                              IF CALCDATE(LoanType."Grace Period - Principle",Loans."Disbursement Date")<=TODAY THEN
                                LoansInterest."Repayment Bill":=(Principle) ELSE
                                LoansInterest."Repayment Bill":=0;
                            END ELSE
                            BEGIN
                            LoansInterest."Repayment Bill":=Principle;
                            END;
                            IF LoansInterest."Repayment Bill"<0 THEN
                            LoansInterest."Repayment Bill":=0;
                          IF Loans.Installments<>0 THEN
                          LoansInterest."Appraisal Amount":=Loans."Appraisal Fee"/Loans.Installments;
                          LoansInterest.Description:=Description;
                          LoansInterest."Interest Amount":=IntCharged;
                          LoansInterest."Shortcut Dimension 1 Code":=Loans."Global Dimension 1 Code";
                          LoansInterest."Shortcut Dimension 2 Code":=Loans."Global Dimension 2 Code";
                          LoansInterest."Monthly Repayment":=LoansInterest."Repayment Bill"+LoansInterest."Interest Bill";
                          Loans.CALCFIELDS(Loans."Outstanding Balance",Loans."Outstanding Bills",Loans."Outstanding Interest");
                          LoansInterest."Outstanding Balance":=Loans."Outstanding Balance";
                          LoansInterest."Outstanding Interest":=Loans."Outstanding Interest";
                          LoansInterest."Loan Product type":=Loans."Loan Product Type";
                          IF LoanType.GET(Loans."Loan Product Type") THEN
                            BEGIN
                            LoansInterest."Bal. Account Type":=LoansInterest."Bal. Account Type"::"G/L Account";
                            LoansInterest."Bill Account":=LoanType."Bill Account Paid";
                            IF (Loans."Loans Category-SASRA"=Loans."Loans Category-SASRA"::Perfoming) OR (Loans."Loans Category-SASRA"=Loans."Loans Category-SASRA"::Watch) THEN
                            LoansInterest."Bal. Account No.":=LoanType."Loan Interest Account [G/L]" ELSE
                            BEGIN
                            LoansInterest."Bal. Account No.":=LoanType."Suspend Interest Account [G/L]";
                            //Insert Entries to buffer
                            iEntryNo:=iEntryNo+1;
                            SuspendedInterestAccounts.RESET;
                            IF SuspendedInterestAccounts.FINDLAST THEN BEGIN
        
                            SuspendedInterestAccounts.INIT;
                            SuspendedInterestAccounts."Entry No.":=SuspendedInterestAccounts."Entry No."+iEntryNo;
                            SuspendedInterestAccounts."Loan No.":=Loans."Loan No.";
                            SuspendedInterestAccounts."Loan Product type":=LoanType."Product ID";
                            SuspendedInterestAccounts."Loans Category-SASRA":=Loans."Loans Category-SASRA";
                            SuspendedInterestAccounts."Interest Amount":=IntCharged;
                            SuspendedInterestAccounts."Interest Date":="Posting Date";
                            SuspendedInterestAccounts."Issued Date":=Loans."Disbursement Date";
                            IF LoansInterest."Repayment Bill"<0 THEN
                            LoansInterest."Repayment Bill":=0;
                            SuspendedInterestAccounts.INSERT(TRUE);
                            END;
                            END;
                            END;
                           LoansInterest.TESTFIELD(LoansInterest."Bal. Account No.");
                          IF CustMember.GET(Loans."Loan Account") THEN
                            BEGIN
                          //LoansInterest."Shortcut Dimension 1 Code":=CustMember."Global Dimension 1 Code";
                          //LoansInterest."Shortcut Dimension 2 Code":=CustMember."Global Dimension 2 Code";
                          LoansInterest.Status:=CustMember.Status;
                          LoansInterest.Blocked:=CustMember.Blocked;
                          END;
                          IF ((LoansInterest."Interest Bill"+LoansInterest."Repayment Bill")>0)THEN
                          LoansInterest.INSERT;
                          //DailyLoansInterest.MODIFYALL(DailyLoansInterest.Transferred,FALSE);
                 // DailyLoansInterest.MODIFYALL(DailyLoansInterest."Interest Matured",TRUE);
         END;
         END;// NO LOAN ACCOUNT
            UNTIL Loans.NEXT=0;
            END;
        
          END;
        */

        GD1 := '';
        GD2 := '';
        with InterestBuffer
          do begin
            if Posted = true then
                Error(AlreadyPostedErr);
            TestField("Document No.");
            TestField("Interest Due Date");
            TestField(Description);
            TestField("Posting Date");
            // TESTFIELD("Start Date");
            TestField("End Date");
            InterestDuePeriod.Get("Interest Due Date");
            IntCharged := 0;
            Principle := 0;
            InterestRate := 0;
            intProgressI := 0;
            MonthDays := 0;
            Counter1 := 0;

            //Francis********************************
            Evaluate(ToDateS, Format("End Date"));
            DateFilter := '..' + ToDateS;
            MonthDays := ((CalcDate('CM', InterestDuePeriod."Interest Due Date")) - InterestDuePeriod."Interest Due Date") + 1;
            Loans.Reset;
            Loans.SetRange(Loans.Posted, true);
            Loans.SetFilter(Loans."Date Filter", DateFilter);

            if Loans.Find('-') then begin
                intProgressTotal := Loans.Count;
            end;

            intProgressI := 0;
            TimeProgress := Time;
            NoOfRecsProgress := intProgressTotal DIV 100;
            NoOfProgressed := 0;

            diaProgress.Open(GeneratingDividends + '@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@', intProgress);

            //Francis*********************************

            //Sum Up Daily Entries
            //diaProgress.OPEN(GeneratingDividends+'@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@',intProgress);
            Evaluate(ToDateS, Format("End Date"));
            DateFilter := '..' + ToDateS;
            MonthDays := ((CalcDate('CM', InterestDuePeriod."Interest Due Date")) - InterestDuePeriod."Interest Due Date") + 1;
            Loans.Reset;
            Loans.SetRange(Loans.Posted, true);
            Loans.SetFilter(Loans."Date Filter", DateFilter);

            //Loans.SETRANGE(Loans."Compute Interest Due on Postin",Loans."Compute Interest Due on Postin"::"Pro-rata");
            if Loans.Find('-') then begin
                Counter2 := Loans.Count;
                repeat
                    Loans.CalcFields("Outstanding Balance", "Outstanding Interest", "Outstanding Bills");
                    if (Loans."Outstanding Balance" + Loans."Outstanding Interest") > 0 then begin

                        Counter1 += 1;
                        //Progress Bar
                        intProgressI += 1;

                        if (intProgressI >= NoOfRecsProgress) or (Time - TimeProgress > 1000) then begin
                            NoOfProgressed := NoOfProgressed + intProgressI;
                            diaProgress.Update(1, ROUND(NoOfProgressed / intProgressTotal * 10000, 1));
                            intProgressI := 0;
                            TimeProgress := Time;
                        end;
                        //Progress Bar
                        //diaProgress.UPDATE(1,ROUND((Counter1/Counter2),1,'>')*100);
                        LoanType.Get(Loans."Loan Product Type");
                        LoanType.TestField("Interest Rate (Min.)");
                        InterestRate := LoanType."Interest Rate (Min.)";
                        if Loans.Interest <= 0 then InterestRate := 0;
                        //Calculate Interest
                        //MBUSO
                        Memb.Reset;
                        Memb.SetRange("No.", Loans."Member No.");
                        if Memb.Find('-') then begin
                            GD1 := Memb."Global Dimension 1 Code";
                            GD2 := Memb."Global Dimension 2 Code";
                        end;
                        //IF LoanTyp
                        if Loans."Interest Calculation Method" = Loans."interest calculation method"::"Straight Line" then
                            IntCharged := ROUND(Loans."Approved Amount" * (InterestRate/*Loans.InterestMonthDays*/));//*36500*/1200),0.01,'>')MonthDays*/)//*36500*/1200),0.01,'>');
                        if Loans."Expected Date of Completion" <= "End Date" then begin
                            if LoanType."Compute Interest Due on Postin" = LoanType."compute interest due on postin"::"Full Period Interest" then
                                IntCharged := 0;
                        end;

                        if (LoansInterest.No = "Document No.") and (LoansInterest."Loan No." = Loans."Loan No.")
                                 then
                            LoansInterest.Delete;

                        LoansInterest.Init;
                        LoansInterest.No := "No.";
                        LoansInterest."Loan No." := Loans."Loan No.";
                        LoansInterest.TestField(LoansInterest."Loan No.");
                        LoansInterest."Account Type" := LoansInterest."account type"::Credit;
                        LoansInterest."Account No" := Loans."Loan Account";
                        LoansInterest.TestField(LoansInterest."Account No");
                        LoansInterest."Interest Date" := "Posting Date";//TODAY;
                        LoansInterest."Issued Date" := Loans."Disbursement Date";

                        if Format(LoanType."Grace Period - Interest") <> '' then begin
                            if CalcDate(LoanType."Grace Period - Interest", Loans."Disbursement Date") <= Today then
                                LoansInterest."Interest Bill" := IntCharged else
                                LoansInterest."Interest Bill" := 0;
                        end else begin
                            LoansInterest."Interest Bill" := IntCharged;
                        end;
                        if (Loans."Repayment Start Date" > Today) then
                            LoansInterest."Interest Bill" := 0;
                        if Loans."Interest Calculation Method" = Loans."interest calculation method"::Amortised then begin
                            if Loans."Outstanding Balance" > (Loans.Repayment - IntCharged) then
                                Principle := (Loans.Repayment - IntCharged) else
                                Principle := Loans."Outstanding Balance";
                            LoansInterest."Repayment Amount" := Principle;
                            if (Principle + Loans."Outstanding Bills") > Loans."Outstanding Balance" then
                                Principle := Loans."Outstanding Balance" - Loans."Outstanding Bills";
                            LoansInterest."Repayment Amount" := Principle;

                            if Format(LoanType."Grace Period - Principle") <> '' then begin
                                if CalcDate(LoanType."Grace Period - Principle", Loans."Disbursement Date") <= Today then
                                    LoansInterest."Repayment Bill" := (Principle) else
                                    LoansInterest."Repayment Bill" := 0;
                            end else begin
                                LoansInterest."Repayment Bill" := Principle;
                            end;
                            if (Loans."Repayment Start Date" > Today) then
                                LoansInterest."Repayment Bill" := 0;
                        end else begin
                            if Loans."Outstanding Balance" > (Loans."Approved Amount" / Loans.Installments/*Loans.Repayment-IntCharged*/) then
                                Principle := Loans."Approved Amount" / Loans.Installments/*(Loans.Repayment-IntCharged)*/ else
                                Principle := Loans."Outstanding Balance";
                            LoansInterest."Repayment Amount" := Principle;
                            if (Principle + Loans."Outstanding Bills") > Loans."Outstanding Balance" then
                                Principle := Loans."Outstanding Balance" - Loans."Outstanding Bills";
                            LoansInterest."Repayment Amount" := Principle;

                            if Format(LoanType."Grace Period - Principle") <> '' then begin
                                if CalcDate(LoanType."Grace Period - Principle", Loans."Disbursement Date") <= Today then
                                    LoansInterest."Repayment Bill" := (Principle) else
                                    LoansInterest."Repayment Bill" := 0;
                            end else begin
                                LoansInterest."Repayment Bill" := Principle;
                            end;
                        end;
                        if (Loans."Repayment Start Date" > Today) then
                            LoansInterest."Repayment Bill" := 0;

                        if Loans.Installments <> 0 then
                            LoansInterest."Appraisal Amount" := Loans."Appraisal Fee" / Loans.Installments;
                        LoansInterest.Description := Description;
                        LoansInterest."Interest Amount" := IntCharged;
                        LoansInterest."Shortcut Dimension 1 Code" := GD1;//Loans."Global Dimension 1 Code";
                        LoansInterest."Shortcut Dimension 2 Code" := GD2;//Loans."Global Dimension 2 Code";
                        LoansInterest."Monthly Repayment" := LoansInterest."Repayment Amount" + LoansInterest."Interest Amount";
                        Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Bills", Loans."Outstanding Interest");
                        LoansInterest."Outstanding Balance" := Loans."Outstanding Balance";
                        LoansInterest."Outstanding Interest" := Loans."Outstanding Interest";
                        LoansInterest."Loan Product type" := Loans."Loan Product Type";
                        if LoanType.Get(Loans."Loan Product Type") then begin
                            LoansInterest."Bal. Account Type" := LoansInterest."bal. account type"::"G/L Account";
                            LoanType.TestField(LoanType."Bill Account Paid");
                            LoansInterest."Bill Account" := LoanType."Bill Account Paid";
                            //IF (Loans."Loans Category-SASRA"=Loans."Loans Category-SASRA"::Perfoming) OR (Loans."Loans Category-SASRA"=Loans."Loans Category-SASRA"::Watch) THEN
                            //  BEGIN
                            LoanType.TestField(LoanType."Loan Interest Account [G/L]");
                            LoanType.TestField(LoanType."Loan Receivable Account[G/L]");
                            //Cash Basis
                            //LoansInterest."Bal. Account No.":=LoanType."Loan Interest Account [G/L]";// END ELSE
                            LoansInterest."Bal. Account No." := LoanType."Loan Receivable Account[G/L]";
                            /* BEGIN
                            LoanType.TESTFIELD(LoanType."Suspend Interest Account [G/L]");
                            LoansInterest."Bal. Account No.":=LoanType."Suspend Interest Account [G/L]";
                            //Insert Entries to buffer
                            iEntryNo:=iEntryNo+1;
                            SuspendedInterestAccounts.RESET;
                            IF SuspendedInterestAccounts.FINDLAST THEN BEGIN
        
                            SuspendedInterestAccounts.INIT;
                            SuspendedInterestAccounts."Entry No.":=SuspendedInterestAccounts."Entry No."+iEntryNo;
                            SuspendedInterestAccounts."Loan No.":=Loans."Loan No.";
                            SuspendedInterestAccounts."Loan Product type":=LoanType."Product ID";
                            SuspendedInterestAccounts."Loans Category-SASRA":=Loans."Loans Category-SASRA";
                            SuspendedInterestAccounts."Interest Amount":=IntCharged;
                            SuspendedInterestAccounts."Interest Date":="Posting Date";
                            SuspendedInterestAccounts."Issued Date":=Loans."Disbursement Date";
                            IF LoansInterest."Repayment Bill"<0 THEN
                            LoansInterest."Repayment Bill":=0;
                            IF (Loans."Repayment Start Date">TODAY)THEN
                            LoansInterest."Repayment Bill":=0;
                            SuspendedInterestAccounts.INSERT(TRUE);
                            END;
                            END;
                            */
                        end;
                        LoansInterest.TestField(LoansInterest."Bal. Account No.");
                        if CustMember.Get(Loans."Loan Account") then begin
                            //LoansInterest."Shortcut Dimension 1 Code":=CustMember."Global Dimension 1 Code";
                            //LoansInterest."Shortcut Dimension 2 Code":=CustMember."Global Dimension 2 Code";
                            LoansInterest.Status := CustMember.Status;
                            LoansInterest.Blocked := CustMember.Blocked;
                            //                  IF Memb.GET(CustMember."Member No.") THEN
                            //                    BEGIN
                            //                      IF ((Memb."Employer Code"='CUST00084')OR ("Employer Code"='CUST00080')) THEN
                            //                        BEGIN
                            //                          LoansInterest."Interest Bill":=0;
                            //                          LoansInterest."Repayment Bill":=0;
                            //                          END;
                            //                      END;
                        end;
                        //IF LoansInterest."Loan Product type"<>'INSTANT' THEN
                        //  EXIT;
                        if ((LoansInterest."Interest Bill" + LoansInterest."Repayment Bill" + LoansInterest."Appraisal Amount") <> 0) then
                            LoansInterest.Insert;
                        //DailyLoansInterest.MODIFYALL(DailyLoansInterest.Transferred,FALSE);
                        // DailyLoansInterest.MODIFYALL(DailyLoansInterest."Interest Matured",TRUE);
                    end;// TIMOTTHY;
                        //END;
                until Loans.Next = 0;
            end;
            diaProgress.Close;
        end;

    end;


    procedure GenerateMonthlyInterest(InterestBuffer: Record "Interest Header")
    var
        Loans: Record Loans;
        LoanType: Record "Product Factory";
        Gnljnline: Record "Gen. Journal Line";
        LineNo: Integer;
        DocNo: Code[20];
        PDate: Date;
        "Document No.": Code[20];
        InterestHeader: Record "Interest Header";
        LoansInterest: Record "Loans Interest";
        LoanAmount: Decimal;
        CustMember: Record "Credit Accounts";
        CurrDate: Date;
        FirstMonthDate: Date;
        CurrMonth: Date;
        MidDate: Date;
        EndDate: Date;
        LastMonthDate: Date;
        FirstDay: Date;
        FirstDate: Date;
        IntCharged: Decimal;
        Principle: Decimal;
        AlreadyPostedErr: label 'This transaction Is Already posted';
        DailyLoansInterest: Record "Daily Loans Interest Buffer";
        GeneralSetUp: Record "General Set-Up";
        Memb: Record Members;
    begin
        with InterestBuffer
          do begin
            if Posted = true then
                Error(AlreadyPostedErr);
            TestField("Document No.");
            TestField("Interest Due Date");
            TestField(Description);
            TestField("Posting Date");
            IntCharged := 0;
            Principle := 0;

            //Sum Up Daily Entries
            Loans.Reset;
            Loans.SetRange(Loans.Posted, true);
            if Loans.Find('-') then begin
                repeat
                    DailyLoansInterest.Reset;
                    DailyLoansInterest.SetCurrentkey(DailyLoansInterest."Loan No.", DailyLoansInterest.Transferred);
                    DailyLoansInterest.SetRange(DailyLoansInterest.Transferred, false);
                    DailyLoansInterest.SetRange(DailyLoansInterest."Loan No.", Loans."Loan No.");
                    //DailyLoansInterest.CALCSUMS("Interest Amount");

                    if DailyLoansInterest.Find('-') then begin
                        IntCharged := 0;
                        repeat
                            IntCharged += DailyLoansInterest."Interest Amount";
                        until DailyLoansInterest.Next = 0;
                    end;
                    //MESSAGE('Interest %1, Princ %2',IntCharged,Principle);
                    if (LoansInterest.No = "Document No.") and (LoansInterest."Loan No." = Loans."Loan No.")
                             then
                        LoansInterest.Delete;
                    LoansInterest.Init;
                    LoansInterest.No := "Document No.";
                    LoansInterest."Loan No." := Loans."Loan No.";
                    LoansInterest."Account Type" := LoansInterest."account type"::Credit;
                    LoansInterest."Account No" := Loans."Loan Account";
                    LoansInterest."Interest Date" := Today;
                    LoansInterest."Issued Date" := Loans."Disbursement Date";
                    LoansInterest."Repayment Amount" := Loans.Repayment;
                    //LoansInterest."Repayment Bill":=Loans.Repayment;
                    LoansInterest."Interest Bill" := IntCharged;
                    LoansInterest."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                    LoansInterest."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                    LoansInterest.Description := Description;
                    LoansInterest."Interest Amount" := IntCharged;
                    LoansInterest."Monthly Repayment" := LoansInterest."Repayment Amount" + LoansInterest."Interest Amount";
                    LoansInterest."Loan Product type" := Loans."Loan Product Type";
                    if LoanType.Get(Loans."Loan Product Type") then begin
                        LoansInterest."Bal. Account Type" := LoansInterest."bal. account type"::"G/L Account";
                        LoansInterest."Bill Account" := LoanType."Bill Account Paid";
                        if (Loans."Loans Category-SASRA" = Loans."loans category-sasra"::Perfoming) or (Loans."Loans Category-SASRA" = Loans."loans category-sasra"::Watch) then
                            LoansInterest."Bal. Account No." := LoanType."Loan Interest Account [G/L]" else
                            LoansInterest."Bal. Account No." := LoanType."Suspend Interest Account [G/L]";
                    end;
                    if CustMember.Get(Loans."Loan Account") then begin
                        //LoansInterest."Shortcut Dimension 1 Code":=CustMember."Global Dimension 1 Code";
                        //LoansInterest."Shortcut Dimension 2 Code":=CustMember."Global Dimension 2 Code";
                        LoansInterest.Status := CustMember.Status;
                        LoansInterest.Blocked := CustMember.Blocked;
                    end;
                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Bills", Loans."Outstanding Interest");
                    LoansInterest."Outstanding Balance" := Loans."Outstanding Balance";
                    LoansInterest."Outstanding Interest" := Loans."Outstanding Interest";
                    if LoansInterest."Monthly Repayment" <> 0 then
                        LoansInterest.Insert;
                    //DailyLoansInterest.MODIFYALL(DailyLoansInterest.Transferred,FALSE);
                    DailyLoansInterest.ModifyAll(DailyLoansInterest."Interest Matured", true);
                until Loans.Next = 0;
            end;

        end;
    end;


    procedure GenerateMonthlyBills(InterestBuffer: Record "Interest Header")
    var
        Loans: Record Loans;
        LoanType: Record "Product Factory";
        Gnljnline: Record "Gen. Journal Line";
        LineNo: Integer;
        DocNo: Code[20];
        PDate: Date;
        "Document No.": Code[20];
        InterestHeader: Record "Interest Header";
        LoansInterest: Record "Loans Interest";
        LoanAmount: Decimal;
        CustMember: Record "Credit Accounts";
        CurrDate: Date;
        FirstMonthDate: Date;
        CurrMonth: Date;
        MidDate: Date;
        EndDate: Date;
        LastMonthDate: Date;
        FirstDay: Date;
        FirstDate: Date;
        IntCharged: Decimal;
        Principle: Decimal;
        AlreadyPostedErr: label 'This transaction Is Already posted';
        DailyLoansInterest: Record "Daily Loans Interest Buffer";
        Memb: Record Members;
    begin
        with InterestBuffer
          do begin
            if Posted = true then
                Error(AlreadyPostedErr);
            TestField("Document No.");
            TestField("Interest Due Date");
            TestField(Description);
            TestField("Posting Date");
            IntCharged := 0;
            Principle := 0;
            //Compute Bills
            Loans.Reset;
            Loans.SetRange(Loans.Posted, true);
            if Loans.Find('-') then begin
                repeat
                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Bills", Loans."Outstanding Interest");
                    if Loans."Outstanding Bills" < Loans."Outstanding Balance" then begin
                        LoansInterest.Init;
                        LoansInterest.No := "Document No.";
                        LoansInterest."Loan No." := Loans."Loan No.";
                        LoansInterest."Account Type" := LoansInterest."account type"::Credit;
                        LoansInterest."Account No" := Loans."Loan Account";
                        LoansInterest."Interest Date" := Today;
                        LoansInterest."Issued Date" := Loans."Disbursement Date";
                        LoansInterest."Repayment Amount" := Loans.Repayment;
                        LoansInterest."Repayment Bill" := Loans.Repayment;
                        LoansInterest."Interest Bill" := IntCharged;
                        LoansInterest.Description := Description;
                        //LoansInterest."Interest Amount":=IntCharged;
                        LoansInterest."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                        LoansInterest."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                        LoansInterest."Monthly Repayment" := Loans.Repayment;
                        LoansInterest."Loan Product type" := Loans."Loan Product Type";
                        if LoanType.Get(Loans."Loan Product Type") then begin
                            LoansInterest."Bal. Account Type" := LoansInterest."bal. account type"::"G/L Account";
                            LoansInterest."Bill Account" := LoanType."Bill Account Paid";
                            if (Loans."Loans Category-SASRA" = Loans."loans category-sasra"::Perfoming) or (Loans."Loans Category-SASRA" = Loans."loans category-sasra"::Watch) then
                                LoansInterest."Bal. Account No." := LoanType."Loan Interest Account [G/L]" else
                                LoansInterest."Bal. Account No." := LoanType."Suspend Interest Account [G/L]";
                        end;
                        if CustMember.Get(Loans."Loan Account") then begin
                            //LoansInterest."Shortcut Dimension 1 Code":=CustMember."Global Dimension 1 Code";
                            // LoansInterest."Shortcut Dimension 2 Code":=CustMember."Global Dimension 2 Code";
                            LoansInterest.Status := CustMember.Status;
                            LoansInterest.Blocked := CustMember.Blocked;
                        end;
                        Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Bills", Loans."Outstanding Interest");
                        LoansInterest."Outstanding Balance" := Loans."Outstanding Balance";
                        LoansInterest."Outstanding Interest" := Loans."Outstanding Interest";
                        if LoansInterest."Monthly Repayment" <> 0 then
                            LoansInterest.Insert;
                        //DailyLoansInterest.MODIFYALL(DailyLoansInterest.Transferred,FALSE);
                        DailyLoansInterest.ModifyAll(DailyLoansInterest."Interest Matured", true);
                    end;
                until Loans.Next = 0;
            end;

        end;
    end;


    procedure GenerateDailyInterest(DailyLoansInterestBuffer: Record "Daily Loans Interest Buffer")
    var
        Loans: Record Loans;
        LoanType: Record "Product Factory";
        DailyLoansBuffer: Record "Daily Loans Interest Buffer";
        DateDiff: Integer;
        MontDays: Integer;
    begin
        with DailyLoansInterestBuffer
          do begin
            //Initiate Variables
            DateDiff := 0;
            Loans.SetRange(Loans.Posted, true);
            Loans.SetRange(Loans."Compute Interest Due on Postin", Loans."compute interest due on postin"::"Pro-rata");
            if Loans.Find('-') then begin
                LoanType.Get(Loans."Loan Product Type");
                repeat
                    DateDiff := 1;//TODAY-Loans."Application Date" ELSE
                                  //DateDiff:=TODAY-Loans."Disbursement Date";
                    MontDays := (CalcDate('CM', Today)) - (CalcDate('-CM', Today));
                    DailyLoansBuffer.Init;
                    DailyLoansBuffer."Loan No." := Loans."Loan No.";
                    DailyLoansBuffer."Interest Date" := Today;//CALCDATE('-1d',TODAY);
                    DailyLoansBuffer."Account No" := Loans."Loan Account";
                    DailyLoansBuffer."Account Type" := DailyLoansBuffer."account type"::Credit;
                    DailyLoansBuffer."Loan Product type" := Loans."Loan Product Type";
                    DailyLoansBuffer."User ID" := UserId;
                    //Compute Interest
                    if Loans."Interest Calculation Method" = Loans."interest calculation method"::"Straight Line" then begin
                        if Format(LoanType."Grace Period - Interest") <> '' then
                            //BEGIN
                            if CalcDate(LoanType."Grace Period - Interest", Loans."Disbursement Date") >= Today then
                                DailyLoansBuffer."Interest Amount" := (Loans."Approved Amount" * (1 / MontDays) * Loans.Interest / 1200)
                            else
                                DailyLoansBuffer."Interest Amount" := 0;
                    end else begin
                        if Format(LoanType."Grace Period - Interest") <> '' then begin
                            if CalcDate(LoanType."Grace Period - Interest", Loans."Disbursement Date") >= Today then
                                DailyLoansBuffer."Interest Amount" := (Loans."Approved Amount" * (1 / MontDays) * Loans.Interest / 1200)
                            else
                                DailyLoansBuffer."Interest Amount" := 0;
                        end else begin
                            DailyLoansBuffer."Interest Amount" := (Loans."Approved Amount" * (1 / MontDays) * Loans.Interest / 1200)
                        end;
                    end;
                    //end of interest computations
                    if Format(LoanType."Grace Period - Principle") <> '' then begin
                        if CalcDate(LoanType."Grace Period - Principle", Loans."Disbursement Date") >= Today then
                            DailyLoansBuffer."Repayment Amount" := Loans."Loan Principle Repayment" * (1 / MontDays) else
                            DailyLoansBuffer."Repayment Amount" := 0;
                    end else begin
                        DailyLoansBuffer."Repayment Amount" := Loans."Loan Principle Repayment" * (1 / MontDays)
                    end;
                    DailyLoansBuffer."Monthly Repayment" := DailyLoansBuffer."Repayment Amount" + DailyLoansBuffer."Interest Amount";
                    if DailyLoansBuffer."Monthly Repayment" <> 0 then
                        DailyLoansBuffer.Insert;
                until Loans.Next = 0;
            end;
        end;
        //END;
        //END;
    end;


    procedure LoanCheckoffAdvice(Loans: Record Loans; AmountON: Decimal; Amountoff: Decimal)
    var
        CheckoffAdvice: Record "Checkoff Advice Line";
        iEntryNo: Integer;
        Employer: Record Customer;
        ChAdvice: Record "Checkoff Advice Line";
        Member: Record Members;
        PaymentMethods: Record "Payment Methods";
        InterestAmnt: Decimal;
        NoOfMonths: Integer;
        InterestTotalsFlat: Decimal;
        CheckoffAdvice2: Record "Checkoff Advice Line";
        CreditAccounts: Record "Credit Ledger Entry";
    begin

        with Loans
           do begin
            Loans.CalcFields(Loans."Outstanding Balance", "Outstanding Interest");
            InterestAmnt := ((Loans."Outstanding Balance" * (Loans.Interest / 1200)) / Loans.Installments);
            if InterestAmnt < 0 then
                InterestAmnt := 0;

            ChAdvice.Reset;
            ChAdvice.SetRange(ChAdvice."Loan No.", Loans."Loan No.");
            ChAdvice.SetRange(ChAdvice."Advice Date", Today);
            if ChAdvice.Find('-') then
                ChAdvice.DeleteAll;
            iEntryNo := 0;
            CheckoffAdvice.Reset;
            if CheckoffAdvice.Find('+') then
                iEntryNo := CheckoffAdvice."Entry No" + 1;

            CheckoffAdvice.Init;
            CheckoffAdvice."Entry No" := iEntryNo;
            CheckoffAdvice."Account No." := Loans."Loan Account";
            CheckoffAdvice."Loan No." := Loans."Loan No.";
            CheckoffAdvice."Member No." := Loans."Member No.";
            CheckoffAdvice.Validate("Member No.");
            CheckoffAdvice."Product Type" := Loans."Loan Product Type";
            CheckoffAdvice.Validate("Product Type");
            if Member.Get(Loans."Member No.") then
                CheckoffAdvice."Employer Code" := Member."Employer Code";
            if Loans."Employer Loan No." <> '' then
                CheckoffAdvice."Employer Account No." := Loans."Employer Loan No."
            else
                CheckoffAdvice."Employer Account No." := Loans."Loan No.";

            CheckoffAdvice.Validate(CheckoffAdvice."Member No.");
            CheckoffAdvice.Names := Member.Name;

            //Different Mode of Payment***************
            PaymentMethods.Reset;
            PaymentMethods.SetRange(PaymentMethods."Loan No.", Loans."Loan No.");
            PaymentMethods.SetRange(PaymentMethods."Member No.", Loans."Member No.");
            PaymentMethods.SetRange(PaymentMethods."Payment Method", PaymentMethods."payment method"::Checkoff);
            if PaymentMethods.Find('-') then begin
                CheckoffAdvice."Amount On" := PaymentMethods.Amount;
            end else
                CheckoffAdvice."Amount On" := Loans.Repayment;//-InterestAmnt;
            CheckoffAdvice."Amount Off" := Amountoff;
            CreditAccounts.Reset;
            CreditAccounts.SetRange("Customer No.", Loans."Loan Account");
            CreditAccounts.SetRange("Loan No", Loans."Loan No.");
            CreditAccounts.SetRange("Transaction Type", CreditAccounts."transaction type"::Repayment);
            if CreditAccounts.Find('+') then begin
                CheckoffAdvice."Balance Off" := Loans."Outstanding Balance" + (CreditAccounts.Amount * -1);
            end;

            if Loans."Outstanding Interest" > InterestAmnt then
                CheckoffAdvice.Interest := Loans."Outstanding Interest"//Loans."Loan Interest Repayment";
            else
                CheckoffAdvice.Interest := InterestAmnt;
            if Loans."Interest Calculation Method" = Loans."interest calculation method"::"Reducing Flat" then begin
                InterestTotalsFlat := ((Loans.Repayment * Loans.Installments) - Loans."Approved Amount") / Loans.Installments;
                NoOfMonths := ROUND((Loans."Approved Amount" - Loans."Outstanding Balance") / (Loans.Repayment - InterestTotalsFlat), 1, '>');
                CheckoffAdvice."Balance On" := Loans.Repayment * NoOfMonths;//Loans."Outstanding Balance";
            end else
                CheckoffAdvice."Balance On" := Loans."Outstanding Balance";
            CheckoffAdvice."Advice Date" := Today;
            if Member.Get(Loans."Member No.") then
                CheckoffAdvice."ID No." := Member."ID No.";
            CheckoffAdvice."Payroll No" := Member."Payroll/Staff No./Farm No.";
            CheckoffAdvice.Interest := Loans."Loan Interest Repayment";
            if "Outstanding Balance" <> 0 then
                CheckoffAdvice."Advice Type" := CheckoffAdvice."advice type"::Adjustment
            else
                CheckoffAdvice."Advice Type" := CheckoffAdvice."advice type"::Stoppage;

            CheckoffAdvice.Insert;
        end;
    end;


    procedure MonthlyCheckoffAdvice(CheckoffAdviceHeader: Record "Checkoff Advice Header")
    var
        Loans: Record Loans;
        Employer: Record Customer;
        CheckoffAdvice: Record "Checkoff Advice Line";
        iEntryNo: Integer;
        ChAdvice: Record "Checkoff Advice Line";
        Employer2: Record Customer;
        SavingsAccounts: Record "Savings Accounts";
        Memb: Record Members;
        Employer3: Record Customer;
        MemberCategory: Record "Member Category";
        PaymentMethods: Record "Payment Methods";
        InterestAmount: Decimal;
        Mdays: Integer;
        CheckoffAdvice2: Record "Checkoff Advice Line";
    begin
        with CheckoffAdviceHeader do begin
            Mdays := (CheckoffAdviceHeader."End Date" - CheckoffAdviceHeader."Start Date") + 1;
            ChAdvice.Reset;
            ChAdvice.SetRange(ChAdvice."Advice Header No.", "No.");
            if ChAdvice.Find('-') then begin
                ChAdvice.DeleteAll;
            end;
            if CheckoffAdviceHeader."Employer Code" = '' then begin
                Loans.Reset;
                Loans.SetFilter(Loans."Outstanding Balance", '>0');
                Loans.SetRange("Recovery Mode", Loans."recovery mode"::Checkoff);
                Loans.SetFilter("Date Filter", '..' + Format(CheckoffAdviceHeader."Loan Interest Cut OFF Date"));
                Loans.SetFilter("Disbursement Date", '..' + Format(CheckoffAdviceHeader."Loan Issue Cut OFF Date"));
                Loans.SetRange(Loans.Posted, true);
                if Loans.Find('-') then begin
                    repeat

                        Loans.CalcFields(Loans."Outstanding Balance", "Outstanding Interest");
                        InterestAmount := ROUND(((Loans."Outstanding Balance" * (Loans.Interest * Mdays) / 36500)), 1, '>');
                        if InterestAmount < 0 then
                            InterestAmount := 0;
                        if Memb.Get(Loans."Member No.") then
                            if Employer.Get(Memb."Employer Code") then begin
                                if Employer."Advice Method" = Employer."advice method"::Everything then begin
                                    iEntryNo := 0;
                                    CheckoffAdvice.Reset;
                                    if CheckoffAdvice.Find('+') then
                                        iEntryNo := CheckoffAdvice."Entry No" + 1;

                                    CheckoffAdvice.Init;
                                    CheckoffAdvice."Entry No" := iEntryNo;
                                    CheckoffAdvice."Advice Header No." := CheckoffAdviceHeader."No.";
                                    CheckoffAdvice."Account No." := Loans."Loan Account";
                                    CheckoffAdvice."Product Type" := Loans."Loan Product Type";
                                    CheckoffAdvice.Validate("Product Type");
                                    CheckoffAdvice."Loan No." := Loans."Loan No.";
                                    if Memb.Get(Loans."Member No.") then
                                        CheckoffAdvice."ID No." := Memb."ID No.";
                                    CheckoffAdvice."Member No." := Loans."Member No.";
                                    CheckoffAdvice."Employer Code" := Memb."Employer Code";
                                    CheckoffAdvice.Validate(CheckoffAdvice."Member No.");
                                    CheckoffAdvice.Names := Memb.Name;
                                    ;

                                    //Different Mode of Payment***************
                                    PaymentMethods.Reset;
                                    PaymentMethods.SetRange(PaymentMethods."Loan No.", Loans."Loan No.");
                                    PaymentMethods.SetRange(PaymentMethods."Member No.", Loans."Member No.");
                                    PaymentMethods.SetRange(PaymentMethods."Payment Method", PaymentMethods."payment method"::Checkoff);
                                    if PaymentMethods.Find('-') then begin
                                        CheckoffAdvice."Amount On" := PaymentMethods.Amount
                                    end else
                                        CheckoffAdvice."Amount On" := Loans.Repayment - InterestAmount;
                                    ;
                                    CheckoffAdvice."Balance On" := Loans."Outstanding Balance";
                                    CheckoffAdvice."Advice Date" := Today;
                                    CheckoffAdvice."Payroll No" := Memb."Payroll/Staff No./Farm No.";
                                    if Loans."Outstanding Interest" > InterestAmount then
                                        CheckoffAdvice.Interest := Loans."Outstanding Interest"
                                    else
                                        CheckoffAdvice.Interest := InterestAmount;
                                    CheckoffAdvice.Insert;
                                end;
                            end;
                    until Loans.Next = 0;
                end;

                //Advice Deposits Everything
                Employer2.Reset;
                Employer2.SetRange(Employer2."Advice Method", Employer2."advice method"::Everything);
                if Employer2.Find('-') then begin
                    repeat
                        SavingsAccounts.Reset;
                        SavingsAccounts.SetRange(SavingsAccounts."Employer Code", Employer2."No.");
                        if SavingsAccounts.Find('-') then begin
                            repeat
                                //Deposit Contr
                                if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Deposit Contribution" then begin
                                    iEntryNo := 0;
                                    CheckoffAdvice.Reset;
                                    if CheckoffAdvice.Find('+') then
                                        iEntryNo := CheckoffAdvice."Entry No" + 1;

                                    CheckoffAdvice.Init;
                                    CheckoffAdvice."Entry No" := iEntryNo;
                                    CheckoffAdvice."Advice Header No." := CheckoffAdviceHeader."No.";
                                    CheckoffAdvice."Account No." := SavingsAccounts."No.";
                                    CheckoffAdvice."Member No." := SavingsAccounts."Member No.";
                                    CheckoffAdvice.Validate(CheckoffAdvice."Member No.");
                                    if Memb.Get(SavingsAccounts."Member No.") then begin
                                        MemberCategory.Reset;
                                        MemberCategory.SetRange(MemberCategory."No.", Memb."Member Category");
                                        if MemberCategory.Find('-') then begin
                                            if MemberCategory."Default Share Deposit" > SavingsAccounts."Pledge Amount" then
                                                CheckoffAdvice."Amount On" := MemberCategory."Default Share Deposit"
                                            else
                                                CheckoffAdvice."Amount On" := SavingsAccounts."Pledge Amount";
                                        end;
                                    end;
                                    //**CheckoffAdvice."Amount On":=SavingsAccounts."Monthly Contribution";
                                    CheckoffAdvice."Advice Method" := CheckoffAdvice."advice method"::Everything;
                                    if SavingsAccounts."Pledge Amount" > CheckoffAdvice."Amount On" then
                                        CheckoffAdvice."Amount On" := SavingsAccounts."Pledge Amount";
                                    CheckoffAdvice."Advice Date" := Today;
                                    CheckoffAdvice."Employer Code" := Employer2."No.";
                                    CheckoffAdvice.Names := SavingsAccounts.Name;
                                    CheckoffAdvice."ID No." := SavingsAccounts."ID No.";
                                    CheckoffAdvice."Product Type" := SavingsAccounts."Product Type";
                                    CheckoffAdvice.Validate("Product Type");
                                    CheckoffAdvice."Payroll No" := SavingsAccounts."Payroll/Staff No./Farm No.";
                                    if CheckoffAdvice."Amount On" <> 0 then
                                        CheckoffAdvice.Insert;
                                end;
                                //Share Cap
                                if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Share Capital" then begin
                                    SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                                    iEntryNo := 0;
                                    CheckoffAdvice.Reset;
                                    if CheckoffAdvice.Find('+') then
                                        iEntryNo := CheckoffAdvice."Entry No" + 1;

                                    CheckoffAdvice.Init;
                                    CheckoffAdvice."Entry No" := iEntryNo;
                                    CheckoffAdvice."Advice Header No." := CheckoffAdviceHeader."No.";
                                    CheckoffAdvice."Account No." := SavingsAccounts."No.";
                                    CheckoffAdvice."Member No." := SavingsAccounts."Member No.";
                                    CheckoffAdvice.Validate(CheckoffAdvice."Member No.");
                                    if Memb.Get(SavingsAccounts."Member No.") then begin
                                        MemberCategory.Reset;
                                        MemberCategory.SetRange(MemberCategory."No.", Memb."Member Category");
                                        if MemberCategory.Find('-') then begin
                                            if MemberCategory."Share Capital" > SavingsAccounts."Balance (LCY)" then
                                                CheckoffAdvice."Amount On" := MemberCategory."Default Share Deposit"
                                        end;
                                    end;
                                    //**CheckoffAdvice."Amount On":=SavingsAccounts."Monthly Contribution";
                                    CheckoffAdvice."Advice Method" := CheckoffAdvice."advice method"::Everything;
                                    if SavingsAccounts."Pledge Amount" > CheckoffAdvice."Amount On" then
                                        CheckoffAdvice."Amount On" := SavingsAccounts."Pledge Amount";
                                    CheckoffAdvice."Advice Date" := Today;
                                    CheckoffAdvice."Employer Code" := Employer2."No.";
                                    CheckoffAdvice.Names := SavingsAccounts.Name;
                                    CheckoffAdvice."ID No." := SavingsAccounts."ID No.";
                                    CheckoffAdvice."Product Type" := SavingsAccounts."Product Type";
                                    CheckoffAdvice.Validate("Product Type");
                                    CheckoffAdvice."Payroll No" := SavingsAccounts."Payroll/Staff No./Farm No.";
                                    if CheckoffAdvice."Amount On" <> 0 then
                                        CheckoffAdvice.Insert;
                                end;
                                //Reg Fee
                                if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Registration Fee" then begin
                                    iEntryNo := 0;
                                    CheckoffAdvice.Reset;
                                    if CheckoffAdvice.Find('+') then
                                        iEntryNo := CheckoffAdvice."Entry No" + 1;

                                    CheckoffAdvice.Init;
                                    CheckoffAdvice."Entry No" := iEntryNo;
                                    CheckoffAdvice."Advice Header No." := CheckoffAdviceHeader."No.";
                                    CheckoffAdvice."Account No." := SavingsAccounts."No.";
                                    CheckoffAdvice."Member No." := SavingsAccounts."Member No.";
                                    CheckoffAdvice.Validate(CheckoffAdvice."Member No.");

                                    if Memb.Get(SavingsAccounts."Member No.") then begin
                                        MemberCategory.Reset;
                                        MemberCategory.SetRange(MemberCategory."No.", Memb."Member Category");
                                        if MemberCategory.Find('-') then begin
                                            CheckoffAdvice."Amount On" := MemberCategory."Registration Fee";
                                        end;
                                    end;
                                    CheckoffAdvice."Advice Method" := CheckoffAdvice."advice method"::Everything;
                                    if SavingsAccounts."Pledge Amount" > CheckoffAdvice."Amount On" then
                                        CheckoffAdvice."Amount On" := SavingsAccounts."Pledge Amount";
                                    CheckoffAdvice."Advice Date" := Today;
                                    CheckoffAdvice."Employer Code" := Employer2."No.";
                                    CheckoffAdvice.Names := SavingsAccounts.Name;
                                    CheckoffAdvice."ID No." := SavingsAccounts."ID No.";
                                    CheckoffAdvice."Product Type" := SavingsAccounts."Product Type";
                                    CheckoffAdvice.Validate("Product Type");
                                    CheckoffAdvice."Payroll No" := SavingsAccounts."Payroll/Staff No./Farm No.";
                                    if CheckoffAdvice."Amount On" <> 0 then
                                        CheckoffAdvice.Insert;
                                end;
                            until SavingsAccounts.Next = 0;
                        end;
                    until Employer2.Next = 0;
                end;
                ChAdvice.Reset;
                ChAdvice.SetRange(ChAdvice."Advice Date", CheckoffAdviceHeader."Start Date", CheckoffAdviceHeader."End Date");
                ChAdvice.SetRange(ChAdvice."Advice Header No.", '');
                if ChAdvice.Find('-') then begin
                    repeat

                        Employer3.Reset;
                        //Employer3.SETRANGE(Employer3."No.",CheckoffAdviceHeader."Employer Code");
                        Employer3.SetRange(Employer3."Advice Method", Employer3."advice method"::Changes);
                        if Employer.Find('-') then begin

                            iEntryNo := 0;
                            CheckoffAdvice.Reset;
                            if CheckoffAdvice.Find('+') then
                                iEntryNo := CheckoffAdvice."Entry No" + 1;

                            CheckoffAdvice.Init;
                            CheckoffAdvice."Entry No" := iEntryNo;
                            CheckoffAdvice."Advice Header No." := CheckoffAdviceHeader."No.";
                            CheckoffAdvice."Account No." := ChAdvice."Account No.";
                            CheckoffAdvice."Member No." := ChAdvice."Member No.";
                            ChAdvice.Validate(ChAdvice."Member No.");
                            CheckoffAdvice."Amount On" := ChAdvice."Amount On";
                            CheckoffAdvice."Advice Method" := ChAdvice."Advice Method";
                            CheckoffAdvice.Period := ChAdvice.Period;
                            CheckoffAdvice."Loan No." := ChAdvice."Loan No.";
                            CheckoffAdvice."Advice Date" := ChAdvice."Advice Date";
                            CheckoffAdvice."Advice Type" := ChAdvice."Advice Type";
                            CheckoffAdvice."Employer Code" := ChAdvice."Employer Code";
                            CheckoffAdvice.Names := ChAdvice.Names;
                            CheckoffAdvice."ID No." := ChAdvice."ID No.";
                            CheckoffAdvice."Product Type" := ChAdvice."Product Type";
                            CheckoffAdvice.Validate("Product Type");
                            CheckoffAdvice."Payroll No" := ChAdvice."Payroll No";
                            CheckoffAdvice.Insert;
                        end;
                    until ChAdvice.Next = 0;
                end;
            end else begin

                //++++++++++++++++++++++++++++++++++++Advice Everything+++++++++with Employer Code
                Employer.Reset;
                Employer.SetRange(Employer."No.", ChAdvice."Employer Code");
                Employer.SetRange(Employer."Advice Method", Employer."advice method"::Everything);
                if Employer.Find('-') then begin
                    Loans.Reset;
                    Loans.SetFilter(Loans."Outstanding Balance", '>0');
                    Loans.SetRange(Loans.Posted, true);
                    Loans.SetFilter("Date Filter", '..' + Format(CheckoffAdviceHeader."Loan Interest Cut OFF Date"));
                    Loans.SetFilter("Disbursement Date", '..' + Format(CheckoffAdviceHeader."Loan Issue Cut OFF Date"));
                    Loans.SetRange(Loans."Employer Code", CheckoffAdviceHeader."Employer Code");
                    Loans.SetRange("Recovery Mode", Loans."recovery mode"::Checkoff);
                    if Loans.Find('-') then begin
                        repeat
                            if Memb.Get(Loans."Member No.") then
                                if Memb."Employer Code" = CheckoffAdviceHeader."Employer Code" then begin
                                    Loans.CalcFields(Loans."Outstanding Balance", "Outstanding Interest");
                                    InterestAmount := ROUND(((Loans."Outstanding Balance" * (Loans.Interest * Mdays) / 36500)), 1, '>');
                                    if InterestAmount < 0 then
                                        InterestAmount := 0;
                                    if Employer.Get(Memb."Employer Code") then begin
                                        if Employer."Advice Method" = Employer."advice method"::Everything then begin
                                            iEntryNo := 0;
                                            CheckoffAdvice.Reset;
                                            if CheckoffAdvice.Find('+') then
                                                iEntryNo := CheckoffAdvice."Entry No" + 1;

                                            CheckoffAdvice.Init;
                                            CheckoffAdvice."Entry No" := iEntryNo;
                                            CheckoffAdvice."Advice Header No." := CheckoffAdviceHeader."No.";
                                            CheckoffAdvice."Account No." := Loans."Loan Account";
                                            CheckoffAdvice."Product Type" := Loans."Loan Product Type";
                                            CheckoffAdvice.Validate("Product Type");
                                            CheckoffAdvice."Loan No." := Loans."Loan No.";
                                            if Memb.Get(Loans."Member No.") then
                                                CheckoffAdvice."ID No." := Memb."ID No.";
                                            CheckoffAdvice."Member No." := Loans."Member No.";
                                            CheckoffAdvice."Employer Code" := Memb."Employer Code";
                                            CheckoffAdvice.Validate(CheckoffAdvice."Member No.");
                                            CheckoffAdvice.Names := Loans."Member Name";

                                            //Different Mode of Payment***************
                                            PaymentMethods.Reset;
                                            PaymentMethods.SetRange(PaymentMethods."Loan No.", Loans."Loan No.");
                                            PaymentMethods.SetRange(PaymentMethods."Member No.", Loans."Member No.");
                                            PaymentMethods.SetRange(PaymentMethods."Payment Method", PaymentMethods."payment method"::Checkoff);
                                            if PaymentMethods.Find('-') then begin
                                                CheckoffAdvice."Amount On" := PaymentMethods.Amount;
                                            end else
                                                CheckoffAdvice."Amount On" := Loans.Repayment - InterestAmount;
                                            CheckoffAdvice."Balance On" := Loans."Outstanding Balance";
                                            CheckoffAdvice."Advice Date" := Today;
                                            if Loans."Outstanding Interest" > InterestAmount then
                                                CheckoffAdvice.Interest := Loans."Outstanding Interest"
                                            else
                                                CheckoffAdvice.Interest := InterestAmount;
                                            // CheckoffAdvice.Interest:=Loans."Loan Interest Repayment";
                                            CheckoffAdvice."Payroll No" := Loans."Staff No";
                                            CheckoffAdvice.Insert;
                                        end;
                                    end;
                                end;
                        until Loans.Next = 0;
                    end;



                    //Advice Deposits Everything
                    /*Employer2.RESET;
                    Employer2.SETRANGE(Employer2."Advice Method",Employer2."Advice Method"::Everything);
                    Employer2.SETRANGE(Employer2."No.",CheckoffAdviceHeader."Employer Code");
                    IF Employer2.FIND('-') THEN BEGIN*/
                    // REPEAT
                    SavingsAccounts.Reset;
                    SavingsAccounts.SetRange(SavingsAccounts."Employer Code", Employer2."No.");
                    if SavingsAccounts.Find('-') then begin
                        repeat
                            intProgressTotal := intProgressTotal + SavingsAccounts.Count;
                            iEntryNo := 0;
                            CheckoffAdvice.Reset;
                            if CheckoffAdvice.Find('+') then
                                iEntryNo := CheckoffAdvice."Entry No" + 1;

                            CheckoffAdvice.Init;
                            CheckoffAdvice."Entry No" := iEntryNo;
                            CheckoffAdvice."Advice Header No." := CheckoffAdviceHeader."No.";
                            CheckoffAdvice."Account No." := SavingsAccounts."No.";
                            CheckoffAdvice."Member No." := SavingsAccounts."Member No.";
                            CheckoffAdvice.Validate(CheckoffAdvice."Member No.");
                            // CheckoffAdvice."Amount On":=SavingsAccounts."Monthly Contribution";
                            CheckoffAdvice."Advice Method" := CheckoffAdvice."advice method"::Everything;
                            CheckoffAdvice."Advice Date" := Today;
                            CheckoffAdvice."Employer Code" := Employer2."No.";

                            if Memb.Get(SavingsAccounts."Member No.") then begin
                                MemberCategory.Reset;
                                MemberCategory.SetRange(MemberCategory."No.", Memb."Member Category");
                                if MemberCategory.Find('-') then begin
                                    if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Share Capital" then begin
                                        if MemberCategory."Share Capital" > SavingsAccounts."Balance (LCY)" then
                                            CheckoffAdvice."Amount On" := MemberCategory."Default Share Deposit"
                                    end else if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Registration Fee" then begin
                                        if MemberCategory."Registration Fee" > SavingsAccounts."Balance (LCY)" then
                                            CheckoffAdvice."Amount On" := MemberCategory."Registration Fee";

                                    end else if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Deposit Contribution" then begin
                                        CheckoffAdvice."Amount On" := MemberCategory."Default Share Deposit";
                                    end;
                                end;
                            end;
                            CheckoffAdvice.Names := SavingsAccounts.Name;
                            if SavingsAccounts."Pledge Amount" > CheckoffAdvice."Amount On" then
                                CheckoffAdvice."Amount On" := SavingsAccounts."Pledge Amount";
                            CheckoffAdvice."ID No." := SavingsAccounts."ID No.";
                            CheckoffAdvice."Product Type" := SavingsAccounts."Product Type";
                            CheckoffAdvice.Validate("Product Type");
                            CheckoffAdvice."Payroll No" := SavingsAccounts."Payroll/Staff No./Farm No.";
                            if CheckoffAdvice."Amount On" <> 0 then
                                CheckoffAdvice.Insert;
                        until SavingsAccounts.Next = 0;
                    end;
                    //UNTIL Employer2.NEXT=0;
                    // END;
                end else begin

                    //+++++++++++++++++++++++++++++++++++++++++++++Advice Everthing -------with Employer CODE

                    //+++++++++++++++++++++++++++Advice Changes with Employer Code


                    ChAdvice.Reset;
                    ChAdvice.SetCurrentkey("Member No.");
                    ChAdvice.SetRange(ChAdvice."Advice Date", CheckoffAdviceHeader."Start Date", CheckoffAdviceHeader."End Date");
                    ChAdvice.SetRange(ChAdvice."Employer Code", CheckoffAdviceHeader."Employer Code");
                    ChAdvice.SetRange(Processed, false);
                    if ChAdvice.Find('-') then begin
                        repeat

                            /* Employer.RESET;
                             Employer.SETRANGE(Employer."No.",ChAdvice."Employer Code");
                             Employer.SETRANGE(Employer."Advice Method",Employer."Advice Method"::Changes);
                             IF Employer.FIND('-') THEN BEGIN*/
                            //   intProgressTotal:=intProgressTotal+ChAdvice.COUNT;

                            //ChAdvice."Advice Header No.":=CheckoffAdviceHeader."No.";
                            //ChAdvice.MODIFY;
                            iEntryNo := 0;
                            CheckoffAdvice.Reset;
                            if CheckoffAdvice.Find('+') then
                                iEntryNo := CheckoffAdvice."Entry No" + 1;

                            /*CheckoffAdvice.RESET;
                            CheckoffAdvice.SETRANGE("Member No.",ChAdvice."Member No.");
                            CheckoffAdvice.SETRANGE("Product Type",ChAdvice."Product Type");
                            IF CheckoffAdvice.FIND('-') THEN BEGIN
                              REPEAT
                              IF CheckoffAdvice."Advice Header No."<>'' THEN BEGIN
                                CheckoffAdvice2.RESET;
                                CheckoffAdvice2.SETRANGE("Member No.",CheckoffAdvice."Member No.");
                                CheckoffAdvice2.SETRANGE("Product Type",CheckoffAdvice."Product Type");
                                IF CheckoffAdvice2.FIND('-') THEN BEGIN
                                  REPEAT
                                  IF CheckoffAdvice2."Advice Header No."='' THEN
                                    CheckoffAdvice2.DELETEALL;
                                  UNTIL CheckoffAdvice2.NEXT=0;
                                  END;
                                END;
                              UNTIL CheckoffAdvice.NEXT=0;
                              END;*/

                            CheckoffAdvice.Reset;
                            CheckoffAdvice.SetRange("Advice Header No.", "No.");
                            CheckoffAdvice.SetRange("Member No.", ChAdvice."Member No.");
                            CheckoffAdvice.SetRange("Product Type", ChAdvice."Product Type");
                            if not CheckoffAdvice.Find('-') then begin

                                CheckoffAdvice.Init;
                                CheckoffAdvice."Entry No" := iEntryNo;
                                CheckoffAdvice."Advice Header No." := CheckoffAdviceHeader."No.";
                                CheckoffAdvice."Account No." := ChAdvice."Account No.";
                                CheckoffAdvice."Member No." := ChAdvice."Member No.";
                                CheckoffAdvice."Employer Account No." := ChAdvice."Employer Account No.";
                                ChAdvice.Validate(ChAdvice."Member No.");
                                CheckoffAdvice."Amount On" := ChAdvice."Amount On";
                                CheckoffAdvice."Amount Off" := ChAdvice."Amount Off";
                                CheckoffAdvice."Loan No." := ChAdvice."Loan No.";
                                CheckoffAdvice."Balance Off" := ChAdvice."Balance Off";
                                CheckoffAdvice."Balance On" := ChAdvice."Balance On";
                                CheckoffAdvice."Advice Method" := ChAdvice."Advice Method";
                                CheckoffAdvice."Advice Date" := ChAdvice."Advice Date";
                                CheckoffAdvice."Employer Code" := ChAdvice."Employer Code";
                                CheckoffAdvice.Names := ChAdvice.Names;
                                CheckoffAdvice."ID No." := ChAdvice."ID No.";
                                CheckoffAdvice."Advice Type" := ChAdvice."Advice Type";
                                CheckoffAdvice."Product Type" := ChAdvice."Product Type";
                                CheckoffAdvice."Payroll No" := ChAdvice."Payroll No";
                                CheckoffAdvice."Employer Account No." := ChAdvice."Employer Account No.";
                                CheckoffAdvice.Insert;

                            end else begin
                                //CheckoffAdvice."Amount On":=ChAdvice."Amount On";
                                //CheckoffAdvice.MODIFY;
                            end;
                            // END;
                            ChAdvice.Transfered := true;
                            ChAdvice.Modify;
                        until ChAdvice.Next = 0;
                    end;
                end;
            end;
            //++++++++++++++++++++Advide Changes with Employer CODE======

        end;

    end;


    procedure CheckoffValidate(CheckoffBuffer: Record "Checkoff Buffer")
    var
        Buffer: Record "Checkoff Buffer";
        Loans: Record Loans;
        SAccount: Record "Savings Accounts";
        LAccount: Record "Credit Accounts";
        Memb: Record Members;
        PFactory: Record "Product Factory";
        SavingsAccounts: Record "Savings Accounts";
        Txt0000: label 'Enter either the Id No,Payroll No or Member No before validating';
        intProgressTotal: Integer;
        diaProgress: Dialog;
        intProgressI: Integer;
        intProgress: Integer;
        TimeProgress: Time;
        NoOfProgressed: Integer;
        NoOfRecsProgress: Integer;
        Txt0001: label 'This buffer contains %1 record(s) not validated';
        ProductIDCode: Code[10];
    begin
        //Buffer.COUNT;

        //Creating Progress Bar------------------------------------
        intProgressTotal := Buffer.Count;
        diaProgress.Open(Genrating + '@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@', intProgress);
        intProgressI := 0;
        TimeProgress := Time;
        NoOfRecsProgress := intProgressTotal DIV 100;
        NoOfProgressed := 0;

        //Creating Progress Bar-------------------------------------


        Buffer.Reset;
        Buffer.SetRange(Buffer."Checkoff No", CheckoffBuffer."Checkoff No");
        //Buffer.SETRANGE(No,'19');
        if Buffer.Find('-') then begin
            repeat
                //Progress-------------------------------
                intProgressI += 1;
                if (intProgressI >= NoOfRecsProgress) or (Time - TimeProgress > 1000) then begin
                    NoOfProgressed := NoOfProgressed + intProgressI;
                    diaProgress.Update(1, ROUND(NoOfProgressed / intProgressTotal * 10000, 1));
                    intProgressI := 0;
                    TimeProgress := Time;
                end;
                //Progress------------------------------


                // IF (Buffer.Payroll='') AND (Buffer."Member No."='') AND (Buffer."ID No."='') THEN
                if (Buffer."Upload No." = '') and (Buffer."Upload Response" <> 0) then
                    Error(Txt0000);

                ///Filling the Details
                if Buffer."Upload Response" = 2 then begin
                    Memb.Reset;
                    Memb.SetRange(Memb."No.", Buffer."Upload No.");
                    if Memb.Find('-') then begin
                        Buffer.Name := Memb.Name;
                        Buffer.Payroll := Memb."Payroll/Staff No./Farm No.";
                        Buffer."Employer Code" := Memb."Employer Code";
                        Buffer."ID No." := Memb."ID No.";
                        Buffer."Member No." := Memb."No.";
                        Buffer."Not Found" := false;
                    end else
                        Buffer."Not Found" := true;
                end else if Buffer."Upload Response" = 1 then begin
                    Buffer.TestField("Employer Code");
                    Memb.Reset;
                    Memb.SetRange(Memb."Payroll/Staff No./Farm No.", Buffer."Upload No.");
                    Memb.SetRange("Employer Code", Buffer."Employer Code");
                    if Memb.Find('-') then begin
                        Buffer.Name := Memb.Name;
                        Buffer."Member No." := Memb."No.";
                        //Buffer."Employer Code":=Memb."Employer Code";
                        Buffer.Payroll := Memb."Payroll/Staff No./Farm No.";
                        Buffer."ID No." := Memb."ID No.";
                        Buffer."Not Found" := false;
                        //Buffer.MODIFY;
                    end else
                        Buffer."Not Found" := true;
                end else if Buffer."Upload Response" = 3 then begin
                    Memb.Reset;
                    Memb.SetRange(Memb."ID No.", Buffer."Upload No.");
                    if Memb.Find('-') then begin
                        Buffer.Name := Memb.Name;
                        Buffer."Member No." := Memb."No.";
                        Buffer."Employer Code" := Memb."Employer Code";
                        Buffer.Payroll := Memb."Payroll/Staff No./Farm No.";
                        Buffer."ID No." := Memb."ID No.";
                        Buffer."Not Found" := false;
                        //Buffer.MODIFY;
                    end else
                        Buffer."Not Found" := true;
                end;

                //Buffer.MODIFY;
                //-------Start Product Search;
                if Buffer."Search Code" <> '' then begin
                    PFactory.Reset;
                    PFactory.SetRange(PFactory."Search Code", Buffer."Search Code");
                    if PFactory.Find('-') then begin
                        if PFactory."Product Class Type" = PFactory."product class type"::Loan then begin
                            Loans.Reset;
                            Loans.SetFilter(Loans."Outstanding Balance", '>0');
                            Loans.SetRange(Loans."Member No.", Buffer."Member No.");
                            Loans.SetRange(Loans."Loan Product Type", PFactory."Product ID");
                            if Loans.Find('-') then begin
                                repeat
                                    Buffer."Loan No" := Loans."Loan No.";
                                    Buffer.Modify;
                                until Loans.Next = 0;
                            end;
                        end;

                        if PFactory."Product Class Type" = PFactory."product class type"::Savings then begin
                            SavingsAccounts.Reset;
                            SavingsAccounts.SetRange(SavingsAccounts."Product Type", PFactory."Product ID");
                            SavingsAccounts.SetRange(SavingsAccounts."Member No.", Buffer."Member No.");
                            if SavingsAccounts.Find('-') then begin
                                Buffer."Savings Account" := true;
                                Buffer."Account No" := SavingsAccounts."No.";
                            end;
                        end;
                    end;
                end;
                //------------------------------------------+++++
                //++++++++++++++++++Type
                // ProductIDCode:='';
                PFactory.Reset;
                PFactory.SetRange("Product Class Type", PFactory."product class type"::Savings);
                if PFactory.Find('-') then begin
                    repeat
                        if Buffer.Type = Buffer.Type::sShare then begin
                            if PFactory."Product Category" = PFactory."product category"::"Deposit Contribution" then begin
                                ProductIDCode := PFactory."Product ID";
                                SavingsAccounts.Reset;
                                SavingsAccounts.SetRange(SavingsAccounts."Product Type", PFactory."Product ID");
                                SavingsAccounts.SetRange(SavingsAccounts."Member No.", Buffer."Member No.");
                                if SavingsAccounts.Find('-') then begin
                                    Buffer."Savings Account" := true;
                                    Buffer."Account No" := SavingsAccounts."No.";
                                end;
                            end;
                        end;
                        if Buffer.Type = Buffer.Type::wCont then begin
                            if PFactory."Product Category" = PFactory."product category"::Benevolent then begin
                                ProductIDCode := PFactory."Product ID";

                                ProductIDCode := PFactory."Product ID";
                                SavingsAccounts.Reset;
                                SavingsAccounts.SetRange(SavingsAccounts."Product Type", PFactory."Product ID");
                                SavingsAccounts.SetRange(SavingsAccounts."Member No.", Buffer."Member No.");
                                if SavingsAccounts.Find('-') then begin
                                    Buffer."Savings Account" := true;
                                    Buffer."Account No" := SavingsAccounts."No.";
                                end;
                            end;
                        end;
                        if Buffer.Type = Buffer.Type::sJoining then begin
                            if PFactory."Product Category" = PFactory."product category"::"Registration Fee" then begin
                                ProductIDCode := PFactory."Product ID";
                                SavingsAccounts.Reset;
                                SavingsAccounts.SetRange(SavingsAccounts."Product Type", PFactory."Product ID");
                                SavingsAccounts.SetRange(SavingsAccounts."Member No.", Buffer."Member No.");
                                if SavingsAccounts.Find('-') then begin
                                    Buffer."Savings Account" := true;
                                    Buffer."Account No" := SavingsAccounts."No.";
                                end;
                            end;
                        end;

                    until PFactory.Next = 0;
                end;
                //END;
                //END;
                ///-----End Product Search
                if Loans.Get(Buffer."Loan No") then begin
                    Buffer."Account No" := Loans."Loan Account";
                    Buffer."Credit Account" := true;
                end else begin
                    Loans.Reset;
                    Loans.SetRange("Employer Loan No.", Buffer."Loan No");
                    if Loans.Find('-') then begin
                        Buffer."Loan No" := Loans."Loan No.";
                        Buffer."Account No" := Loans."Loan Account";
                        Buffer."Credit Account" := true;
                    end;
                end;
                Buffer.Modify;
            until Buffer.Next = 0;
        end;

        diaProgress.Close;
        Buffer.Reset;
        Buffer.SetRange("Not Found", true);
        if Buffer.Find('-') then
            if Buffer.Count > 0 then
                Message(Txt0001, Buffer.Count);
    end;


    procedure GenerateCheckoff(checkoffHeader: Record "Checkoff Header")
    var
        CheckoffLines: Record "Checkoff Lines";
        CheckoffBuffer: Record "Checkoff Buffer";
        Members: Record Members;
        CheckoffBuffer2: Record "Checkoff Buffer";
        EntryNo: Integer;
        CheckoffLines2: Record "Checkoff Lines";
    begin

        //Delete Entries
        CheckoffLines.Reset;
        CheckoffLines.SetRange(CheckoffLines."Checkoff Header", checkoffHeader."No.");
        if CheckoffLines.Find('-') then
            CheckoffLines.DeleteAll;
        //delete Entries

        CheckoffBuffer.Reset;
        CheckoffBuffer.SetRange(CheckoffBuffer."Checkoff No", checkoffHeader."No.");
        if CheckoffBuffer.Find('-') then begin
            repeat
                // CheckoffBuffer.TESTFIELD(CheckoffBuffer."Search Code");
                // CheckoffBuffer.TESTFIELD(CheckoffBuffer."Employer Code");
                // CheckoffBuffer.TESTFIELD(CheckoffBuffer."Member No.");
                Members.Reset;
                Members.SetRange(Members."No.", CheckoffBuffer."Member No.");
                if Members.Find('-') then begin
                    CheckoffBuffer2.Reset;
                    CheckoffBuffer2.SetRange(CheckoffBuffer2."Checkoff No", CheckoffBuffer."Checkoff No");
                    CheckoffBuffer2.SetRange(CheckoffBuffer2.No, CheckoffBuffer.No);
                    CheckoffBuffer2.SetRange(CheckoffBuffer2."Member No.", Members."No.");
                    if CheckoffBuffer2.Find('-') then begin
                        // REPEAT
                        CheckoffLines.Reset;
                        CheckoffLines.SetRange(CheckoffLines."Checkoff Header", CheckoffBuffer2."Checkoff No");
                        CheckoffLines.SetRange(CheckoffLines."Member No.", CheckoffBuffer2."Member No.");
                        CheckoffLines.SetRange(CheckoffLines.Multiple, false);
                        if CheckoffLines.Find('-') then begin

                            CheckoffLines.Amount := CheckoffLines.Amount + CheckoffBuffer2.Amount + CheckoffBuffer2.Interest;
                            CheckoffLines.Modify;
                        end else begin

                            EntryNo := 1;
                            CheckoffLines2.Reset;
                            CheckoffLines2.SetRange(CheckoffLines2."Checkoff Header", CheckoffBuffer2."Checkoff No");
                            if CheckoffLines2.Find('+') then
                                EntryNo := CheckoffLines2."Entry No" + 1;

                            CheckoffLines.Init;
                            CheckoffLines."Entry No" := EntryNo;
                            CheckoffLines.Amount := CheckoffBuffer2.Amount + CheckoffBuffer2.Interest;
                            CheckoffLines."Account No." := CheckoffBuffer2."Account No";
                            if CheckoffBuffer2."Account No" <> '' then
                                CheckoffLines.Multiple := true;
                            CheckoffLines."Loan No." := CheckoffBuffer2."Loan No";
                            CheckoffLines."Payroll No." := CheckoffBuffer2.Payroll;
                            CheckoffLines."ID Number" := CheckoffBuffer2."ID No.";
                            CheckoffLines."Member No." := CheckoffBuffer2."Member No.";
                            CheckoffLines."Savings Account" := CheckoffBuffer2."Savings Account";
                            CheckoffLines."Credit Account" := CheckoffBuffer2."Credit Account";
                            CheckoffLines."Checkoff Header" := CheckoffBuffer2."Checkoff No";
                            CheckoffLines.Type := CheckoffBuffer.Type;
                            CheckoffLines.Name := CheckoffBuffer2.Name;
                            CheckoffLines."Payroll No." := CheckoffBuffer2.Payroll;
                            CheckoffLines.Insert;
                        end;
                    end;
                end else begin
                    EntryNo := 1;
                    CheckoffLines2.Reset;
                    CheckoffLines2.SetRange(CheckoffLines2."Checkoff Header", CheckoffBuffer."Checkoff No");
                    if CheckoffLines2.Find('+') then
                        EntryNo := CheckoffLines2."Entry No" + 1;

                    CheckoffLines.Init;
                    CheckoffLines."Entry No" := EntryNo;
                    CheckoffLines.Amount := CheckoffBuffer.Amount + CheckoffBuffer.Interest;
                    CheckoffLines."Account No." := CheckoffBuffer."Account No";
                    if CheckoffBuffer."Account No" <> '' then
                        CheckoffLines.Multiple := true;
                    CheckoffLines."Loan No." := CheckoffBuffer."Loan No";
                    CheckoffLines."Payroll No." := CheckoffBuffer."Upload No.";//CheckoffBuffer.Payroll;
                    CheckoffLines."ID Number" := CheckoffBuffer."ID No.";
                    CheckoffLines."Member No." := CheckoffBuffer."Member No.";
                    CheckoffLines."Savings Account" := CheckoffBuffer."Savings Account";
                    CheckoffLines."Credit Account" := CheckoffBuffer."Credit Account";
                    CheckoffLines."Checkoff Header" := CheckoffBuffer."Checkoff No";
                    CheckoffLines.Name := CheckoffBuffer.Name;
                    CheckoffLines.Type := CheckoffBuffer.Type;
                    //CheckoffLines."Payroll No.":=CheckoffBuffer.Payroll;
                    CheckoffLines.Insert;
                end;
            until CheckoffBuffer.Next = 0;
        end;
    end;


    procedure PostCheckoff(CheckoffHeader: Record "Checkoff Header")
    var
        Loans: Record Loans;
        CheckoffLines: Record "Checkoff Lines";
        RunBal: Decimal;
        LineNo: Integer;
        GenJournalLine: Record "Gen. Journal Line";
        Txt0000: label 'Loan Repayment';
        CreditAccounts: Record "Credit Accounts";
        Txt0001: label 'Interest Paid';
        Amortised: Decimal;
        Recovery: Decimal;
        Interest: Decimal;
        Txt0002: label 'Deposit Contribution';
        SavingsAccounts: Record "Savings Accounts";
        DepositCont: Decimal;
        Txt0003: label 'Excess Amount';
        LoanAmount: Decimal;
        Txt0004: label 'Checkoff schedule and amount is not equal';
        Txt0005: label 'Batch Generated successfully';
        Txt0006: label 'Principle Recovery';
        LoansBill: Record Loans;
        Txt0007: label 'Loan Repayment -Bills';
        ProductF: Record "Product Factory";
        ShareCap: Decimal;
        PrdFac: Record "Product Factory";
        Txt0008: label 'Share Capital';
        ProgressWindow: Dialog;
        Dim1: Code[20];
        Dim2: Code[20];
        Members: Record Members;
        MemberCategory: Record "Member Category";
        UserSetup: Record "User Setup";
        Txt0009: label 'Vendor:-';
        SavingsAcc: Code[20];
        Text010: label '<Month Text>';
        Text011: label 'Contribution';
    begin

        CheckoffHeader.CalcFields(CheckoffHeader."Scheduled Amount");
        if ROUND(CheckoffHeader."Scheduled Amount", 0.01, '=') <> CheckoffHeader.Amount then
            Error(Txt0004);
        RunBal := 0;


        CheckoffHeader.CalcFields("Scheduled Amount");
        Temp.Get(UserId);

        Jtemplate := Temp."Check Off Template";
        JBatch := Temp."Check Off Batch";

        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
        GenJournalLine.SetRange("Journal Batch Name", JBatch);
        GenJournalLine.DeleteAll;

        //MESSAGE('%1',JBatch);
        CheckoffLines.Reset;
        CheckoffLines.SetRange(CheckoffLines."Checkoff Header", CheckoffHeader."No.");
        CheckoffLines.SetRange(CheckoffLines.Posted, false);
        //CheckoffLines.SETRANGE(CheckoffLines."Entry No",2);
        if CheckoffLines.Find('-') then begin
            //Progress Window
            //**ProgressWindow.OPEN('Processing check for Member No. #1#######');
            repeat

                //**SLEEP(100);


                //**ProgressWindow.UPDATE(1,CheckoffLines."Member No.");
                //**CheckoffLines.TESTFIELD(CheckoffLines."Member No.");
                RunBal := CheckoffLines.Amount;
                //Get Dimensions
                if Members.Get(CheckoffLines."Member No.") then begin
                    Dim1 := Members."Global Dimension 1 Code";
                    Dim2 := Members."Global Dimension 2 Code";
                end else begin
                    if UserSetup.Get(UserId) then begin
                        Dim1 := UserSetup."Global Dimension 1 Code";
                        Dim2 := UserSetup."Global Dimension 2 Code";
                    end;
                end;

                if CheckoffLines.Multiple = false then begin
                    Loans.Reset;
                    Loans.SetCurrentkey(Loans."Recovery Priority");
                    Loans.SetFilter(Loans."Outstanding Balance", '>0');
                    Loans.SetRange(Loans."Member No.", CheckoffLines."Member No.");
                    Loans.SetRange(Loans."Recovery Mode", Loans."recovery mode"::Checkoff);
                    if Loans.Find('-') then begin
                        repeat
                            //*********************!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! Repayment Methods other than Reducing Flat
                            if Loans."Interest Calculation Method" <> Loans."interest calculation method"::"Reducing Flat" then begin

                                if RunBal > 0 then begin
                                    Loans.CalcFields(Loans."Outstanding Interest", Loans."Outstanding Balance", Loans."Outstanding Bills");
                                    if Loans."Interest Calculation Method" = Loans."interest calculation method"::Amortised then
                                        Amortised := Loans.Repayment - Loans."Outstanding Balance" * Loans.Interest / 1200
                                    else
                                        Recovery := Loans.Repayment;

                                    if Loans."Outstanding Interest" > 0 then
                                        Interest := Loans."Outstanding Interest"
                                    else
                                        Interest := 0;
                                    //Loans."Outstanding Balance"*Loans.Interest/1200;

                                    //Interest *****************

                                    AcctType := Accttype::Credit;
                                    AccNo := Loans."Loan Account";
                                    TransType := Transtype::"Interest Paid";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                    Amt := 0;
                                    LineNo := LineNo + 10000;
                                    if Interest > 0 then begin
                                        if RunBal > Interest then begin
                                            if Interest > Loans."Outstanding Interest" then
                                                Amt := ROUND(Loans."Outstanding Interest", 1, '=') * -1
                                            else
                                                Amt := ROUND(Interest, 1, '=') * -1;
                                        end;
                                    end;
                                    if Amt <> 0 then
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                        Txt0001, Amt, AccNo, CheckoffHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                    RunBal := RunBal - Abs(Amt);

                                    //Repayment**************
                                    Amt := 0;
                                    if Loans."Interest Calculation Method" = Loans."interest calculation method"::Amortised then begin
                                        if Amortised > 0 then begin
                                            if RunBal > Amortised then begin
                                                if Amortised > Loans."Outstanding Balance" then
                                                    Amt := (ROUND(Loans."Outstanding Balance", 1, '=') * -1)
                                                else
                                                    Amt := ROUND(Amortised, 1, '=') * -1;
                                            end;
                                        end;
                                    end else begin
                                        if Recovery > 0 then begin
                                            if RunBal > Recovery then begin
                                                if Recovery > Loans."Outstanding Balance" then
                                                    Amt := (ROUND(Loans."Outstanding Balance", 1, '=') * -1)
                                                else
                                                    Amt := ROUND(Recovery, 1, '=') * -1;
                                            end;
                                        end;

                                    end;

                                    AcctType := Accttype::Credit;
                                    TransType := Transtype::Repayment;
                                    LineNo := LineNo + 10000;

                                    if Amt <> 0 then
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                        Txt0000, Amt, AccNo, CheckoffHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                    RunBal := RunBal - Abs(Amt);

                                    //Bills++++++++++++
                                    if ProductF.Get(Loans."Loan Product Type") then begin
                                        ProductF.TestField(ProductF."Bill Account Paid");
                                        BalAccNo := ProductF."Bill Account Paid";
                                    end;
                                    TransType := Transtype::Bills;
                                    LineNo := LineNo + 10000;
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                    Txt0007, Amt, Loans."Loan Account", CheckoffHeader."Posting Date", BalAccType,
                                    BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                    LoanAmount := LoanAmount - Abs(Amt);
                                    BalAccNo := '';
                                end;////*******************************End of other Repayment methods other than Reducing Flat
                                    //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!1Reducing Flat Start Harambee
                            end else begin
                                if RunBal > 0 then begin
                                    Loans.CalcFields(Loans."Outstanding Interest", Loans."Outstanding Balance", Loans."Outstanding Bills");
                                    if Loans."Interest Calculation Method" = Loans."interest calculation method"::"Reducing Flat" then
                                        Amortised := (Loans."Approved Amount" / Loans.Installments) ////////-Loans."Outstanding Balance"*Loans.Interest/1200
                                    else
                                        Recovery := (Loans."Approved Amount" / Loans.Installments);//Loans.Repayment;

                                    if Loans."Outstanding Interest" > 0 then
                                        Interest := (Loans.Repayment) - (Loans."Approved Amount" / Loans.Installments)
                                    else
                                        Interest := 0;
                                    //Loans."Outstanding Balance"*Loans.Interest/1200;

                                    //Interest *****************

                                    AcctType := Accttype::Credit;
                                    AccNo := Loans."Loan Account";
                                    TransType := Transtype::"Interest Paid";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                    Amt := 0;
                                    LineNo := LineNo + 10000;
                                    if Interest > 0 then begin
                                        if RunBal > Interest then begin
                                            if Interest > Loans."Outstanding Interest" then
                                                Amt := ROUND(Loans."Outstanding Interest", 1, '=') * -1
                                            else
                                                Amt := ROUND(Interest, 1, '=') * -1;
                                        end;
                                    end;
                                    if Amt <> 0 then
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                        Txt0001, Amt, AccNo, CheckoffHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                    RunBal := RunBal - Abs(Amt);

                                    //Repayment**************
                                    Amt := 0;
                                    if Loans."Interest Calculation Method" = Loans."interest calculation method"::Amortised then begin
                                        if Amortised > 0 then begin
                                            if RunBal > Amortised then begin
                                                if Amortised > Loans."Outstanding Balance" then
                                                    Amt := (ROUND(Loans."Outstanding Balance", 1, '=') * -1)
                                                else
                                                    Amt := ROUND(Amortised, 1, '=') * -1;
                                            end;
                                        end;
                                    end else begin
                                        if Recovery > 0 then begin
                                            if RunBal > Recovery then begin
                                                if Recovery > Loans."Outstanding Balance" then
                                                    Amt := (ROUND(Loans."Outstanding Balance", 1, '=') * -1)
                                                else
                                                    Amt := ROUND(Recovery, 1, '=') * -1;
                                            end;
                                        end;

                                    end;

                                    AcctType := Accttype::Credit;
                                    TransType := Transtype::Repayment;
                                    LineNo := LineNo + 10000;

                                    if Amt <> 0 then
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                        Txt0000, Amt, AccNo, CheckoffHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                    RunBal := RunBal - Abs(Amt);

                                    //Bills++++++++++++
                                    if ProductF.Get(Loans."Loan Product Type") then begin
                                        ProductF.TestField(ProductF."Bill Account Paid");
                                        BalAccNo := ProductF."Bill Account Paid";
                                    end;
                                    TransType := Transtype::Bills;
                                    LineNo := LineNo + 10000;
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                    Txt0007, Amt, Loans."Loan Account", CheckoffHeader."Posting Date", BalAccType,
                                    BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                    LoanAmount := LoanAmount - Abs(Amt);
                                    BalAccNo := '';
                                end;
                            end;
                        //!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!1Reducing Flat End Harambee
                        until Loans.Next = 0;
                    end;


                    if RunBal > 0 then begin
                        SavingsAccounts.Reset;
                        SavingsAccounts.SetCurrentkey(SavingsAccounts."Recovery Priority");
                        SavingsAccounts.SetRange(SavingsAccounts."Member No.", CheckoffLines."Member No.");
                        if SavingsAccounts.Find('-') then begin
                            repeat
                                if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Registration Fee" then begin

                                    //Registration Fee***************
                                    SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                                    ShareCap := 0;
                                    //Member Category
                                    if Members.Get(SavingsAccounts."Member No.") then begin
                                        if PrdFac.Get(SavingsAccounts."Product Type") then begin

                                            MemberCategory.Reset;
                                            MemberCategory.SetRange(MemberCategory."No.", Members."Member Category");
                                            if MemberCategory.Find('-') then begin
                                                ShareCap := MemberCategory."Registration Fee" - SavingsAccounts."Balance (LCY)";
                                                //**ShareCap:=PrdFac."Minimum Contribution"-SavingsAccounts."Balance (LCY)";
                                                if ShareCap > MemberCategory."Registration Fee" then
                                                    ShareCap := MemberCategory."Registration Fee"
                                                else if ShareCap < 0 then
                                                    ShareCap := 0;
                                            end;

                                            AcctType := Accttype::Savings;
                                            TransType := Transtype::" ";
                                            LineNo := LineNo + 10000;
                                            if RunBal > ShareCap then
                                                Amt := ShareCap * -1
                                            else
                                                Amt := RunBal * -1;
                                            if Amt <> 0 then
                                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                                Txt0008, Amt, SavingsAccounts."No.", CheckoffHeader."Posting Date", BalAccType,
                                                BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                                            RunBal := RunBal - Abs(Amt);
                                        end;
                                    end;

                                end else if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Share Capital" then begin
                                    //Share Capital***************
                                    SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                                    ShareCap := 0;
                                    if PrdFac.Get(SavingsAccounts."Product Type") then begin
                                        if Members.Get(SavingsAccounts."Member No.") then begin

                                            MemberCategory.Reset;
                                            MemberCategory.SetRange(MemberCategory."No.", Members."Member Category");
                                            if MemberCategory.Find('-') then begin

                                                ShareCap := MemberCategory."Share Capital" - SavingsAccounts."Balance (LCY)";
                                                if ShareCap > MemberCategory."Default Share Capital" then
                                                    ShareCap := MemberCategory."Default Share Capital"
                                                else if ShareCap < 0 then
                                                    ShareCap := 0;
                                            end;

                                            AcctType := Accttype::Savings;
                                            TransType := Transtype::" ";
                                            LineNo := LineNo + 10000;
                                            if RunBal > ShareCap then
                                                Amt := ShareCap * -1
                                            else
                                                Amt := RunBal * -1;
                                            if Amt <> 0 then
                                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                                Txt0008, Amt, SavingsAccounts."No.", CheckoffHeader."Posting Date", BalAccType,
                                                BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                                            RunBal := RunBal - Abs(Amt);
                                        end;
                                    end;

                                end else if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Deposit Contribution" then begin

                                    //Deposit Contribution**********
                                    SavingsAcc := SavingsAccounts."No.";
                                    MemberCategory.Reset;
                                    MemberCategory.SetRange(MemberCategory."No.", Members."Member Category");
                                    if MemberCategory.Find('-') then begin
                                        if MemberCategory."Default Share Deposit" > SavingsAccounts."Pledge Amount" then
                                            DepositCont := MemberCategory."Default Share Deposit"
                                        else
                                            DepositCont := SavingsAccounts."Pledge Amount";

                                    end;
                                    if DepositCont = 0 then
                                        DepositCont := SavingsAccounts."Pledge Amount";

                                    AcctType := Accttype::Savings;
                                    TransType := Transtype::" ";
                                    LineNo := LineNo + 10000;
                                    if RunBal > DepositCont then
                                        Amt := DepositCont * -1
                                    else
                                        Amt := RunBal * -1;

                                    if Amt <> 0 then
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                        Txt0002, Amt, SavingsAccounts."No.", CheckoffHeader."Posting Date", BalAccType,
                                        BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                                    RunBal := RunBal - Abs(Amt);

                                end;
                            until SavingsAccounts.Next = 0;
                            //Excess Deposits

                            //Clear Arreas  **********Outstanding Bills
                            /*          IF RunBal>0 THEN BEGIN
                                       LoansBill.RESET;
                                       LoansBill.SETCURRENTKEY(LoansBill."Recovery Priority");
                                       LoansBill.SETFILTER(LoansBill."Outstanding Balance",'>0');
                                       LoansBill.SETRANGE(LoansBill."Member No.",CheckoffLines."Member No.");
                                       IF LoansBill.FIND('-') THEN BEGIN
                                         REPEAT
                                           LoansBill.CALCFIELDS(LoansBill."Outstanding Bills","Outstanding Balance");
                                           IF LoansBill."Outstanding Bills">0 THEN BEGIN

                                                Amt:=0;
                                                IF RunBal>LoansBill."Outstanding Bills" THEN
                                                 Amt:=LoansBill."Outstanding Bills"*-1
                                                 ELSE
                                                 Amt:=RunBal*-1;

                            //Repayment++++++++++++

                                             IF ProductF.GET(LoansBill."Loan Product Type") THEN BEGIN
                                              ProductF.TESTFIELD(ProductF."Billed Account");
                                               BalAccNo:=ProductF."Billed Account";
                                               END;
                                               TransType:=TransType::Repayment;
                                               LineNo:=LineNo+10000;

                                               JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,CheckoffHeader."Document No.",
                                               Txt0000,Amt,LoansBill."Loan Account",CheckoffHeader."Posting Date",BalAccType,
                                               BalAccNo,LoansBill."Loan No.",Dim1,Dim2,TransType,LoansBill."Loan No.",'','',0,'',0);
                                              // LoanAmount:=LoanAmount-ABS(Amt);
                                               BalAccNo:='';




                            //Bills++++++++++++
                                             IF ProductF.GET(LoansBill."Loan Product Type") THEN BEGIN
                                              ProductF.TESTFIELD(ProductF."Billed Account");
                                               BalAccNo:=ProductF."Billed Account";
                                               END;
                                               TransType:=TransType::Bills;
                                               LineNo:=LineNo+10000;
                                               JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,CheckoffHeader."Document No.",
                                               Txt0007,Amt,LoansBill."Loan Account",CheckoffHeader."Posting Date",BalAccType,
                                               BalAccNo,LoansBill."Loan No.",Dim1,Dim2,TransType,LoansBill."Loan No.",'','',0,'',0);
                                               RunBal:=RunBal-ABS(Amt);
                                               BalAccNo:='';
                                               END;
                                           UNTIL LoansBill.NEXT=0;
                                           END;
                                         END;*/
                            //End of Arreas++++++++++++
                            if RunBal > 0 then begin
                                if CheckoffLines."Member No." <> '' then begin
                                    //------------Unallocated Account
                                    SavingsAccounts.Reset;
                                    SavingsAccounts.SetRange(SavingsAccounts."Member No.", CheckoffLines."Member No.");
                                    SavingsAccounts.SetRange("Product Category", SavingsAccounts."product category"::"Unallocated Fund");
                                    if SavingsAccounts.Find('-') then begin
                                        if LoanAmount > 0 then begin
                                            AcctType := Accttype::Savings;
                                            LineNo := LineNo + 10000;

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                              Txt0003, RunBal * -1, SavingsAccounts."No.", CheckoffHeader."Posting Date", BalAccType,
                                              BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                                            LoanAmount := 0;
                                        end;
                                    end;
                                    //----------------Deposits
                                    AcctType := Accttype::Savings;
                                    TransType := Transtype::" ";
                                    LineNo := LineNo + 10000;

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                    Txt0003, RunBal * -1, SavingsAcc, CheckoffHeader."Posting Date", BalAccType,
                                    BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                                end;
                            end;
                        end;
                    end;
                    if RunBal > 0 then begin
                        //Vendor Posting
                        if CheckoffLines."Member No." = '' then begin
                            CheckoffHeader.TestField("Vendor No");
                            //Credit Vendor
                            if RunBal > 0 then begin
                                AcctType := Accttype::Vendor;
                                TransType := Transtype::" ";
                                LineNo := LineNo + 10000;

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                PadStr(CheckoffLines.Name + ' ' + CheckoffLines."Payroll No.", 50), RunBal * -1, CheckoffHeader."Vendor No", CheckoffHeader."Posting Date", BalAccType,
                                BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                            end;
                        end;
                    end;
                end else begin
                    // Mutipile TRUE

                    //Savings Account
                    if CheckoffLines."Savings Account" = true then begin
                        AcctType := Accttype::Savings;
                        TransType := Transtype::" ";
                        LineNo := LineNo + 10000;

                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                          Format(CheckoffHeader."Posting Date", 0, Text010) + Text011, CheckoffLines.Amount * -1, CheckoffLines."Account No.", CheckoffHeader."Posting Date", BalAccType,
                          BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                    end;


                    //Credit Account
                    if CheckoffLines."Credit Account" = true then begin
                        LoanAmount := CheckoffLines.Amount;
                        Loans.Reset;
                        Loans.SetCurrentkey(Loans."Recovery Priority");
                        //Loans.SETFILTER(Loans."Outstanding Balance",'>0');
                        Loans.SetRange(Loans."Member No.", CheckoffLines."Member No.");
                        Loans.SetRange(Loans."Loan No.", CheckoffLines."Loan No.");
                        // Loans.SETRANGE(Loans."Recovery Mode",Loans."Recovery Mode"::Checkoff);
                        if Loans.Find('-') then begin

                            Loans.CalcFields(Loans."Outstanding Interest", Loans."Outstanding Balance", Loans."Outstanding Bills");
                            ///--------------------------------------------------------With Type option
                            //Interest
                            //##################################REDUCING NORMAL
                            if (Loans."Interest Calculation Method" <> Loans."interest calculation method"::"Reducing Flat") and
                            (Loans."Interest Calculation Method" <> Loans."interest calculation method"::Amortised) then begin
                                if CheckoffLines.Type <> CheckoffLines.Type::" " then begin
                                    if Loans."Outstanding Interest" > 0 then begin
                                        if CheckoffLines.Type = CheckoffLines.Type::sInterest then begin
                                            AcctType := Accttype::Credit;
                                            TransType := Transtype::"Interest Paid";
                                            LineNo := LineNo + 10000;
                                            BalAccNo := '';
                                            Amt := 0;
                                            if LoanAmount > Loans."Outstanding Interest" then
                                                Amt := Loans."Outstanding Interest" * -1
                                            else
                                                Amt := LoanAmount * -1;

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                            Txt0001, Amt, CheckoffLines."Account No.", CheckoffHeader."Posting Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                            LoanAmount := LoanAmount - Abs(Amt);
                                        end;
                                    end;
                                    //Repayment
                                    if CheckoffLines.Type = CheckoffLines.Type::sLoan then begin
                                        if Loans."Outstanding Balance" > 0 then begin
                                            AcctType := Accttype::Credit;
                                            TransType := Transtype::Repayment;
                                            LineNo := LineNo + 10000;
                                            BalAccNo := '';
                                            Amt := 0;
                                            if LoanAmount > Loans."Outstanding Balance" then
                                                Amt := ROUND(Loans."Outstanding Balance", 1, '=') * -1
                                            else
                                                Amt := ROUND(LoanAmount, 1, '=') * -1;

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                            Txt0000, Amt, CheckoffLines."Account No.", CheckoffHeader."Posting Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                            LoanAmount := LoanAmount - Abs(Amt);

                                            //Bills++++++++++++
                                            if ProductF.Get(Loans."Loan Product Type") then begin
                                                ProductF.TestField(ProductF."Bill Account Paid");
                                                BalAccNo := ProductF."Bill Account Paid"
                                            end;
                                            TransType := Transtype::Bills;
                                            AcctType := Accttype::Credit;

                                            LineNo := LineNo + 10000;
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                            Txt0007, Amt, Loans."Loan Account", CheckoffHeader."Posting Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                            //** LoanAmount:=LoanAmount-ABS(Amt);
                                            BalAccNo := '';
                                        end;
                                    end;
                                    ///--------------------------------------------------------With Type option
                                end else begin
                                    ///--------------------------------------------------------Without Type option
                                    //Interest
                                    if Loans."Outstanding Interest" > 0 then begin
                                        AcctType := Accttype::Credit;
                                        TransType := Transtype::"Interest Paid";
                                        LineNo := LineNo + 10000;
                                        BalAccNo := '';
                                        Amt := 0;
                                        if LoanAmount > Loans."Outstanding Interest" then
                                            Amt := ROUND(Loans."Outstanding Interest", 1, '=') * -1
                                        else
                                            Amt := ROUND(LoanAmount, 1, '=') * -1;

                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                        Txt0001, Amt, CheckoffLines."Account No.", CheckoffHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                        LoanAmount := LoanAmount - Abs(Amt);
                                    end;


                                    //Repayment
                                    if Loans."Outstanding Balance" > 0 then begin
                                        AcctType := Accttype::Credit;
                                        TransType := Transtype::Repayment;
                                        LineNo := LineNo + 10000;
                                        BalAccNo := '';
                                        Amt := 0;
                                        if LoanAmount > Loans."Outstanding Balance" then
                                            Amt := ROUND(Loans."Outstanding Balance", 1, '=') * -1
                                        else
                                            Amt := ROUND(LoanAmount, 1, '=') * -1;

                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                        Txt0000, Amt, CheckoffLines."Account No.", CheckoffHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                        LoanAmount := LoanAmount - Abs(Amt);

                                        //Bills++++++++++++
                                        if ProductF.Get(Loans."Loan Product Type") then begin
                                            ProductF.TestField(ProductF."Bill Account Paid");
                                            BalAccNo := ProductF."Bill Account Paid"
                                        end;
                                        TransType := Transtype::Bills;
                                        AcctType := Accttype::Credit;

                                        LineNo := LineNo + 10000;
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                        Txt0007, Amt, Loans."Loan Account", CheckoffHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                        //*LoanAmount:=LoanAmount-ABS(Amt);
                                        BalAccNo := '';
                                    end;
                                end;

                            end else begin
                                ///##################################Reducing Flat
                                //  IF Loans."Interest Calculation Method"=Loans."Interest Calculation Method"::"Reducing Flat" THEN BEGIN
                                if (Loans."Interest Calculation Method" = Loans."interest calculation method"::"Reducing Flat") then begin
                                    Recovery := (Loans."Approved Amount" / Loans.Installments); ////////-Loans."Outstanding Balance"*Loans.Interest/1200
                                    Interest := (Loans.Repayment) - (Loans."Approved Amount" / Loans.Installments);
                                    if Recovery + Interest > LoanAmount then begin
                                        Interest := LoanAmount - Recovery;
                                        Recovery := LoanAmount - Interest;
                                    end;
                                end else if (Loans."Interest Calculation Method" = Loans."interest calculation method"::Amortised) then begin
                                    Recovery := Loans.Repayment;
                                    Interest := Loans."Outstanding Interest";
                                end;
                                /*
                                                IF Loans."Outstanding Interest">0 THEN

                                                ELSE
                                                  Interest:=0;
                                               */

                                //Interest++++++++++++

                                if Interest > LoanAmount then
                                    Interest := LoanAmount;
                                if Loans."Outstanding Interest" > 0 then begin
                                    AcctType := Accttype::Credit;
                                    TransType := Transtype::"Interest Paid";
                                    LineNo := LineNo + 10000;
                                    BalAccNo := '';
                                    Amt := 0;
                                    if Interest > Loans."Outstanding Interest" then
                                        Amt := ROUND(Loans."Outstanding Interest", 1, '=') * -1
                                    else
                                        Amt := ROUND(Interest, 1, '=') * -1;

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                    Txt0001, Amt, CheckoffLines."Account No.", CheckoffHeader."Posting Date", BalAccType,
                                    BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                    LoanAmount := LoanAmount - Abs(Amt);
                                end;
                                //Repayment++++++++
                                if Recovery > LoanAmount then
                                    Recovery := LoanAmount;
                                if Loans."Outstanding Balance" > 0 then begin
                                    AcctType := Accttype::Credit;
                                    TransType := Transtype::Repayment;
                                    LineNo := LineNo + 10000;
                                    BalAccNo := '';
                                    Amt := 0;
                                    if Recovery > Loans."Outstanding Balance" then
                                        Amt := ROUND(Loans."Outstanding Balance" * -1)
                                    else
                                        Amt := Recovery * -1;

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                    Txt0000, Amt, CheckoffLines."Account No.", CheckoffHeader."Posting Date", BalAccType,
                                    BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                    LoanAmount := LoanAmount - Abs(Amt);

                                    //Bills++++++++++++
                                    if ProductF.Get(Loans."Loan Product Type") then begin
                                        ProductF.TestField(ProductF."Bill Account Paid");
                                        BalAccNo := ProductF."Bill Account Paid"
                                    end;
                                    TransType := Transtype::Bills;
                                    AcctType := Accttype::Credit;

                                    LineNo := LineNo + 10000;
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                    Txt0007, Amt, Loans."Loan Account", CheckoffHeader."Posting Date", BalAccType,
                                    BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                    //** LoanAmount:=LoanAmount-ABS(Amt);
                                    BalAccNo := '';
                                end;
                                //End Reducing Flat
                            end;
                        end;
                        /*IF LoanAmount<0 THEN
                        LoanAmount:=LoanAmount*-1;*/
                        ///--------------------------------------------------------Without Type option
                        //Clear Arreas  **********Outstanding Bills
                        /*    IF LoanAmount<>0 THEN BEGIN
                             LoansBill.RESET;
                             LoansBill.SETCURRENTKEY(LoansBill."Recovery Priority");
                             LoansBill.SETFILTER(LoansBill."Outstanding Balance",'>0');
                             LoansBill.SETRANGE(LoansBill."Member No.",CheckoffLines."Member No.");
                             IF LoansBill.FIND('-') THEN BEGIN
                               REPEAT
                                 LoansBill.CALCFIELDS(LoansBill."Outstanding Bills","Outstanding Balance");
                                 IF LoansBill."Outstanding Bills">0 THEN BEGIN

                                      Amt:=0;
                                      IF LoanAmount>LoansBill."Outstanding Bills" THEN
                                       Amt:=LoansBill."Outstanding Bills"*-1
                                       ELSE
                                       Amt:=LoanAmount*-1;

                  //Repayment++++++++++++

                                   IF ProductF.GET(LoansBill."Loan Product Type") THEN BEGIN
                                    ProductF.TESTFIELD(ProductF."Billed Account");
                                     BalAccNo:='';//ProductF."Billed Account";
                                     END;
                                     TransType:=TransType::Repayment;
                                      AcctType:=AcctType::Credit;
                                     LineNo:=LineNo+10000;

                                     JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,CheckoffHeader."Document No.",
                                     Txt0007,Amt,LoansBill."Loan Account",CheckoffHeader."Posting Date",BalAccType,
                                     BalAccNo,LoansBill."Loan No.",Dim1,Dim2,TransType,LoansBill."Loan No.",'','',0,'',0);
                                    // LoanAmount:=LoanAmount-ABS(Amt);
                                     BalAccNo:='';




                  //Bills++++++++++++
                                   IF ProductF.GET(LoansBill."Loan Product Type") THEN BEGIN
                                    ProductF.TESTFIELD(ProductF."Billed Account");
                                     BalAccNo:=ProductF."Billed Account";
                                     END;
                                     TransType:=TransType::Bills;
                                      AcctType:=AcctType::Credit;
                                     LineNo:=LineNo+10000;
                                     JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,CheckoffHeader."Document No.",
                                     Txt0007,Amt,LoansBill."Loan Account",CheckoffHeader."Posting Date",BalAccType,
                                     BalAccNo,LoansBill."Loan No.",Dim1,Dim2,TransType,LoansBill."Loan No.",'','',0,'',0);
                                     LoanAmount:=LoanAmount-ABS(Amt);
                                     BalAccNo:='';
                                     END;
                                 UNTIL LoansBill.NEXT=0;
                                 END;
                               END;
                               */

                        //Excess Deposit
                        //------------Unallocated Account


                        SavingsAccounts.Reset;
                        SavingsAccounts.SetRange(SavingsAccounts."Member No.", CheckoffLines."Member No.");
                        SavingsAccounts.SetRange("Product Category", SavingsAccounts."product category"::"Unallocated Fund");
                        if SavingsAccounts.Find('-') then begin
                            if LoanAmount > 0 then begin
                                AcctType := Accttype::Savings;
                                LineNo := LineNo + 10000;

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                 Txt0003, LoanAmount * -1, SavingsAccounts."No.", CheckoffHeader."Posting Date", BalAccType,
                                 BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                                LoanAmount := 0;
                            end;
                        end;

                        //-------------Deposits
                        SavingsAccounts.Reset;
                        SavingsAccounts.SetCurrentkey(SavingsAccounts."Recovery Priority");
                        SavingsAccounts.SetRange(SavingsAccounts."Member No.", CheckoffLines."Member No.");
                        SavingsAccounts.SetRange(SavingsAccounts."Can Guarantee Loan", true);
                        if SavingsAccounts.Find('-') then begin
                            if LoanAmount > 0 then begin
                                AcctType := Accttype::Savings;
                                LineNo := LineNo + 10000;

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                                 Txt0003, LoanAmount * -1, SavingsAccounts."No.", CheckoffHeader."Posting Date", BalAccType,
                                 BalAccNo, '', Dim1, Dim2, TransType, '', '', '', 0, '', 0);
                            end;
                        end;

                    end;
                end;

                //Customer Amount
                AcctType := Accttype::Customer;
                LineNo := LineNo + 10000;

                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, CheckoffHeader."Document No.",
                  CheckoffHeader.Description, CheckoffLines.Amount, CheckoffHeader."Account No.", CheckoffHeader."Posting Date", BalAccType,
                  BalAccNo, '', Dim1, Dim2, 0, '', '', '', 0, '', 0);

                //Modify Lines

                CheckoffLines.Posted := true;
                CheckoffLines.Modify;
                JournalPosting.CompletePosting(Jtemplate, JBatch);

                Commit;

            until CheckoffLines.Next = 0;
            //**  ProgressWindow.CLOSE;
            /*
            //Customer Amount
                        AcctType:=AcctType::Customer;
                        LineNo:=LineNo+10000;

                        JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,CheckoffHeader."Document No.",
                          CheckoffHeader.Description,CheckoffHeader."Scheduled Amount",CheckoffHeader."Account No.",CheckoffHeader."Posting Date",BalAccType,
                          BalAccNo,'','','',TransType,'','','',0,'',0);

            */

        end;

        /*JournalPosting.CompletePosting(Jtemplate,JBatch);*/

        CheckoffHeader.Posted := true;
        CheckoffHeader.Modify;
        //MESSAGE(Txt0005);

    end;


    procedure EmplyerSavingAdvice(SavingsAccounts: Record "Savings Accounts"; OldAmount: Decimal; NewAmount: Decimal)
    var
        CheckoffAdvice: Record "Checkoff Advice Line";
        iEntryNo: Integer;
        SavingsAccount: Record "Savings Accounts";
    begin
        //Advice Deposits Changes
        with SavingsAccounts
           do begin
            iEntryNo := 0;
            CheckoffAdvice.Reset;
            if CheckoffAdvice.Find('+') then
                iEntryNo := CheckoffAdvice."Entry No" + 1;

            CheckoffAdvice.Init;
            CheckoffAdvice."Entry No" := iEntryNo;
            CheckoffAdvice."Account No." := SavingsAccounts."No.";
            CheckoffAdvice."Member No." := SavingsAccounts."Member No.";
            CheckoffAdvice."Payroll No" := SavingsAccounts."Payroll/Staff No./Farm No.";
            CheckoffAdvice.Validate(CheckoffAdvice."Member No.");
            CheckoffAdvice."Amount On" := NewAmount;
            CheckoffAdvice."Amount Off" := OldAmount;

            SavingsAccount.Reset;
            SavingsAccount.SetRange("No.", SavingsAccounts."No.");
            if SavingsAccount.Find('-') then begin
                SavingsAccount.CalcFields("Balance (LCY)");
                CheckoffAdvice."Balance On" := SavingsAccount."Balance (LCY)";
                if SavingsAccount."Employer Account No" <> '' then
                    CheckoffAdvice."Employer Account No." := SavingsAccount."Employer Account No"
                else
                    CheckoffAdvice."Employer Account No." := SavingsAccount."No.";
            end;
            CheckoffAdvice."Advice Method" := CheckoffAdvice."advice method"::Changes;
            CheckoffAdvice."Advice Date" := Today;
            CheckoffAdvice."ID No." := SavingsAccounts."ID No.";
            CheckoffAdvice."Employer Code" := SavingsAccounts."Employer Code";
            CheckoffAdvice.Names := SavingsAccounts.Name;
            CheckoffAdvice."Product Type" := SavingsAccounts."Product Type";
            if NewAmount <> OldAmount then
                CheckoffAdvice."Advice Type" := CheckoffAdvice."advice type"::Adjustment
            else
                CheckoffAdvice."Advice Type" := CheckoffAdvice."advice type"::Variations;
            if NewAmount = 0 then
                CheckoffAdvice."Advice Type" := CheckoffAdvice."advice type"::Stoppage;
            if SavingsAccount."Balance (LCY)" = 0 then
                CheckoffAdvice."Advice Type" := CheckoffAdvice."advice type"::New;

            CheckoffAdvice.Insert;
        end;
    end;


    procedure ProcessAdvice(CheckoffAdviceHeader: Record "Checkoff Advice Header")
    var
        AdviceLine: Record "Checkoff Advice Line";
    begin
        AdviceLine.Reset;
        AdviceLine.SetRange(AdviceLine."Advice Header No.", CheckoffAdviceHeader."No.");
        if AdviceLine.Find('-') then begin
            repeat
                AdviceLine.Processed := true;
                AdviceLine.Modify;
            until AdviceLine.Next = 0;
        end;

        AdviceLine.Reset;
        AdviceLine.SetRange(Transfered, true);
        if AdviceLine.Find('-') then begin
            repeat
                AdviceLine.Processed := true;
                AdviceLine.Modify;
            until AdviceLine.Next = 0;
        end;

        CheckoffAdviceHeader.Processed := true;
        CheckoffAdviceHeader.Modify;
        if CheckoffAdviceHeader.Processed = true then
            Message('Advice Processed Successfully');
    end;


    procedure LoanReschedule(LoanRescheduling: Record "Loan Rescheduling")
    var
        Loans: Record Loans;
        LoanRepaymentSchedule: Record "Loan Repayment Schedule";
        LastCount: Integer;
        InPeriod: DateFormula;
        QCounter: Integer;
        LoanAmount: Decimal;
        InterestRate: Decimal;
        RepayPeriod: Integer;
        InitialInstal: Integer;
        LBalance: Decimal;
        RunDate: Date;
        InstalNo: Integer;
        TotalMRepay: Decimal;
        LInterest: Decimal;
        LPrincipal: Decimal;
        RepayCode: Code[10];
        LoanSch: Record Loans;
        PaymentMethods: Record "Payment Methods";
        PaymentMethodsApplication: Record "Payment Methods Application";
    begin
        with LoanRescheduling do begin
            if Loans.Get(LoanRescheduling."Loan No.") then begin

                Loans.Repayment := "New Amortised";
                Loans."New No. of Installment" := "New Installments";
                Loans.Interest := "Interest Rate";
                Loans.Modify;

                PaymentMethods.Reset;
                PaymentMethods.SetRange("Loan No.", "Loan No.");
                if PaymentMethods.Find('-') then begin
                    PaymentMethods.DeleteAll;

                end;
                PaymentMethodsApplication.Reset;
                PaymentMethodsApplication.SetRange("Loan No.", "Loan No.");
                if PaymentMethodsApplication.Find('-') then begin
                    repeat
                        PaymentMethods.Init;
                        PaymentMethods."Loan No." := PaymentMethodsApplication."Loan No.";
                        PaymentMethods."Member No." := PaymentMethodsApplication."Member No.";
                        PaymentMethods.Amount := PaymentMethodsApplication.Amount;
                        PaymentMethods."Payment Method" := PaymentMethodsApplication."Payment Method";
                        PaymentMethods.Insert;

                    until PaymentMethodsApplication.Next = 0;
                end;
                /*
                //Claer Reamaing Reschedule before creating the new Reschedule
                LoanRepaymentSchedule.RESET;
                LoanRepaymentSchedule.SETRANGE(LoanRepaymentSchedule."Loan No.","Loan No.");
                LoanRepaymentSchedule.SETRANGE(LoanRepaymentSchedule."Repayment Date","Rescheduling Date",99991230D);
                IF LoanRepaymentSchedule.FIND('-') THEN BEGIN
                LoanRepaymentSchedule.DELETEALL;
                END;

                //Check last installment NO.

                LoanRepaymentSchedule.RESET;
                LoanRepaymentSchedule.SETRANGE(LoanRepaymentSchedule."Loan No.","Loan No.");
                LoanRepaymentSchedule.SETRANGE(LoanRepaymentSchedule."Repayment Date",0D,99991230D);
                IF LoanRepaymentSchedule.FINDLAST THEN BEGIN
                LastCount:=LoanRepaymentSchedule."Instalment No";
                END;

                IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Daily THEN
                  EVALUATE(InPeriod,'1D')
                ELSE IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Weekly THEN
                  EVALUATE(InPeriod,'1W')
                ELSE IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Monthly THEN
                  EVALUATE(InPeriod,'1M')
                ELSE IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Quarterly THEN
                  EVALUATE(InPeriod,'1Q');

                QCounter:=0;
                QCounter:=3;


                TESTFIELD(LoanRescheduling."Rescheduling Date");

                LoanAmount:=LoanRescheduling."Outstanding Balance";
                InterestRate:=Loans.Interest;
                RepayPeriod:=LoanRescheduling."New Installments";
                InitialInstal:=LoanRescheduling."New Installments";
                LBalance:=LoanRescheduling."Outstanding Balance";
                RunDate:=LoanRescheduling."Rescheduling Date";

                InstalNo:=LastCount;
                //Repayment Frequency
                IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Daily THEN
                RunDate:=CALCDATE('-1D',RunDate)
                ELSE IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Weekly THEN
                RunDate:=CALCDATE('-1W',RunDate)
                ELSE IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Monthly THEN
                RunDate:=CALCDATE('-1M',RunDate)
                ELSE IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Quarterly THEN
                RunDate:=CALCDATE('-1Q',RunDate);
                //Repayment Frequency


                REPEAT
                InstalNo:=InstalNo+1;

                //Repayment Frequency
                IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Daily THEN
                RunDate:=CALCDATE('1D',RunDate)
                ELSE IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Weekly THEN
                RunDate:=CALCDATE('1W',RunDate)
                ELSE IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Monthly THEN
                RunDate:=CALCDATE('1M',RunDate)
                ELSE IF Loans."Repayment Frequency"=Loans."Repayment Frequency"::Quarterly THEN
                RunDate:=CALCDATE('1Q',RunDate);
                //Repayment Frequency

                IF Loans."Interest Calculation Method"=Loans."Interest Calculation Method"::Amortised THEN BEGIN
                Loans.TESTFIELD(Loans.Interest);
                TESTFIELD("New Installments");
                TotalMRepay:=ROUND((InterestRate/1200) / (1 - POWER((1 +(InterestRate/1200)),- (RepayPeriod))) * (LoanAmount),0.0001,'>');
                LInterest:=ROUND(LBalance / 1200 * InterestRate,0.0001,'>');
                LPrincipal:=TotalMRepay-LInterest;

                //Update Reschedule
                Loans.Repayment:=LInterest + LPrincipal;

                END;

                IF Loans."Interest Calculation Method"=Loans."Interest Calculation Method"::"Straight Line" THEN BEGIN
                Loans.TESTFIELD(Loans.Interest);
                TESTFIELD("New Installments");
                LPrincipal:=LoanAmount/RepayPeriod;
                LInterest:=(InterestRate/1200)*LoanAmount;

                //Update Reschedule
                Loans.Repayment:=LPrincipal;

                END;

                IF Loans."Interest Calculation Method"=Loans."Interest Calculation Method"::"Reducing Balance" THEN BEGIN
                Loans.TESTFIELD(Loans.Interest);
                TESTFIELD("New Installments");
                LPrincipal:=LoanAmount/RepayPeriod;
                LInterest:=(InterestRate/1200)*LBalance;

                //Update Reschedue
                Loans.Repayment:= LPrincipal;
                END;

                IF Loans."Interest Calculation Method"=Loans."Interest Calculation Method"::Constants THEN BEGIN
                Loans.TESTFIELD(Loans.Repayment);
                IF LBalance < Loans.Repayment THEN
                LPrincipal:=LBalance
                ELSE
                LPrincipal:=Loans.Repayment;
                LInterest:=Loans.Interest;

                //Update Reschedule
                Loans.Repayment:=LPrincipal;

                END;
                //Loop the Balance
                LBalance:=LBalance-LPrincipal;

                EVALUATE(RepayCode,FORMAT(InstalNo));

                LoanRepaymentSchedule.INIT;
                LoanRepaymentSchedule."Repayment Code":=RepayCode;
                LoanRepaymentSchedule."Loan No.":=Loans."Loan No.";
                LoanRepaymentSchedule."Loan Amount":="Outstanding Balance";
                LoanRepaymentSchedule."Instalment No":=InstalNo;
                LoanRepaymentSchedule."Repayment Date":=RunDate;
                LoanRepaymentSchedule."Member No.":="Member No.";
                LoanRepaymentSchedule."Loan Category":=Loans."Loan Product Type";
                LoanRepaymentSchedule."Monthly Repayment":=LInterest + LPrincipal;
                LoanRepaymentSchedule."Monthly Interest":=LInterest;
                LoanRepaymentSchedule."Principal Repayment":=LPrincipal;
                LoanRepaymentSchedule."Reset Doc No.":="No.";
                LoanRepaymentSchedule."Reset Schedule":=TRUE;
                LoanRepaymentSchedule.INSERT;
                UNTIL LBalance < 1;

                Loans."New No. of Installment":="New Installments";
                Loans."New Interest Rate":=Loans.Interest;
                Loans."Loan Rescheduled":=TRUE;
                Loans."Date Rescheduled":=TODAY;
                Loans."Reschedule by":=USERID;
                Loans."Loan Balance at Rescheduling":="Outstanding Balance";
                Loans."Last Advice Date":=TODAY;
                Loans."Advice Type":=Loans."Advice Type"::Adjustment;
                Loans.VALIDATE(Loans.Repayment);
                Loans.MODIFY;

                "New Amortised":=LInterest + LPrincipal;
                MODIFY;
                COMMIT;

            //Run the Generated Schedule
                LoanSch.RESET;
                LoanSch.SETRANGE(LoanSch."Loan No.",Loans."Loan No.");
                IF LoanSch.FIND('-') THEN
                REPORT.RUN(39004285,TRUE,FALSE,LoanSch);
               */
            end;

        end;

    end;


    procedure CheckSavingsAccountBal(ATMApplications: Record "ATM Applications")
    var
        SavingsAccounts: Record "Savings Accounts";
        Account: Record "Savings Accounts";
        AvailableBalance: Decimal;
        MinBalance: Decimal;
        ProdType: Record "Product Factory";
        TChargeAmount: Decimal;
    begin
        AvailableBalance := 0;
        MinBalance := 0;
        TChargeAmount := 0;
        if Account.Get(ATMApplications."Account No") then begin
            Account.CalcFields(Account.Balance, Account."Uncleared Cheques", Account."Authorised Over Draft");

            ProdType.Reset;
            ProdType.SetRange(ProdType."Product ID", Account."Product Type");
            if ProdType.Find('-') then begin
                MinBalance := ProdType."Minimum Balance";

                AvailableBalance := (Account.Balance + Account."Authorised Over Draft") - (MinBalance + Account."Uncleared Cheques");
            end;
        end;
        Message('balance is %1', AvailableBalance);
    end;


    procedure PostATMApplicationCharges(ATMApplications: Record "ATM Applications")
    var
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        SavingsAccounts: Record "Savings Accounts";
        TChargeAmount: Decimal;
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        Trans: Record "Cashier Transactions";
        GenSetup: Record "General Set-Up";
        AccountTypes: Record "Product Factory";
        TransType: Record "Transaction Types";
        JTemp: Code[20];
        JBatch: Code[20];
        BankingUserTemplate: Record "Banking User Template";
        MSGPosted: label 'Posted Successfuly';
        ATMCharge: label 'Atm Card Charges';
        ATMCardTypes: Record "ATM Card Types";
        SendSMS: Codeunit SendSms;
        SavingsAcc: Record "Savings Accounts";
        Txt004: label 'Your ATM Card application has been received and is being processed.';
        CashierTransactions: Record "Cashier Transactions";
    begin
        if ATMApplications."ATM Charges Applied" = true then Error('This account has already been applied ATM charges');
        if Confirm('Confirm ATM Charges?') then
            if ATMApplications."Request Type" = ATMApplications."request type"::New then begin
                // DELETE ANY LINE ITEM THAT MAY BE PRESENT
                BankingUserTemplate.Get(UserId);
                JTemp := BankingUserTemplate."ATM Charges Journal Template";
                JBatch := BankingUserTemplate."ATM Charges Journal Batch";
                GenJournalLine.Reset;
                GenJournalLine.SetRange(GenJournalLine."Journal Template Name", JTemp);
                GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", JBatch);
                GenJournalLine.DeleteAll;
                GenSetup.Get;
                ChargeAmount := 0;
                ATMCardTypes.Reset;
                ATMCardTypes.SetRange(ATMCardTypes.Code, ATMApplications."Card Type");
                if ATMCardTypes.Find('-') then begin
                    //   MESSAGE('here');
                    TransType.Reset;
                    TransType.SetRange(TransType.Code, ATMCardTypes."Application Charge Code");//TransType.Type::"ATM Applications");
                    if TransType.Find('-') then begin
                        ChargeAmount := 0;
                        TransactionCharges.Reset;
                        TransactionCharges.SetRange(TransactionCharges."Transaction Type", TransType.Code);
                        if TransactionCharges.Find('-') then begin
                            repeat
                                ChargeAmount := 0;
                                if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) or
                                (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Stamp Duty") then begin
                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                        ChargeAmount := TransactionCharges."Charge Amount"//(TransType.Amount*TransactionCharges."Percentage of Amount")*0.01
                                    else
                                        ChargeAmount := TransactionCharges."Charge Amount";
                                    TChargeAmount += ChargeAmount;

                                    //                    IF TransactionCharges."Transaction Charge Category"<>TransactionCharges."Transaction Charge Category"::"Stamp Duty" THEN
                                    //                      BEGIN
                                    //                    //Excise Duty
                                    //                    TChargeAmount:=TChargeAmount+(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;;
                                    //                    END;
                                end;
                                LineNo := LineNo + 10000;

                                GenJournalLine.Reset;
                                GenJournalLine."Journal Template Name" := JTemp;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := ATMApplications."No.";
                                GenJournalLine."External Document No." := ATMApplications."No.";
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                                GenJournalLine."Account No." := TransactionCharges."G/L Account";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine.Description := ATMCharge;
                                GenJournalLine.Amount := TransactionCharges."Charge Amount" * -1;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Shortcut Dimension 1 Code" := ATMApplications."Shortcut Dimension 1 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine."Shortcut Dimension 2 Code" := ATMApplications."Shortcut Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;
                            // MESSAGE('Charge Amount %1',ChargeAmount)
                            until TransactionCharges.Next = 0;
                            //MESSAGE('Charge Amountwww %1',ChargeAmount)
                            //      END;

                            //END;

                            LineNo := LineNo + 10000;

                            GenJournalLine.Reset;
                            GenJournalLine."Journal Template Name" := JTemp;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := ATMApplications."No.";
                            GenJournalLine."External Document No." := ATMApplications."No.";
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := ATMApplications."Account No";
                            GenJournalLine."Posting Date" := Today;
                            GenJournalLine.Description := ATMCharge;
                            GenJournalLine.Amount := TChargeAmount;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Shortcut Dimension 1 Code" := ATMApplications."Shortcut Dimension 1 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine."Shortcut Dimension 2 Code" := ATMApplications."Shortcut Dimension 2 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=TransactionCharges."G/L Account";
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;
                            // MESSAGE('Charge Amount %1',ChargeAmount)
                            //send sms
                            if SavingsAcc.Get(ATMApplications."Account No") then begin
                                SendSMS.SendSms(Sourcetype::"ATM Collection", SavingsAcc."Mobile Phone No", Txt004, ATMApplications."No.", SavingsAccounts."No.", false);
                            end;
                            GenJournalLine.Reset;
                            GenJournalLine.SetRange("Journal Template Name", JTemp);
                            GenJournalLine.SetRange("Journal Batch Name", JBatch);
                            if GenJournalLine.Find('-') then begin
                                Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJournalLine);
                            end;
                            //Post New
                            ATMApplications."ATM Charges Applied" := true;
                            ATMApplications."ATM Charged Date" := Today;
                            ATMApplications.Modify;
                            CashierTransactions.Reset;
                            CashierTransactions.SetRange(CashierTransactions."Account No", ATMApplications."Account No");
                            CashierTransactions.SetRange(Remarks, 'ATM Application Charges');
                            if CashierTransactions.Find('-')
                              then begin
                                repeat
                                    //ERROR('here');
                                    CashierTransactions."Cheque Status" := CashierTransactions."cheque status"::Honoured;
                                    CashierTransactions.Modify;
                                until CashierTransactions.Next = 0;
                            end;
                            Message(MSGPosted);

                        end;

                    end;
                end;
            end else begin
                /*
                          // DELETE ANY LINE ITEM THAT MAY BE PRESENT
                          BankingUserTemplate.GET(USERID);
                          JTemp:=BankingUserTemplate."ATM Charges Journal Template";
                          JBatch:=BankingUserTemplate."ATM Charges Journal Batch";
                          GenJournalLine.RESET;
                          GenJournalLine.SETRANGE(GenJournalLine."Journal Template Name",JTemp);
                          GenJournalLine.SETRANGE(GenJournalLine."Journal Batch Name",JBatch);
                          GenJournalLine.DELETEALL;
                            GenSetup.GET;
                          ChargeAmount:=0;
                              ATMCardTypes.RESET;
                              ATMCardTypes.SETRANGE(ATMCardTypes.Code{ATMCardTypes."Application Charge Code"},ATMApplications."Card Type");
                              IF ATMCardTypes.FIND('-') THEN
                                BEGIN
                              TransType.RESET;
                              TransType.SETRANGE(TransType.Code,ATMCardTypes."Replacement Charge Code");//TransType.Type::"ATM Applications");
                              IF TransType.FIND('-') THEN
                                BEGIN

                                    ChargeAmount:=0;
                                    TransactionCharges.RESET;
                                    TransactionCharges.SETRANGE(TransactionCharges."Transaction Type",TransType.Code);
                                    IF TransactionCharges.FIND('-') THEN
                                      BEGIN
                                        //MESSAGE('here');
                                          REPEAT
                                            ChargeAmount:=0;
                                          IF (TransactionCharges."Transaction Charge Category"=TransactionCharges."Transaction Charge Category"::Normal) OR
                                          (TransactionCharges."Transaction Charge Category"=TransactionCharges."Transaction Charge Category"::"Stamp Duty") THEN
                                          BEGIN
                                              IF TransactionCharges."Charge Type"=TransactionCharges."Charge Type"::"% of Amount" = TRUE THEN
                                              ChargeAmount:=TransactionCharges."Charge Amount"//(TransType.Amount*TransactionCharges."Percentage of Amount")*0.01
                                              ELSE ChargeAmount:=TransactionCharges."Charge Amount";

                                              TChargeAmount+=ChargeAmount;

                          //                    IF TransactionCharges."Transaction Charge Category"<>TransactionCharges."Transaction Charge Category"::"Stamp Duty" THEN
                          //                      BEGIN
                          //
                          //                    //Excise Duty
                          //                    TChargeAmount:=TChargeAmount+(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;;
                          //                    END;
                                          END;
                                          LineNo:=LineNo+10000;

                                        GenJournalLine.RESET;
                                        GenJournalLine."Journal Template Name":=JTemp;
                                        GenJournalLine."Journal Batch Name":=JBatch;
                                        GenJournalLine."Document No.":=ATMApplications."No.";
                                        GenJournalLine."External Document No.":=ATMApplications."No.";
                                        GenJournalLine."Line No.":=LineNo;
                                        GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                                        GenJournalLine."Account No.":=TransactionCharges."G/L Account";
                                        GenJournalLine."Posting Date":=TODAY;
                                        GenJournalLine.Description:=ATMCharge;
                                        GenJournalLine.Amount:=TransactionCharges."Charge Amount"*-1;
                                        GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                        GenJournalLine."Shortcut Dimension 1 Code":=ATMApplications."Shortcut Dimension 1 Code";
                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine."Shortcut Dimension 2 Code":=ATMApplications."Shortcut Dimension 2 Code";
                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                        IF GenJournalLine.Amount<>0 THEN
                                        GenJournalLine.INSERT;
                                       // MESSAGE('Charge Amount %1',ChargeAmount)
                                    UNTIL TransactionCharges.NEXT = 0;
                                    //MESSAGE('Charge Amountwww %1',ChargeAmount)
                              //      END;

                              //END;

                                        LineNo:=LineNo+10000;

                                        GenJournalLine.RESET;
                                        GenJournalLine."Journal Template Name":=JTemp;
                                        GenJournalLine."Journal Batch Name":=JBatch;
                                        GenJournalLine."Document No.":=ATMApplications."No.";
                                        GenJournalLine."External Document No.":=ATMApplications."No.";
                                        GenJournalLine."Line No.":=LineNo;
                                        GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                        GenJournalLine."Account No.":=ATMApplications."Account No";
                                        GenJournalLine."Posting Date":=TODAY;
                                        GenJournalLine.Description:=ATMCharge;
                                        GenJournalLine.Amount:=ChargeAmount;
                                        GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                        GenJournalLine."Shortcut Dimension 1 Code":=ATMApplications."Shortcut Dimension 1 Code";
                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine."Shortcut Dimension 2 Code":=ATMApplications."Shortcut Dimension 2 Code";
                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                       // GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                        //GenJournalLine."Bal. Account No.":=TransactionCharges."G/L Account";
                                        IF GenJournalLine.Amount<>0 THEN
                                        GenJournalLine.INSERT;
                                       // MESSAGE('Charge Amount %1',ChargeAmount)

                                        GenJournalLine.RESET;
                                        GenJournalLine.SETRANGE("Journal Template Name",JTemp);
                                        GenJournalLine.SETRANGE("Journal Batch Name",JBatch);
                                        IF GenJournalLine.FIND('-') THEN BEGIN
                                        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post",GenJournalLine);
                                        END;
                                        //Post New
                                        ATMApplications."ATM Charges Applied":=TRUE;
                                        ATMApplications."ATM Charged Date":=TODAY;
                                        ATMApplications.MODIFY;
                                        MESSAGE(MSGPosted);
                                    END;

                              END;
                          END;
                          */
                // DELETE ANY LINE ITEM THAT MAY BE PRESENT
                BankingUserTemplate.Get(UserId);
                JTemp := BankingUserTemplate."ATM Charges Journal Template";
                JBatch := BankingUserTemplate."ATM Charges Journal Batch";
                GenJournalLine.Reset;
                GenJournalLine.SetRange(GenJournalLine."Journal Template Name", JTemp);
                GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", JBatch);
                GenJournalLine.DeleteAll;
                GenSetup.Get;
                ChargeAmount := 0;
                ATMCardTypes.Reset;
                ATMCardTypes.SetRange(ATMCardTypes.Code, ATMApplications."Card Type");
                if ATMCardTypes.Find('-') then begin
                    //   MESSAGE('here');
                    TransType.Reset;
                    TransType.SetRange(TransType.Code, ATMCardTypes."Replacement Charge Code");//."Application Charge Code");//TransType.Type::"ATM Applications");
                    if TransType.Find('-') then begin
                        ChargeAmount := 0;
                        TransactionCharges.Reset;
                        TransactionCharges.SetRange(TransactionCharges."Transaction Type", TransType.Code);
                        if TransactionCharges.Find('-') then begin
                            repeat
                                ChargeAmount := 0;
                                if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) or
                                (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Stamp Duty") then begin
                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                        ChargeAmount := TransactionCharges."Charge Amount"//(TransType.Amount*TransactionCharges."Percentage of Amount")*0.01
                                    else
                                        ChargeAmount := TransactionCharges."Charge Amount";
                                    TChargeAmount += ChargeAmount;

                                    //                    IF TransactionCharges."Transaction Charge Category"<>TransactionCharges."Transaction Charge Category"::"Stamp Duty" THEN
                                    //                      BEGIN
                                    //                    //Excise Duty
                                    //                    TChargeAmount:=TChargeAmount+(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;;
                                    //                    END;
                                end;
                                LineNo := LineNo + 10000;

                                GenJournalLine.Reset;
                                GenJournalLine."Journal Template Name" := JTemp;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := ATMApplications."No.";
                                GenJournalLine."External Document No." := ATMApplications."No.";
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                                GenJournalLine."Account No." := TransactionCharges."G/L Account";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine.Description := ATMCharge;
                                GenJournalLine.Amount := TransactionCharges."Charge Amount" * -1;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Shortcut Dimension 1 Code" := ATMApplications."Shortcut Dimension 1 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine."Shortcut Dimension 2 Code" := ATMApplications."Shortcut Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;
                            // MESSAGE('Charge Amount %1',ChargeAmount)
                            until TransactionCharges.Next = 0;
                            //MESSAGE('Charge Amountwww %1',ChargeAmount)
                            //      END;

                            //END;

                            LineNo := LineNo + 10000;

                            GenJournalLine.Reset;
                            GenJournalLine."Journal Template Name" := JTemp;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := ATMApplications."No.";
                            GenJournalLine."External Document No." := ATMApplications."No.";
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := ATMApplications."Account No";
                            GenJournalLine."Posting Date" := Today;
                            GenJournalLine.Description := ATMCharge;
                            GenJournalLine.Amount := TChargeAmount;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Shortcut Dimension 1 Code" := ATMApplications."Shortcut Dimension 1 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine."Shortcut Dimension 2 Code" := ATMApplications."Shortcut Dimension 2 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=TransactionCharges."G/L Account";
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;
                            // MESSAGE('Charge Amount %1',ChargeAmount)
                            //send sms
                            if SavingsAcc.Get(ATMApplications."Account No") then begin
                                SendSMS.SendSms(Sourcetype::"ATM Collection", SavingsAcc."Mobile Phone No", Txt004, ATMApplications."No.", SavingsAccounts."No.", false);
                            end;
                            GenJournalLine.Reset;
                            GenJournalLine.SetRange("Journal Template Name", JTemp);
                            GenJournalLine.SetRange("Journal Batch Name", JBatch);
                            if GenJournalLine.Find('-') then begin
                                Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJournalLine);
                            end;
                            //Post New
                            ATMApplications."ATM Charges Applied" := true;
                            ATMApplications."ATM Charged Date" := Today;
                            ATMApplications.Modify;
                            CashierTransactions.Reset;
                            CashierTransactions.SetRange(CashierTransactions."Account No", ATMApplications."Account No");
                            CashierTransactions.SetRange(Remarks, 'ATM Application Charges');
                            if CashierTransactions.Find('-')
                              then begin
                                repeat
                                    //ERROR('here');
                                    CashierTransactions."Cheque Status" := CashierTransactions."cheque status"::Honoured;
                                    CashierTransactions.Modify;
                                until CashierTransactions.Next = 0;
                            end;
                            Message(MSGPosted);

                        end;

                    end;
                end;
            end;

    end;


    procedure GuarantorRecovery(LoanRecoveryHeader: Record "Loan Recovery Header")
    var
        GenJournalLine: Record "Gen. Journal Line";
        ConfMessage: label 'Are you sure you want to recover loan from Shares and Guarantors';
        LongTerm: Decimal;
        ShortTerm: Decimal;
        TotGuaranteed: Decimal;
        RunBal: Decimal;
        IntBalance: Decimal;
        PrinBalance: Decimal;
        Loans: Record Loans;
        LGuarantors: Record "Loan Guarantors and Security";
        SavingsAccounts: Record "Savings Accounts";
        ShorttermAcc: Code[25];
        LongtermAcc: Code[25];
        LineNo: Integer;
        Txt0001: label 'Interest Recovery from deposits';
        Txt0003: label 'Principle Recovery from deposits';
        Txt0004: label 'Principle Recovery:-';
        Txt0002: label 'Interest Recovered:-';
        GPercnt: Decimal;
        LoanAllocation: Decimal;
        ExistPac: Boolean;
        ProductFactory: Record "Product Factory";
        AcctNo: Code[25];
        CreditAccounts: Record "Credit Accounts";
        LoanProcess: Codeunit "Loans Process";
        NewLoans: Record Loans;
        Txt0005: label 'Principle Amount';
        Txt0006: label 'Cleared by Guarantor loan:';
        CreditAcc: Code[20];
        LGuar: Record "Loan Guarantors and Security";
        CountNo: Integer;
        Dim1: Code[20];
        Dim2: Code[20];
        UserSetup: Record "User Setup";
        LoansLoop: Record Loans;
        LoanAmount: Decimal;
        GurAmount: Decimal;
        LoanAmountBal: Decimal;
        Members: Record Members;
        Txt0007: label 'Bill Recoverd:-';
        ProdFac: Record "Product Factory";
        SavingsAcc: Code[20];
        SavingsAmt: Decimal;
        Txt0008: label 'Interest Recovery from Savings';
        Txt0009: label 'Principle Recovery from Savings';
        TotalRecoveryAmount: Decimal;
        Err001: label 'There are no loan to recover';
        ProductF: Record "Product Factory";
        LoanSched: Record "Loan Repayment Schedule";
        MonthRepay: Decimal;
        Install: Integer;
        NoLoop: Integer;
        TotalBalanceLoan: Decimal;
        LoanAllocationT: Decimal;
    begin
        Temp.Get(UserId);

        Jtemplate := Temp."Check Off Template";
        JBatch := Temp."Check Off Batch";

        UserSetup.Get(UserId);
        Dim1 := UserSetup."Global Dimension 1 Code";
        Dim2 := UserSetup."Global Dimension 2 Code";

        //CLEAR BATCH
        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
        GenJournalLine.SetRange("Journal Batch Name", JBatch);
        GenJournalLine.DeleteAll;




        if Confirm(ConfMessage, false) = true then begin

            ///Singel Loan Recovery
            if (LoanRecoveryHeader."Outsatnding Interest" = 0) and (LoanRecoveryHeader."Outstanding Balance" = 0) then
                Error(Err001);
            if LoanRecoveryHeader."Recovery Type" = LoanRecoveryHeader."recovery type"::Single then begin
                LoanRecoveryHeader.TestField(LoanRecoveryHeader."Loan No.");
                LongTerm := 0;
                ShortTerm := 0;
                TotGuaranteed := 0;
                RunBal := 0;
                IntBalance := 0;
                PrinBalance := 0;


                RunBal := 0;
                if Loans.Get(LoanRecoveryHeader."Loan No.") then
                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", "Outstanding Bills");
                RunBal := Loans."Outstanding Balance" + Loans."Outstanding Interest";

                Members.Get(Loans."Member No.");
                SendSMS.SendSms(Sourcetype::"Loan defaulted", Members."Mobile Phone No", 'Your loan of ' + Format(Loans."Outstanding Balance" + Loans."Outstanding Interest") + 'has been recovered from your Deposits/Gurantors'
                    , Loans."Loan No.", '', false);


                LGuarantors.Reset;
                LGuarantors.SetRange(LGuarantors."Loan No", Loans."Loan No.");
                LGuarantors.SetRange(LGuarantors.Substituted, false);
                if LGuarantors.Find('-') then begin
                    LGuarantors.CalcSums(LGuarantors."Amount Guaranteed");
                    TotGuaranteed := LGuarantors."Amount Guaranteed";
                end;

                //Check share balance
                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.", LoanRecoveryHeader."Member No.");
                SavingsAccounts.SetRange(SavingsAccounts."Product Category", SavingsAccounts."product category"::"Deposit Contribution");
                if SavingsAccounts.Find('-') then begin
                    repeat
                        SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                        if SavingsAccounts."Balance (LCY)" > 0 then begin
                            ShortTerm := ShortTerm + SavingsAccounts."Balance (LCY)";
                            ShorttermAcc := SavingsAccounts."No.";
                        end;
                    until SavingsAccounts.Next = 0;
                end;

                //Check share balance from Savings
                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."Member No.", LoanRecoveryHeader."Member No.");
                SavingsAccounts.SetRange("Loan Disbursement Account", true);
                if SavingsAccounts.Find('-') then begin
                    repeat
                        SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                        if SavingsAccounts."Balance (LCY)" > 0 then begin
                            if ProductFactory.Get(SavingsAccounts."Product Type") then begin
                                SavingsAmt := SavingsAmt + (SavingsAccounts."Balance (LCY)" - ProductFactory."Minimum Balance");
                                SavingsAcc := SavingsAccounts."No.";
                            end;
                        end;
                    until SavingsAccounts.Next = 0;
                end;

                ShortTerm := ShortTerm + SavingsAmt;

                if (LongTerm + ShortTerm) <= 0 then begin
                    IntBalance := Loans."Outstanding Interest";
                    PrinBalance := Loans."Outstanding Balance";
                end;

                if LongTerm = 0 then begin
                    IntBalance := Loans."Outstanding Interest";
                    PrinBalance := Loans."Outstanding Balance";
                end;




                if LongTerm > 0 then begin
                    if Loans."Outstanding Interest" > 0 then begin
                        //Interest+++++++
                        AcctType := Accttype::Credit;
                        TransType := Transtype::"Interest Paid";
                        LineNo := LineNo + 10000;
                        if Loans."Outstanding Interest" > LongTerm then
                            Amt := -1 * LongTerm
                        else
                            Amt := -1 * Loans."Outstanding Interest";

                        if Amt <> 0 then
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                            Txt0001, Amt, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                        Amt := 0;

                        if Loans."Outstanding Interest" > LongTerm then
                            IntBalance := Loans."Outstanding Interest" - LongTerm;

                        AcctType := Accttype::Savings;
                        TransType := Transtype::" ";
                        LineNo := LineNo + 10000;
                        if Loans."Outstanding Interest" > LongTerm then
                            Amt := LongTerm
                        else
                            Amt := Loans."Outstanding Interest";


                        if SavingsAmt > Amt then begin

                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                            Txt0008, Amt * -1, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                            SavingsAmt -= Amt;

                        end else
                            // beginSavings Recovery
                            if Amt <> 0 then begin
                                // LineNo:=LineNo+10000;
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                Txt0008, SavingsAmt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                LineNo := LineNo + 10000;

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                Txt0001, (Amt - SavingsAmt), ShorttermAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                SavingsAmt := 0;
                            end;
                    end;
                    /*
                IF Amt<>0 THEN
                JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,LoanRecoveryHeader."No.",
                Txt0001,Amt,LongtermAcc,LoanRecoveryHeader."Posting Date",BalAccType,
                BalAccNo,Loans."Loan No.",Dim1,Dim2,TransType,Loans."Loan No.",'','',0,'',0);
                */
                    LongTerm := LongTerm - Abs(Amt);
                end;


                if LongTerm > 0 then begin
                    //Repayment
                    AcctType := Accttype::Credit;
                    TransType := Transtype::Repayment;
                    LineNo := LineNo + 10000;
                    if Loans."Outstanding Balance" > LongTerm then
                        Amt := LongTerm * -1
                    else
                        Amt := Loans."Outstanding Balance" * -1;

                    if Amt <> 0 then
                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                        Txt0003, Amt, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                    //Bills
                    AcctType := Accttype::Credit;
                    TransType := Transtype::Bills;
                    LineNo := LineNo + 10000;

                    if ProductFactory.Get(Loans."Loan Product Type") then begin

                        if Loans."Outstanding Bills" <> 0 then
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                            Txt0007, Loans."Outstanding Bills" * -1, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                            ProductFactory."Bill Account Paid", Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                    end;

                    AcctType := Accttype::Savings;
                    TransType := Transtype::" ";
                    LineNo := LineNo + 10000;
                    if Loans."Outstanding Balance" > LongTerm then
                        Amt := LongTerm
                    else
                        Amt := Loans."Outstanding Balance";

                    if SavingsAmt > Amt then begin

                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                        Txt0009, Amt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                        SavingsAmt -= Amt;

                    end else begin
                        if Amt <> 0 then begin
                            // LineNo:=LineNo+10000;
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                            Txt0009, SavingsAmt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                            LineNo := LineNo + 10000;

                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                            Txt0004, (Amt - SavingsAmt), ShorttermAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                            SavingsAmt := 0;
                        end;
                    end;
                    /*
                    IF Amt<>0 THEN
                    JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,LoanRecoveryHeader."No.",
                    Txt0004+Loans."Loan No.",Amt,LongtermAcc,LoanRecoveryHeader."Posting Date",BalAccType,
                    BalAccNo,Loans."Loan No.",Dim1,Dim2,TransType,Loans."Loan No.",'','',0,'',0);*/

                    if Loans."Outstanding Balance" > LongTerm then
                        PrinBalance := Loans."Outstanding Balance" - LongTerm
                    else
                        PrinBalance := 0;

                    LongTerm := LongTerm - Abs(Amt);

                end;

            end;



            if (PrinBalance > 0) or (IntBalance > 0) then begin

                if ShortTerm > 0 then begin
                    if IntBalance > 0 then begin
                        AcctType := Accttype::Credit;
                        TransType := Transtype::"Interest Paid";
                        LineNo := LineNo + 10000;
                        if IntBalance > ShortTerm then
                            Amt := -1 * ShortTerm
                        else
                            Amt := -1 * IntBalance;

                        if Amt <> 0 then
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                            Txt0002 + Loans."Loan No.", Amt, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);


                        //Deduct shares
                        //Check if interest remained


                        AcctType := Accttype::Savings;
                        TransType := Transtype::" ";
                        LineNo := LineNo + 10000;
                        if IntBalance > ShortTerm then
                            Amt := ShortTerm
                        else
                            Amt := IntBalance;

                        if SavingsAmt > Amt then begin

                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                            Txt0008, Amt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                            SavingsAmt -= Amt;

                        end else begin
                            if Amt <> 0 then begin
                                // LineNo:=LineNo+10000;
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                Txt0008, SavingsAmt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                LineNo := LineNo + 10000;

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                Txt0001, (Amt - SavingsAmt), ShorttermAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                SavingsAmt := 0;
                            end;
                        end;
                        /*
                        IF Amt<>0 THEN
                        JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,LoanRecoveryHeader."No.",
                        Txt0001+Loans."Loan No.",Amt,ShorttermAcc,LoanRecoveryHeader."Posting Date",BalAccType,
                        BalAccNo,Loans."Loan No.",Dim1,Dim2,TransType,Loans."Loan No.",'','',0,'',0);*/

                        if IntBalance > ShortTerm then
                            IntBalance := IntBalance - ShortTerm
                        else
                            IntBalance := 0;
                        ShortTerm := ShortTerm - Abs(Amt);

                    end;

                    if PrinBalance > 0 then begin

                        AcctType := Accttype::Credit;
                        TransType := Transtype::Repayment;
                        LineNo := LineNo + 10000;
                        if PrinBalance > ShortTerm then
                            Amt := -1 * ShortTerm
                        else
                            Amt := -1 * PrinBalance;

                        if Amt <> 0 then
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                            Txt0004 + Loans."Loan No.", Amt, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                        //Check if interest remained


                        AcctType := Accttype::Savings;
                        TransType := Transtype::" ";
                        LineNo := LineNo + 10000;
                        if PrinBalance > ShortTerm then
                            Amt := ShortTerm
                        else
                            Amt := PrinBalance;

                        if SavingsAmt > Amt then begin

                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                            Txt0009, Amt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                            SavingsAmt -= Amt;

                        end else begin
                            if Amt <> 0 then begin
                                // LineNo:=LineNo+10000;
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                Txt0009, SavingsAmt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                LineNo := LineNo + 10000;

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                Txt0004, (Amt - SavingsAmt), ShorttermAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                SavingsAmt := 0;
                            end;
                        end;
                        /*
                       IF Amt<>0 THEN
                       JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,LoanRecoveryHeader."No.",
                       Txt0004+Loans."Loan No.",Amt,ShorttermAcc,LoanRecoveryHeader."Posting Date",BalAccType,
                       BalAccNo,Loans."Loan No.",Dim1,Dim2,TransType,Loans."Loan No.",'','',0,'',0);*/

                        if PrinBalance > ShortTerm then
                            PrinBalance := PrinBalance - ShortTerm
                        else
                            PrinBalance := 0;

                        ShortTerm := ShortTerm - Abs(Amt);

                    end;

                end;
            end;


            //Transfer balance to guarantors
            //Check if balance is cleared by non-withdrawables


            Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", Loans."Outstanding Interest");
            if ((Loans."Outstanding Balance" + Loans."Outstanding Interest") > 0) then begin //AND ("No. Of Guarantors" > 0) THEN BEGIN


                if (IntBalance + PrinBalance > 0) then begin
                    CountNo := 0;
                    //Count Guarantors
                    LGuar.Reset;
                    LGuar.SetRange(LGuar."Loan No", Loans."Loan No.");
                    LGuar.SetRange(LGuar.Substituted, false);
                    if LGuar.Find('-') then begin
                        repeat
                            CountNo := CountNo + 1;
                        until LGuar.Next = 0;
                    end;

                    LGuarantors.Reset;
                    LGuarantors.SetRange(LGuarantors."Loan No", Loans."Loan No.");
                    LGuarantors.SetRange(LGuarantors.Substituted, false);
                    LGuarantors.SetRange("Guarantor Type", LGuarantors."guarantor type"::Guarantor);
                    if LGuarantors.Find('-') then begin
                        repeat

                            //Guarantor Recovery
                            //***Percentage

                            //GPercnt:=(LGuarantors."Amount Guaranteed"*100)/Loans."Approved Amount";
                            //LoanAllocation:=ROUND((PrinBalance)*(GPercnt/100),0.01)+
                            //                ROUND((IntBalance)*(GPercnt/100),0.01);
                            LoanAllocation := (IntBalance + PrinBalance) / CountNo;

                            //ERROR('%1 AND %2',IntBalance+PrinBalance,LoanAllocation);
                            //Get defaulter loan type
                            //Defaulter Loan No creted**

                            ExistPac := false;
                            ProductFactory.Reset;
                            ProductFactory.SetCurrentkey(ProductFactory."Product ID");
                            ProductFactory.SetRange(ProductFactory."Product Class Type", ProductFactory."product class type"::Loan);
                            ProductFactory.SetRange(ProductFactory."Nature of Loan Type", ProductFactory."nature of loan type"::Defaulter);
                            if ProductFactory.Find('-') then begin
                                repeat

                                    CreditAcc := ProductFactory."Account No. Prefix" + LGuarantors."Member No";
                                    if CreditAccounts.Get(CreditAcc) then begin
                                        CreditAccounts.CalcFields(CreditAccounts."Balance (LCY)");
                                        if CreditAccounts."Balance (LCY)" = 0 then begin
                                            ExistPac := true;
                                            //EXIT;
                                        end;
                                    end else begin

                                        CreditAcc := LoanProcess."CreateLoan Account"(LGuarantors."Member No", ProductFactory."Product ID");
                                        ExistPac := true;
                                    end;

                                until (ProductFactory.Next = 0) or (ExistPac = true);
                            end;
                            //End of Get Defauter Loan type

                            NewLoans.Reset;
                            NewLoans.SetRange(NewLoans."Member No.", LGuarantors."Member No");
                            NewLoans.SetRange(NewLoans."Loan Product Type", ProductFactory."Product ID");
                            NewLoans.SetRange(NewLoans.Posted, false);
                            if NewLoans.Find('-') then
                                NewLoans.DeleteAll;
                            //ERROR('%1 ANND %2',Loans."Loan Account",IntBalance+PrinBalance);

                            NewLoans.Init;
                            NewLoans."Loan No." := '';
                            NewLoans."Member No." := LGuarantors."Member No";//LGurantors."Member No"
                            if Members.Get(LGuarantors."Member No") then begin
                                NewLoans."Member Name" := Members.Name;
                                NewLoans."Staff No" := Members."Payroll/Staff No./Farm No.";
                                NewLoans."Employer Code" := Members."Employer Code";
                                NewLoans."Application Date" := Today;
                            end;
                            //NewLoans.VALIDATE(NewLoans."Member No.");
                            NewLoans."Loan Product Type" := ProductFactory."Product ID";
                            //NewLoans.VALIDATE(NewLoans."Loan Product Type");
                            if ProdFac.Get(ProductFactory."Product ID") then begin
                                NewLoans."Loan Product Type Name" := ProdFac."Product Description";
                                NewLoans."Grace Period" := ProdFac."Grace Period - Interest";
                                NewLoans.Interest := Loans.Interest;//ProdFac."Interest Rate (Min.)";
                                NewLoans."Grace Period" := ProdFac."Grace Period - Interest";
                                NewLoans."Interest Calculation Method" := Loans."Interest Calculation Method";//ProdFac."Interest Calculation Method";
                                NewLoans."Loan Span" := Loans."Loan Span";//ProdFac."Loan Span";
                                                                          // Check schedule details
                                LoanSched.Reset;
                                LoanSched.SetRange(LoanSched."Loan No.", Loans."Loan No.");
                                if LoanSched.Find('-') then begin
                                    repeat
                                        if MonthRepay <= Loans."Outstanding Balance" then begin
                                            MonthRepay += LoanSched."Monthly Repayment";
                                            Install += 1;
                                        end;
                                    until LoanSched.Next = 0;
                                end;

                                NewLoans.Installments := Loans.Installments - Install;

                                NewLoans."Compute Interest Due on Postin" := Loans."Compute Interest Due on Postin";//ProdFac."Compute Interest Due on Postin";
                                NewLoans."Repayment Frequency" := Loans."Repayment Frequency";//ProdFac."Repayment Frequency";
                                NewLoans."Recovery Mode" := Loans."Recovery Mode";//ProdFac."Repay Mode";
                                NewLoans."Appraisal Parameter Type" := ProdFac."Appraisal Parameter Type";
                                NewLoans."Recovery Priority" := Loans."Recovery Priority";//ProdFac."Recovery Priority";
                            end;
                            NewLoans."Application Date" := LoanRecoveryHeader."Posting Date";
                            if (Loans."Approved Amount" > 0) and (Loans.Installments > 0) then
                                NewLoans.Installments := ROUND((Loans."Outstanding Balance")
                                                          / (Loans."Approved Amount" / Loans.Installments), 1, '>');
                            NewLoans."Requested Amount" := LoanAllocation;
                            NewLoans."Approved Amount" := LoanAllocation;
                            NewLoans.Validate(NewLoans."Approved Amount");
                            NewLoans.Status := NewLoans.Status::Approved;
                            NewLoans."Disbursement Date" := LoanRecoveryHeader."Posting Date";
                            NewLoans."Repayment Start Date" := LoanRecoveryHeader."Posting Date";
                            //NewLoans.batch"Batch No.":="Batch No.";
                            NewLoans."Recovered Loan" := Loans."Loan No.";
                            NewLoans."Loan Account" := CreditAcc;
                            NewLoans."Loan Recovery No." := LoanRecoveryHeader."No.";
                            NewLoans.Advice := true;
                            NewLoans."Advice Type" := NewLoans."advice type"::"Fresh Loan";
                            NewLoans.Insert(true);

                            NewLoans.Reset;
                            NewLoans.SetRange(NewLoans."Member No.", LGuarantors."Member No");
                            NewLoans.SetRange(NewLoans."Loan Product Type", ProductFactory."Product ID");
                            NewLoans.SetRange(NewLoans.Posted, false);
                            if NewLoans.Find('-') then begin


                                AcctType := Accttype::Credit;
                                TransType := Transtype::Loan;
                                LineNo := LineNo + 10000;


                                if LoanAllocation <> 0 then
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                    Txt0005, LoanAllocation, NewLoans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                    BalAccNo, NewLoans."Loan No.", Dim1, Dim2, TransType, NewLoans."Loan No.", '', '', 0, '', 0);


                                NewLoans.Posted := true;
                                NewLoans.Modify;

                                //Generate Schedule
                                GetInstallments(NewLoans."Loan No.");

                                //Advice Loan
                                NewLoans.Validate(Repayment);
                                Members.Get(NewLoans."Member No.");
                                SendSMS.SendSms(Sourcetype::"Loan defaulted", Members."Mobile Phone No", 'Your have been assigend Loan of ' + Format(NewLoans."Approved Amount") + ' ' + 'recovered from guranteed defaulter Member No.' + Members."No." + ''
                                    , NewLoans."Loan No.", NewLoans."Disbursement Account No", false);


                                //Off Set BOSA Loans

                                //Principle
                                AcctType := Accttype::Credit;
                                TransType := Transtype::Repayment;
                                LineNo := LineNo + 10000;
                                Amt := -ROUND((PrinBalance / CountNo));


                                if Amt <> 0 then
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                    Txt0006, Amt, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                    BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                //Interest


                                AcctType := Accttype::Credit;
                                TransType := Transtype::"Interest Paid";
                                LineNo := LineNo + 10000;
                                Amt := -ROUND((IntBalance / CountNo));


                                if Amt <> 0 then
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                    Txt0006, Amt, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                    BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                //Guarantor Recovery**********||*****

                                //Proportional distribution
                                //if accounts.get(LGuarantors."SACCO Account No.") then begin
                            end;
                        until LGuarantors.Next = 0;
                    end;
                end;
            end;
            /// All Loans
        end else if LoanRecoveryHeader."Recovery Type" = LoanRecoveryHeader."recovery type"::All then begin
            LongTerm := 0;
            ShortTerm := 0;
            TotGuaranteed := 0;
            RunBal := 0;
            IntBalance := 0;
            PrinBalance := 0;
            LoanAmount := 0;

            RunBal := 0;

            Loans.Reset;
            Loans.SetCurrentkey("Recovery Priority");
            Loans.SetRange(Loans."Member No.", LoanRecoveryHeader."Member No.");
            //Loans.SETRANGE("Loan Span",Loans."Loan Span"::"Long Term");
            Loans.SetFilter(Loans."Outstanding Balance", '>0');
            if Loans.Find('-') then begin
                repeat
                    if ProductF.Get(Loans."Loan Product Type") then begin
                        if ProductF."Minimum Guarantors" = 0 then begin
                            Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", "Outstanding Bills");
                            RunBal := RunBal + (Loans."Outstanding Balance" + Loans."Outstanding Interest");
                        end;
                    end;
                until Loans.Next = 0;
            end;

            //Check share balance
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", LoanRecoveryHeader."Member No.");
            SavingsAccounts.SetRange(SavingsAccounts."Product Category", SavingsAccounts."product category"::"Deposit Contribution");
            if SavingsAccounts.Find('-') then begin
                repeat
                    SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                    if ProductFactory.Get(SavingsAccounts."Product Type") then begin
                        if SavingsAccounts."Balance (LCY)" > 0 then begin
                            ShortTerm := ShortTerm + (SavingsAccounts."Balance (LCY)" - ProductFactory."Minimum Balance");
                            ShorttermAcc := SavingsAccounts."No.";
                        end;
                    end;
                until SavingsAccounts.Next = 0;
            end;

            //Check share balance from Savings
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", LoanRecoveryHeader."Member No.");
            SavingsAccounts.SetRange("Loan Disbursement Account", true);
            if SavingsAccounts.Find('-') then begin
                repeat
                    SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                    if SavingsAccounts."Balance (LCY)" > 0 then begin
                        SavingsAmt := SavingsAmt + SavingsAccounts."Balance (LCY)";
                        SavingsAcc := SavingsAccounts."No.";
                    end;
                until SavingsAccounts.Next = 0;
            end;

            ShortTerm := ShortTerm + SavingsAmt;
            TotalRecoveryAmount := ShortTerm;
            //Recover Loans Long Term
            Loans.Reset;
            Loans.SetCurrentkey("Recovery Priority");
            Loans.SetRange("Member No.", LoanRecoveryHeader."Member No.");
            //Loans.SETRANGE("Loan Span",Loans."Loan Span"::"Long Term");
            Loans.SetFilter("Outstanding Balance", '>0');
            if Loans.Find('-') then begin
                repeat
                    if ProductF.Get(Loans."Loan Product Type") then begin
                        if ProductF."Minimum Guarantors" = 0 then begin

                            Loans.CalcFields("Outstanding Balance", "Outstanding Interest", "Outstanding Bills");

                            IntBalance := Loans."Outstanding Interest";
                            PrinBalance := Loans."Outstanding Balance";
                            LoanAmount := ROUND((IntBalance + PrinBalance) / RunBal * (TotalRecoveryAmount), 1, '=');
                            LoanAmountBal := LoanAmount;
                            //MESSAGE('Int %1 Princ %2 Run BAL %3 Short %4 ',LoanAmount,PrinBalance,RunBal,ShortTerm);

                            if Loans."Outstanding Interest" > 0 then begin
                                //Interest+++++++
                                AcctType := Accttype::Credit;
                                TransType := Transtype::"Interest Paid";
                                LineNo := LineNo + 10000;
                                if Loans."Outstanding Interest" > LoanAmount then
                                    Amt := -1 * LoanAmount
                                else
                                    Amt := -1 * Loans."Outstanding Interest";

                                if Amt <> 0 then
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                    Txt0001, Amt, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                    BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                //Amt:=0;


                                AcctType := Accttype::Savings;
                                TransType := Transtype::" ";
                                LineNo := LineNo + 10000;

                                if SavingsAmt > Abs(Amt) then begin

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                    Txt0008, Amt * -1, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                    BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                    SavingsAmt -= Abs(Amt);


                                end else begin
                                    if Amt <> 0 then begin
                                        // LineNo:=LineNo+10000;
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                        Txt0008, SavingsAmt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                        LineNo := LineNo + 10000;

                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                        Txt0001, (Abs(Amt) - SavingsAmt), ShorttermAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                        SavingsAmt := 0;
                                    end;

                                end;


                                LoanAmount := LoanAmount - Abs(Amt);
                                ShortTerm := LoanAmount;
                                IntBalance := Abs(Amt);
                            end;

                            if Loans."Outstanding Balance" > 0 then begin
                                Amt := 0;
                                if LoanAmount > 0 then begin
                                    AcctType := Accttype::Credit;
                                    TransType := Transtype::Repayment;
                                    LineNo := LineNo + 10000;
                                    if Loans."Outstanding Balance" > LoanAmount then
                                        Amt := LoanAmount
                                    else
                                        Amt := Loans."Outstanding Balance";


                                    if Amt <> 0 then
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                        Txt0003, Amt * -1, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);



                                    //Bills
                                    AcctType := Accttype::Credit;
                                    TransType := Transtype::Bills;
                                    LineNo := LineNo + 10000;

                                    if ProductFactory.Get(Loans."Loan Product Type") then begin

                                        if Loans."Outstanding Bills" <> 0 then
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                            Txt0007 + Loans."Loan No.", Loans."Outstanding Bills" * -1, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                            ProductFactory."Bill Account Paid", Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                    end;

                                    AcctType := Accttype::Savings;
                                    TransType := Transtype::" ";
                                    LineNo := LineNo + 10000;


                                    if SavingsAmt > Amt then begin


                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                        Txt0009, Amt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                        SavingsAmt := SavingsAmt - Amt;
                                    end else begin

                                        if Amt <> 0 then begin
                                            // LineNo:=LineNo+10000;
                                            if SavingsAmt > 0 then
                                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                Txt0009, SavingsAmt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                            LineNo := LineNo + 10000;

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                            Txt0003, (Amt - SavingsAmt), ShorttermAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                            SavingsAmt := 0;
                                        end;
                                    end;
                                end;
                                LoanAmount := LoanAmount - Amt;
                                ShortTerm -= LoanAmount;
                                PrinBalance := Amt;
                            end;


                            //Transfer balance to guarantors
                            //Check if balance is cleared by non-withdrawables

                            //Error('%1 and %2',(Loans."Outstanding Balance"+Loans."Outstanding Interest"),LoanAmountBal);

                            GurAmount := (Loans."Outstanding Balance" + Loans."Outstanding Interest") - LoanAmountBal;
                            PrinBalance := Loans."Outstanding Balance" - PrinBalance;
                            IntBalance := Loans."Outstanding Interest" - IntBalance;
                            if (GurAmount > 0) then begin
                                CountNo := 0;
                                TotalBalanceLoan := 0;
                                NoLoop := 0;
                                LoanAllocationT := 0;
                                //Count Guarantors


                                LGuar.Reset;
                                LGuar.SetRange(LGuar."Loan No", Loans."Loan No.");
                                LGuar.SetRange(LGuar.Substituted, false);
                                if LGuar.Find('-') then begin
                                    repeat
                                        if SavingsAccounts.Get(LGuar."Savings Account No./Member No.") then begin
                                            if SavingsAccounts.Status = SavingsAccounts.Status::Active then begin
                                                CountNo := CountNo + 1;
                                            end;
                                        end;
                                    until LGuar.Next = 0;
                                end;



                                LGuarantors.Reset;
                                LGuarantors.SetRange(LGuarantors."Loan No", Loans."Loan No.");
                                LGuarantors.SetRange(LGuarantors.Substituted, false);
                                LGuarantors.SetRange("Guarantor Type", LGuarantors."guarantor type"::Guarantor);
                                if LGuarantors.Find('-') then begin
                                    repeat
                                        if SavingsAccounts.Get(LGuarantors."Savings Account No./Member No.") then begin
                                            if SavingsAccounts.Status = SavingsAccounts.Status::Active then begin
                                                //Guarantor Recovery
                                                //***Percentage

                                                LoanAllocation := ROUND(GurAmount / CountNo, 1, '=');

                                                //Get defaulter loan type
                                                //Defaulter Loan No creted**

                                                ExistPac := false;
                                                ProductFactory.Reset;
                                                ProductFactory.SetCurrentkey(ProductFactory."Product ID");
                                                ProductFactory.SetRange(ProductFactory."Product Class Type", ProductFactory."product class type"::Loan);
                                                ProductFactory.SetRange(ProductFactory."Nature of Loan Type", ProductFactory."nature of loan type"::Defaulter);
                                                if ProductFactory.Find('-') then begin
                                                    repeat

                                                        CreditAcc := ProductFactory."Account No. Prefix" + LGuarantors."Member No" + ProdFac."Account No. Suffix";
                                                        if CreditAccounts.Get(CreditAcc) then begin
                                                            CreditAccounts.CalcFields(CreditAccounts."Balance (LCY)");
                                                            //IF CreditAccounts."Balance (LCY)"=0 THEN BEGIN
                                                            ExistPac := true;
                                                            //EXIT;
                                                            //  END;
                                                        end else begin

                                                            CreditAcc := LoanProcess."CreateLoan Account"(LGuarantors."Member No", ProductFactory."Product ID");
                                                            ExistPac := true;
                                                        end;

                                                    until (ProductFactory.Next = 0) or (ExistPac = true);
                                                end;
                                                //End of Get Defauter Loan type

                                                NewLoans.Reset;
                                                NewLoans.SetRange(NewLoans."Member No.", LGuarantors."Member No");
                                                NewLoans.SetRange(NewLoans."Loan Product Type", ProductFactory."Product ID");
                                                NewLoans.SetRange(NewLoans.Posted, false);
                                                if NewLoans.Find('-') then
                                                    NewLoans.DeleteAll;

                                                NewLoans.Init;
                                                NewLoans."Loan No." := '';
                                                NewLoans."Member No." := LGuarantors."Member No";//LGurantors."Member No";
                                                                                                 //NewLoans.VALIDATE(NewLoans."Member No.");
                                                if Members.Get(LGuarantors."Member No") then begin
                                                    NewLoans."Member Name" := Members.Name;
                                                    NewLoans."Staff No" := Members."Payroll/Staff No./Farm No.";
                                                    NewLoans."Employer Code" := Members."Employer Code";
                                                    NewLoans."Application Date" := LoanRecoveryHeader."Posting Date";
                                                end;
                                                NewLoans."Loan Product Type" := ProductFactory."Product ID";
                                                if ProdFac.Get(ProductFactory."Product ID") then begin
                                                    NewLoans."Loan Product Type Name" := ProdFac."Product Description";
                                                    NewLoans."Grace Period" := ProdFac."Grace Period - Interest";
                                                    NewLoans.Interest := Loans.Interest;//ProdFac."Interest Rate (Min.)";
                                                    NewLoans."Grace Period" := ProdFac."Grace Period - Interest";
                                                    NewLoans."Interest Calculation Method" := Loans."Interest Calculation Method";//ProdFac."Interest Calculation Method";
                                                    NewLoans."Loan Span" := Loans."Loan Span";//ProdFac."Loan Span";
                                                                                              // Check schedule details
                                                    LoanSched.Reset;
                                                    LoanSched.SetRange(LoanSched."Loan No.", Loans."Loan No.");
                                                    if LoanSched.Find('-') then begin
                                                        repeat
                                                            if MonthRepay <= Loans."Outstanding Balance" then begin
                                                                MonthRepay += LoanSched."Monthly Repayment";
                                                                Install += 1;
                                                            end;
                                                        until LoanSched.Next = 0;
                                                    end;
                                                    NewLoans.Installments := Loans.Installments - Install;
                                                    // NewLoans.Installments:=ProdFac."Ordinary Default Intallments";
                                                    NewLoans."Compute Interest Due on Postin" := ProdFac."Compute Interest Due on Postin";
                                                    NewLoans."Repayment Frequency" := Loans."Repayment Frequency";//ProdFac."Repayment Frequency";
                                                    NewLoans."Recovery Mode" := Loans."Recovery Mode";//ProdFac."Repay Mode";
                                                    NewLoans."Appraisal Parameter Type" := ProdFac."Appraisal Parameter Type";
                                                    NewLoans."Recovery Priority" := Loans."Recovery Priority";//ProdFac."Recovery Priority";
                                                end;
                                                NewLoans."Application Date" := LoanRecoveryHeader."Posting Date";
                                                if (Loans."Approved Amount" > 0) and (Loans.Installments > 0) then
                                                    NewLoans.Installments := ROUND((Loans."Outstanding Balance")
                                                                              / (Loans."Approved Amount" / Loans.Installments), 1, '>');
                                                NewLoans."Requested Amount" := LoanAllocation;
                                                NewLoans."Approved Amount" := LoanAllocation;
                                                NewLoans.Validate(NewLoans."Approved Amount");
                                                NewLoans.Status := NewLoans.Status::Approved;
                                                NewLoans."Disbursement Date" := LoanRecoveryHeader."Posting Date";
                                                NewLoans."Repayment Start Date" := LoanRecoveryHeader."Posting Date";
                                                //NewLoans.batch"Batch No.":="Batch No.";
                                                NewLoans."Recovered Loan" := Loans."Loan No.";
                                                NewLoans."Loan Account" := CreditAcc;
                                                NewLoans."Loan Recovery No." := LoanRecoveryHeader."No.";
                                                NewLoans.Advice := true;
                                                NewLoans."Advice Type" := NewLoans."advice type"::"Fresh Loan";
                                                NewLoans.Insert(true);

                                                NewLoans.Reset;
                                                NewLoans.SetRange(NewLoans."Member No.", LGuarantors."Member No");
                                                NewLoans.SetRange(NewLoans."Loan Product Type", ProductFactory."Product ID");
                                                NewLoans.SetRange(NewLoans.Posted, false);
                                                if NewLoans.Find('-') then begin


                                                    AcctType := Accttype::Credit;
                                                    TransType := Transtype::Loan;
                                                    LineNo := LineNo + 10000;

                                                    LoanAllocationT += LoanAllocation;

                                                    NoLoop += 1;
                                                    if NoLoop = CountNo then
                                                        TotalBalanceLoan := GurAmount - LoanAllocationT//ROUND((LoanAllocation*CountNo),0.01,'=')
                                                    else
                                                        TotalBalanceLoan := 0;

                                                    //MESSAGE('%1 a %2 b %3 c %4',GurAmount,LoanAllocation*CountNo,CountNo,TotalBalanceLoan);
                                                    if LoanAllocation <> 0 then
                                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                        Txt0005, LoanAllocation + TotalBalanceLoan, NewLoans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                                        BalAccNo, NewLoans."Loan No.", Dim1, Dim2, TransType, NewLoans."Loan No.", '', '', 0, '', 0);


                                                    NewLoans.Posted := true;
                                                    NewLoans.Modify;

                                                    //Generate Schedule
                                                    GetInstallments(NewLoans."Loan No.");

                                                    //Advice Loan
                                                    NewLoans.Validate(Repayment);


                                                    //Off Set Loans

                                                    //Interest


                                                    AcctType := Accttype::Credit;
                                                    TransType := Transtype::"Interest Paid";
                                                    LineNo := LineNo + 10000;
                                                    Amt := -ROUND((IntBalance / CountNo), 1, '=');


                                                    if Amt <> 0 then
                                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                        Txt0006, Amt, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                                    //Principle
                                                    AcctType := Accttype::Credit;
                                                    TransType := Transtype::Repayment;
                                                    LineNo := LineNo + 10000;
                                                    Amt := -ROUND((PrinBalance / CountNo), 1, '=');


                                                    if Amt <> 0 then
                                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                        Txt0006, Amt - TotalBalanceLoan, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);



                                                    //Guarantor Recovery**********||*****

                                                    //Proportional distribution
                                                    //if accounts.get(LGuarantors."SACCO Account No.") then begin
                                                    Members.Get(NewLoans."Member No.");
                                                    SendSMS.SendSms(Sourcetype::"Loan defaulted", Members."Mobile Phone No", 'Your have been assigend Loan of ' + Format(NewLoans."Approved Amount") + ' ' + 'recovered from guranteed defaulter Member No.' + Members."No." + ''
                                                        , NewLoans."Loan No.", NewLoans."Disbursement Account No", false);
                                                end;
                                            end;
                                        end;
                                    until LGuarantors.Next = 0;
                                end;
                            end;
                        end;
                    end;
                    Members.Get(Loans."Member No.");
                    SendSMS.SendSms(Sourcetype::"Loan defaulted", Members."Mobile Phone No", 'Your loan of ' + Format(Loans."Outstanding Balance" + Loans."Outstanding Interest") + 'has been recovered from your Deposits/Gurantors'
                        , Loans."Loan No.", '', false);
                until Loans.Next = 0;
            end;

            //
            //Recover Loans Short Term

            TotalRecoveryAmount := ShortTerm;
            RunBal := 0;
            Loans.Reset;
            Loans.SetCurrentkey("Recovery Priority");
            Loans.SetRange(Loans."Member No.", LoanRecoveryHeader."Member No.");
            //Loans.SETRANGE("Loan Span",Loans."Loan Span"::"Short Term");
            Loans.SetFilter(Loans."Outstanding Balance", '>0');
            if Loans.Find('-') then begin
                repeat

                    if ProductF.Get(Loans."Loan Product Type") then begin
                        if ProductF."Minimum Guarantors" <> 0 then begin
                            // IF Loans.GET(LoanRecoveryHeader."Loan No.") THEN
                            Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", "Outstanding Bills");
                            RunBal := RunBal + (Loans."Outstanding Balance" + Loans."Outstanding Interest");
                        end;
                    end;
                until Loans.Next = 0;
            end;

            Loans.Reset;
            Loans.SetCurrentkey("Recovery Priority");
            Loans.SetRange("Member No.", LoanRecoveryHeader."Member No.");
            //Loans.SETRANGE("Loan Span",Loans."Loan Span"::"Short Term");
            Loans.SetFilter("Outstanding Balance", '>0');
            if Loans.Find('-') then begin
                repeat
                    Loans.CalcFields("Outstanding Balance", "Outstanding Interest", "Outstanding Bills");
                    if ProductF.Get(Loans."Loan Product Type") then begin
                        if ProductF."Minimum Guarantors" <> 0 then begin


                            IntBalance := Loans."Outstanding Interest";
                            PrinBalance := Loans."Outstanding Balance";

                            LoanAmount := ROUND((IntBalance + PrinBalance) / RunBal * TotalRecoveryAmount, 1, '=');
                            LoanAmountBal := LoanAmount;

                            //MESSAGE('Int %1 and Princ %2 tota %3',IntBalance,PrinBalance,LoanAmount);
                            //Deposits Exist
                            if ShortTerm > 0 then begin
                                if Loans."Outstanding Interest" > 0 then begin
                                    //Interest+++++++
                                    Amt := 0;
                                    AcctType := Accttype::Credit;
                                    TransType := Transtype::"Interest Paid";
                                    LineNo := LineNo + 10000;
                                    if Loans."Outstanding Interest" > LoanAmount then
                                        Amt := LoanAmount
                                    else
                                        Amt := Loans."Outstanding Interest";

                                    if Amt <> 0 then
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                        Txt0001, Amt * -1, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                    //Amt:=0;


                                    AcctType := Accttype::Savings;
                                    TransType := Transtype::" ";
                                    LineNo := LineNo + 10000;

                                    if SavingsAmt > Amt then begin


                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                        Txt0008, Amt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                        SavingsAmt := Amt;

                                    end else begin//Savings Amount

                                        if Amt <> 0 then begin
                                            // LineNo:=LineNo+10000;
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                            Txt0008, SavingsAmt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                            LineNo := LineNo + 10000;

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                            Txt0001, (Amt - SavingsAmt), ShorttermAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);
                                            SavingsAmt := 0;

                                        end;
                                    end;

                                    /* IF Amt<>0 THEN
                                     JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,LoanRecoveryHeader."No.",
                                     Txt0001,Amt*-1,ShorttermAcc,LoanRecoveryHeader."Posting Date",BalAccType,
                                     BalAccNo,Loans."Loan No.",Dim1,Dim2,TransType,Loans."Loan No.",'','',0,'',0);*/

                                    LoanAmount := LoanAmount - Amt;
                                    IntBalance := Amt;
                                    //ShortTerm-=LoanAmount;
                                end;

                                if Loans."Outstanding Balance" > 0 then begin
                                    Amt := 0;
                                    //MESSAGE('%1',LoanAmount);
                                    if LoanAmount > 0 then begin
                                        AcctType := Accttype::Credit;
                                        TransType := Transtype::Repayment;
                                        LineNo := LineNo + 10000;
                                        if Loans."Outstanding Balance" > LoanAmount then
                                            Amt := LoanAmount
                                        else
                                            Amt := Loans."Outstanding Balance";

                                        if Amt <> 0 then
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                            Txt0003, Amt * -1, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);



                                        //Bills
                                        AcctType := Accttype::Credit;
                                        TransType := Transtype::Bills;
                                        LineNo := LineNo + 10000;

                                        if ProductFactory.Get(Loans."Loan Product Type") then begin

                                            if Loans."Outstanding Bills" <> 0 then
                                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                Txt0007 + Loans."Loan No.", Loans."Outstanding Bills" * -1, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                                ProductFactory."Bill Account Paid", Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                        end;

                                        AcctType := Accttype::Savings;
                                        TransType := Transtype::" ";
                                        LineNo := LineNo + 10000;

                                        if SavingsAmt > Amt then begin


                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                            Txt0009, Amt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                            SavingsAmt := Amt;

                                        end else begin//Saivings Recovery

                                            if Amt <> 0 then begin
                                                // LineNo:=LineNo+10000;
                                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                Txt0009, SavingsAmt, SavingsAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                                LineNo := LineNo + 10000;

                                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                Txt0004, (Amt - SavingsAmt), ShorttermAcc, LoanRecoveryHeader."Posting Date", BalAccType,
                                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                                SavingsAmt := 0;
                                            end;
                                        end;
                                        /*
                                        IF Amt<>0 THEN
                                        JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AcctType,LoanRecoveryHeader."No.",
                                        Txt0004+Loans."Loan No.",Amt*-1,ShorttermAcc,LoanRecoveryHeader."Posting Date",BalAccType,
                                        BalAccNo,Loans."Loan No.",Dim1,Dim2,TransType,Loans."Loan No.",'','',0,'',0);*/

                                    end;
                                    LoanAmount := LoanAmount - Amt;
                                    //ShortTerm-=LoanAmount;
                                    PrinBalance := Amt;
                                end;

                            end;
                            ShortTerm -= LoanAmountBal;
                            //Transfer balance to guarantors
                            //Check if balance is cleared by non-withdrawables
                            //MESSAGE('--Int %1 and Princ %2 toa%3',IntBalance,PrinBalance,LoanAmount);

                            PrinBalance := Loans."Outstanding Balance" - PrinBalance;
                            IntBalance := Loans."Outstanding Interest" - IntBalance;
                            //MESSAGE('%1 AND %2 and %3 and %4',Loans."Outstanding Balance",PrinBalance,PrinBalance+IntBalance,LoanAmountBal);

                            GurAmount := (Loans."Outstanding Balance" + Loans."Outstanding Interest") - LoanAmountBal;


                            if (GurAmount > 0) then begin
                                CountNo := 0;
                                NoLoop := 0;
                                TotalBalanceLoan := 0;
                                LoanAllocationT := 0;
                                //Count Guarantors


                                LGuar.Reset;
                                LGuar.SetRange(LGuar."Loan No", Loans."Loan No.");
                                LGuar.SetRange(LGuar.Substituted, false);
                                if LGuar.Find('-') then begin
                                    repeat
                                        if SavingsAccounts.Get(LGuar."Savings Account No./Member No.") then begin
                                            if SavingsAccounts.Status = SavingsAccounts.Status::Active then begin
                                                CountNo := CountNo + 1;
                                            end;
                                        end;
                                    until LGuar.Next = 0;
                                end;



                                LGuarantors.Reset;
                                LGuarantors.SetRange(LGuarantors."Loan No", Loans."Loan No.");
                                LGuarantors.SetRange(LGuarantors.Substituted, false);
                                LGuarantors.SetRange("Guarantor Type", LGuarantors."guarantor type"::Guarantor);
                                if LGuarantors.Find('-') then begin
                                    repeat
                                        if SavingsAccounts.Get(LGuarantors."Savings Account No./Member No.") then begin
                                            if SavingsAccounts.Status = SavingsAccounts.Status::Active then begin
                                                //Guarantor Recovery
                                                //***Percentage

                                                LoanAllocation := ROUND(GurAmount / CountNo, 1, '=');

                                                //Get defaulter loan type
                                                //Defaulter Loan No creted**

                                                ExistPac := false;
                                                ProductFactory.Reset;
                                                ProductFactory.SetCurrentkey(ProductFactory."Product ID");
                                                ProductFactory.SetRange(ProductFactory."Product Class Type", ProductFactory."product class type"::Loan);
                                                ProductFactory.SetRange(ProductFactory."Nature of Loan Type", ProductFactory."nature of loan type"::Defaulter);
                                                if ProductFactory.Find('-') then begin
                                                    repeat

                                                        CreditAcc := ProductFactory."Account No. Prefix" + LGuarantors."Member No" + ProdFac."Account No. Suffix";
                                                        if CreditAccounts.Get(CreditAcc) then begin
                                                            CreditAccounts.CalcFields(CreditAccounts."Balance (LCY)");
                                                            //IF CreditAccounts."Balance (LCY)"=0 THEN BEGIN
                                                            ExistPac := true;
                                                            //EXIT;
                                                            //  END;
                                                        end else begin

                                                            CreditAcc := LoanProcess."CreateLoan Account"(LGuarantors."Member No", ProductFactory."Product ID");
                                                            ExistPac := true;
                                                        end;

                                                    until (ProductFactory.Next = 0) or (ExistPac = true);
                                                end;
                                                //End of Get Defauter Loan type

                                                NewLoans.Reset;
                                                NewLoans.SetRange(NewLoans."Member No.", LGuarantors."Member No");
                                                NewLoans.SetRange(NewLoans."Loan Product Type", ProductFactory."Product ID");
                                                NewLoans.SetRange(NewLoans.Posted, false);
                                                if NewLoans.Find('-') then
                                                    NewLoans.DeleteAll;

                                                NewLoans.Init;
                                                NewLoans."Loan No." := '';
                                                NewLoans."Member No." := LGuarantors."Member No";//LGurantors."Member No";
                                                                                                 //NewLoans.VALIDATE(NewLoans."Member No.");
                                                if Members.Get(LGuarantors."Member No") then begin
                                                    NewLoans."Member Name" := Members.Name;
                                                    NewLoans."Staff No" := Members."Payroll/Staff No./Farm No.";
                                                    NewLoans."Employer Code" := Members."Employer Code";
                                                    NewLoans."Application Date" := LoanRecoveryHeader."Posting Date";
                                                end;
                                                NewLoans."Loan Product Type" := ProductFactory."Product ID";
                                                //NewLoans.VALIDATE(NewLoans."Loan Product Type");
                                                if ProdFac.Get(ProductFactory."Product ID") then begin
                                                    NewLoans."Loan Product Type Name" := ProdFac."Product Description";
                                                    NewLoans."Grace Period" := ProdFac."Grace Period - Interest";
                                                    NewLoans.Interest := Loans.Interest;//ProdFac."Interest Rate (Min.)";
                                                    NewLoans."Grace Period" := ProdFac."Grace Period - Interest";
                                                    NewLoans."Interest Calculation Method" := Loans."Interest Calculation Method";//ProdFac."Interest Calculation Method";
                                                    NewLoans."Loan Span" := ProdFac."Loan Span";

                                                    // Check schedule details
                                                    LoanSched.Reset;
                                                    LoanSched.SetRange(LoanSched."Loan No.", Loans."Loan No.");
                                                    if LoanSched.Find('-') then begin
                                                        repeat
                                                            if MonthRepay <= Loans."Outstanding Balance" then begin
                                                                MonthRepay += LoanSched."Monthly Repayment";
                                                                Install += 1;
                                                            end;
                                                        until LoanSched.Next = 0;
                                                    end;
                                                    NewLoans.Installments := Loans.Installments - Install;
                                                    //  NewLoans.Installments:=ProdFac."Ordinary Default Intallments";
                                                    NewLoans."Compute Interest Due on Postin" := ProdFac."Compute Interest Due on Postin";
                                                    NewLoans."Repayment Frequency" := ProdFac."Repayment Frequency";
                                                    NewLoans."Recovery Mode" := Loans."Recovery Mode";//ProdFac."Repay Mode";
                                                    NewLoans."Appraisal Parameter Type" := ProdFac."Appraisal Parameter Type";
                                                    NewLoans."Recovery Priority" := Loans."Recovery Priority";//ProdFac."Recovery Priority";
                                                end;
                                                NewLoans."Application Date" := LoanRecoveryHeader."Posting Date";
                                                if (Loans."Approved Amount" > 0) and (Loans.Installments > 0) then
                                                    NewLoans.Installments := ROUND((Loans."Outstanding Balance")
                                                                              / (Loans."Approved Amount" / Loans.Installments), 1, '>');
                                                NewLoans."Requested Amount" := LoanAllocation;
                                                NewLoans."Approved Amount" := LoanAllocation;
                                                NewLoans.Validate(NewLoans."Approved Amount");
                                                NewLoans.Status := NewLoans.Status::Approved;
                                                NewLoans."Disbursement Date" := LoanRecoveryHeader."Posting Date";
                                                NewLoans."Repayment Start Date" := LoanRecoveryHeader."Posting Date";
                                                NewLoans."Recovered Loan" := Loans."Loan No.";
                                                NewLoans."Loan Account" := CreditAcc;
                                                NewLoans."Loan Recovery No." := LoanRecoveryHeader."No.";
                                                NewLoans.Advice := true;
                                                NewLoans."Advice Type" := NewLoans."advice type"::"Fresh Loan";
                                                NewLoans.Insert(true);


                                                NewLoans.Reset;
                                                NewLoans.SetRange(NewLoans."Member No.", LGuarantors."Member No");
                                                NewLoans.SetRange(NewLoans."Loan Product Type", ProductFactory."Product ID");
                                                NewLoans.SetRange(NewLoans.Posted, false);
                                                if NewLoans.Find('-') then begin


                                                    AcctType := Accttype::Credit;
                                                    TransType := Transtype::Loan;
                                                    LineNo := LineNo + 10000;

                                                    LoanAllocationT += LoanAllocation;

                                                    NoLoop += 1;
                                                    if NoLoop = CountNo then
                                                        TotalBalanceLoan := GurAmount - LoanAllocationT//ROUND((LoanAllocation*CountNo),0.01,'=')
                                                    else
                                                        TotalBalanceLoan := 0;


                                                    if LoanAllocation <> 0 then
                                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                        Txt0005, LoanAllocation + TotalBalanceLoan, NewLoans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                                        BalAccNo, NewLoans."Loan No.", Dim1, Dim2, TransType, NewLoans."Loan No.", '', '', 0, '', 0);


                                                    NewLoans.Posted := true;
                                                    NewLoans.Modify;

                                                    //Generate Schedule
                                                    GetInstallments(NewLoans."Loan No.");

                                                    //Advice Loan
                                                    NewLoans.Validate(Repayment);
                                                    //Off Set Loans

                                                    //Interest


                                                    AcctType := Accttype::Credit;
                                                    TransType := Transtype::"Interest Paid";
                                                    LineNo := LineNo + 10000;
                                                    Amt := -ROUND((IntBalance / CountNo), 1, '=');


                                                    if Amt <> 0 then
                                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                        Txt0006, Amt, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                                    //Principle
                                                    AcctType := Accttype::Credit;
                                                    TransType := Transtype::Repayment;
                                                    LineNo := LineNo + 10000;
                                                    Amt := -ROUND((PrinBalance / CountNo), 1, '=');

                                                    /// MESSAGE('%1 BA %2 %3',Amt,ROUND((IntBalance/CountNo)),LoanAllocation);
                                                    if Amt <> 0 then
                                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, LoanRecoveryHeader."No.",
                                                        Txt0006, Amt - TotalBalanceLoan, Loans."Loan Account", LoanRecoveryHeader."Posting Date", BalAccType,
                                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                                end;
                                            end;
                                        end;
                                    until LGuarantors.Next = 0;
                                end;
                            end;
                        end;
                    end;
                    Members.Get(Loans."Member No.");
                    SendSMS.SendSms(Sourcetype::"Loan defaulted", Members."Mobile Phone No", 'Your loan of ' + Format(Loans."Outstanding Balance" + Loans."Outstanding Interest") + 'has been recovered from your Deposits/Gurantors'
                        , Loans."Loan No.", '', false);
                until Loans.Next = 0;
            end;

        end;
        JournalPosting.CompletePosting(Jtemplate, JBatch);
        LoanRecoveryHeader.Recovered := true;
        LoanRecoveryHeader.Modify;
        Message('Recovered Successfully');

    end;

    //end;


    procedure Token(var Text: Text; Separator: Text) Token: Text[250]
    var
        Pos: Integer;
        Times: Integer;
    begin
        Pos := StrPos(Text, Separator);
        if Pos > 0 then begin
            Token := CopyStr(Text, 1, Pos - 1);
            if Pos + 1 <= StrLen(Text) then
                Text := CopyStr(Text, Pos + 1)
            else
                Text := '';
        end else begin
            Token := Text;
            Text := '';
        end;
    end;

    local procedure GetInstallments(LoanNo: Code[20])
    var
        Loans: Record Loans;
        NoSetup: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Mem: Record Members;
        RemInstallments: Integer;
        Loan: Record Loans;
        ProdF: Record "Product Factory";
        LoanSched: Record "Loan Repayment Schedule";
        PastInstallments: Integer;
        InstallmentsNew: Decimal;
        LoansR: Record Loans;
        LoanAmount: Decimal;
        InterestRate: Decimal;
        RepayPeriod: Integer;
        LBalance: Decimal;
        RunDate: Date;
        InstalNo: Decimal;
        RepayInterval: DateFormula;
        TotalMRepay: Decimal;
        LInterest: Decimal;
        LPrincipal: Decimal;
        RepayCode: Code[40];
        GrPrinciple: Integer;
        GrInterest: Integer;
        QPrinciple: Decimal;
        QCounter: Integer;
        InPeriod: DateFormula;
        InitialInstal: Integer;
        InitialGraceInt: Integer;
        LoanRepaymentSchedule: Record "Loan Repayment Schedule";
        LoanApp: Record Loans;
        PartialSched: Record "Partial Disbursement Schedule";
        UserSet: Record "User Setup";
    begin
        Loans.Reset;
        Loans.SetRange("Loan No.", LoanNo);
        if Loans.Find('-') then begin
            LoanRepaymentSchedule.Reset;
            LoanRepaymentSchedule.SetRange("Repayment Date", Today, 99991230D);
            LoanRepaymentSchedule.SetRange("Loan No.", Loans."Loan No.");
            LoanRepaymentSchedule.SetRange("Reset Schedule", true);
            if LoanRepaymentSchedule.Find('-') then
                LoanRepaymentSchedule.DeleteAll;

            Loans.CalcFields("Outstanding Balance", "Outstanding Interest");
            LoanAmount := Loans."Outstanding Balance" + Loans."Outstanding Interest";
            InterestRate := Loans.Interest;
            RepayPeriod := Loans.Installments;
            LBalance := Loans."Outstanding Balance" + Loans."Outstanding Interest";//LoansR."Approved Amount";
            LInterest := 0;
            TotalMRepay := 0;
            LPrincipal := 0;

            RunDate := Today;
            repeat
                InstalNo := InstalNo + 1;


                //Repayment Frequency
                if Loans."Repayment Frequency" = Loans."repayment frequency"::Daily then
                    RunDate := CalcDate('1D', RunDate)
                else if Loans."Repayment Frequency" = Loans."repayment frequency"::Weekly then
                    RunDate := CalcDate('1W', RunDate)
                else if Loans."Repayment Frequency" = Loans."repayment frequency"::Monthly then
                    RunDate := CalcDate('1M', RunDate)
                else if Loans."Repayment Frequency" = Loans."repayment frequency"::Quarterly then
                    RunDate := CalcDate('1Q', RunDate);
                //Repayment Frequency

                if Loans."Interest Calculation Method" = Loans."interest calculation method"::Amortised then begin
                    Loans.TestField(Loans.Interest);
                    //TESTFIELD("New Amortised");
                    TotalMRepay := ROUND((InterestRate / 1200) / (1 - Power((1 + (InterestRate / 1200)), -(RepayPeriod))) * (LoanAmount), 0.0001, '>');
                    LInterest := ROUND(LBalance / 1200 * InterestRate, 0.0001, '>');
                    LPrincipal := TotalMRepay - LInterest;

                    //Update Reschedule
                    Loans.Repayment := LInterest + LPrincipal;

                end;

                if Loans."Interest Calculation Method" = Loans."interest calculation method"::"Straight Line" then begin
                    Loans.TestField(Loans.Interest);
                    Loans.TestField(Loans.Installments);
                    LPrincipal := LoanAmount / RepayPeriod;
                    LInterest := (InterestRate / 1200) * LoanAmount;

                    //Update Reschedule
                    Loans.Repayment := LPrincipal;

                end;

                if Loans."Interest Calculation Method" = Loans."interest calculation method"::"Reducing Balance" then begin
                    Loans.TestField(Loans.Interest);
                    //TESTFIELD("New Amortised");
                    LPrincipal := LoanAmount / RepayPeriod;
                    LInterest := (InterestRate / 1200) * LBalance;

                    //Update Reschedue
                    Loans.Repayment := LPrincipal;
                end;

                if Loans."Interest Calculation Method" = Loans."interest calculation method"::"Reducing Flat" then begin
                    Loans.TestField(Loans.Repayment);
                    if LBalance < Loans.Repayment then
                        LPrincipal := LBalance
                    else
                        LPrincipal := Loans.Repayment;
                    LInterest := Loans.Interest;

                    //Update Reschedule
                    Loans.Repayment := LPrincipal;

                end;
                //Loop the Balance
                LBalance := LBalance - LPrincipal;

                Evaluate(RepayCode, Format(InstalNo));


                LoanRepaymentSchedule.Init;
                LoanRepaymentSchedule."Repayment Code" := RepayCode;
                LoanRepaymentSchedule."Loan No." := Loans."Loan No.";
                LoanRepaymentSchedule."Loan Amount" := Loans."Outstanding Balance";
                LoanRepaymentSchedule."Instalment No" := InstalNo;
                LoanRepaymentSchedule."Repayment Date" := RunDate;
                LoanRepaymentSchedule."Member No." := Loans."Member No.";
                LoanRepaymentSchedule."Loan Category" := Loans."Loan Product Type";
                LoanRepaymentSchedule."Monthly Repayment" := LInterest + LPrincipal;
                LoanRepaymentSchedule."Monthly Interest" := LInterest;
                LoanRepaymentSchedule."Principal Repayment" := LPrincipal;
                // LoanRepaymentSchedule."Reset Doc No.":=Loans."Loan Recovery No.""No.";
                LoanRepaymentSchedule."Reset Schedule" := true;
                LoanRepaymentSchedule.Insert;
            until LBalance < 1;
            /*
            IF "Original Installments"<InstalNo THEN
              ERROR(Text0003);
            "New Installments":=InstalNo;*/

            //Loans."New No. of Installment":=InstalNo;

            //MESSAGE('%1',InstalNo);
            //MODIFY;
        end;

    end;


    procedure ConsolidateBuffer(CheckoffBuffer: Record "Checkoff Buffer")
    var
        Buffer: Record "Checkoff Buffer";
        BufferConsolidation: Record "Checkoff Buffer Consolidation";
        Totals: Decimal;
        CheckoffNo: Code[20];
        BufferNo: Code[20];
        EntryNo: Integer;
        intProgressTotal: Integer;
        diaProgress: Dialog;
        intProgressI: Integer;
        intProgress: Integer;
        TimeProgress: Time;
        NoOfProgressed: Integer;
        NoOfRecsProgress: Integer;
    begin
        //Creating Progress Bar------------------------------------
        intProgressTotal := Buffer.Count;
        diaProgress.Open(Genrating + '@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@', intProgress);
        intProgressI := 0;
        TimeProgress := Time;
        NoOfRecsProgress := intProgressTotal DIV 100;
        NoOfProgressed := 0;

        //Creating Progress Bar-------------------------------------


        // CountNo:=0;

        BufferConsolidation.DeleteAll;
        Buffer.Reset;
        Buffer.SetRange(Buffer."Checkoff No", CheckoffBuffer."Checkoff No");
        //Buffer.SETFILTER(Amount,'>0');
        if Buffer.Find('-') then begin
            repeat

                //Progress---

                //Progress-------------------------------
                intProgressI += 1;
                if (intProgressI >= NoOfRecsProgress) or (Time - TimeProgress > 1000) then begin
                    NoOfProgressed := NoOfProgressed + intProgressI;
                    diaProgress.Update(1, ROUND(NoOfProgressed / intProgressTotal * 10000, 1));
                    intProgressI := 0;
                    TimeProgress := Time;
                end;
                //Progress------------------------------

                BufferConsolidation.Reset;
                BufferConsolidation.SetRange("Upload No.", Buffer."Upload No.");
                if not BufferConsolidation.Find('-') then begin
                    BufferConsolidation.Init;
                    BufferConsolidation.No := Buffer.No;
                    BufferConsolidation."Upload No." := Buffer."Upload No.";
                    BufferConsolidation.Name := Buffer.Name;
                    BufferConsolidation."Checkoff No" := Buffer."Checkoff No";
                    BufferConsolidation.Amount := Buffer.Amount;
                    BufferConsolidation.Insert;
                end else begin
                    BufferConsolidation.Amount := BufferConsolidation.Amount + Buffer.Amount;
                    BufferConsolidation.Modify;
                end;
                CheckoffNo := Buffer."Checkoff No";
            until Buffer.Next = 0;
        end;

        Buffer.Reset;
        Buffer.SetRange(Buffer."Checkoff No", CheckoffNo);
        if Buffer.Find('-') then
            Buffer.DeleteAll;

        BufferConsolidation.Reset;
        BufferConsolidation.SetRange("Checkoff No", CheckoffNo);
        if BufferConsolidation.Find('-') then begin
            repeat
                EntryNo += 1;
                Buffer.No := EntryNo;
                Buffer."Checkoff No" := BufferConsolidation."Checkoff No";
                Buffer.Name := BufferConsolidation.Name;
                Buffer."Upload No." := BufferConsolidation."Upload No.";
                Buffer.Amount := BufferConsolidation.Amount;
                Buffer.Insert;
            until BufferConsolidation.Next = 0;
        end;
        diaProgress.Close;
    end;


    procedure RecoverLoan(RecoveryHeader: Record "Recovery Header")
    var
        Loans: Record Loans;
        SavingsAccounts: Record "Savings Accounts";
        Members: Record Members;
        ProductFactory: Record "Product Factory";
        RecoveryLines: Record "Recovery Lines";
        RunBal: Decimal;
        AcctNo: Code[20];
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        JBatch: Code[20];
        LoanApps: Record Loans;
        LineNo: Integer;
        GenJournalLine: Record "Gen. Journal Line";
        Batches: Record "Loan Disbursement Header";
        JournalPosting: Codeunit "Journal Posting";
        TransType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,Appraisal;
        AccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        BalAccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        AccNo: Code[20];
        BalAccNo: Code[20];
        Amt: Decimal;
        Descr: Text;
    begin
        RunBal := 0;
        with RecoveryHeader do begin

            SavingsAccounts.Get(RecoveryHeader."Savings Account No.");
            Temp.Get(UserId);
            Temp.TestField(Temp."Autorecovery Journal Template");
            Temp.TestField(Temp."Autorecovery Journal Batch");
            Jtemplate := Temp."Autorecovery Journal Template";
            JBatch := Temp."Autorecovery Journal Batch";
            //Clear entries
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            RunBal := RecoveryHeader."Amount To Recover";
            RecoveryLines.Reset;
            RecoveryLines.SetRange("No.", RecoveryHeader."No.");
            if RecoveryLines.Find('-') then begin
                repeat
                    //debit savings
                    LineNo := LineNo + 10000;
                    AccType := Acctype::Savings;
                    AccNo := RecoveryHeader."Savings Account No.";
                    TransType := Transtype::" ";
                    BalAccType := Balacctype::"G/L Account";
                    BalAccNo := '';
                    Amt := RecoveryHeader."Amount To Recover";

                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, RecoveryHeader."No.", 'Loan Recovery from Account', Amt, AccNo, Today, BalAccType,
                    BalAccNo, Loans."Loan No.", SavingsAccounts."Global Dimension 1 Code", SavingsAccounts."Global Dimension 2 Code", TransType, Loans."Loan No.", '', '', 0, '', 0);
                    //Start Loan Recovery
                    // MESSAGE(RecoveryLines."Loan No.");
                    Loans.Reset;
                    Loans.SetRange(Loans."Loan No.", RecoveryLines."Loan No.");
                    if Loans.Find('-') then begin
                        ProductFactory.Get(Loans."Loan Product Type");
                        //Loans Interest
                        //MESSAGE('LOans');
                        LineNo := LineNo + 10000;
                        AccType := Acctype::Credit;
                        AccNo := Loans."Loan Account";
                        TransType := Transtype::"Interest Paid";
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := '';
                        Amt := RecoveryLines."Interest Paid";

                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, RecoveryHeader."No.", 'Loan Recovery from Account', Amt * -1, AccNo, Today, BalAccType,
                        BalAccNo, RecoveryLines."Loan No.", Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code", TransType, RecoveryLines."Loan No.", '', '', 0, '', 0);
                        //Loans repayment
                        LineNo := LineNo + 10000;
                        AccType := Acctype::Credit;
                        AccNo := Loans."Loan Account";
                        TransType := Transtype::Repayment;
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := '';
                        Amt := RecoveryLines."Principle paid";

                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, RecoveryHeader."No.", 'Loan Recovery from Account', Amt * -1, AccNo, Today, BalAccType,
                        BalAccNo, RecoveryLines."Loan No.", Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code", TransType, RecoveryLines."Loan No.", '', '', 0, '', 0);

                        //Loans Bills
                        LineNo := LineNo + 10000;
                        AccType := Acctype::Credit;
                        AccNo := Loans."Loan Account";
                        TransType := Transtype::Bills;
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := ProductFactory."Bill Account Paid";
                        Amt := RecoveryLines."Principle paid";

                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, RecoveryHeader."No.", 'Loan Recovery from Account', Amt * -1, AccNo, Today, BalAccType,
                        BalAccNo, RecoveryLines."Loan No.", Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code", TransType, RecoveryLines."Loan No.", '', '', 0, '', 0);
                    end;
                until RecoveryLines.Next = 0;
            end;
            //Post
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then begin
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
            end;
            //Post

        end;
    end;
}

