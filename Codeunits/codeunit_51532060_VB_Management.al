#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532060 "VB Management"
{

    trigger OnRun()
    begin
    end;


    procedure PostLoan(LoanRec: Record Loans) Posted: Boolean
    var
        GenJnlLn: Record "Gen. Journal Line";
        GLEntry: Record "G/L Entry";
        vbSetup: Record "Cash Office User Template";
        batchName: Code[10];
        memb: Record "Credit Ledger Entry";
        JBatch: Record "Gen. Journal Batch";
        Product: Record "Loan Charges";
        vend: Record Vendor;
    begin
        //Generate Schedule
        GenerateSchedule(LoanRec);
        vbSetup.Get(UserId);
        Product.Get(LoanRec."Loan Product Type");
        batchName := 'L' + Format(Date2dmy(Today, 1)) + '-' + Format(Date2dmy(Today, 2)) + '-' + Format(Date2dmy(Today, 3));

        /*//create Batch
        IF NOT JBatch.GET(vbSetup."Journal Template Loan",batchName) THEN BEGIN
         JBatch.INIT;
         JBatch."Journal Template Name":=vbSetup."Journal Template Loan";
         JBatch.Name :=batchName;
         JBatch.INSERT;
        END;*/

        //Delete existig entries
        GenJnlLn.Reset;
        //GenJnlLn.SETRANGE("Journal Template Name",vbSetup."Journal Template Loan");
        GenJnlLn.SetRange("Journal Batch Name", batchName);
        GenJnlLn.DeleteAll;

        //debit member
        GenJnlLn.Init;
        //GenJnlLn."Journal Template Name":=vbSetup."Journal Template Loan";
        GenJnlLn."Journal Batch Name" := batchName;
        GenJnlLn."Line No." := 10000;
        GenJnlLn."Account Type" := GenJnlLn."account type"::Savings;
        GenJnlLn."Account No." := LoanRec."Member No.";
        GenJnlLn.Validate("Account No.");
        GenJnlLn."Posting Date" := Today;
        GenJnlLn."Document No." := LoanRec."Loan No.";
        GenJnlLn.Description := 'Virtual Loan Disbursement ' + LoanRec."Loan No.";
        GenJnlLn.Amount := LoanRec."Approved Amount";
        GenJnlLn."Shortcut Dimension 1 Code" := '';
        GenJnlLn."Transaction Type" := GenJnlLn."transaction type"::Repayment;
        GenJnlLn."Loan No" := LoanRec."Loan No.";
        GenJnlLn."Loan Product Type" := LoanRec."Loan Product Type";
        //get FOSA Account - Credit FOSA Account
        GenJnlLn."Bal. Account Type" := GenJnlLn."account type"::Vendor;
        vend.Reset;
        //vend.SETCURRENTKEY("BOSA Account No");
        //vend.SETRANGE("BOSA Account No",LoanRec."Member No.");
        if vend.FindFirst then
            GenJnlLn."Bal. Account No." := vend."No."
        else begin
            vend.Init;
            vend."No." := LoanRec."Member No.";
            vend."Vendor Posting Group" := 'EKASH';
            vend.Name := LoanRec."Member Name";
            vend.Insert;
            GenJnlLn."Bal. Account No." := vend."No."
        end;
        GenJnlLn.Validate("Bal. Account No.");
        if GenJnlLn.Amount <> 0 then
            GenJnlLn.Insert;

        GenJnlLn.Reset;
        //GenJnlLn.SETRANGE(GenJnlLn."Journal Template Name",vbSetup."Journal Template Loan");
        GenJnlLn.SetRange(GenJnlLn."Journal Batch Name", batchName);
        Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJnlLn);

        GLEntry.Reset;
        GLEntry.SetCurrentkey("Document No.", "Posting Date");
        GLEntry.SetRange("Document No.", LoanRec."Loan No.");
        GLEntry.SetRange("Journal Batch Name", batchName);
        if GLEntry.FindSet then
            Posted := true;

    end;

    local procedure GenerateSchedule(LoanRec: Record Loans)
    var
        ScheduleCode: Code[20];
        RSchedule: Record "Loan Repayment Schedule";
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
        GrPrinciple: Integer;
        GrInterest: Integer;
        QPrinciple: Decimal;
        QCounter: Integer;
        InPeriod: DateFormula;
        InitialGraceInt: Integer;
        InitialInstal: Decimal;
        RepayCode: Code[40];
    begin
        if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Daily then
            Evaluate(InPeriod, '1D')
        else if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Weekly then
            Evaluate(InPeriod, '1W')
        else if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Monthly then
            Evaluate(InPeriod, '1M')
        else if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Quarterly then
            Evaluate(InPeriod, '1Q');

        QCounter := 0;
        QCounter := 3;
        /*GrPrinciple:=LoanRec."Grace Period - Principle (M)";
        GrInterest:=LoanRec."Grace Period - Interest (M)";
        InitialGraceInt:=LoanRec."Grace Period - Interest (M)";
        
        LoanRec.TESTFIELD("Loan Disbursement Date");
        LoanRec.TESTFIELD("Repayment Start Date");
        */
        //delete prior schedule
        RSchedule.Reset;
        RSchedule.SetRange(RSchedule."Loan No.", LoanRec."Loan No.");
        RSchedule.DeleteAll;

        LoanAmount := LoanRec."Approved Amount";
        InterestRate := LoanRec.Interest;
        RepayPeriod := LoanRec.Installments;
        //InitialInstal:=LoanRec.Installments+LoanRec."Grace Period - Principle (M)";
        LBalance := LoanRec."Approved Amount";
        RunDate := LoanRec."Repayment Start Date";

        InstalNo := 0;

        //Repayment Frequency
        if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Daily then
            RunDate := CalcDate('-1D', RunDate)
        else if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Weekly then
            RunDate := CalcDate('-1W', RunDate)
        else if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Monthly then
            RunDate := CalcDate('-1M', RunDate)
        else if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Quarterly then
            RunDate := CalcDate('-1Q', RunDate);

        repeat
            InstalNo := InstalNo + 1;

            //Repayment Frequency
            if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Daily then
                RunDate := CalcDate('1D', RunDate)
            else if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Weekly then
                RunDate := CalcDate('1W', RunDate)
            else if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Monthly then
                RunDate := CalcDate('1M', RunDate)
            else if LoanRec."Repayment Frequency" = LoanRec."repayment frequency"::Quarterly then
                RunDate := CalcDate('1Q', RunDate);
            /*
              IF LoanRec."Repayment Method"=LoanRec."Repayment Method"::"0" THEN BEGIN
                LoanRec.TESTFIELD(Interest);
                LoanRec.TESTFIELD(Installments);
                TotalMRepay:=ROUND((InterestRate/12/100) / (1 - POWER((1 +(InterestRate/12/100)),- (RepayPeriod))) * (LoanAmount),0.0001,'>');
                LInterest:=ROUND(LBalance / 100 / 12 * InterestRate,0.0001,'>');
                LPrincipal:=TotalMRepay-LInterest;
              END;

              IF LoanRec."Repayment Method"=LoanRec."Repayment Method"::"2" THEN BEGIN
                LoanRec.TESTFIELD(Interest);
                LoanRec.TESTFIELD(Installments);
                LPrincipal:=LoanAmount/RepayPeriod;
                LInterest:=(InterestRate/12/100)*LoanAmount;
              END;

              IF LoanRec."Repayment Method"=LoanRec."Repayment Method"::"1" THEN BEGIN
                LoanRec.TESTFIELD(Interest);
                LoanRec.TESTFIELD(Installments);
                LPrincipal:=LoanAmount/RepayPeriod;
                LInterest:=(InterestRate/12/100)*LBalance;
              END;

              IF LoanRec."Repayment Method"=LoanRec."Repayment Method"::"3" THEN BEGIN
                LoanRec.TESTFIELD(Repayment);
                IF LBalance < LoanRec.Repayment THEN
                LPrincipal:=LBalance
                ELSE
                LPrincipal:=LoanRec.Repayment;
                LInterest:=LoanRec.Interest;
              END;

              IF GrPrinciple > 0 THEN
              LPrincipal:=0;

              LBalance:=LBalance-LPrincipal;

              IF GrInterest > 0 THEN
              LInterest:=0;

              GrPrinciple:=GrPrinciple-1;
              GrInterest:=GrInterest-1;

              EVALUATE(RepayCode,FORMAT(InstalNo));
            */
            RSchedule.Init;
            RSchedule."Repayment Code" := RepayCode;
            RSchedule."Loan No." := LoanRec."Loan No.";
            RSchedule."Loan Amount" := LoanAmount;
            RSchedule."Instalment No" := InstalNo;
            RSchedule."Repayment Date" := RunDate;
            RSchedule."Member No." := LoanRec."Member No.";
            RSchedule."Loan Category" := LoanRec."Loan Product Type";
            RSchedule."Monthly Repayment" := LInterest + LPrincipal;
            RSchedule."Monthly Interest" := LInterest;
            RSchedule."Principal Repayment" := LPrincipal;
            RSchedule.Insert;
        until LBalance < 1

    end;


    procedure PostRepayment(ReceiptRec: Record "Receipts Header") Posted: Boolean
    var
        GenJnlLn: Record "Gen. Journal Line";
        ReceiptLn: Record "Receipt Line";
        GLEntry: Record "G/L Entry";
        vbSetup: Record "Cash Office User Template";
        batchName: Code[10];
        LoanProduct: Record "Loan Charges";
        LoanRec: Record Loans;
        JBatch: Record "Gen. Journal Batch";
        LastNo: Integer;
    begin
        vbSetup.Get(UserId);
        batchName := 'R' + Format(Date2dmy(Today, 1)) + '-' + Format(Date2dmy(Today, 2)) + '-' + Format(Date2dmy(Today, 3));
        //create Batch
        /*IF NOT JBatch.GET(vbSetup."Journal Template Loan",batchName) THEN BEGIN
         JBatch.INIT;
         JBatch."Journal Template Name":=vbSetup."Journal Template Loan";
         JBatch.Name :=batchName;
         JBatch.INSERT;
        END;*/

        //Delete existig entries
        GenJnlLn.Reset;
        //GenJnlLn.SETRANGE("Journal Template Name",vbSetup."Journal Template Loan");
        GenJnlLn.SetRange("Journal Batch Name", batchName);
        GenJnlLn.DeleteAll;

        LastNo := 10000;
        GenJnlLn.Init;
        //GenJnlLn."Journal Template Name":=vbSetup."Journal Template Loan";
        GenJnlLn."Journal Batch Name" := batchName;
        GenJnlLn."Line No." := 10000;
        GenJnlLn."Account Type" := GenJnlLn."account type"::"Bank Account";
        GenJnlLn."Account No." := ReceiptRec."Bank Code";
        GenJnlLn."Posting Date" := Today;
        GenJnlLn."Document No." := ReceiptRec."No.";
        GenJnlLn.Description := 'Repayment Virtual Loan';
        GenJnlLn.Amount := ReceiptRec."Amount Recieved";
        GenJnlLn."Shortcut Dimension 1 Code" := '';
        if GenJnlLn.Amount <> 0 then
            GenJnlLn.Insert;
        //Post Lines
        ReceiptLn.Reset;
        ReceiptLn.SetRange(No, ReceiptRec."No.");
        ReceiptLn.SetRange(Posted, false);
        if ReceiptLn.Find('-') then
            repeat
                LastNo := LastNo + 100;
                GenJnlLn.Init;
                //GenJnlLn."Journal Template Name":=vbSetup."Journal Template Loan";
                GenJnlLn."Journal Batch Name" := batchName;
                GenJnlLn."Line No." := LastNo;
                GenJnlLn."Account Type" := ReceiptLn."Account Type";
                GenJnlLn."Account No." := ReceiptLn."Account No.";
                GenJnlLn."Posting Date" := Today;
                GenJnlLn."Document No." := ReceiptRec."No.";
                GenJnlLn.Description := 'Virtual Loan Rapyment for ' + ReceiptLn."Loan No.";
                GenJnlLn."Transaction Type" := ReceiptLn."Transaction Type";
                GenJnlLn.Amount := ReceiptLn.Amount * -1;
                GenJnlLn."Shortcut Dimension 1 Code" := '';
                GenJnlLn."Loan No" := ReceiptLn."Loan No.";
                if GenJnlLn.Amount <> 0 then
                    GenJnlLn.Insert;


                if ReceiptLn."Transaction Type" = ReceiptLn."transaction type"::Repayment then begin
                    //Post Receivable
                    if LoanRec.Get(ReceiptLn."Loan No.") then
                        LoanProduct.Get(LoanRec."Loan Product Type");

                    PostInterestReceivable(ReceiptLn.Amount, ReceiptLn.No, LoanRec, batchName);
                    //Post Tarriff
                    GenJnlLn.Init;
                    //GenJnlLn."Journal Template Name":=vbSetup."Journal Template Loan";
                    GenJnlLn."Journal Batch Name" := batchName;
                    GenJnlLn."Line No." := LastNo + 1000;
                    GenJnlLn."Account Type" := GenJnlLn."account type"::"G/L Account";
                    //GenJnlLn."Account No.":=LoanProduct."Service Tarrif Exp. Account";
                    GenJnlLn."Posting Date" := Today;
                    GenJnlLn."Document No." := ReceiptLn.No;
                    GenJnlLn.Description := 'CORETEC Interest Share ' + ReceiptLn."Loan No.";
                    //GenJnlLn.Amount:=ReceiptLn.Amount*LoanProduct."Service Tarrif Percentage";
                    GenJnlLn."Shortcut Dimension 1 Code" := '';
                    GenJnlLn."Loan No" := ReceiptLn."Loan No.";
                    GenJnlLn."Loan Product Type" := LoanRec."Loan Product Type";
                    GenJnlLn."Bal. Account Type" := GenJnlLn."account type"::"G/L Account";
                    //GenJnlLn."Bal. Account No.":=LoanProduct."Service Tarrif Accr. Account";
                    if GenJnlLn.Amount <> 0 then
                        GenJnlLn.Insert;
                end;
            until ReceiptLn.Next = 0;

        GenJnlLn.Reset;
        //GenJnlLn.SETRANGE(GenJnlLn."Journal Template Name",vbSetup."Journal Template Loan");
        GenJnlLn.SetRange(GenJnlLn."Journal Batch Name", batchName);
        Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJnlLn);

        GLEntry.Reset;
        GLEntry.SetCurrentkey("Document No.", "Posting Date");
        GLEntry.SetRange("Document No.", ReceiptRec."No.");
        GLEntry.SetRange("Journal Batch Name", batchName);
        if GLEntry.FindSet then
            Posted := true;

    end;


    procedure PostInterestReceivable(InterestAmount: Decimal; ReceiptNo: Code[20]; LoanRec: Record Loans; batchName: Code[10]) Posted: Boolean
    var
        GenJnlLn: Record "Gen. Journal Line";
        GLEntry: Record "G/L Entry";
        vbSetup: Record "Cash Office User Template";
        JBatch: Record "Gen. Journal Batch";
        Product: Record "Loan Charges";
    begin
        vbSetup.Get(UserId);
        Product.Get(LoanRec."Loan Product Type");
        //debit member
        GenJnlLn.Init;
        //GenJnlLn."Journal Template Name":=vbSetup."Journal Template Loan";
        GenJnlLn."Journal Batch Name" := batchName;
        GenJnlLn."Line No." := 10;
        GenJnlLn."Account Type" := GenJnlLn."account type"::Savings;
        GenJnlLn."Account No." := LoanRec."Member No.";
        GenJnlLn.Validate("Account No.");
        GenJnlLn."Posting Date" := Today;
        GenJnlLn."Document No." := ReceiptNo;
        GenJnlLn.Description := 'Interest Due on ' + LoanRec."Loan No.";
        GenJnlLn.Amount := InterestAmount;
        GenJnlLn."Shortcut Dimension 1 Code" := '';
        GenJnlLn."Transaction Type" := GenJnlLn."transaction type"::Bills;
        GenJnlLn."Loan No" := LoanRec."Loan No.";
        GenJnlLn."Loan Product Type" := LoanRec."Loan Product Type";
        GenJnlLn."Bal. Account Type" := GenJnlLn."account type"::"G/L Account";
        //GenJnlLn."Bal. Account No.":=Product."Revenue Interest Account";
        GenJnlLn.Validate("Bal. Account No.");
        if GenJnlLn.Amount <> 0 then
            GenJnlLn.Insert;
    end;


    procedure CompIntReceivableNormal(LoanRec: Record Loans; RepayMethod: Record "VB Payment Option") InterestPayable: Decimal
    var
        GenJnLn: Record "Gen. Journal Line";
        Repayment: Decimal;
        AccruedInt: Decimal;
        AccruedPrinc: Decimal;
        AccruedBal: Decimal;
        Interest: Decimal;
        Principal: Decimal;
        NoofInstallments: Integer;
        InterestRate: Decimal;
        LoanAmount: Decimal;
    begin
        LoanRec.CalcFields("Outstanding Balance");
        AccruedBal := LoanRec."Outstanding Balance";
        InterestRate := LoanRec.Interest;
        NoofInstallments := LoanRec.Installments;
        /*CASE LoanRec."Repayment Method" OF
          LoanRec."Repayment Method"::"0": BEGIN
            InterestPayable:=ROUND(AccruedBal / 100 / 12 * InterestRate,0.0001,'>');
          END;
          LoanRec."Repayment Method"::"1": BEGIN
            InterestPayable:=ROUND(AccruedBal / 100 / 12 *InterestRate,0.0001,'>');
          END;
          LoanRec."Repayment Method"::"2": BEGIN
           InterestPayable:=ROUND(LoanRec."Approved Amount" / 100 / 12 *InterestRate,0.0001,'>');
          END;
          LoanRec."Repayment Method"::"3": BEGIN
           InterestPayable:=ROUND(LoanRec."Approved Amount" / 100 / 12 *InterestRate,0.0001,'>');
          END;
        
        END;
        */

    end;


    procedure CompIntReceivableLumpsum(LoanRec: Record Loans; RepayMethod: Record "VB Payment Option"; RepayAmount: Decimal) InterestPayable: Decimal
    var
        GenJnLn: Record "Gen. Journal Line";
        Repayment: Decimal;
        AccruedInt: Decimal;
        AccruedPrinc: Decimal;
        AccruedBal: Decimal;
        Interest: Decimal;
        Principal: Decimal;
        NoofInstallments: Integer;
        InterestRate: Decimal;
        LoanAmount: Decimal;
    begin
        LoanRec.CalcFields("Outstanding Balance");
        AccruedBal := LoanRec."Outstanding Balance";
        InterestRate := LoanRec.Interest;
        NoofInstallments := LoanRec.Installments;
        /*CASE LoanRec."Repayment Method" OF
          LoanRec."Repayment Method"::"0": BEGIN
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Current THEN
              InterestPayable:=ROUND(AccruedBal / 100 / 12 * InterestRate,0.0001,'>');
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Scheduled THEN BEGIN
              REPEAT
              Repayment:=ROUND((InterestRate/12/100) / (1 - POWER((1 +(InterestRate/12/100)),- (NoofInstallments))) * (LoanRec."Approved Amount"),0.0001,'>');
              Interest:=ROUND(AccruedBal / 100 / 12 * InterestRate,0.0001,'>');
              AccruedInt:=AccruedInt+Interest;
              Principal:=Repayment-Interest;
              AccruedBal:=AccruedBal-Principal;
              RepayAmount:=RepayAmount-Repayment;
              UNTIL RepayAmount<1;
              InterestPayable:=AccruedInt;
            END;
          END;
          LoanRec."Repayment Method"::"1": BEGIN
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Current THEN
              InterestPayable:=ROUND(AccruedBal / 100 / 12 *InterestRate,0.0001,'>');
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Scheduled THEN BEGIN
              REPEAT
               Principal:=LoanRec."Approved Amount"/LoanRec.Installments;
               Interest:=(InterestRate/12/100)*AccruedBal;
               AccruedInt:=AccruedInt+Interest;
               AccruedBal:=AccruedBal-Principal;
               Repayment:=Principal+Interest;
               RepayAmount:=RepayAmount-Repayment;
              UNTIL RepayAmount<1;
              InterestPayable:=AccruedInt;
            END;
        
          END;
          LoanRec."Repayment Method"::"2": BEGIN
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Current THEN
              InterestPayable:=ROUND(LoanRec."Approved Amount" / 100 / 12 *InterestRate,0.0001,'>');
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Scheduled THEN BEGIN
              REPEAT
               Principal:=LoanRec."Approved Amount"/LoanRec.Installments;
               Interest:=(InterestRate/12/100)*LoanRec."Approved Amount";
               AccruedInt:=AccruedInt+Interest;
               AccruedBal:=AccruedBal-Principal;
               Repayment:=Principal+Interest;
               RepayAmount:=RepayAmount-Repayment;
              UNTIL RepayAmount<1;
              InterestPayable:=AccruedInt;
            END;
        
          END;
          LoanRec."Repayment Method"::"3": BEGIN
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Current THEN
              InterestPayable:=ROUND(LoanRec."Approved Amount" / 100 / 12 *InterestRate,0.0001,'>');
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Scheduled THEN BEGIN
              REPEAT
               Principal:=LoanRec.Repayment;
               Interest:=(InterestRate/12/100)*LoanRec."Approved Amount";
               AccruedInt:=AccruedInt+Interest;
               AccruedBal:=AccruedBal-Principal;
               Repayment:=Principal+Interest;
               RepayAmount:=RepayAmount-Repayment;
              UNTIL RepayAmount<1;
              InterestPayable:=AccruedInt;
            END;
        
          END;
        
        END;*/

    end;


    procedure CompIntReceivableFull(LoanRec: Record Loans; RepayMethod: Record "VB Payment Option") InterestPayable: Decimal
    var
        GenJnLn: Record "Gen. Journal Line";
        Repayment: Decimal;
        AccruedInt: Decimal;
        AccruedPrinc: Decimal;
        AccruedBal: Decimal;
        Interest: Decimal;
        Principal: Decimal;
        NoofInstallments: Integer;
        InterestRate: Decimal;
        LoanAmount: Decimal;
    begin
        LoanRec.CalcFields("Outstanding Balance");
        AccruedBal := LoanRec."Outstanding Balance";
        InterestRate := LoanRec.Interest;
        NoofInstallments := LoanRec.Installments;
        /*CASE LoanRec."Repayment Method" OF
          LoanRec."Repayment Method"::"0": BEGIN
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Current THEN
              InterestPayable:=ROUND(AccruedBal / 100 / 12 * InterestRate,0.0001,'>');
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Scheduled THEN BEGIN
              REPEAT
              Repayment:=ROUND((InterestRate/12/100) / (1 - POWER((1 +(InterestRate/12/100)),- (NoofInstallments))) * (LoanRec."Approved Amount"),0.0001,'>');
              Interest:=ROUND(AccruedBal / 100 / 12 * InterestRate,0.0001,'>');
              AccruedInt:=AccruedInt+Interest;
              Principal:=Repayment-Interest;
              AccruedBal:=AccruedBal-Principal;
              UNTIL AccruedBal<1;
              InterestPayable:=AccruedInt;
            END;
          END;
          LoanRec."Repayment Method"::"1": BEGIN
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Current THEN
              InterestPayable:=ROUND(AccruedBal / 100 / 12 *InterestRate,0.0001,'>');
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Scheduled THEN BEGIN
              REPEAT
               Principal:=LoanRec."Approved Amount"/LoanRec.Installments;
               Interest:=(InterestRate/12/100)*AccruedBal;
               AccruedInt:=AccruedInt+Interest;
               AccruedBal:=AccruedBal-Principal;
              UNTIL AccruedBal<1;
              InterestPayable:=AccruedInt;
            END;
        
          END;
          LoanRec."Repayment Method"::"2": BEGIN
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Current THEN
              InterestPayable:=ROUND(LoanRec."Approved Amount" / 100 / 12 *InterestRate,0.0001,'>');
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Scheduled THEN BEGIN
              REPEAT
               Principal:=LoanRec."Approved Amount"/LoanRec.Installments;
               Interest:=(InterestRate/12/100)*LoanRec."Approved Amount";
               AccruedInt:=AccruedInt+Interest;
               AccruedBal:=AccruedBal-Principal;
              UNTIL AccruedBal<1;
              InterestPayable:=AccruedInt;
            END;
        
          END;
          LoanRec."Repayment Method"::"3": BEGIN
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Current THEN
              InterestPayable:=ROUND(LoanRec."Approved Amount" / 100 / 12 *InterestRate,0.0001,'>');
            IF RepayMethod."Interest Computation"=RepayMethod."Interest Computation"::Scheduled THEN BEGIN
              REPEAT
               Principal:=LoanRec.Repayment;
               Interest:=(InterestRate/12/100)*LoanRec."Approved Amount";
               AccruedInt:=AccruedInt+Interest;
               AccruedBal:=AccruedBal-Principal;
              UNTIL AccruedBal<1;
              InterestPayable:=AccruedInt;
            END;
        
          END;
        
        END;*/

    end;

    local procedure PostDeposit()
    var
        GenJnlLine: Record "Gen. Journal Line";
        GLEntry: Record "G/L Entry";
        vbSetup: Record "Cash Office User Template";
        batchName: Code[10];
        JBatch: Record "Gen. Journal Batch";
    begin
    end;

    local procedure PostWithdrwal()
    var
        GenJnlLine: Record "Gen. Journal Line";
        GLEntry: Record "G/L Entry";
        vbSetup: Record "Cash Office User Template";
        batchName: Code[10];
        JBatch: Record "Gen. Journal Batch";
    begin
    end;

    local procedure PostTransfer()
    var
        GenJnlLine: Record "Gen. Journal Line";
        GLEntry: Record "G/L Entry";
        vbSetup: Record "Cash Office User Template";
        batchName: Code[10];
        JBatch: Record "Gen. Journal Batch";
    begin
    end;
}
