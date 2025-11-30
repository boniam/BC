#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532225 "Standing Order Processing"
{
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(StandingOrderHeader; "Standing Order Header")
        {
            DataItemTableView = where(Status = const(Approved), "Income Type" = filter('SAVINGS' | 'ACC/CLS'));
            RequestFilterFields = "No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            var
                BankingUserTemplate: Record "Banking User Template";
                JTemplate: Code[20];
                JBatch: Code[20];
                SOProcessing: Codeunit "Mngt. Routine Processes";
            begin
                //SOProcessing.StandingOrderHeaderP(NextRunDate,StandingOrderHeader);
                if StandingOrderHeader."End Date" < NextRunDate then begin
                    StandingOrderHeader.Status := StandingOrderHeader.Status::Stopped;
                    StandingOrderHeader.Modify;
                    CurrReport.Skip;
                end;
                GeneralSetUp.Get;
                BankingUserTemplate.Get(UserId);
                JTemplate := BankingUserTemplate."Cashier Journal Template";
                JBatch := BankingUserTemplate."Cashier Journal Batch";

                StandingOrdSRegister.Reset;
                StandingOrdSRegister.SetRange(StandingOrdSRegister."Date Processed", NextRunDate);
                StandingOrdSRegister.SetFilter(StandingOrdSRegister."Document No.", StandingOrderHeader."No.");
                if StandingOrdSRegister.Find('-') then
                    StandingOrdSRegister.DeleteAll;

                AvailableBal := 0;
                RunBal := 0;
                AmountDedu := 0;
                Clear(Frequency);

                Frequency := StandingOrderHeader."Frequency (Months)";

                if SavingsAccounts.Get(StandingOrderHeader."Source Account No.") then begin
                    SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)", SavingsAccounts."Authorised Over Draft",
                                               SavingsAccounts."Uncleared Cheques", SavingsAccounts."ATM Transactions");

                    GlobalDim1 := SavingsAccounts."Global Dimension 1 Code";
                    GlobalDim2 := SavingsAccounts."Global Dimension 2 Code";

                    getChargeAmount(StandingOrderHeader);

                    if ProductFactory.Get(SavingsAccounts."Product Type") then
                        AvailableBal := (SavingsAccounts."Balance (LCY)" + SavingsAccounts."Authorised Over Draft") -
                                       (SavingsAccounts."Uncleared Cheques" + SavingsAccounts."ATM Transactions" + ProductFactory."Minimum Balance" + TCharges);


                    //**CASE StandingOrderHeader."Income Type" OF
                    //**IF StandingOrderHeader."Income Type" = StandingOrderHeader."Income Type"::Periodic THEN BEGIN
                    if StandingOrderHeader."Next Run Date" <= NextRunDate then begin
                        RunBal := AvailableBal;


                        STOlinesname := '';
                        if not StandingOrderHeader."Allow Partial Deduction" then begin
                            if RunBal >= StandingOrderHeader.Amount then begin
                                StandingOrderLines.Reset;
                                StandingOrderLines.SetRange(StandingOrderLines."Document No.", StandingOrderHeader."No.");
                                if StandingOrderLines.Find('-') then begin
                                    repeat

                                        STOlinesname := StandingOrderLines."Destination Account Name";
                                        //MESSAGE('The Lines name is %1',STOlinesname);
                                        if StandingOrderLines."Destination Account Type" = StandingOrderLines."destination account type"::Credit then
                                            Message('Here');

                                        case StandingOrderLines."Destination Account Type" of
                                            StandingOrderLines."destination account type"::Internal, StandingOrderLines."destination account type"::External:
                                                begin

                                                    //MESSAGE('No :%1 Name :%2 Amount :%3',StandingOrderLines."Destination Account No.",StandingOrderLines."Destination Account Name",StandingOrderLines.Amount);

                                                    LineN += 1;
                                                    GenJLine.Init;
                                                    GenJLine."Journal Template Name" := JTemplate;
                                                    GenJLine."Journal Batch Name" := JBatch;
                                                    GenJLine."Line No." := LineN;
                                                    GenJLine."Posting Date" := NextRunDate;
                                                    GenJLine."Document No." := StandingOrderHeader."No.";
                                                    GenJLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                    //GenJLine.VALIDATE(GenJLine."Account No.",StandingOrderLines."Destination Account No.");

                                                    GenSetup.Get;

                                                    //Brought
                                                    case StandingOrderLines."Destination Account Type" of
                                                        StandingOrderLines."destination account type"::External:
                                                            begin
                                                                GenJLine."Account Type" := GenJLine."account type"::"G/L Account";
                                                                GenJLine.Validate(GenJLine."Account No.", GenSetup."External STO Account No.");
                                                            end;
                                                        StandingOrderLines."destination account type"::Internal:
                                                            begin
                                                                GenJLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                                GenJLine.Validate(GenJLine."Account No.", StandingOrderLines."Destination Account No.");
                                                            end;
                                                    end;
                                                    //Brought

                                                    //GenJLine.Description:=PADSTR('Destination:- '+StandingOrderLines."Destination Account No."+'-'+StandingOrderLines."Destination Account Name",50);
                                                    //GenJLine.Description:=PADSTR('Destination:- '+StandingOrderHeader."Source Account No."+'-'+StandingOrderHeader."Source Account Name",50);
                                                    GenJLine.Description := PadStr('STO:-' + Format(StandingOrderHeader."No.") + '-' + Format(StandingOrderHeader."Source Account Name"), 50);
                                                    GenJLine.Validate(GenJLine.Amount, -StandingOrderLines.Amount);
                                                    GenJLine.Validate(GenJLine."Loan No", StandingOrderLines."Loan No.");
                                                    GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                                                    GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                                                    if GenJLine.Amount <> 0 then
                                                        GenJLine.Insert;

                                                    RunBal -= Abs(GenJLine.Amount);
                                                    AmountDedu += Abs(GenJLine.Amount);
                                                    Message('TE1 :%1', AmountDedu);
                                                end;

                                            StandingOrderLines."destination account type"::Credit:
                                                begin



                                                    LoanInterest := 0;
                                                    LoanPrincipal := 0;
                                                    LoanRepayment := 0;
                                                    FilterStartDate := 0D;
                                                    AmountPaid := 0;
                                                    NewSTOAmount := 0;

                                                    LoanApps.Reset;
                                                    LoanApps.SetRange(LoanApps."Loan No.", StandingOrderLines."Loan No.");
                                                    if LoanApps.Find('-') then begin
                                                        LoanApps.CalcFields(LoanApps."Outstanding Interest", LoanApps."Outstanding Bills", LoanApps."Outstanding Balance");

                                                        //check ifany amount received received in the last frequency period //DEnis
                                                        FilterStartDate := CalcDate('<-' + Format(Frequency) + '>', StandingOrderHeader."Next Run Date");

                                                        CLEntry.Reset;
                                                        CLEntry.SetRange("Loan No", LoanApps."Loan No.");
                                                        CLEntry.SetFilter("Posting Date", '%1..%2', FilterStartDate, StandingOrderHeader."Next Run Date");
                                                        CLEntry.SetRange(Reversed, false);
                                                        if CLEntry.FindFirst then begin
                                                            CLEntry.CalcSums("Credit Amount");
                                                            AmountPaid := CLEntry."Credit Amount";
                                                        end;

                                                        NewSTOAmount := StandingOrderLines.Amount - AmountPaid;
                                                        if NewSTOAmount < 0 then NewSTOAmount := 0;

                                                        LoanPrincipal := StandingOrderLines.Amount;

                                                        if LoanPrincipal > NewSTOAmount then
                                                            LoanPrincipal := NewSTOAmount;

                                                        if LoanApps."Outstanding Interest" > 0 then begin
                                                            LineN += 1;
                                                            GenJLine.Init;
                                                            GenJLine."Journal Template Name" := JTemplate;
                                                            GenJLine."Journal Batch Name" := JBatch;
                                                            GenJLine."Line No." := LineN;
                                                            GenJLine."Posting Date" := NextRunDate;
                                                            GenJLine."Document No." := StandingOrderHeader."No.";
                                                            GenJLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                            GenJLine.Validate(GenJLine."Account No.", StandingOrderLines."Destination Account No.");
                                                            GenJLine.Description := PadStr('Destination:-' + LoanApps."Loan No." + '-' + StandingOrderHeader."Source Account No." + '-' +
                                                                                         Format(GenJLine."transaction type"::"Interest Paid"), 50);

                                                            if LoanApps."Outstanding Interest" > StandingOrderLines.Amount then begin
                                                                LoanInterest := StandingOrderLines.Amount;
                                                                LoanPrincipal := StandingOrderLines.Amount - LoanInterest;
                                                            end else
                                                                LoanInterest := LoanApps."Outstanding Interest";

                                                            if RunBal > LoanInterest then
                                                                GenJLine.Validate(GenJLine.Amount, -LoanInterest)
                                                            else
                                                                GenJLine.Validate(GenJLine.Amount, -RunBal);

                                                            GenJLine.Validate(GenJLine."Loan No", StandingOrderLines."Loan No.");
                                                            GenJLine."Transaction Type" := GenJLine."transaction type"::"Interest Paid";
                                                            GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                                                            GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                                                            if GenJLine.Amount <> 0 then
                                                                GenJLine.Insert;

                                                            RunBal -= Abs(GenJLine.Amount);
                                                            AmountDedu += Abs(GenJLine.Amount);// MESSAGE('TE2 :%1',AmountDedu);
                                                            LoanPrincipal := LoanPrincipal - AmountDedu;
                                                        end;

                                                        if (LoanApps."Outstanding Balance" > 0) and (LoanApps."Outstanding Bills" > 0) then begin
                                                            LineN += 1;
                                                            GenJLine.Init;
                                                            GenJLine."Journal Template Name" := JTemplate;
                                                            GenJLine."Journal Batch Name" := JBatch;
                                                            GenJLine."Line No." := LineN;
                                                            GenJLine."Posting Date" := NextRunDate;
                                                            GenJLine."Document No." := StandingOrderHeader."No.";
                                                            GenJLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                            GenJLine.Validate(GenJLine."Account No.", StandingOrderLines."Destination Account No.");
                                                            GenJLine.Description := PadStr('Destination:- ' + LoanApps."Loan No." + '-' + StandingOrderHeader."Source Account No." + '-' +
                                                                                         Format(GenJLine."transaction type"::Bills), 50);

                                                            if LoanApps."Outstanding Bills" >= LoanPrincipal then
                                                                LoanRepayment := LoanPrincipal
                                                            else
                                                                LoanRepayment := LoanApps."Outstanding Bills";

                                                            if RunBal >= LoanRepayment then
                                                                GenJLine.Validate(GenJLine.Amount, -LoanRepayment)
                                                            else
                                                                GenJLine.Validate(GenJLine.Amount, -RunBal);

                                                            GenJLine.Validate(GenJLine."Loan No", StandingOrderLines."Loan No.");
                                                            GenJLine."Transaction Type" := GenJLine."transaction type"::Bills;
                                                            if ProductFactory.Get(LoanApps."Loan Product Type") then begin
                                                                GenJLine."Bal. Account Type" := GenJLine."bal. account type"::"G/L Account";
                                                                GenJLine.Validate(GenJLine."Bal. Account No.", ProductFactory."Bill Account Paid");
                                                            end;
                                                            GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                                                            GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                                                            if GenJLine.Amount <> 0 then
                                                                GenJLine.Insert;

                                                            LoanPrincipal := LoanPrincipal - (Abs(GenJLine.Amount));

                                                            LineN += 1;
                                                            GenJLine.Init;
                                                            GenJLine."Journal Template Name" := JTemplate;
                                                            GenJLine."Journal Batch Name" := JBatch;
                                                            GenJLine."Line No." := LineN;
                                                            GenJLine."Posting Date" := NextRunDate;
                                                            GenJLine."Document No." := StandingOrderHeader."No.";
                                                            GenJLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                            GenJLine.Validate(GenJLine."Account No.", StandingOrderLines."Destination Account No.");
                                                            GenJLine.Description := PadStr('Destination:-' + LoanApps."Loan No." + '-' + StandingOrderHeader."Source Account No." + '-' +
                                                                                         Format(GenJLine."transaction type"::Repayment), 50);

                                                            if LoanApps."Outstanding Bills" >= LoanPrincipal then
                                                                LoanRepayment := LoanPrincipal
                                                            else
                                                                LoanRepayment := LoanApps."Outstanding Bills";

                                                            if RunBal >= LoanRepayment then
                                                                GenJLine.Validate(GenJLine.Amount, -LoanRepayment)
                                                            else
                                                                GenJLine.Validate(GenJLine.Amount, -RunBal);

                                                            GenJLine.Validate(GenJLine."Loan No", StandingOrderLines."Loan No.");
                                                            GenJLine."Transaction Type" := GenJLine."transaction type"::Repayment;
                                                            GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                                                            GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                                                            if GenJLine.Amount <> 0 then
                                                                GenJLine.Insert;

                                                            RunBal -= Abs(GenJLine.Amount);
                                                            AmountDedu += Abs(GenJLine.Amount); //MESSAGE('TE3 :%1',AmountDedu);

                                                            LoanPrincipal := LoanPrincipal - (Abs(GenJLine.Amount));

                                                        end;
                                                    end;
                                                end;
                                        end;
                                    until StandingOrderLines.Next = 0;
                                end;
                                //********************************************************************************************************************************************************

                                SendSMS.SendSms(Sourcetype::"Status Order", MobNo, Text0001 + Format(StandingOrderHeader.Amount) + Text0003
                                + Format(Today) + ' ' + Format(Time) + ' ' + COMPANYNAME, StandingOrderHeader."No.", StandingOrderHeader."No.", false);
                                //ERROR('TEST1');
                            end;
                        end; //Non Partial

                        if StandingOrderHeader."Allow Partial Deduction" then begin //Partial Deduction
                            StandingOrderLines.Reset;
                            StandingOrderLines.SetRange(StandingOrderLines."Document No.", StandingOrderHeader."No.");
                            if StandingOrderLines.Find('-') then begin
                                repeat
                                    STOlinesname := StandingOrderLines."Destination Account Name";
                                    //MESSAGE('The Lines name is %1',STOlinesname);
                                    case StandingOrderLines."Destination Account Type" of
                                        StandingOrderLines."destination account type"::Internal, StandingOrderLines."destination account type"::External:
                                            begin
                                                LineN += 1;
                                                GenJLine.Init;
                                                GenJLine."Journal Template Name" := JTemplate;
                                                GenJLine."Journal Batch Name" := JBatch;
                                                GenJLine."Line No." := LineN;
                                                GenJLine."Posting Date" := NextRunDate;
                                                GenJLine."Document No." := StandingOrderHeader."No.";
                                                GenJLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                GenJLine.Validate(GenJLine."Account No.", StandingOrderLines."Destination Account No.");
                                                //GenJLine.Description:=PADSTR('Destination:- '+StandingOrderHeader."Source Account No."+'-'+StandingOrderHeader."Source Account Name",50);
                                                GenJLine.Description := PadStr('STO:-' + Format(StandingOrderHeader."No.") + '-' + Format(StandingOrderHeader."Source Account Name"), 50);
                                                if RunBal >= StandingOrderLines.Amount then
                                                    GenJLine.Validate(GenJLine.Amount, -StandingOrderLines.Amount)
                                                else
                                                    GenJLine.Validate(GenJLine.Amount, -RunBal);

                                                GenJLine.Validate(GenJLine."Loan No", StandingOrderLines."Loan No.");
                                                GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                                                GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                                                if GenJLine.Amount <> 0 then
                                                    GenJLine.Insert;

                                                RunBal -= Abs(GenJLine.Amount);
                                                AmountDedu += Abs(GenJLine.Amount); //MESSAGE('TE5 :%1',AmountDedu);
                                            end;

                                        StandingOrderLines."destination account type"::Credit:
                                            begin

                                                LoanInterest := 0;
                                                LoanPrincipal := 0;
                                                LoanRepayment := 0;
                                                AmountPaid := 0;
                                                NewSTOAmount := 0;
                                                FilterStartDate := 0D;

                                                LoanApps.Reset;
                                                LoanApps.SetRange(LoanApps."Loan No.", StandingOrderLines."Loan No.");
                                                if LoanApps.Find('-') then begin
                                                    LoanApps.CalcFields(LoanApps."Outstanding Interest", LoanApps."Outstanding Bills", LoanApps."Outstanding Balance");

                                                    //check ifany amount received received in the last frequency period //DEnis
                                                    FilterStartDate := CalcDate('<-' + Format(Frequency) + '>', StandingOrderHeader."Next Run Date");

                                                    CLEntry.Reset;
                                                    CLEntry.SetRange("Loan No", LoanApps."Loan No.");
                                                    CLEntry.SetFilter("Posting Date", '%1..%2', FilterStartDate, StandingOrderHeader."Next Run Date");
                                                    CLEntry.SetRange(Reversed, false);
                                                    if CLEntry.FindFirst then begin
                                                        CLEntry.CalcSums("Credit Amount");
                                                        AmountPaid := CLEntry."Credit Amount";
                                                    end;

                                                    NewSTOAmount := StandingOrderLines.Amount - AmountPaid;
                                                    if NewSTOAmount < 0 then NewSTOAmount := 0;

                                                    LoanPrincipal := StandingOrderLines.Amount;

                                                    if LoanPrincipal > NewSTOAmount then
                                                        LoanPrincipal := NewSTOAmount;

                                                    if LoanApps."Outstanding Interest" > 0 then begin
                                                        LineN += 1;
                                                        GenJLine.Init;
                                                        GenJLine."Journal Template Name" := JTemplate;
                                                        GenJLine."Journal Batch Name" := JBatch;
                                                        GenJLine."Line No." := LineN;
                                                        GenJLine."Posting Date" := NextRunDate;
                                                        GenJLine."Document No." := StandingOrderHeader."No.";
                                                        GenJLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                        GenJLine.Validate(GenJLine."Account No.", StandingOrderLines."Destination Account No.");
                                                        GenJLine.Description := PadStr('Destination:-' + LoanApps."Loan No." + '-' + StandingOrderHeader."Source Account No." + '-' +
                                                                                     Format(GenJLine."transaction type"::"Interest Paid"), 50);

                                                        if LoanApps."Outstanding Interest" > StandingOrderLines.Amount then begin
                                                            LoanInterest := StandingOrderLines.Amount;
                                                            LoanPrincipal := StandingOrderLines.Amount - LoanInterest;
                                                        end else
                                                            LoanInterest := LoanApps."Outstanding Interest";

                                                        if RunBal > LoanInterest then
                                                            GenJLine.Validate(GenJLine.Amount, -LoanInterest)
                                                        else
                                                            GenJLine.Validate(GenJLine.Amount, -RunBal);

                                                        GenJLine.Validate(GenJLine."Loan No", StandingOrderLines."Loan No.");
                                                        GenJLine."Transaction Type" := GenJLine."transaction type"::"Interest Paid";
                                                        GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                                                        GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                                                        if GenJLine.Amount <> 0 then
                                                            GenJLine.Insert;

                                                        RunBal -= Abs(GenJLine.Amount);
                                                        AmountDedu += Abs(GenJLine.Amount); //MESSAGE('TE6 :%1',AmountDedu);
                                                        LoanPrincipal := LoanPrincipal - (Abs(GenJLine.Amount));

                                                    end;

                                                    if (LoanApps."Outstanding Balance" > 0) and (LoanApps."Outstanding Bills" >= 0) then begin
                                                        LineN += 1;
                                                        GenJLine.Init;
                                                        GenJLine."Journal Template Name" := JTemplate;
                                                        GenJLine."Journal Batch Name" := JBatch;
                                                        GenJLine."Line No." := LineN;
                                                        GenJLine."Posting Date" := NextRunDate;
                                                        GenJLine."Document No." := StandingOrderHeader."No.";
                                                        GenJLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                        GenJLine.Validate(GenJLine."Account No.", StandingOrderLines."Destination Account No.");
                                                        GenJLine.Description := PadStr('Destination:- ' + LoanApps."Loan No." + '-' + StandingOrderHeader."Source Account No." + '-' +
                                                                                     Format(GenJLine."transaction type"::Bills), 50);

                                                        /*IF (LoanApps."Outstanding Bills" {+ LoanApps."Outstanding Balance"}) >= LoanPrincipal THEN
                                                          LoanRepayment:= LoanPrincipal
                                                        ELSE
                                                          LoanRepayment:= LoanApps."Outstanding Bills"{+LoanApps."Outstanding Balance"};*/
                                                        if LoanPrincipal > 0 then begin
                                                            if LoanApps."Outstanding Balance" > LoanPrincipal then
                                                                LoanRepayment := LoanPrincipal
                                                            else
                                                                LoanRepayment := LoanApps."Outstanding Balance";
                                                        end;

                                                        if RunBal >= LoanRepayment then
                                                            GenJLine.Validate(GenJLine.Amount, -LoanRepayment)
                                                        else
                                                            GenJLine.Validate(GenJLine.Amount, -RunBal);

                                                        GenJLine.Validate(GenJLine."Loan No", StandingOrderLines."Loan No.");
                                                        GenJLine."Transaction Type" := GenJLine."transaction type"::Bills;
                                                        if ProductFactory.Get(LoanApps."Loan Product Type") then begin
                                                            GenJLine."Bal. Account Type" := GenJLine."bal. account type"::"G/L Account";
                                                            GenJLine.Validate(GenJLine."Bal. Account No.", ProductFactory."Bill Account Paid");
                                                        end;
                                                        GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                                                        GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                                                        if GenJLine.Amount <> 0 then
                                                            GenJLine.Insert;

                                                        LineN += 1;
                                                        GenJLine.Init;
                                                        GenJLine."Journal Template Name" := JTemplate;
                                                        GenJLine."Journal Batch Name" := JBatch;
                                                        GenJLine."Line No." := LineN;
                                                        GenJLine."Posting Date" := NextRunDate;
                                                        GenJLine."Document No." := StandingOrderHeader."No.";
                                                        GenJLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                        GenJLine.Validate(GenJLine."Account No.", StandingOrderLines."Destination Account No.");
                                                        GenJLine.Description := PadStr('Destination:-' + LoanApps."Loan No." + '-' + StandingOrderHeader."Source Account No." + '-' +
                                                                                     Format(GenJLine."transaction type"::Repayment), 50);

                                                        /*IF (LoanApps."Outstanding Bills"+LoanApps."Outstanding Balance") >= LoanPrincipal THEN
                                                          LoanRepayment:= LoanPrincipal
                                                        ELSE
                                                          LoanRepayment:= LoanApps."Outstanding Bills"+LoanApps."Outstanding Balance";*/
                                                        if LoanPrincipal > 0 then begin
                                                            if LoanApps."Outstanding Balance" > LoanPrincipal then
                                                                LoanRepayment := LoanPrincipal
                                                            else
                                                                LoanRepayment := LoanApps."Outstanding Balance";
                                                        end;

                                                        if RunBal >= LoanRepayment then
                                                            GenJLine.Validate(GenJLine.Amount, -LoanRepayment)
                                                        else
                                                            GenJLine.Validate(GenJLine.Amount, -RunBal);

                                                        GenJLine.Validate(GenJLine."Loan No", StandingOrderLines."Loan No.");
                                                        GenJLine."Transaction Type" := GenJLine."transaction type"::Repayment;
                                                        GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                                                        GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                                                        if GenJLine.Amount <> 0 then
                                                            GenJLine.Insert;

                                                        RunBal -= Abs(GenJLine.Amount);
                                                        AmountDedu += Abs(GenJLine.Amount); //MESSAGE('TE7 :%1',AmountDedu);
                                                        LoanPrincipal := LoanPrincipal - (Abs(GenJLine.Amount));
                                                    end;
                                                    /*
                                                    IF (LoanApps."Outstanding Balance" >0) AND (LoanApps."Outstanding Bills" =0) THEN BEGIN
                                                       //PMN
                                                      { LoanRepayment:=0;
                                                        LineN+=1;
                                                        GenJLine.INIT;
                                                        GenJLine."Journal Template Name":=JTemplate;
                                                        GenJLine."Journal Batch Name":=JBatch;
                                                        GenJLine."Line No.":=LineN;
                                                        GenJLine."Posting Date":=NextRunDate;
                                                        GenJLine."Document No.":=StandingOrderHeader."No.";
                                                        GenJLine."Account Type":=StandingOrderLines."Destination Account Type";
                                                        GenJLine.VALIDATE(GenJLine."Account No.",StandingOrderLines."Destination Account No.");
                                                        GenJLine.Description:=PADSTR('Destination:- ACCRUAL'+LoanApps."Loan No."+'-'+StandingOrderHeader."Source Account No."+'-'+
                                                                                     FORMAT(GenJLine."Transaction Type"::Bills),50);
                                                        IF LoanPrincipal>0 THEN BEGIN
                                                        IF LoanApps."Outstanding Balance" > LoanPrincipal THEN
                                                          LoanRepayment:= LoanPrincipal
                                                        ELSE
                                                          LoanRepayment:= LoanApps."Outstanding Balance";
                                                        END;
                                                          //MESSAGE('Bill :%1 PPay :%2 RunBal :%3',LoanRepayment ,LoanPrincipal,Runbal);

                                                        IF RunBal > LoanRepayment THEN
                                                         GenJLine.VALIDATE(GenJLine.Amount,LoanRepayment)
                                                        ELSE
                                                         GenJLine.VALIDATE(GenJLine.Amount,RunBal);

                                                        GenJLine.VALIDATE(GenJLine."Loan No",StandingOrderLines."Loan No.");
                                                        GenJLine."Transaction Type":=GenJLine."Transaction Type"::Bills;
                                                        IF ProductFactory.GET(LoanApps."Loan Product Type") THEN BEGIN
                                                        GenJLine."Bal. Account Type":=GenJLine."Bal. Account Type"::"G/L Account";
                                                        GenJLine.VALIDATE(GenJLine."Bal. Account No.",ProductFactory."Bill Account Paid"); END;
                                                        GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                                                        GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                                                        IF GenJLine.Amount<>0 THEN
                                                        GenJLine.INSERT;}

                                                        {LoanRepayment:=0;
                                                        LineN+=1;
                                                        GenJLine.INIT;
                                                        GenJLine."Journal Template Name":=JTemplate;
                                                        GenJLine."Journal Batch Name":=JBatch;
                                                        GenJLine."Line No.":=LineN;
                                                        GenJLine."Posting Date":=NextRunDate;
                                                        GenJLine."Document No.":=StandingOrderHeader."No.";
                                                        GenJLine."Account Type":=StandingOrderLines."Destination Account Type";
                                                        GenJLine.VALIDATE(GenJLine."Account No.",StandingOrderLines."Destination Account No.");
                                                        GenJLine.Description:=PADSTR('Destination:-'+LoanApps."Loan No."+'-'+StandingOrderHeader."Source Account No."+'-'+
                                                                                     FORMAT(GenJLine."Transaction Type"::Bills),50);
                                                        IF LoanPrincipal>0 THEN BEGIN
                                                          IF LoanApps."Outstanding Balance" > LoanPrincipal THEN
                                                            LoanRepayment:= LoanPrincipal
                                                          ELSE
                                                            LoanRepayment:= LoanApps."Outstanding Balance";
                                                        END;

                                                        IF RunBal > LoanRepayment THEN
                                                         GenJLine.VALIDATE(GenJLine.Amount,-LoanRepayment)
                                                        ELSE
                                                         GenJLine.VALIDATE(GenJLine.Amount,-RunBal);

                                                        GenJLine.VALIDATE(GenJLine."Loan No",StandingOrderLines."Loan No.");
                                                        GenJLine."Transaction Type":=GenJLine."Transaction Type"::Bills;
                                                        IF ProductFactory.GET(LoanApps."Loan Product Type") THEN BEGIN
                                                        GenJLine."Bal. Account Type":=GenJLine."Bal. Account Type"::"G/L Account";
                                                        GenJLine.VALIDATE(GenJLine."Bal. Account No.",ProductFactory."Bill Account Paid"); END;
                                                        GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                                                        GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                                                        IF GenJLine.Amount<>0 THEN
                                                        GenJLine.INSERT;}
                                                         //PMN

                                                        LineN+=1;
                                                        GenJLine.INIT;
                                                        GenJLine."Journal Template Name":=JTemplate;
                                                        GenJLine."Journal Batch Name":=JBatch;
                                                        GenJLine."Line No.":=LineN;
                                                        GenJLine."Posting Date":=NextRunDate;
                                                        GenJLine."Document No.":=StandingOrderHeader."No.";
                                                        GenJLine."Account Type":=StandingOrderLines."Destination Account Type";
                                                        GenJLine.VALIDATE(GenJLine."Account No.",StandingOrderLines."Destination Account No.");
                                                        GenJLine.Description:=PADSTR('Destination:-'+LoanApps."Loan No."+'-'+StandingOrderHeader."Source Account No."+'-'+
                                                                                     FORMAT(GenJLine."Transaction Type"::Repayment),50);
                                                        IF LoanPrincipal>0 THEN BEGIN
                                                          IF LoanApps."Outstanding Balance" > LoanPrincipal THEN
                                                            LoanRepayment:= LoanPrincipal
                                                          ELSE
                                                            LoanRepayment:= LoanApps."Outstanding Balance";
                                                        END;

                                                        IF RunBal > LoanRepayment THEN
                                                         GenJLine.VALIDATE(GenJLine.Amount,-LoanRepayment)
                                                        ELSE
                                                         GenJLine.VALIDATE(GenJLine.Amount,-RunBal);

                                                        GenJLine.VALIDATE(GenJLine."Loan No",StandingOrderLines."Loan No.");
                                                        GenJLine."Transaction Type":=GenJLine."Transaction Type"::Repayment;
                                                        GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",GlobalDim1);
                                                        GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",GlobalDim2);
                                                        IF GenJLine.Amount<>0 THEN
                                                        GenJLine.INSERT;

                                                        RunBal-=ABS(GenJLine.Amount);
                                                        AmountDedu+=ABS(GenJLine.Amount);  //MESSAGE('TE8 :%1',AmountDedu);
                                                        LoanPrincipal:=LoanPrincipal - (ABS(GenJLine.Amount));

                                                        END;*/
                                                end;
                                            end;
                                    end;
                                until StandingOrderLines.Next = 0;
                            end;

                            //send sms on partial
                            if AvailableBal > 0 then begin
                                if StandingOrderHeader.Amount < AvailableBal then begin
                                    Bal := 0;
                                    Bal := StandingOrderHeader.Amount - AvailableBal;

                                    if Account.Get(StandingOrderHeader."Source Account No.") then begin
                                        MobNo := Account."Transactional Mobile No";
                                    end;

                                    SendSMS.SendSms(Sourcetype::"Status Order", MobNo, Text0001 + Format(StandingOrderHeader.Amount) + Text0002 + Format(Bal)
                                    + Format(Today) + ' ' + Format(Time) + ' ' + COMPANYNAME, StandingOrderHeader."No.", StandingOrderHeader."No.", false);
                                    //send sms on partial

                                end else begin

                                    SendSMS.SendSms(Sourcetype::"Status Order", MobNo, Text0001 + Format(StandingOrderHeader.Amount) + Text0003
                                    + Format(Today) + ' ' + Format(Time) + ' ' + COMPANYNAME, StandingOrderHeader."No.", StandingOrderHeader."No.", false); //PMN

                                end; //PMN
                            end;
                            //ERROR('Test2');
                        end; //Partial Deduction

                        //getTransactionCharges(StandingOrderHeader); //MESSAGE('TE9 :%1',AmountDedu);

                        LineN += 1;
                        GenJLine.Init;
                        GenJLine."Journal Template Name" := JTemplate;
                        GenJLine."Journal Batch Name" := JBatch;
                        GenJLine."Line No." := LineN;
                        GenJLine."Posting Date" := NextRunDate;
                        GenJLine."Document No." := StandingOrderHeader."No.";
                        GenJLine."Account Type" := StandingOrderHeader."Source Account Type";
                        GenJLine.Validate(GenJLine."Account No.", StandingOrderHeader."Source Account No.");
                        //GenJLine.Description:=PADSTR('Source:- '+StandingOrderHeader."Source Account No."+'-'+StandingOrderHeader."Source Account Name",50);
                        GenJLine.Description := PadStr('STO:-' + Format(StandingOrderHeader."No.") + '-' + Format(STOlinesname), 50);
                        GenJLine.Validate(GenJLine.Amount, AmountDedu);
                        GenJLine.Validate(GenJLine."Loan No", '');
                        GenJLine."Transaction Type" := GenJLine."transaction type"::" ";
                        GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                        GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                        if GenJLine.Amount <> 0 then
                            GenJLine.Insert;
                    end;  //Next Run Date

                    if AvailableBal < StandingOrderHeader.Amount then begin
                        StandingOrderHeader."Next Run Date" := CalcDate(StandingOrderHeader."Frequency (Months)", StandingOrderHeader."Next Run Date");
                        StandingOrderHeader.Modify;
                    end else begin //PMN
                        StandingOrderHeader."Next Run Date" := CalcDate(StandingOrderHeader."Frequency (Months)", StandingOrderHeader."Next Run Date");
                        StandingOrderHeader.Modify;
                    end;



                    //**END;  //Income Type::Periodic
                    //**END;   //Income Type
                end;    //Savings

                GenJLine.Reset;
                GenJLine.SetRange(GenJLine."Journal Template Name", JTemplate);
                GenJLine.SetRange(GenJLine."Journal Template Name", JBatch);
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJLine);

                //PMN
                //IF StandingOrderHeader."Next Run Date"<=NextRunDate THEN BEGIN
                if not StandingOrderHeader."Allow Partial Deduction" then begin
                    if AvailableBal >= StandingOrderHeader.Amount then begin
                        DeductionStatus := Deductionstatus::Successfull;
                        getTransactionCharges(StandingOrderHeader)
                    end else begin
                        DeductionStatus := Deductionstatus::Failed;
                        getTransactionChargesFailedSTO(StandingOrderHeader);
                        //Send sms on fail
                        if Account.Get(StandingOrderHeader."Source Account No.") then begin
                            MobNo := Account."Transactional Mobile No";
                        end;

                        SendSMS.SendSms(Sourcetype::"Status Order", MobNo, Text0001 + Format(StandingOrderHeader.Amount) + Text0004
                        + Format(Today) + ' ' + Format(Time) + ' ' + COMPANYNAME, StandingOrderHeader."No.", StandingOrderHeader."No.", false);
                        //send sms on fail
                    end;
                end;
                if StandingOrderHeader."Allow Partial Deduction" then begin
                    if AvailableBal >= StandingOrderHeader.Amount then
                        DeductionStatus := Deductionstatus::Successfull
                    else
                        DeductionStatus := Deductionstatus::"Partial Deduction";
                end;

                InitializeStandingOrderRegister('', Today, StandingOrderHeader."No.", '', StandingOrderHeader."Source Account No.", StandingOrderHeader."Source Account Name",
                                                StandingOrderHeader."Member No.", StandingOrderHeader."Payroll/Staff No.", StandingOrderHeader."Allow Partial Deduction",
                                                DeductionStatus, StandingOrderHeader.Amount,/*AvailableBal*/AmountDedu, StandingOrderHeader."Effective/Start Date", StandingOrderHeader."Duration (Months)",
                                                StandingOrderHeader."Frequency (Months)", StandingOrderHeader."End Date", StandingOrderHeader.Description, StandingOrderHeader."Transfered to EFT", false, StandingOrderHeader."No.");

            end;

            trigger OnPostDataItem()
            begin
                Message(SuccessfullyPosted);
            end;

            trigger OnPreDataItem()
            begin
                if NextRunDate = 0D then
                    NextRunDate := Today;

                BankingUserTemplate.Get(UserId);
                JTemplate := BankingUserTemplate."Cashier Journal Template";
                JBatch := BankingUserTemplate."Cashier Journal Batch";
                GenJLine.Reset;
                GenJLine.SetRange(GenJLine."Journal Template Name", JTemplate);
                GenJLine.SetRange(GenJLine."Journal Batch Name", JBatch);
                GenJLine.DeleteAll;
                //MESSAGE('nrd %1',StandingOrderHeader."Income Type");
                StandingOrderHeader.SetFilter("Next Run Date", '<=%1', NextRunDate);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Next Run Date"; NextRunDate)
                {
                    ApplicationArea = All;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        SuccessfullyPosted: label 'Successfully Processed.';
        NextRunDate: Date;
        GeneralSetUp: Record "General Set-Up";
        SavingsAccounts: Record "Savings Accounts";
        GlobalDim1: Code[20];
        GlobalDim2: Code[20];
        ProductFactory: Record "Product Factory";
        TCharges: Decimal;
        AvailableBal: Decimal;
        RunBal: Decimal;
        AmountDedu: Decimal;
        BankingUserTemplate: Record "Banking User Template";
        JTemplate: Code[20];
        JBatch: Code[20];
        LineN: Integer;
        GenJLine: Record "Gen. Journal Line";
        StandingOrderLines: Record "Standing Order Lines";
        LoanApps: Record Loans;
        DeductionStatus: Option " ",Successfull,"Partial Deduction",Failed;
        StandingOrdSRegister: Record "Standing Order Register";
        LoanInterest: Decimal;
        LoanPrincipal: Decimal;
        LoanRepayment: Decimal;
        MobNo: Code[20];
        Account: Record "Savings Accounts";
        SendSMS: Codeunit SendSms;
        Bal: Decimal;
        Text0001: label 'Your standing order of ';
        Text0002: label ' has been effected partially the amount due is ';
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit","Chq Book";
        Text0003: label ' has been effected successfully ';
        Text0004: label ' has been unsuccessful ';
        Text0005: label ' is due to expire on ';
        STOlinesname: Text[80];
        GenSetup: Record "General Set-Up";
        Frequency: DateFormula;
        CLEntry: Record "Credit Ledger Entry";
        FilterStartDate: Date;
        AmountPaid: Decimal;
        NewSTOAmount: Decimal;


    procedure getChargeAmount(StandingOrderHeader: Record "Standing Order Header")
    var
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
    begin
        TCharges := 0;
        TransactionCharges.Reset;
        TransactionCharges.SetRange(TransactionCharges."Transaction Type", StandingOrderHeader."Transaction Type");
        if TransactionCharges.Find('-') then begin
            repeat

                if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) or
                  (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Failed STO Charge") then begin

                    ChargeAmount := 0;
                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" then
                        ChargeAmount := (StandingOrderHeader.Amount * TransactionCharges."Percentage of Amount") * 0.01
                    else
                        ChargeAmount := TransactionCharges."Charge Amount";

                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                        TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                        TariffDetails.Reset;
                        TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                        if TariffDetails.Find('-') then begin
                            repeat
                                if (StandingOrderHeader.Amount >= TariffDetails."Lower Limit") and
                                    (StandingOrderHeader.Amount <= TariffDetails."Upper Limit") then begin
                                    if TariffDetails."Use Percentage" then
                                        ChargeAmount := StandingOrderHeader.Amount * TariffDetails.Percentage * 0.01
                                    else
                                        ChargeAmount := TariffDetails."Charge Amount";
                                end;

                            until TariffDetails.Next = 0;
                        end;
                    end;

                    TChargeAmount += ChargeAmount;
                end;
            until TransactionCharges.Next = 0;
        end;
        TCharges := TChargeAmount;
    end;


    procedure getTransactionCharges(StandingOrderHeader: Record "Standing Order Header")
    var
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        GenSetup: Record "General Set-Up";
    begin
        //*Charges Posting

        GenSetup.Get;

        TCharges := 0;
        TransactionCharges.Reset;
        TransactionCharges.SetRange(TransactionCharges."Transaction Type", StandingOrderHeader."Transaction Type");
        if TransactionCharges.Find('-') then begin
            repeat

                if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) then begin //OR
                                                                                                                                            //(TransactionCharges."Transaction Charge Category"=TransactionCharges."Transaction Charge Category"::"Failed STO Charge") THEN BEGIN

                    ChargeAmount := 0;
                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" then
                        ChargeAmount := (StandingOrderHeader.Amount * TransactionCharges."Percentage of Amount") * 0.01
                    else
                        ChargeAmount := TransactionCharges."Charge Amount";

                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                        TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                        TariffDetails.Reset;
                        TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                        if TariffDetails.Find('-') then begin
                            repeat
                                if (StandingOrderHeader.Amount >= TariffDetails."Lower Limit") and
                                    (StandingOrderHeader.Amount <= TariffDetails."Upper Limit") then begin
                                    if TariffDetails."Use Percentage" then
                                        ChargeAmount := StandingOrderHeader.Amount * TariffDetails.Percentage * 0.01
                                    else
                                        ChargeAmount := TariffDetails."Charge Amount";
                                end;
                            until TariffDetails.Next = 0;
                        end;
                    end;

                    LineN += 1;
                    GenJLine.Init;
                    GenJLine."Journal Template Name" := JTemplate;
                    GenJLine."Journal Batch Name" := JBatch;
                    GenJLine."Line No." := LineN;
                    GenJLine."Posting Date" := Today;
                    GenJLine."Document No." := StandingOrderHeader."No.";
                    GenJLine."External Document No." := StandingOrderHeader."Member No.";
                    GenJLine."Account Type" := StandingOrderHeader."Source Account Type";
                    GenJLine.Validate(GenJLine."Account No.", StandingOrderHeader."Source Account No.");
                    GenJLine.Description := TransactionCharges.Description;
                    GenJLine.Validate(GenJLine.Amount, ChargeAmount);
                    GenJLine."Bal. Account Type" := GenJLine."bal. account type"::"G/L Account";
                    GenJLine.Validate(GenJLine."Bal. Account No.", TransactionCharges."G/L Account");
                    GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                    GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                    if GenJLine.Amount <> 0 then
                        GenJLine.Insert;


                    if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                        (TransactionCharges."Recover Excise Dutys" = true) then begin
                        //Excise
                        LineN += 1;
                        GenJLine.Init;
                        GenJLine."Journal Template Name" := JTemplate;
                        GenJLine."Journal Batch Name" := JBatch;
                        GenJLine."Line No." := LineN;
                        GenJLine."Posting Date" := Today;
                        GenJLine."Document No." := StandingOrderHeader."No.";
                        GenJLine."External Document No." := StandingOrderHeader."Member No.";
                        GenJLine."Account Type" := StandingOrderHeader."Source Account Type";
                        GenJLine.Validate(GenJLine."Account No.", StandingOrderHeader."Source Account No.");
                        GenJLine.Description := 'Excise Duty';//TransactionCharges.Description;
                        GenJLine.Validate(GenJLine.Amount, (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01);
                        GenJLine."Bal. Account Type" := GenJLine."bal. account type"::"G/L Account";
                        GenJLine.Validate(GenJLine."Bal. Account No.", GenSetup."Excise Duty G/L");
                        GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                        GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                        if GenJLine.Amount <> 0 then
                            GenJLine.Insert;
                        //Excise
                    end;
                    TChargeAmount += ChargeAmount;
                end;
            until TransactionCharges.Next = 0;
        end;
        TCharges := TChargeAmount;
    end;


    procedure InitializeStandingOrderRegister(RNo: Code[10]; RDateProcessed: Date; RDocNo: Code[10]; RNoSeries: Code[10]; RSourceAccountNo: Code[20]; RSourceAccountName: Text; RMemberNo: Code[20]; RStaffNo: Code[20]; RPartialDeduction: Boolean; RDeductionStatus: Option " ",Successfull,"Partial Deduction",Failed; RDeductionAmount: Decimal; RAmountDeducted: Decimal; RStartDate: Date; RDuration: DateFormula; RFrequency: DateFormula; REndDate: Date; Rremarks: Text; Reft: Boolean; RTransferEft: Boolean; STONo: Code[20])
    var
        LineNo: Code[10];
        StandingOrdSRegister: Record "Standing Order Register";
    begin
        StandingOrdSRegister.Init;
        StandingOrdSRegister."No." := RNo;
        StandingOrdSRegister."Date Processed" := RDateProcessed;
        StandingOrdSRegister."Document No." := RDocNo;
        StandingOrdSRegister."No. Series" := RNoSeries;
        StandingOrdSRegister."Source Account No." := RSourceAccountNo;
        StandingOrdSRegister."Source Account Name" := RSourceAccountName;
        StandingOrdSRegister."Member No" := RMemberNo;
        StandingOrdSRegister."Staff/Payroll No." := RStaffNo;
        StandingOrdSRegister."Allow Partial Deduction" := RPartialDeduction;
        StandingOrdSRegister."Deduction Status" := RDeductionStatus;
        StandingOrdSRegister.Amount := RDeductionAmount;
        StandingOrdSRegister."Amount Deducted" := RAmountDeducted;
        StandingOrdSRegister."Effective/Start Date" := RStartDate;
        StandingOrdSRegister.Duration := RDuration;
        StandingOrdSRegister.Frequency := RFrequency;
        StandingOrdSRegister."End Date" := REndDate;
        StandingOrdSRegister.Remarks := Rremarks;
        StandingOrdSRegister.EFT := Reft;
        StandingOrdSRegister."Transfered to EFT" := RTransferEft;
        StandingOrdSRegister."Standing Order No." := STONo;
        if StandingOrdSRegister."Amount Deducted" <> 0 then
            StandingOrdSRegister.Insert(true);
    end;


    procedure getTransactionChargesFailedSTO(StandingOrderHeader: Record "Standing Order Header")
    var
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        GenSetup: Record "General Set-Up";
    begin
        //*Charges Posting

        GenSetup.Get;

        TCharges := 0;
        TransactionCharges.Reset;
        TransactionCharges.SetRange(TransactionCharges."Transaction Type", StandingOrderHeader."Transaction Type");
        if TransactionCharges.Find('-') then begin
            repeat

                if /*(TransactionCharges."Transaction Charge Category"=TransactionCharges."Transaction Charge Category"::Normal) OR*/
                (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Failed STO Charge") then begin

                    ChargeAmount := 0;
                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" then
                        ChargeAmount := (StandingOrderHeader.Amount * TransactionCharges."Percentage of Amount") * 0.01
                    else
                        ChargeAmount := TransactionCharges."Charge Amount";

                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                        TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                        TariffDetails.Reset;
                        TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                        if TariffDetails.Find('-') then begin
                            repeat
                                if (StandingOrderHeader.Amount >= TariffDetails."Lower Limit") and
                                    (StandingOrderHeader.Amount <= TariffDetails."Upper Limit") then begin
                                    if TariffDetails."Use Percentage" then
                                        ChargeAmount := StandingOrderHeader.Amount * TariffDetails.Percentage * 0.01
                                    else
                                        ChargeAmount := TariffDetails."Charge Amount";
                                end;
                            until TariffDetails.Next = 0;
                        end;
                    end;

                    LineN += 1;
                    GenJLine.Init;
                    GenJLine."Journal Template Name" := JTemplate;
                    GenJLine."Journal Batch Name" := JBatch;
                    GenJLine."Line No." := LineN;
                    GenJLine."Posting Date" := Today;
                    GenJLine."Document No." := StandingOrderHeader."No.";
                    GenJLine."External Document No." := StandingOrderHeader."Member No.";
                    GenJLine."Account Type" := StandingOrderHeader."Source Account Type";
                    GenJLine.Validate(GenJLine."Account No.", StandingOrderHeader."Source Account No.");
                    GenJLine.Description := TransactionCharges.Description;
                    GenJLine.Validate(GenJLine.Amount, ChargeAmount);
                    GenJLine."Bal. Account Type" := GenJLine."bal. account type"::"G/L Account";
                    GenJLine.Validate(GenJLine."Bal. Account No.", TransactionCharges."G/L Account");
                    GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                    GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                    if GenJLine.Amount <> 0 then
                        GenJLine.Insert;


                    if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                        (TransactionCharges."Recover Excise Dutys" = true) then begin
                        //Excise
                        LineN += 1;
                        GenJLine.Init;
                        GenJLine."Journal Template Name" := JTemplate;
                        GenJLine."Journal Batch Name" := JBatch;
                        GenJLine."Line No." := LineN;
                        GenJLine."Posting Date" := Today;
                        GenJLine."Document No." := StandingOrderHeader."No.";
                        GenJLine."External Document No." := StandingOrderHeader."Member No.";
                        GenJLine."Account Type" := StandingOrderHeader."Source Account Type";
                        GenJLine.Validate(GenJLine."Account No.", StandingOrderHeader."Source Account No.");
                        GenJLine.Description := 'Excise Duty';//TransactionCharges.Description;
                        GenJLine.Validate(GenJLine.Amount, (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01);
                        GenJLine."Bal. Account Type" := GenJLine."bal. account type"::"G/L Account";
                        GenJLine.Validate(GenJLine."Bal. Account No.", GenSetup."Excise Duty G/L");
                        GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
                        GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
                        if GenJLine.Amount <> 0 then
                            GenJLine.Insert;
                        //Excise
                    end;
                    TChargeAmount += ChargeAmount;
                end;
            until TransactionCharges.Next = 0;
        end;
        TCharges := TChargeAmount;

    end;
}
