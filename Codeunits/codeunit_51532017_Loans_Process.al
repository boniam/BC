#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532017 "Loans Process"
{

    trigger OnRun()
    begin
    end;

    var
        AcctNo: Code[20];
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        JBatch: Code[20];
        EndMonth: Date;
        BatchLines: Record "Loan Disbursement Lines";
        LoanApps: Record Loans;
        CustomerRecord: Record Members;
        TopUp: Record "Loans Top up";
        NetTopup: Decimal;
        GenBatch: Record "Gen. Journal Batch";
        TCharges: Decimal;
        LineNo: Integer;
        PaySched: Record "Schedule of Loan Payment";
        PCharges: Record "Loan Product Charges";
        TotalComputedCharges: Decimal;
        TotalCleared: Decimal;
        OtherComms: Decimal;
        OtherCommitments: Record "Other Commitements Clearance";
        Difference: Decimal;
        TotalSched: Decimal;
        RemainingDays: Integer;
        TMonthDays: Integer;
        GenJournalLine: Record "Gen. Journal Line";
        Batches: Record "Loan Disbursement Header";
        TotOffset: Decimal;
        JournalPosting: Codeunit "Journal Posting";
        TransType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,Appraisal;
        AccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee,Savings,Credit;
        BalAccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee,Savings,Credit;
        AccNo: Code[20];
        ShareCapAccNo: Code[20];
        BalAccNo: Code[20];
        Amt: Decimal;
        LoanProcess: Codeunit "Loans Process";
        ProdFac: Record "Product Factory";
        Loans2: Record Loans;
        Text0001: label 'The disbursement will exceed approved amount for loan no. %1';
        Descr: Text;
        GenSetup: Record "General Set-Up";
        Members: Record Members;
        SendSMS: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes";
        JournalPostingSucc: Codeunit po;
        Post: Boolean;
        FirstLoop: Integer;
        NewContr: Decimal;
        Text0002: label 'The amount to disburse must be greater than zero';
        DaysPast: Integer;
        ChargeExtraComms: Boolean;
        Text0003: label 'This member does not have a depoits account : Member No. %1';
        Cust: Record Customer;
        ExcemptCharges: Boolean;
        TariffDetails: Record "Tiered Charges Lines";
        Text0004: label 'This member does not have a share capital account : Member No. %1';
        TotalChargeAmount: Decimal;
        Procesingcharge: Decimal;
        TotalLoanCharge: Decimal;
        ProcchargeExDuty: Decimal;
        InsuranceFundLnAppFeeLnAppFee: Decimal;
        Proccharge2: Decimal;
        TotalAmount: Decimal;
        amt1: Decimal;
        MSACCOLoans: Record "M-SACCO Loans";


    procedure "CreateLoan Account"(MemberNo: Code[20]; ProdType: Code[20]) LoanAcc: Code[20]
    var
        ProdFac: Record "Product Factory";
        Loans: Record Loans;
        Accounts: Record "Credit Accounts";
        Member: Record Members;
    begin

        if ProdFac.Get(ProdType) then begin
            if (ProdFac."Nature of Loan Type" = ProdFac."nature of loan type"::Normal) or (ProdFac."Nature of Loan Type" = ProdFac."nature of loan type"::" ") then begin
                if Confirm('Are you sure you want to create Loan Account', true) = false then
                    exit;
            end;


            AcctNo := ProdFac."Account No. Prefix" + MemberNo + ProdFac."Account No. Suffix";
            if ProdType = 'L17' then begin
                MSACCOLoans.Reset;
                MSACCOLoans.SetFilter("Entry no", '>%1', 0);
                if MSACCOLoans.Find('+') then begin
                    AccNo := AccNo + Format(MSACCOLoans."Entry no");
                end;
            end;
            if Accounts.Get(AcctNo) then
                Error('The account no. %1 for %2 already exists', Accounts."No.", Accounts.Name);


            if Member.Get(MemberNo) then begin

                Accounts.Init;
                Accounts."No." := AcctNo;
                Accounts."Date of Birth" := Member."Date of Birth";
                Accounts.Name := Member."First Name" + ' ' + Member."Second Name" + ' ' + Member."Last Name";
                Accounts.Validate(Accounts.Name);
                Accounts."ID No." := Member."ID No.";
                Accounts."Mobile Phone No" := Member."Mobile Phone No";
                Accounts."Member No." := MemberNo;
                Accounts."Passport No." := Member."Passport No.";
                Accounts."Employer Code" := Member."Employer Code";
                Accounts.Status := Accounts.Status::New;
                Accounts."Account Category" := Member."Account Category";
                Accounts."Date of Birth" := Member."Date of Birth";
                Accounts."Current Address" := Member."Current Address";
                Accounts.City := Member.City;
                Accounts."Phone No." := Member."Phone No.";
                Accounts."Payroll/Staff No./Farm No." := Member."Payroll/Staff No./Farm No.";
                Accounts."Employer Code" := Member."Employer Code";
                Accounts."Post Code" := Member."Post Code";
                Accounts.County := Member.County;
                Accounts."E-Mail" := Member."E-Mail";
                Accounts."Product Type" := ProdFac."Product ID";//*
                Accounts."Product Name" := ProdFac."Product Description";
                Accounts."Customer Posting Group" := ProdFac."Product Posting Group";
                Accounts.Insert(true);
            end;
            exit(AcctNo);
        end;
    end;


    procedure PostLoan(BatchNo: Code[20])
    var
        LoanApp: Record Loans;
        SavAcc: Record "Savings Accounts";
        PeriodicActivities: Codeunit "Periodic Activities";
        ShareCapAcc: Record "Savings Accounts";
        LoanAmount: Decimal;
        PaymentAmount: Decimal;
        TotalPaid: Decimal;
        Installmentss: Decimal;
        PaidAmount: Decimal;
        BalanceAmount: Decimal;
        InsuranceCharged: Decimal;
        InsuranceChargedT: Decimal;
        MemberCategory: Record "Member Category";
        ShareCapitalAcc: Record "Savings Accounts";
        ShareCapRequired: Decimal;
        ShareCapAvail: Decimal;
        "%Amount": Decimal;
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        TotalAmountDep: Decimal;
        LoanCharges: Record "Loan Charges";
        CollateralChargeAmount: Decimal;
        LoanGuarantorsandSecurity: Record "Loan Guarantors and Security";
    begin
        Temp.Get(UserId);
        Jtemplate := Temp."Loans Template";
        JBatch := Temp."Loans Batch";
        if Jtemplate = '' then begin
            Error('Ensure the Loans Template is set up in Banking User Setup');
        end;
        if JBatch = '' then begin
            Error('Ensure the Loans Batch is set up in Banking User Setup')
        end;

        //PRORATED DAYS

        //PRORATED DAYS

        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
        GenJournalLine.SetRange("Journal Batch Name", JBatch);
        GenJournalLine.DeleteAll;

        BatchLines.Reset;
        BatchLines.SetRange(BatchLines.No, BatchNo);
        BatchLines.SetRange(BatchLines.Posted, false);
        if BatchLines.Find('-') then
            repeat
                if LoanApps.Get(BatchLines."Loan No.") then begin
                    FirstLoop := FirstLoop + 1;
                    ChargeExtraComms := false;
                    ExcemptCharges := false;
                    ProdFac.Get(LoanApps."Loan Product Type");

                    if CustomerRecord.Get(LoanApps."Member No.") then begin
                        //Check if excempted from charges
                        if Cust.Get(CustomerRecord."No.") then begin
                            if Cust."Dont Charge Transactions" = true then
                                ExcemptCharges := true;
                        end;


                        if LoanApps.Status <> LoanApps.Status::Approved then
                            Error('Loan status must be Approved for you to post Loan. - ' + LoanApps."Loan No.");

                        if LoanApps."Amount To Disburse" <= 0 then
                            Error(Text0002);

                        DaysPast := 0;
                        EndMonth := CalcDate('-1D', CalcDate('1M', Dmy2date(1, Date2dmy(Today, 2), Date2dmy(Today, 3))));
                        RemainingDays := (EndMonth - Today) + 1;
                        TMonthDays := Date2dmy(EndMonth, 1);

                        //where disbursement day is in the past

                        DaysPast := Today - LoanApps."Disbursement Date";


                        if DaysPast > 1 then
                            RemainingDays := RemainingDays + DaysPast;

                        ///RunningDate:=Batches."Posting Date";

                        //Generate and post Approved Loan Amount
                        if not GenBatch.Get(Jtemplate, JBatch) then begin
                            GenBatch.Init;
                            GenBatch."Journal Template Name" := Jtemplate;
                            GenBatch.Name := JBatch;
                            GenBatch.Insert;
                        end;

                        TopUp.Reset;
                        TopUp.SetRange(TopUp."Loan No.", LoanApps."Loan No.");
                        if TopUp.Find('-') then begin
                            repeat
                                if TopUp."Additional Top Up Commission" = true then
                                    ChargeExtraComms := true;
                            until TopUp.Next = 0;
                        end;

                        GenSetup.Get;

                        AccType := Acctype::Credit;
                        AccNo := LoanApps."Loan Account";
                        TransType := Transtype::Loan;
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := '';
                        Amt := 0;
                        LineNo := LineNo + 10000;
                        Descr := '';
                        Descr := ProdFac."Product Description" + ' ' + 'Loan';
                        Descr := CopyStr(Descr, 1, 50);
                        //Approved amount
                        if LoanApps."Amount To Disburse" > 0 then
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, LoanApps."Amount To Disburse", AccNo, Today, BalAccType,
                          BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);


                        // IF LoanApps."Mode of Disbursement"=LoanApps."Mode of Disbursement"::"Full Disbursement" THEN BEGIN
                        PaySched.Reset;
                        PaySched.SetRange(PaySched."Loan No.", LoanApps."Loan No.");
                        if PaySched.Find('-') then begin
                            repeat
                                if (PaySched."Payment Options" = PaySched."payment options"::"M-PESA") or (PaySched."Payment Options" = PaySched."payment options"::Cheques) then begin

                                    AccNo := '';
                                    Amt := 0;
                                    AccType := Acctype::"Bank Account";
                                    if LoanApps."All Posting through Savings Ac" = true then begin
                                        BalAccType := Balacctype::Savings;
                                        BalAccNo := LoanApps."Disbursement Account No";
                                    end else begin
                                        BalAccType := Balacctype::"G/L Account";
                                        BalAccNo := '';
                                    end;
                                    if PaySched."Payment Options" = PaySched."payment options"::"M-PESA" then
                                        AccNo := Temp."MPESA Disbursement A/c"
                                    else
                                        AccNo := Temp."Cheque Disbursement A/c";
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::Savings;
                                    LineNo := LineNo + 10000;
                                    Descr := '';
                                    Descr := ProdFac."Product Description" + ' ' + 'Loan';
                                    Descr := CopyStr(Descr, 1, 50);
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, -PaySched.Amount, AccNo,
                                    Today, BalAccType, BalAccNo, '', '', '', TransType, '', '', '', 0, '', 0);
                                end;
                            until PaySched.Next = 0;
                        end;

                        if Batches.Get(BatchNo) then begin
                            Batches.CalcFields("Total Amount");
                            if Batches."Disbursement Destination" = Batches."disbursement destination"::Normal then begin
                                AccNo := LoanApps."Disbursement Account No";
                                AccType := Acctype::Savings;
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                LineNo := LineNo + 10000;
                                Descr := '';
                                Descr := ProdFac."Product Description" + ' ' + 'Loan';
                                Descr := CopyStr(Descr, 1, 50);
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, -LoanApps."Amount To Disburse", AccNo,
                                Today, BalAccType, BalAccNo, '', LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, '', '', '', 0, '', 0);

                            end else if Batches."Disbursement Destination" = Batches."disbursement destination"::"Bank Account" then begin
                                Batches.TestField("Cheque No.");
                                Batches.TestField("Disburse Accounts");
                                Batches.CalcFields("Total Amount");
                                AccNo := Batches."Disburse Accounts";
                                AccType := Acctype::"Bank Account";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                LineNo := LineNo + 10000;
                                Descr := '';
                                Descr := ProdFac."Product Description" + ' ' + 'Loan';
                                Descr := CopyStr(Descr, 1, 50);
                                BalAccType := Balacctype::"G/L Account";
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, -Batches."Total Amount", AccNo,
                                Today, BalAccType, BalAccNo, Batches."Cheque No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, '', '', '', 0, '', 0);

                            end else if Batches."Disbursement Destination" = Batches."disbursement destination"::Supplier then begin



                                //Effect special charges
                                GenSetup.TestField("Special Charge on Loans GL");
                                LineNo := LineNo + 10000;
                                AccType := Acctype::"G/L Account";
                                AccNo := GenSetup."Special Charge on Loans GL";
                                Descr := '';
                                Descr := ProdFac."Product Description" + ' ' + 'Charges';
                                Descr := CopyStr(Descr, 1, 50);
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                Amt := Batches."Special Processing Commission" * -1;



                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, Amt, AccNo, Today, BalAccType,
                              BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                                //If excise duty involved
                                GenSetup.TestField("Excise Duty G/L");
                                GenSetup.TestField("Excise Duty (%)");
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Vendor;//"G/L Account";
                                AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                                TransType := Transtype::" ";
                                Descr := '';
                                Descr := ProdFac."Product Description" + ' ' + 'Charges';
                                Descr := CopyStr(Descr, 1, 50);
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := GenSetup."Excise Duty G/L";
                                Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, Amt, AccNo, Today, BalAccType,
                                BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);



                                //Pass to supplier account

                                AccNo := Batches."Disburse Accounts";
                                AccType := Acctype::Vendor;
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                LineNo := LineNo + 10000;
                                Descr := '';
                                Descr := ProdFac."Product Description" + ' ' + 'Loan';
                                Descr := CopyStr(Descr, 1, 50);
                                Amt := Batches."Total Amount" - (Batches."Special Processing Commission" + (Batches."Special Processing Commission" * GenSetup."Excise Duty (%)" * 0.01));
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, -Amt, AccNo,
                                Today, BalAccType, BalAccNo, '', LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, '', '', '', 0, '', 0);

                            end;
                        end;

                        //xxxx
                        PCharges.Reset;
                        PCharges.SetRange(PCharges."Product Code", LoanApps."Loan Product Type");
                        PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::General);
                        if PCharges.Find('-') then begin
                            repeat
                                Installmentss := 0;
                                LoanAmount := 0;
                                PaidAmount := 0;
                                TotalPaid := 0;
                                InsuranceChargedT := 0;
                                //Non Prorate
                                if PCharges.Prorate = PCharges.Prorate::" " then begin
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::"G/L Account";
                                    AccNo := PCharges."Charges G_L Account";
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::Savings;
                                    BalAccNo := LoanApps."Disbursement Account No";
                                    if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") then
                                        Amt := (LoanApps."Approved Amount" * (PCharges.Percentage / 100))
                                    else if PCharges."Charge Method" = PCharges."charge method"::"Flat Amount" then
                                        Amt := PCharges."Charge Amount"
                                    else if PCharges."Charge Method" = PCharges."charge method"::Staggered then begin

                                        PCharges.TestField(PCharges."Staggered Charge Code");

                                        TariffDetails.Reset;
                                        TariffDetails.SetRange(TariffDetails.Code, PCharges."Staggered Charge Code");
                                        if TariffDetails.Find('-') then begin
                                            repeat
                                                if (LoanApps."Approved Amount" >= TariffDetails."Lower Limit") and (LoanApps."Approved Amount" <= TariffDetails."Upper Limit") then begin
                                                    if TariffDetails."Use Percentage" = true then begin
                                                        Amt := LoanApps."Approved Amount" * TariffDetails.Percentage * 0.01;
                                                    end else begin
                                                        Amt := TariffDetails."Charge Amount";
                                                    end;
                                                end;
                                            until TariffDetails.Next = 0;
                                        end;
                                    end;


                                    if Amt < PCharges.Minimum then
                                        Amt := PCharges.Minimum;
                                    if Amt > PCharges.Maximum then
                                        Amt := PCharges.Maximum;

                                    Amt := Amt * -1;

                                    if ExcemptCharges = true then
                                        Amt := 0;

                                    //Loan Prosecing charge Allen Harmonize (Procesingcharge)
                                    Procesingcharge += Amt;

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, CopyStr((PCharges."Charge Description" + '-' + LoanApps."Loan Product Type Name"), 1, 50), Amt, AccNo, Today, BalAccType,
                                  /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                    //end
                                    //If excise duty involved
                                    if PCharges."Effect Excise Duty" = PCharges."effect excise duty"::Yes then begin
                                        GenSetup.TestField("Excise Duty G/L");
                                        GenSetup.TestField("Excise Duty (%)");
                                        LineNo := LineNo + 10000;
                                        AccType := Acctype::Vendor;//"G/L Account";
                                        AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                                        TransType := Transtype::" ";
                                        //BalAccType:=BalAccType::"G/L Account";
                                        BalAccType := Balacctype::Savings;
                                        //BalAccNo :=GenSetup."Excise Duty G/L";
                                        BalAccNo := LoanApps."Disbursement Account No";
                                        Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;

                                        //Excise charge Allen Harmonize (Proccharge)
                                        ProcchargeExDuty += Amt;
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, CopyStr((PCharges."Charge Description" + '-Excise Duty'), 1, 50), Amt, AccNo, Today, Balacctype::"G/L Account",
                                        /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                        LineNo := LineNo + 10000;
                                        //Allen 13/02/2025
                                        /* JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,BalAccType,BatchNo,COPYSTR((PCharges."Charge Description"+'-Excise Duty'),1,50),-Amt,BalAccNo,TODAY,BalAccType::"G/L Account",
                                              {BalAccNo}'', LoanApps."Loan No.",LoanApps."Global Dimension 1 Code",LoanApps."Global Dimension 2 Code",TransType,LoanApps."Loan No.",'','',0,'',0);*/
                                        //End Allen Harmonize (Proccharge)
                                    end;
                                end else if PCharges.Prorate = PCharges.Prorate::Appraisal then begin

                                    //Prorate
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Credit;
                                    AccNo := LoanApps."Loan Account";
                                    TransType := Transtype::Appraisal;
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                    if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") then
                                        Amt := (LoanApps."Approved Amount" * (PCharges.Percentage / 100))
                                    else if PCharges."Charge Method" = PCharges."charge method"::"Flat Amount" then
                                        Amt := PCharges."Charge Amount"
                                    else if PCharges."Charge Method" = PCharges."charge method"::Staggered then begin

                                        PCharges.TestField(PCharges."Staggered Charge Code");

                                        TariffDetails.Reset;
                                        TariffDetails.SetRange(TariffDetails.Code, PCharges."Staggered Charge Code");
                                        if TariffDetails.Find('-') then begin
                                            repeat
                                                if (LoanApps."Approved Amount" >= TariffDetails."Lower Limit") and (LoanApps."Approved Amount" <= TariffDetails."Upper Limit") then begin
                                                    if TariffDetails."Use Percentage" = true then begin
                                                        Amt := LoanApps."Approved Amount" * TariffDetails.Percentage * 0.01;
                                                    end else begin
                                                        Amt := TariffDetails."Charge Amount";
                                                    end;
                                                end;
                                            until TariffDetails.Next = 0;
                                        end;
                                    end;


                                    if Amt < PCharges.Minimum then
                                        Amt := PCharges.Minimum;
                                    if Amt > PCharges.Maximum then
                                        Amt := PCharges.Maximum;

                                    if ExcemptCharges = true then
                                        Amt := 0;

                                    LoanApps."Appraisal Fee" := Amt;
                                    Amt := Amt * -1;
                                    LoanApps.Modify;


                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, CopyStr((PCharges."Charge Description" + '-' + LoanApps."Loan Product Type Name"), 1, 50), Amt, AccNo, Today, BalAccType,
                                    BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Savings;
                                    AccNo := LoanApps."Disbursement Account No";
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';

                                    Amt := Amt * -1;

                                    if ExcemptCharges = true then
                                        Amt := 0;

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, PCharges."Charge Description", Amt, AccNo, Today, BalAccType,
                                    BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                end
                                //kigen
                                else if PCharges.Prorate = PCharges.Prorate::Insurance then begin
                                    //Insurance
                                    Installmentss := ROUND((LoanApps.Installments / 12), 1.0, '>');
                                    LoanAmount := LoanApps."Approved Amount";
                                    PaidAmount += LoanAmount / Installmentss;
                                    TotalPaid := 0;
                                    if Installmentss > 0 then begin
                                        repeat
                                            PaymentAmount := (LoanAmount - TotalPaid);//Installmentss;//ROUND((RateofInterest/100) / (1 - POWER((1 +(RateofInterest/100)),- (Installments))) * (LoanAmount),0.0001,'>');
                                            InsuranceCharged := PCharges.Percentage * PaymentAmount / 100;
                                            Installmentss := Installmentss - 1;
                                            InsuranceChargedT += InsuranceCharged;
                                            TotalPaid += PaidAmount;
                                        until Installmentss = 0;
                                        //  MESSAGE('Paid Amount %1',PaidAmount);
                                        //   MESSAGE('Installmentss %1',Installmentss);
                                        //   MESSAGE('Payment Amount %1',PaymentAmount);
                                    end;
                                    //`MESSAGE(' Loan No. %1, InsuranceCharged %2,InsuranceCharged%3' ,LoanApps."Loan No.",InsuranceCharged,InsuranceChargedT);
                                    //here
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::"G/L Account";
                                    AccNo := PCharges."Charges G_L Account";
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::Savings;
                                    BalAccNo := LoanApps."Disbursement Account No";
                                    if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") then
                                        Amt := InsuranceChargedT//(LoanApps."Approved Amount"*(PCharges.Percentage/100))
                                    else if PCharges."Charge Method" = PCharges."charge method"::"Flat Amount" then
                                        Amt := PCharges."Charge Amount"
                                    else if PCharges."Charge Method" = PCharges."charge method"::Staggered then begin

                                        PCharges.TestField(PCharges."Staggered Charge Code");

                                        TariffDetails.Reset;
                                        TariffDetails.SetRange(TariffDetails.Code, PCharges."Staggered Charge Code");
                                        if TariffDetails.Find('-') then begin
                                            repeat
                                                if (LoanApps."Approved Amount" >= TariffDetails."Lower Limit") and (LoanApps."Approved Amount" <= TariffDetails."Upper Limit") then begin
                                                    if TariffDetails."Use Percentage" = true then begin
                                                        Amt := LoanApps."Approved Amount" * TariffDetails.Percentage * 0.01;
                                                    end else begin
                                                        Amt := TariffDetails."Charge Amount";
                                                    end;
                                                end;
                                            until TariffDetails.Next = 0;
                                        end;
                                    end;


                                    if Amt < PCharges.Minimum then
                                        Amt := PCharges.Minimum;
                                    if Amt > PCharges.Maximum then
                                        Amt := PCharges.Maximum;

                                    Amt := Amt * -1;

                                    if ExcemptCharges = true then
                                        Amt := 0;

                                    //Insurance Fund Allen Harmonize (Proccharge)|Loan Appraisal fee | Loan Appication Fee
                                    InsuranceFundLnAppFeeLnAppFee := InsuranceFundLnAppFeeLnAppFee + Amt;
                                    BalAccType := Balacctype::"G/L Account";

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, CopyStr((PCharges."Charge Description" + '-' + LoanApps."Loan No."), 1, 50), Amt, AccNo, Today, BalAccType,
                                  /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType,/*LoanApps."Loan No."*/'', '', '', 0, '', 0);
                                    //END Insurance Fund Allen Harmonize
                                    //If excise duty involved
                                    if PCharges."Effect Excise Duty" = PCharges."effect excise duty"::Yes then begin
                                        GenSetup.TestField("Excise Duty G/L");
                                        GenSetup.TestField("Excise Duty (%)");
                                        LineNo := LineNo + 10000;
                                        AccType := Acctype::Vendor;//"G/L Account";
                                        AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                                        TransType := Transtype::" ";
                                        BalAccType := Balacctype::"G/L Account";
                                        // BalAccNo :=GenSetup."Excise Duty G/L";
                                        //BalAccType := Balacctype::Savings;
                                        BalAccNo := LoanApps."Disbursement Account No";
                                        Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;
                                        //Excise charge Allen Harmonize (Proccharge)
                                        Proccharge2 := Amt;


                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, CopyStr((PCharges."Charge Description" + '-Excise Duty'), 1, 50), Amt, AccNo, Today, Balacctype::"G/L Account",
                                        /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType,/*LoanApps."Loan No."*/'', '', '', 0, '', 0);
                                        LineNo := LineNo + 10000;
                                        /*Allen 13/01/2025 JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,BalAccType,BatchNo,COPYSTR((PCharges."Charge Description"+'-Excise Duty'),1,50),-Amt,BalAccNo,TODAY,BalAccType::"G/L Account",
                                        {BalAccNo}'', LoanApps."Loan No.",LoanApps."Global Dimension 1 Code",LoanApps."Global Dimension 2 Code",TransType,LoanApps."Loan No.",'','',0,'',0);*/
                                        //End
                                    end;
                                end;

                            until PCharges.Next = 0;

                        end;

                        //Allen 13/01/2024
                        TotalChargeAmount := Proccharge2 + InsuranceFundLnAppFeeLnAppFee + ProcchargeExDuty + Procesingcharge;
                        AccType := Acctype::Savings;
                        AccNo := LoanApps."Disbursement Account No";
                        LineNo := LineNo + 10000;
                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Loan Charges -' + LoanApps."Loan No.", -TotalChargeAmount, AccNo, Today, Balacctype::"G/L Account",
                         /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType,/*LoanApps."Loan No."*/'', '', '', 0, '', 0);

                        //End
                        //xxxx

                        //Boosting comms
                        if Batches."Disbursement Destination" = Batches."disbursement destination"::Normal then begin
                            if (LoanApps."Share Boosted Amount" > 0) and (ProdFac."Appraisal Parameter Type" = ProdFac."appraisal parameter type"::"Long Term") then begin
                                GenSetup.Get;
                                LineNo := LineNo + 10000;
                                AccType := Acctype::"G/L Account";
                                AccNo := GenSetup."Share Boost GL";
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::Savings;
                                BalAccNo := LoanApps."Disbursement Account No";
                                Amt := LoanApps."Share Boosted Amount";


                                if ExcemptCharges = true then
                                    Amt := 0;
                                BalAccType := Balacctype::"G/L Account";
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Share Boosting Comms', -Amt, AccNo, Today, BalAccType,
                              BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                            end;
                            //Deposit/share purchase
                            if (LoanApps."Loan Product Type" = 'L16') or (LoanApps."Loan Product Type" = 'L18')/*LoanApps."Loans - Deposit Purchase">0*/ then begin

                                //debit savings
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Savings;
                                AccNo := LoanApps."Disbursement Account No";
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                if (LoanApps."Loan Product Type" = 'L16') then begin
                                    Amt := LoanApps."Approved Amount" * 0.1;
                                end else if
(LoanApps."Loan Product Type" = 'L18') then begin
                                    Amt := LoanApps."Approved Amount" * 0.05;
                                end;
                                //Amt:=LoanApps."Loans - Deposit Purchase";

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Deposit Purchase', Amt, AccNo, Today, BalAccType,
                              BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                //Credit deposits
                                if (LoanApps."Loan Product Type" = 'L16') or (LoanApps."Loan Product Type" = 'L18')/*)"Boost Deposits"*/ then begin
                                    AccNo := '';
                                    SavAcc.Reset;
                                    SavAcc.SetRange(SavAcc."Member No.", LoanApps."Member No.");
                                    SavAcc.SetRange(SavAcc."Product Category", SavAcc."product category"::"Deposit Contribution");
                                    if SavAcc.Find('-') then
                                        AccNo := SavAcc."No."
                                    else
                                        Error(Text0003, LoanApps."Member No.");

                                    AdviceShares(SavAcc, LoanApps."Loans - Deposit Purchase"); //pmn
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Savings;
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                    if (LoanApps."Loan Product Type" = 'L16') then begin
                                        Amt := LoanApps."Approved Amount" * 0.1;
                                    end else if
(LoanApps."Loan Product Type" = 'L18') then begin
                                        Amt := LoanApps."Approved Amount" * 0.05;
                                    end;//"Loans - Deposit Purchase";



                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Deposit Purchase', -Amt, AccNo, Today, BalAccType,
                                  BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                end;
                                //Credit SHARE CAPITAL
                                if LoanApps."Boost Share Capital" then begin
                                    AccNo := '';
                                    SavAcc.Reset;
                                    SavAcc.SetRange(SavAcc."Member No.", LoanApps."Member No.");
                                    SavAcc.SetRange(SavAcc."Product Category", SavAcc."product category"::"Share Capital");
                                    if SavAcc.Find('-') then
                                        AccNo := SavAcc."No."
                                    else
                                        Error(Text0003, LoanApps."Member No.");

                                    AdviceShares(SavAcc, LoanApps."Loans - Deposit Purchase"); //pmn
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Savings;
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                    Amt := LoanApps."Loans - Deposit Purchase";

                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Share Capital Purchase', -Amt, AccNo, Today, BalAccType,
                                    BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                end;

                                PCharges.Reset;
                                PCharges.SetRange(PCharges."Product Code", LoanApps."Loan Product Type");
                                PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::Boosting);
                                if PCharges.Find('-') then begin
                                    repeat
                                        amt1 := 0;
                                        if (LoanApps."Loan Product Type" = 'L16') then begin
                                            amt1 := LoanApps."Approved Amount" * 0.1;
                                        end else if
  (LoanApps."Loan Product Type" = 'L18') then begin
                                            amt1 := LoanApps."Approved Amount" * 0.05;
                                        end else
                                            amt1 := LoanApps."Loans - Deposit Purchase";
                                        //Non Prorate
                                        if LoanApps."Loans - Deposit Purchase" > 0 then amt1 := LoanApps."Loans - Deposit Purchase";
                                        LineNo := LineNo + 10000;
                                        AccType := Acctype::"G/L Account";
                                        AccNo := PCharges."Charges G_L Account";
                                        TransType := Transtype::" ";
                                        BalAccType := Balacctype::Savings;
                                        BalAccNo := LoanApps."Disbursement Account No";
                                        if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") then
                                            Amt := (/*LoanApps."Loans - Deposit Purchase"*/amt1 * (PCharges.Percentage / 100))
                                        else if PCharges."Charge Method" = PCharges."charge method"::"Flat Amount" then
                                            Amt := PCharges."Charge Amount"
                                        else if PCharges."Charge Method" = PCharges."charge method"::Staggered then begin

                                            PCharges.TestField(PCharges."Staggered Charge Code");

                                            TariffDetails.Reset;
                                            TariffDetails.SetRange(TariffDetails.Code, PCharges."Staggered Charge Code");
                                            if TariffDetails.Find('-') then begin
                                                repeat
                                                    if (/*LoanApps."Loans - Deposit Purchase"*/amt1 >= TariffDetails."Lower Limit") and (/*LoanApps."Loans - Deposit Purchase"*/amt1 <= TariffDetails."Upper Limit") then begin
                                                        if TariffDetails."Use Percentage" = true then begin
                                                            Amt :=/*LoanApps."Loans - Deposit Purchase"*/amt1 * TariffDetails.Percentage * 0.01;
                                                        end else begin
                                                            Amt := TariffDetails."Charge Amount";
                                                        end;
                                                    end;
                                                until TariffDetails.Next = 0;
                                            end;
                                        end;


                                        if Amt < PCharges.Minimum then
                                            Amt := PCharges.Minimum;
                                        if Amt > PCharges.Maximum then
                                            Amt := PCharges.Maximum;

                                        Amt := Amt * -1;

                                        if ExcemptCharges = true then
                                            Amt := 0;
                                        BalAccType := Balacctype::"G/L Account";

                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, PCharges."Charge Description", Amt, AccNo, Today, BalAccType,
                                      BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                                        //If excise duty involved
                                        if PCharges."Effect Excise Duty" = PCharges."effect excise duty"::Yes then begin
                                            GenSetup.TestField("Excise Duty G/L");
                                            GenSetup.TestField("Excise Duty (%)");
                                            LineNo := LineNo + 10000;
                                            AccType := Acctype::Vendor;//"G/L Account";
                                            AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                                                                                          //BalAccNo :=GenSetup."Excise Duty G/L";
                                            TransType := Transtype::" ";
                                            BalAccType := Balacctype::"G/L Account";
                                            BalAccType := Balacctype::Savings;
                                            BalAccNo := LoanApps."Disbursement Account No";
                                            Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;

                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, PCharges."Charge Description", Amt, AccNo, Today, Balacctype::"G/L Account",
                                            /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                            LineNo := LineNo + 10000;
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, BalAccType, BatchNo, CopyStr((PCharges."Charge Description" + '-Excise Duty'), 1, 50), -Amt, BalAccNo, Today, Balacctype::"G/L Account",
                                                  /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                                        end;


                                    until PCharges.Next = 0;

                                end;
                            end;
                            //END OF Deposit/share purchase
                            if ProdFac."Recover Share Capital" = true then begin
                                TotalAmount := 0;
                                "%Amount" := 0;

                                //Members with the required share capital shares
                                AccNo := '';
                                SavAcc.Reset;
                                SavAcc.SetRange(SavAcc."Member No.", LoanApps."Member No.");
                                SavAcc.SetRange(SavAcc."Product Category", SavAcc."product category"::"Share Capital");
                                SavAcc.SetFilter(SavAcc."Balance (LCY)", '<%1', 25000);
                                if SavAcc.Find('-') then begin
                                    SavAcc.CalcFields("Balance (LCY)");


                                    "%Amount" := LoanApps."Approved Amount" * 0.1;
                                    TotalAmount := "%Amount" + SavAcc."Balance (LCY)";
                                    // IF TotalAmount > SavAcc."Balance (LCY)" THEN
                                    if TotalAmount > 25000 then
                                        Amt := 25000 - SavAcc."Balance (LCY)"
                                    else
                                        Amt := "%Amount";

                                    //    IF Amt > "%Amount" THEN
                                    //      Amt:= "%Amount";

                                    if Amt > 0 then begin
                                        AccType := Acctype::Savings;
                                        AccNo := LoanApps."Disbursement Account No";
                                        TransType := Transtype::" ";
                                        BalAccType := Balacctype::"G/L Account";
                                        BalAccNo := '';

                                        LineNo := LineNo + 10000;
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Share Capital Topup', Amt, AccNo, Today, BalAccType,
                                        BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                                        AccNo := SavAcc."No.";
                                        AccType := Acctype::Savings;
                                        TransType := Transtype::" ";
                                        BalAccType := Balacctype::"G/L Account";
                                        BalAccNo := '';

                                        LineNo := LineNo + 10000;
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Share Capital Topup', -Amt, AccNo, Today, BalAccType,
                                          BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                    end;
                                end;
                            end;
                            //recovery of sharecapital
                            if LoanApps."Share Capital Loan" = true
                              then begin
                                //debit savings
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Savings;
                                AccNo := LoanApps."Disbursement Account No";
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                Amt := LoanApps."Approved Amount";

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Share Capital Loan', Amt, AccNo, Today, BalAccType,
                              BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                //Credit deposits
                                //MESSAGE('Amt 1 %1',amt);
                                AccNo := '';
                                ShareCapAcc.Reset;
                                ShareCapAcc.SetRange(ShareCapAcc."Member No.", LoanApps."Member No.");
                                ShareCapAcc.SetRange(ShareCapAcc."Product Category", ShareCapAcc."product category"::"Share Capital");
                                if ShareCapAcc.Find('-') then
                                    AccNo := ShareCapAcc."No."
                                else
                                    Error(Text0004, LoanApps."Member No.");

                                //AdviceShares(SavAcc,LoanApps."Loans - Deposit Purchase");
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Savings;
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                Amt := LoanApps."Approved Amount";



                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Share Capital Loan', -Amt, AccNo, Today, BalAccType,
                              BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                // MESSAGE('Amt 1 %1',amt);
                            end;
                            //NORMAL DISBURSEMENT


                        end;

                        TotalCleared := 0;
                        TopUp.Reset;
                        TopUp.SetRange(TopUp."Loan No.", LoanApps."Loan No.");
                        if TopUp.Find('-') then begin
                            repeat
                                TopUp.Validate(TopUp."Loan Top Up");
                                //Loan repayment
                                TotalCleared := TotalCleared + ROUND(TopUp."Principle Top Up", 0.01, '=') + ROUND(TopUp."Interest Top Up", 0.01, '=');
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Credit;
                                AccNo := TopUp."Loan Account";
                                TransType := Transtype::Repayment;
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                Amt := ROUND(TopUp."Principle Top Up" * -1, 0.01, '=');

                                AdviceLoan(TopUp."Loan Top Up", true);

                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Top up Principle - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                              BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, TopUp."Loan Top Up", '', '', 0, '', 0);

                                //Clear bills
                                if LoanApp.Get(TopUp."Loan Top Up") then begin
                                    if ProdFac.Get(LoanApp."Loan Product Type") then begin
                                        LineNo := LineNo + 10000;
                                        AccType := Acctype::Credit;
                                        AccNo := TopUp."Loan Account";
                                        TransType := Transtype::Bills;
                                        BalAccType := Balacctype::"G/L Account";
                                        BalAccNo := ProdFac."Bill Account Paid";
                                        Amt := TopUp."Outstanding Bill" * -1;


                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Outs. Bill - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                      BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, TopUp."Loan Top Up", '', '', 0, '', 0);
                                    end;
                                end;

                                //Interest
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Credit;
                                AccNo := TopUp."Loan Account";
                                TransType := Transtype::"Interest Paid";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                Amt := ROUND((TopUp."Interest Top Up" + TopUp."Untransfered Interest"), 0.01, '=') * -1;
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Top up Interest - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, TopUp."Loan Top Up", '', '', 0, '', 0);


                                //Top Up charges

                                PCharges.Reset;
                                PCharges.SetRange(PCharges."Product Code", LoanApps."Loan Product Type");
                                PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::"Top up");
                                if PCharges.Find('-') then begin
                                    repeat
                                        PCharges.TestField(PCharges."Charges G_L Account");

                                        LineNo := LineNo + 10000;
                                        AccType := Acctype::"G/L Account";
                                        AccNo := PCharges."Charges G_L Account";
                                        TransType := Transtype::" ";
                                        BalAccType := Balacctype::Savings;
                                        BalAccNo := LoanApps."Disbursement Account No";
                                        if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") and (PCharges."Charging Option" = PCharges."charging option"::"On Approved Amount") then begin
                                            if ChargeExtraComms = true then
                                                Amt := (LoanApps."Approved Amount" * (PCharges.Percentage + PCharges."Additional Charge %") / 100)
                                            else
                                                Amt := (LoanApps."Approved Amount" * (PCharges.Percentage / 100));
                                        end else if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") and (PCharges."Charging Option" = PCharges."charging option"::"On Net Amount") then begin
                                            if ChargeExtraComms = true then
                                                Amt := ((TopUp."Principle Top Up" + TopUp."Interest Top Up") * (PCharges.Percentage + PCharges."Additional Charge %") / 100)
                                            else
                                                Amt := ((TopUp."Principle Top Up" + TopUp."Interest Top Up") * (PCharges.Percentage / 100))
                                        end else
                                            Amt := PCharges."Charge Amount";


                                        if Amt < PCharges.Minimum then
                                            Amt := PCharges.Minimum;

                                        if Amt > PCharges.Maximum then
                                            Amt := PCharges.Maximum;

                                        Amt := Amt * -1;
                                        if ExcemptCharges = true then
                                            Amt := 0;
                                        BalAccType := Balacctype::"G/L Account";

                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, PCharges."Charge Description", Amt, AccNo, Today, BalAccType,
                                      BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                        //If excise duty involved
                                        if PCharges."Effect Excise Duty" = PCharges."effect excise duty"::Yes then begin
                                            GenSetup.TestField("Excise Duty G/L");
                                            GenSetup.TestField("Excise Duty (%)");
                                            LineNo := LineNo + 10000;
                                            AccType := Acctype::Vendor;//"G/L Account";
                                            AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                                            TransType := Transtype::" ";
                                            // BalAccType := Balacctype::Savings;
                                            BalAccType := BalAccType::"G/L Account";
                                            // BalAccNo :=GenSetup."Excise Duty G/L";
                                            BalAccNo := LoanApps."Disbursement Account No";
                                            Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;

                                            /* JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AccType,BatchNo,PCharges."Charge Description",Amt,AccNo,TODAY,BalAccType,
                                             BalAccNo, LoanApps."Loan No.",LoanApps."Global Dimension 1 Code",LoanApps."Global Dimension 2 Code",TransType,LoanApps."Loan No.",'','',0,'',0);
                                             */
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, PCharges."Charge Description", Amt, AccNo, Today, Balacctype::"G/L Account",
                                           /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                            LineNo := LineNo + 10000;
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, BalAccType, BatchNo, CopyStr((PCharges."Charge Description" + '-Excise Duty'), 1, 50), -Amt, BalAccNo, Today, Balacctype::"G/L Account",
                                                  /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);


                                        end;
                                    until PCharges.Next = 0;
                                end;


                            until TopUp.Next = 0;
                        end;

                        //Balancing entry if disbursed via Savings
                        //IF LoanApps."All Posting through Savings Ac"=TRUE THEN BEGIN
                        if TotalCleared > 0 then begin
                            LineNo := LineNo + 10000;
                            AccType := Acctype::Savings;
                            AccNo := LoanApps."Disbursement Account No";
                            TransType := Transtype::" ";
                            BalAccType := Balacctype::"G/L Account";
                            BalAccNo := '';
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Total Loan Offset - ' + LoanApps."Loan No.", TotalCleared, AccNo, Today, BalAccType,
                            BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, TopUp."Loan Top Up", '', '', 0, '', 0);
                        end;

                        OtherComms := 0;
                        //Clearing external debts
                        OtherCommitments.Reset;
                        OtherCommitments.SetRange(OtherCommitments."Loan No.", LoanApps."Loan No.");
                        if OtherCommitments.Find('-') then begin
                            repeat
                                Temp.TestField(Temp."Bankers Cheque Account");

                                TotalCleared := TotalCleared + TopUp."Principle Top Up" + TopUp."Interest Top Up";
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Vendor;
                                AccNo := OtherCommitments."Vendor No.";
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';



                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'External Payments', OtherCommitments.Amount * -1, AccNo, Today, BalAccType,
                              BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, TopUp."Loan Top Up", '', '', 0, '', 0);




                                //Pass entries to balancing account
                                if LoanApps."All Posting through Savings Ac" = true then begin
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Savings;
                                    AccNo := LoanApps."Disbursement Account No";
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';


                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'External Payments', OtherCommitments.Amount, AccNo, Today, BalAccType,
                                  BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, TopUp."Loan Top Up", '', '', 0, '', 0);

                                end;
                                PCharges.Reset;
                                PCharges.SetRange(PCharges."Product Code", LoanApps."Loan Product Type");
                                PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::"External Loan");
                                if PCharges.Find('-') then begin
                                    repeat
                                        PCharges.TestField(PCharges."Charges G_L Account");

                                        LineNo := LineNo + 10000;
                                        AccType := Acctype::"G/L Account";
                                        AccNo := PCharges."Charges G_L Account";
                                        TransType := Transtype::" ";
                                        if LoanApps."All Posting through Savings Ac" = true then begin
                                            BalAccType := Balacctype::Savings;
                                            BalAccNo := LoanApps."Disbursement Account No";
                                        end else begin
                                            BalAccType := Balacctype::"G/L Account";
                                            BalAccNo := '';
                                        end;
                                        if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") then
                                            Amt := (LoanApps."Loans - Deposit Purchase" * (PCharges.Percentage / 100))
                                        else if PCharges."Charge Method" = PCharges."charge method"::"Flat Amount" then
                                            Amt := PCharges."Charge Amount"
                                        else if PCharges."Charge Method" = PCharges."charge method"::Staggered then begin

                                            PCharges.TestField(PCharges."Staggered Charge Code");

                                            TariffDetails.Reset;
                                            TariffDetails.SetRange(TariffDetails.Code, PCharges."Staggered Charge Code");
                                            if TariffDetails.Find('-') then begin
                                                repeat
                                                    if (OtherCommitments.Amount >= TariffDetails."Lower Limit") and (OtherCommitments.Amount <= TariffDetails."Upper Limit") then begin
                                                        if TariffDetails."Use Percentage" = true then begin
                                                            Amt := OtherCommitments.Amount * TariffDetails.Percentage * 0.01;
                                                        end else begin
                                                            Amt := TariffDetails."Charge Amount";
                                                        end;
                                                    end;
                                                until TariffDetails.Next = 0;
                                            end;
                                        end;

                                        if Amt < PCharges.Minimum then
                                            Amt := PCharges.Minimum;

                                        if Amt > PCharges.Maximum then
                                            Amt := PCharges.Maximum;

                                        Amt := Amt * -1;
                                        if ExcemptCharges = true then
                                            Amt := 0;

                                        BalAccType := Balacctype::"G/L Account";

                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, PCharges."Charge Description", Amt, AccNo, Today, BalAccType,
                                      BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                        //If excise duty involved
                                        if PCharges."Effect Excise Duty" = PCharges."effect excise duty"::Yes then begin
                                            GenSetup.TestField("Excise Duty G/L");
                                            GenSetup.TestField("Excise Duty (%)");
                                            LineNo := LineNo + 10000;
                                            AccType := Acctype::Vendor;//"G/L Account";
                                            AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                                            TransType := Transtype::" ";
                                            BalAccType := BalAccType::"G/L Account";
                                            // BalAccNo :=GenSetup."Excise Duty G/L";
                                            // BalAccType := Balacctype::Savings;
                                            BalAccNo := LoanApps."Disbursement Account No";
                                            Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;

                                            /*JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AccType,BatchNo,PCharges."Charge Description",Amt,AccNo,TODAY,BalAccType,
                                            BalAccNo, LoanApps."Loan No.",LoanApps."Global Dimension 1 Code",LoanApps."Global Dimension 2 Code",TransType,LoanApps."Loan No.",'','',0,'',0);
                                            */
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, PCharges."Charge Description", Amt, AccNo, Today, Balacctype::"G/L Account",
                                           /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                            LineNo := LineNo + 10000;
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, BalAccType, BatchNo, CopyStr((PCharges."Charge Description" + '-Excise Duty'), 1, 50), -Amt, BalAccNo, Today, Balacctype::"G/L Account",
                                                  /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);


                                        end;

                                    until PCharges.Next = 0;
                                end;
                            until OtherCommitments.Next = 0;
                        end;


                        //Recover discounting
                        //IF LoanApps."Discounted Amount">0 THEN BEGIN
                        Loans2.Reset;
                        Loans2.SetRange(Loans2."Discounted Loan No.", LoanApps."Loan No.");
                        if Loans2.Find('-') then begin
                            repeat
                                Loans2.CalcFields(Loans2."Outstanding Interest", Loans2."Outstanding Balance");
                                Amt := 0;
                                //Loan repayment

                                LineNo := LineNo + 10000;
                                AccType := Acctype::Credit;
                                AccNo := Loans2."Loan Account";
                                TransType := Transtype::Repayment;
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                Amt := Loans2."Outstanding Balance";


                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Disc. Paid - ' + LoanApps."Loan No.", -Amt, AccNo, Today, BalAccType,
                              BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, Loans2."Loan No.", '', '', 0, '', 0);

                                Amt := 0;

                                //Interest

                                LineNo := LineNo + 10000;
                                AccType := Acctype::Credit;
                                AccNo := Loans2."Loan Account";
                                TransType := Transtype::"Interest Paid";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                Amt := Loans2."Outstanding Interest";
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Disc. Interest - ' + LoanApps."Loan No.", -Amt, AccNo, Today, BalAccType,
                                BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, Loans2."Loan No.", '', '', 0, '', 0);

                                //Deduct from savings
                                if LoanApps."All Posting through Savings Ac" = true then begin

                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Savings;
                                    AccNo := LoanApps."Disbursement Account No";
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Total Disc.Offset - ' + LoanApps."Loan No.", (Loans2."Outstanding Balance" + Loans2."Outstanding Interest"), AccNo, Today, BalAccType,
                                    BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, '', '', '', 0, '', 0);
                                end;
                            until Loans2.Next = 0;

                        end;


                        //Get if interest due is posted on disbursement from setups

                        if ProdFac.Get(LoanApps."Loan Product Type") then begin
                            if ProdFac."Compute Interest Due on Postin" = ProdFac."compute interest due on postin"::"Full Interest" then begin
                                Amt := 0;
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Credit;
                                AccNo := LoanApps."Loan Account";
                                TransType := Transtype::"Interest Due";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := ProdFac."Loan Receivable Account[G/L]";//."Loan Interest Account [G/L]";
                                Amt := LoanApps."Amount To Disburse" * LoanApps.Interest / 12 * 0.01;
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Due - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                            end else if ProdFac."Compute Interest Due on Postin" = ProdFac."compute interest due on postin"::"Pro-rata" then begin
                                //PRORATED DAYS
                                EndMonth := CalcDate('-1D', CalcDate('1M', Dmy2date(1, Date2dmy(Today, 2), Date2dmy(Today, 3))));
                                RemainingDays := DaysPast + (EndMonth - Today) + 1;
                                TMonthDays := Date2dmy(EndMonth, 1);
                                Amt := 0;
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Credit;
                                AccNo := LoanApps."Loan Account";
                                TransType := Transtype::"Interest Due";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := ProdFac."Loan Receivable Account[G/L]";// ."Loan Interest Account [G/L]";
                                Amt := LoanApps."Amount To Disburse" * LoanApps.Interest / 12 * 0.01 * RemainingDays / TMonthDays;
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Due - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                            end else
                                if ProdFac."Compute Interest Due on Postin" = ProdFac."compute interest due on postin"::"Full Period Interest" then begin
                                    Amt := 0;
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Credit;
                                    AccNo := LoanApps."Loan Account";
                                    TransType := Transtype::"Interest Due";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := ProdFac."Loan Receivable Account[G/L]";//."Loan Interest Account [G/L]";
                                    Amt := LoanApps."Amount To Disburse" * LoanApps.Interest / 12 * 0.01 * LoanApps.Installments;
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Due - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                    BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                                end;
                        end;
                        //Loan collateral charge 10%
                        CollateralChargeAmount := 0;
                        LoanGuarantorsandSecurity.Reset;
                        LoanGuarantorsandSecurity.SetRange("Loan No", LoanApps."Loan No.");
                        LoanGuarantorsandSecurity.SetRange("Guarantor Type", LoanGuarantorsandSecurity."guarantor type"::Collateral);
                        if LoanGuarantorsandSecurity.Find('-') then
                            repeat
                                SavAcc.Reset;
                                SavAcc.SetRange("Member No.", LoanApps."Member No.");
                                SavAcc.SetRange("Product Category", SavAcc."product category"::"Deposit Contribution");
                                if SavAcc.FindFirst then begin
                                    GenSetup.Get;
                                    GenSetup.TestField("Loan Collateral Charge %");
                                    Amt := 0;
                                    Amt := LoanApps."Amount To Disburse" * (GenSetup."Loan Collateral Charge %" / 100);
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Savings;
                                    AccNo := LoanApps."Disbursement Account No";
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Loan Collateral Deposit - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                    BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, '', '', '', 0, '', 0);
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Savings;
                                    AccNo := SavAcc."No.";
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Loan Collateral Deposit - ' + LoanApps."Loan No.", -Amt, AccNo, Today, BalAccType,
                                    BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, '', '', '', 0, '', 0);
                                end;
                            until LoanGuarantorsandSecurity.Next = 0;

                        //Charge lumpsum deposit fee last 3M
                        TotalAmountDep := 0;
                        if ProdFac.Get(LoanApps."Loan Product Type") then;
                        if ProdFac."Excempt Lumpsum Fee" = false then begin
                            SavAcc.Reset;
                            SavAcc.SetRange("Member No.", LoanApps."Member No.");
                            SavAcc.SetRange("Product Category", SavAcc."product category"::"Deposit Contribution");
                            if SavAcc.FindFirst then begin
                                SavingsLedgerEntry.Reset;
                                SavingsLedgerEntry.SetRange("Customer No.", SavAcc."No.");
                                SavingsLedgerEntry.SetRange("Posting Date", CalcDate('-3M', Today), Today);
                                if SavingsLedgerEntry.Find('-') then begin
                                    SavingsLedgerEntry.CalcSums("Credit Amount");
                                    TotalAmountDep := SavingsLedgerEntry."Credit Amount";
                                end;
                                GenSetup.Get;
                                GenSetup.TestField("Minimum Deposit Amount");
                                LoanCharges.Reset;
                                LoanCharges.SetRange("Charge Code", '06');
                                if (LoanCharges.FindFirst) and (TotalAmountDep >= GenSetup."Minimum Deposit Amount") then begin
                                    LoanCharges.TestField(Percentage);
                                    LoanCharges.TestField("Charges Account");
                                    Amt := 0;
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Savings;
                                    AccNo := LoanApps."Disbursement Account No";
                                    TransType := Transtype::" ";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := LoanCharges."Charges Account";
                                    Amt := TotalAmountDep * (LoanCharges.Percentage / 100);
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, LoanCharges."Charge Description" + '- ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                    BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);
                                end;
                            end;
                        end;
                        //Charge Upfront and Recover Interest based on members discretion
                        if ProdFac.Get(LoanApps."Loan Product Type") then begin
                            if LoanApps."Charge Upfront Interest" = true then begin
                                //Accrue Interest
                                Amt := 0;
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Credit;
                                AccNo := LoanApps."Loan Account";
                                TransType := Transtype::"Interest Due";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := ProdFac."Loan Receivable Account[G/L]";// ."Loan Interest Account [G/L]";
                                Amt := LoanApps."Amount To Disburse" * (ProdFac."Interest Rate (Min.)" / 12) * 0.01 * LoanApps.Installments;
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Due - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                                //Pay Interest- Credit Interest
                                Amt := 0;
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Credit;
                                AccNo := LoanApps."Loan Account";
                                TransType := Transtype::"Interest Paid";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';//ProdFac."Loan Interest Account [G/L]";
                                Amt := (LoanApps."Amount To Disburse" * (ProdFac."Interest Rate (Min.)" / 12) * 0.01 * LoanApps.Installments) * -1;
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Paid - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                                //Pay Interest- Debit savings account
                                Amt := 0;
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Savings;
                                AccNo := LoanApps."Disbursement Account No";
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';//ProdFac."Loan Interest Account [G/L]";
                                Amt := (LoanApps."Amount To Disburse" * (ProdFac."Interest Rate (Min.)" / 12) * 0.01 * LoanApps.Installments);
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Paid - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType,/*BatchLines."Loan No."*/'', '', '', 0, '', 0);

                            end;
                            //END;
                            //Bill if Upfront Bill
                            if ProdFac."Compute Bills on Posting" = ProdFac."compute bills on posting"::"Full Amount" then begin
                                Amt := 0;
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Credit;
                                AccNo := LoanApps."Loan Account";
                                TransType := Transtype::Bills;
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := ProdFac."Bill Account Paid";
                                Amt := LoanApps."Amount To Disburse";
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Bills' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                            end else
                                if ProdFac."Compute Bills on Posting" = ProdFac."compute bills on posting"::"One Installment" then begin
                                    Amt := 0;
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Credit;
                                    AccNo := LoanApps."Loan Account";
                                    TransType := Transtype::Bills;
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := ProdFac."Bill Account Paid";
                                    Amt := LoanApps.Repayment;//-LoanApps."Loan Interest Repayment";
                                    if Amt > 0 then begin
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Bills' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                        BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);
                                    end;
                                end;

                        end;

                        Members.Get(LoanApps."Member No.");
                        SendSMS.SendSms(Sourcetype::"Loan Posted", Members."Mobile Phone No", 'Your Loan of ' + Format(LoanApps."Approved Amount") + ' ' + 'has been credited to your account.'
                                      + 'Download Lainisha App.Click https://bit.ly/3ooyMEO', LoanApps."Loan No.", LoanApps."Disbursement Account No", false);


                        //Update Monthly contribution based on the product

                        //contractual shares

                        //Check if tiered
                        if ProdFac."Minimum Deposit Tiered" then begin
                            SavAcc.Reset;
                            SavAcc.SetRange("Member No.", LoanApps."Member No.");
                            SavAcc.SetRange("Product Category", SavAcc."product category"::"Deposit Contribution");
                            if SavAcc.Find('-') then begin
                                ProdFac.TestField("Minimum Deposit Tiered Code");
                                TariffDetails.Reset;
                                TariffDetails.SetRange(TariffDetails.Code, ProdFac."Minimum Deposit Tiered Code");
                                if TariffDetails.Find('-') then begin
                                    repeat
                                        if (LoanApps."Approved Amount" >= TariffDetails."Lower Limit") and (LoanApps."Approved Amount" <= TariffDetails."Upper Limit") then begin
                                            if TariffDetails."Use Percentage" = true then begin
                                                NewContr := LoanApps."Approved Amount" * TariffDetails.Percentage * 0.01;
                                            end else begin
                                                NewContr := TariffDetails."Charge Amount";
                                            end;
                                        end;
                                    until TariffDetails.Next = 0;
                                end;
                            end;
                            //Difference
                            if NewContr < ProdFac."Minimum Deposit Contribution" then
                                NewContr := ProdFac."Minimum Deposit Contribution";
                            if SavAcc."Pledge Amount" < NewContr then
                                SavAcc."Pledge Amount" := NewContr;
                            SavAcc.Validate("Pledge Amount");
                            SavAcc.Modify;
                        end;
                    end else begin
                        //Not tiered
                        SavAcc.Reset;
                        SavAcc.SetRange("Member No.", LoanApps."Member No.");
                        SavAcc.SetRange("Product Category", SavAcc."product category"::"Deposit Contribution");
                        if SavAcc.Find('-') then begin
                            if ProdFac."Minimum Dep. Contribution %" > 0 then begin
                                if ProdFac."Minimum Dep. Contribution %" * LoanApps."Approved Amount" * 0.01 > ProdFac."Maximum Deposit Contribution" then
                                    NewContr := ProdFac."Maximum Deposit Contribution"
                                else
                                    NewContr := ProdFac."Minimum Dep. Contribution %" * LoanApps."Approved Amount" * 0.01;
                            end;
                        end;
                        //Difference
                        if NewContr < ProdFac."Minimum Deposit Contribution" then
                            NewContr := ProdFac."Minimum Deposit Contribution";
                        if SavAcc."Pledge Amount" < NewContr then
                            SavAcc."Pledge Amount" := NewContr;
                        SavAcc.Validate("Pledge Amount");
                        SavAcc.Modify;
                    end;

                    //MESSAGE('New Contr %1',NewContr);
                end;





                //block account if

                if GenSetup."Block Account for Ext.  Loan" = true then begin
                    OtherCommitments.Reset;
                    OtherCommitments.SetRange(OtherCommitments."Loan No.", LoanApps."Loan No.");
                    if OtherCommitments.Find('-') then begin
                        if SavAcc.Get(LoanApps."Disbursement Account No") then begin
                            SavAcc.Status := SavAcc.Status::Frozen;
                            SavAcc.Validate(Status);
                            SavAcc.Modify;
                        end;
                    end;

                end;


            until BatchLines.Next = 0;
        //MESSAGE('Temp %1 Batch %2',Jtemplate,JBatch);
        //Post New


        JournalPosting.CompletePosting(Jtemplate, JBatch);// fffffffff

        /* GenJournalLine.RESET;
         GenJournalLine.SETRANGE("Journal Template Name", Jtemplate);
         GenJournalLine.SETRANGE("Journal Batch Name", JBatch);
         IF GenJournalLine.FIND('-') THEN BEGIN
             CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post new", GenJournalLine);
         END;*/

        //Post New
        Post := false;
        Post := JournalPostingSucc.PostedSuccessfully;



        if Post = true then begin
            BatchLines.Reset;
            BatchLines.SetRange(No, BatchNo);
            if BatchLines.Find('-') then begin
                repeat
                    LoanApps.Reset;
                    LoanApps.SetRange("Batch No.", BatchNo);
                    if LoanApps.Find('-') then begin
                        repeat
                            LoanApps.Advice := true;
                            LoanApps."Advice Type" := LoanApps."advice type"::"Fresh Loan";
                            LoanApps.Posted := true;
                            LoanApps."Disbursement Date" := Today;
                            LoanApps.Modify;
                            AdviceLoan(LoanApps."Loan No.", false);
                        until LoanApps.Next = 0;
                    end;
                    BatchLines."Time Posted" := Time;
                    BatchLines."Date Posted" := Today;
                    BatchLines.Posted := true;
                    if Batches.Get(BatchNo) then begin
                        Batches.Posted := true;
                        Batches."Date Posted" := Today;
                        Batches."Time Posted" := Time;
                        Batches."Posted By" := UserId;
                        Batches.Modify;
                    end;
                    BatchLines.Modify;
                until BatchLines.Next = 0;
            end;
        end;

    end;


    procedure ComputeCharges(ApprovedAmt: Decimal; ProdType: Code[20]; LoanNo: Code[20]; CurrValue: Decimal): Decimal
    begin
        GenSetup.Get();
        TotalComputedCharges := 0;
        ChargeExtraComms := false;
        TopUp.Reset;
        TopUp.SetRange(TopUp."Loan No.", LoanNo);
        if TopUp.Find('-') then begin
            repeat
                if TopUp."Additional Top Up Commission" = true then
                    ChargeExtraComms := true;
            until TopUp.Next = 0;
        end;
        PCharges.Reset;
        PCharges.SetRange(PCharges."Product Code", ProdType);
        PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::General);
        if PCharges.Find('-') then begin
            repeat
                if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") then
                    TotalComputedCharges := TotalComputedCharges + (ApprovedAmt * PCharges.Percentage / 100)
                else if PCharges."Charge Method" = PCharges."charge method"::"Flat Amount" then
                    TotalComputedCharges := TotalComputedCharges + PCharges."Charge Amount"
                else if PCharges."Charge Method" = PCharges."charge method"::Staggered then begin

                    PCharges.TestField(PCharges."Staggered Charge Code");

                    TariffDetails.Reset;
                    TariffDetails.SetRange(TariffDetails.Code, PCharges."Staggered Charge Code");
                    if TariffDetails.Find('-') then begin
                        repeat
                            if (ApprovedAmt >= TariffDetails."Lower Limit") and (ApprovedAmt <= TariffDetails."Upper Limit") then begin
                                if TariffDetails."Use Percentage" = true then begin
                                    TotalComputedCharges := TotalComputedCharges + ApprovedAmt * TariffDetails.Percentage * 0.01;
                                end else begin
                                    TotalComputedCharges := TotalComputedCharges + TariffDetails."Charge Amount";
                                end;
                            end;
                        until TariffDetails.Next = 0;
                    end;
                end;
            until PCharges.Next = 0;
        end;

        //MESSAGE('Running Charge general %1',TotalComputedCharges);


        //End of general charges

        TotalCleared := 0;
        //Pass loan clearance principle and interest
        TopUp.Reset;
        TopUp.SetRange(TopUp."Loan No.", LoanNo);
        if TopUp.Find('-') then begin
            repeat
                //TopUp.CALCSUMS(TopUp."Principle Top Up",TopUp."Interest Top Up");
                TotalCleared := TotalCleared + TopUp."Principle Top Up" + TopUp."Interest Top Up";

                PCharges.Reset;
                PCharges.SetRange(PCharges."Product Code", ProdType);
                PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::"Top up");
                if PCharges.Find('-') then begin
                    repeat

                        if (PCharges."Use Percentage" = true) and (PCharges."Charging Option" = PCharges."charging option"::"On Approved Amount") then begin
                            if ChargeExtraComms = true then
                                TotalComputedCharges := TotalComputedCharges + (ApprovedAmt * ((PCharges.Percentage + PCharges."Additional Charge %") / 100))
                            else
                                TotalComputedCharges := TotalComputedCharges + (ApprovedAmt * (PCharges.Percentage / 100))
                        end else if (PCharges."Use Percentage" = true) and (PCharges."Charging Option" = PCharges."charging option"::"On Net Amount") then begin
                            if ChargeExtraComms = true then
                                TotalComputedCharges := TotalComputedCharges + ((TopUp."Principle Top Up" + TopUp."Interest Top Up") * ((PCharges.Percentage + PCharges."Additional Charge %") / 100))
                            else
                                TotalComputedCharges := TotalComputedCharges + ((TopUp."Principle Top Up" + TopUp."Interest Top Up") * (PCharges.Percentage / 100))
                        end else
                            TotalComputedCharges := TotalComputedCharges + PCharges."Charge Amount";
                    // MESSAGE('Running Charge topup %1',TotalComputedCharges);
                    until PCharges.Next = 0;
                end;
            until TopUp.Next = 0;
        end;



        OtherComms := 0;
        //Clearing external debts
        OtherCommitments.Reset;
        OtherCommitments.SetRange(OtherCommitments."Loan No.", LoanNo);
        if OtherCommitments.Find('-') then begin
            repeat
                TotalCleared := TotalCleared + OtherCommitments.Amount;
                //OtherCommitments.CALCSUMS(OtherCommitments.Amount);
                OtherComms := OtherCommitments.Amount;


                PCharges.Reset;
                PCharges.SetRange(PCharges."Product Code", ProdType);
                PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::"External Loan");
                if PCharges.Find('-') then begin
                    repeat
                        if (PCharges."Use Percentage" = true) then begin
                            if ChargeExtraComms = true then
                                TotalComputedCharges := TotalComputedCharges + (OtherCommitments.Amount * ((PCharges.Percentage + PCharges."Additional Charge %") / 100))
                            else
                                TotalComputedCharges := TotalComputedCharges + (OtherCommitments.Amount * (PCharges.Percentage / 100))
                        end else
                            TotalComputedCharges := TotalComputedCharges + OtherCommitments.Amount;
                    //MESSAGE('Running Charge  other comms%1',TotalComputedCharges);
                    until PCharges.Next = 0;

                end;
            until OtherCommitments.Next = 0;
        end;

        LoanApps.Reset;
        LoanApps.SetRange("Loan No.", LoanNo);
        if LoanApps.Find('-') then begin
            LoanApps."Total Charges and Commissions" := TotalComputedCharges;

            if (LoanApps."Appraisal Parameter Type" = LoanApps."appraisal parameter type"::"Long Term") or (LoanApps."Appraisal Parameter Type" = LoanApps."appraisal parameter type"::"Corporate or Business") then
                TotalComputedCharges := TotalComputedCharges + LoanApps."Share Boosted Amount";
            //LoanApps.MODIFY;
        end;
        PaySched.Reset;
        PaySched.SetRange(PaySched."Loan No.", LoanNo);
        if PaySched.Find('-') then begin
            PaySched.CalcSums(PaySched.Amount);
            TotalSched := PaySched.Amount;
        end;

        Difference := ApprovedAmt - (TotalSched + TotalComputedCharges * 0.1 + TotalComputedCharges + TotalCleared + CurrValue);


        //MESSAGE('Apr %1 TotSched %2 TotCompCha %3 OtherComms %4 TotCleared %5',ApprovedAmt,TotalSched,TotalComputedCharges,OtherComms,TotalCleared);
        exit(Difference);
    end;


    procedure PostDiscounting(LoanNo: Code[20]; DiscAmt: Decimal)
    var
        Loans: Record Loans;
        Loan2: Record Loans;
        LoanAcc: Code[20];
        Text0001: label 'The main Loan must be approved before discounting';
        Text0002: label 'There is no product defined for discounting';
        LoanPaymentOptions: Record "Schedule of Loan Payment";
    begin
        if Loans.Get(LoanNo) then begin
            if Loans.Status <> Loans.Status::Approved then
                Error(Text0001);


            //Create account for the loan
            ProdFac.Reset;
            ProdFac.SetRange(ProdFac."Type of Discounting", ProdFac."type of discounting"::"Loan Discounting");
            if ProdFac.Find('-') then begin

                if DiscAmt > 0 then begin
                    Loan2.Init;
                    Loan2."Application Date" := Today;
                    Loan2."Amount To Disburse" := DiscAmt;
                    Loan2."Approval Date" := Today;
                    //Loan2."Approved Amount":=DiscAmt;
                    Loan2."Member Name" := Loans."Member Name";
                    Loan2."Member No." := Loans."Member No.";
                    Loan2."Loan Product Type" := ProdFac."Product ID";
                    Loan2.Validate(Loan2."Loan Product Type");
                    Loan2."Disbursement Account No" := Loans."Disbursement Account No";
                    LoanAcc := '';
                    if Loan2."Loan Account" = '' then begin
                        //Loan2.TESTFIELD(Loans."Member No.",Loans."Loan Product Type");
                        LoanAcc := LoanProcess."CreateLoan Account"(Loans."Member No.", Loan2."Loan Product Type");
                        Loan2."Loan Account" := LoanAcc;
                    end;
                    Loan2."Recommended Amount" := DiscAmt;
                    Loan2."Requested Amount" := DiscAmt;
                    Loan2.Validate(Loan2."Requested Amount");
                    Loan2."Captured By" := UserId;
                    Loan2."Disbursement Date" := Today;
                    Loan2."Discounted Loan No." := Loans."Loan No.";
                    Loan2."Employer Code" := Loans."Employer Code";
                    Loan2."Fully Disbursed" := true;
                    Loan2."Installment Period" := Loans."Installment Period";
                    Loan2.Status := Loan2.Status::Approved;
                    Loan2.Validate(Loan2."Loan No.");
                    Loan2.Insert(true);

                    //Insert total to be posted under loan payment options
                    LoanPaymentOptions.Init;
                    LoanPaymentOptions."Loan No." := Loan2."Loan No.";
                    //LoanPaymentOptions."Payment Options":=LoanPaymentOptions."Payment Options"::;
                    LoanPaymentOptions.Amount := DiscAmt;
                    LoanPaymentOptions.Insert(true);


                    //MESSAGE('Disc Loan No. %1',Loan2."Loan No.");
                    LoanProcess.PostSingleLoan(Loan2."Loan No.");

                end;
            end else begin
                Error(Text0002);
            end
        end;
    end;


    procedure PostSingleLoan(LoanNo: Code[20])
    var
        ShareCapAcc: Record "Savings Accounts";
        ShareCapitalBal: Decimal;
    begin

        Temp.Get(UserId);

        Jtemplate := Temp."Loans Template";
        JBatch := Temp."Loans Batch";

        if Jtemplate = '' then begin
            Error('Ensure the Loans Template is set up in Cash Office Setup');
        end;
        if JBatch = '' then begin
            Error('Ensure the Loans Batch is set up in the Cash Office Setup')
        end;

        //PRORATED DAYS


        EndMonth := CalcDate('-1D', CalcDate('1M', Dmy2date(1, Date2dmy(Today, 2), Date2dmy(Today, 3))));
        RemainingDays := (EndMonth - Today) + 1;
        TMonthDays := Date2dmy(EndMonth, 1);
        //PRORATED DAYS

        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
        GenJournalLine.SetRange("Journal Batch Name", JBatch);
        GenJournalLine.DeleteAll;



        if LoanApps.Get(LoanNo) then begin

            GenSetup.Get;
            if CustomerRecord.Get(LoanApps."Member No.") then begin

                if LoanApps.Status <> LoanApps.Status::Approved then
                    Error('Loan status must be Approved for you to post Loan. - ' + LoanApps."Loan No.");


                ///RunningDate:=Batches."Posting Date";

                //Generate and post Approved Loan Amount
                if not GenBatch.Get(Jtemplate, JBatch) then begin
                    GenBatch.Init;
                    GenBatch."Journal Template Name" := Jtemplate;
                    GenBatch.Name := JBatch;
                    GenBatch.Insert;
                end;

                AccType := Acctype::Credit;
                AccNo := LoanApps."Loan Account";
                TransType := Transtype::Loan;
                BalAccType := Balacctype::"G/L Account";
                BalAccNo := '';
                Amt := 0;
                LineNo := LineNo + 10000;
                Descr := '';
                Descr := ProdFac."Product Description" + ' ' + 'Loan';
                Descr := CopyStr(Descr, 1, 50);
                //Approved amount
                if LoanApps."Approved Amount" > 0 then begin
                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, Descr, LoanApps."Amount To Disburse", AccNo, Today, BalAccType,
                  BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                end;
                if LoanApps."Mode of Disbursement" = LoanApps."mode of disbursement"::"Full Disbursement" then begin
                    PaySched.Reset;
                    PaySched.SetRange(PaySched."Loan No.", LoanApps."Loan No.");
                    if PaySched.Find('-') then begin
                        repeat
                            if (PaySched."Payment Options" = PaySched."payment options"::"M-PESA") or (PaySched."Payment Options" = PaySched."payment options"::"M-PESA") then begin
                                AccNo := '';
                                Amt := 0;
                                AccType := Acctype::"Bank Account";
                                if LoanApps."All Posting through Savings Ac" = true then begin
                                    BalAccType := Balacctype::Savings;
                                    BalAccNo := LoanApps."Disbursement Account No";
                                end else begin
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                end;
                                if PaySched."Payment Options" = PaySched."payment options"::"M-PESA" then
                                    AccNo := Temp."MPESA Disbursement A/c"
                                else
                                    AccNo := Temp."Cheque Disbursement A/c";
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::Savings;
                                LineNo := LineNo + 10000;
                                Descr := '';
                                Descr := ProdFac."Product Description" + ' ' + 'Loan';
                                Descr := CopyStr(Descr, 1, 50);
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, Descr, -PaySched.Amount, AccNo,
                                Today, BalAccType, BalAccNo, '', '', '', TransType, '', '', '', 0, '', 0);
                            end else begin
                                AccNo := LoanApps."Disbursement Account No";
                                AccType := Acctype::Savings;
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                LineNo := LineNo + 10000;
                                Descr := '';
                                Descr := ProdFac."Product Description" + ' ' + 'Loan';
                                Descr := CopyStr(Descr, 1, 50);
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, Descr, -LoanApps."Amount To Disburse", AccNo,
                               Today, BalAccType, BalAccNo, '', LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, '', '', '', 0, '', 0);
                            end;
                        until PaySched.Next = 0;
                    end else
                        Error('Payment schedule must be provided');
                end else begin
                    /*Yet to come
                    */



                end;


                PCharges.Reset;
                PCharges.SetRange(PCharges."Product Code", LoanApps."Loan Product Type");
                PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::General);
                if PCharges.Find('-') then begin
                    repeat
                        LineNo := LineNo + 10000;
                        AccType := Acctype::"G/L Account";
                        AccNo := PCharges."Charges G_L Account";
                        TransType := Transtype::" ";
                        BalAccType := Balacctype::Savings;
                        BalAccNo := LoanApps."Disbursement Account No";
                        if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") then
                            Amt := (LoanApps."Approved Amount" * (PCharges.Percentage / 100))
                        else if PCharges."Charge Method" = PCharges."charge method"::"Flat Amount" then
                            Amt := PCharges."Charge Amount"
                        else if PCharges."Charge Method" = PCharges."charge method"::Staggered then begin

                            PCharges.TestField(PCharges."Staggered Charge Code");

                            TariffDetails.Reset;
                            TariffDetails.SetRange(TariffDetails.Code, PCharges."Staggered Charge Code");
                            if TariffDetails.Find('-') then begin
                                repeat
                                    if (LoanApps."Approved Amount" >= TariffDetails."Lower Limit") and (LoanApps."Approved Amount" <= TariffDetails."Upper Limit") then begin
                                        if TariffDetails."Use Percentage" = true then begin
                                            Amt := LoanApps."Approved Amount" * TariffDetails.Percentage * 0.01;
                                        end else begin
                                            Amt := TariffDetails."Charge Amount";
                                        end;
                                    end;
                                until TariffDetails.Next = 0;
                            end;
                        end;


                        if Amt < PCharges.Minimum then
                            Amt := PCharges.Minimum;
                        if Amt > PCharges.Maximum then
                            Amt := PCharges.Maximum;

                        Amt := Amt * -1;



                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, PCharges."Charge Description", Amt, AccNo, Today, BalAccType,
                      BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                        //If excise duty involved
                        if PCharges."Effect Excise Duty" = PCharges."effect excise duty"::Yes then begin
                            GenSetup.TestField("Excise Duty G/L");
                            GenSetup.TestField("Excise Duty (%)");
                            LineNo := LineNo + 10000;
                            AccType := Acctype::Vendor;//"G/L Account";
                            AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                            TransType := Transtype::" ";
                            //BalAccType:=BalAccType::"G/L Account";
                            // BalAccNo :=GenSetup."Excise Duty G/L";
                            BalAccType := Balacctype::Savings;
                            BalAccNo := LoanApps."Disbursement Account No";
                            Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;

                            /*JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AccType,LoanNo,PCharges."Charge Description",Amt,AccNo,TODAY,BalAccType,
                            BalAccNo, LoanApps."Loan No.",LoanApps."Global Dimension 1 Code",LoanApps."Global Dimension 2 Code",TransType,LoanApps."Loan No.",'','',0,'',0);
                            */
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, PCharges."Charge Description", Amt, AccNo, Today, Balacctype::"G/L Account",
                           /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                            LineNo := LineNo + 10000;
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, BalAccType, LoanNo, CopyStr((PCharges."Charge Description" + '-Excise Duty'), 1, 50), -Amt, BalAccNo, Today, Balacctype::"G/L Account",
                                  /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);


                        end;


                    until PCharges.Next = 0;

                end;

                TotalCleared := 0;
                TopUp.Reset;
                TopUp.SetRange(TopUp."Loan No.", LoanApps."Loan No.");
                if TopUp.Find('-') then begin
                    repeat
                        //Loan repayment
                        TotalCleared := TotalCleared + TopUp."Principle Top Up" + TopUp."Interest Top Up";
                        LineNo := LineNo + 10000;
                        AccType := Acctype::Credit;
                        AccNo := TopUp."Loan Account";
                        TransType := Transtype::Repayment;
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := '';

                        AdviceLoan(TopUp."Loan Top Up", true);

                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, 'Top up Principle' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                      BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, TopUp."Loan Top Up", '', '', 0, '', 0);



                        //Interest

                        LineNo := LineNo + 10000;
                        AccType := Acctype::Credit;
                        AccNo := TopUp."Loan Account";
                        TransType := Transtype::"Interest Paid";
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := '';
                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, 'Top up Interest' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                       BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, TopUp."Loan Top Up", '', '', 0, '', 0);

                    until TopUp.Next = 0;

                    //Balancing entry if disbursed via Savings
                    if LoanApps."All Posting through Savings Ac" = true then begin


                        LineNo := LineNo + 10000;
                        AccType := Acctype::Savings;
                        AccNo := LoanApps."Disbursement Account No";
                        TransType := Transtype::" ";
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := '';
                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, 'Total Loan Offset' + LoanApps."Loan No.", TotalCleared, AccNo, Today, BalAccType,
                        BalAccNo, LoanApps."Loan No.", '', '', TransType, TopUp."Loan Top Up", '', '', 0, '', 0);
                    end;

                    PCharges.Reset;
                    PCharges.SetRange(PCharges."Product Code", LoanApps."Loan Product Type");
                    PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::"Top up");
                    if PCharges.Find('-') then begin
                        repeat
                            PCharges.TestField(PCharges."Charges G_L Account");

                            LineNo := LineNo + 10000;
                            AccType := Acctype::"G/L Account";
                            AccNo := PCharges."Charges G_L Account";
                            TransType := Transtype::" ";
                            BalAccType := Balacctype::Savings;
                            BalAccNo := LoanApps."Disbursement Account No";
                            if (PCharges."Use Percentage" = true) and (PCharges."Charging Option" = PCharges."charging option"::"On Approved Amount") then
                                Amt := (LoanApps."Approved Amount" * (PCharges.Percentage / 100))
                            else if (PCharges."Use Percentage" = true) and (PCharges."Charging Option" = PCharges."charging option"::"On Net Amount") then
                                Amt := ((LoanApps."Approved Amount" - TotalCleared) * (PCharges.Percentage / 100))
                            else
                                Amt := PCharges."Charge Amount";
                            if Amt > PCharges.Minimum then
                                Amt := PCharges.Minimum;

                            if Amt > PCharges.Maximum then
                                Amt := PCharges.Maximum;

                            Amt := Amt * -1;


                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, PCharges."Charge Description", Amt, AccNo, Today, BalAccType,
                        BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                            if PCharges."Effect Excise Duty" = PCharges."effect excise duty"::Yes then begin
                                GenSetup.TestField("Excise Duty G/L");
                                GenSetup.TestField("Excise Duty (%)");
                                LineNo := LineNo + 10000;
                                AccType := Acctype::Vendor;//"G/L Account";
                                AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                                TransType := Transtype::" ";
                                // BalAccType:=BalAccType::"G/L Account";
                                // BalAccNo :=GenSetup."Excise Duty G/L";
                                BalAccType := Balacctype::Savings;
                                BalAccNo := LoanApps."Disbursement Account No";
                                Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;

                                /* JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AccType,LoanNo,PCharges."Charge Description",Amt,AccNo,TODAY,BalAccType,
                                 BalAccNo, LoanApps."Loan No.",LoanApps."Global Dimension 1 Code",LoanApps."Global Dimension 2 Code",TransType,LoanApps."Loan No.",'','',0,'',0);
                           */
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, PCharges."Charge Description", Amt, AccNo, Today, Balacctype::"G/L Account",
                                     /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                LineNo := LineNo + 10000;
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, BalAccType, LoanNo, CopyStr((PCharges."Charge Description" + '-Excise Duty'), 1, 50), -Amt, BalAccNo, Today, Balacctype::"G/L Account",
                                      /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);


                            end;


                        until PCharges.Next = 0;
                    end;
                end;




                OtherComms := 0;
                //Clearing external debts
                OtherCommitments.Reset;
                OtherCommitments.SetRange(OtherCommitments."Loan No.", LoanApps."Loan No.");
                if OtherCommitments.Find('-') then begin
                    repeat
                        Temp.TestField(Temp."Bankers Cheque Account");

                        TotalCleared := TotalCleared + TopUp."Principle Top Up" + TopUp."Interest Top Up";
                        LineNo := LineNo + 10000;
                        AccType := Acctype::"Bank Account";
                        AccNo := Temp."Bankers Cheque Account";
                        TransType := Transtype::" ";
                        if LoanApps."All Posting through Savings Ac" = true then begin
                            BalAccType := Balacctype::Savings;
                            BalAccNo := LoanApps."Disbursement Account No";
                        end else begin
                            BalAccType := Balacctype::"G/L Account";
                            BalAccNo := '';
                        end;


                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, 'External Payments', OtherCommitments.Amount * -1, AccNo, Today, BalAccType,
                     BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, TopUp."Loan Top Up", '', '', 0, '', 0);



                        PCharges.Reset;
                        PCharges.SetRange(PCharges."Product Code", LoanApps."Loan Product Type");
                        PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::"External Loan");
                        if PCharges.Find('-') then begin
                            repeat
                                PCharges.TestField(PCharges."Charges G_L Account");

                                LineNo := LineNo + 10000;
                                AccType := Acctype::"G/L Account";
                                AccNo := PCharges."Charges G_L Account";
                                TransType := Transtype::" ";
                                if LoanApps."All Posting through Savings Ac" = true then begin
                                    BalAccType := Balacctype::Savings;
                                    BalAccNo := LoanApps."Disbursement Account No";
                                end else begin
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := '';
                                end;
                                if (PCharges."Use Percentage" = true) then
                                    Amt := (OtherCommitments.Amount * (PCharges.Percentage / 100))
                                else
                                    Amt := OtherCommitments.Amount;

                                if Amt < PCharges.Minimum then
                                    Amt := PCharges.Minimum;

                                if Amt > PCharges.Maximum then
                                    Amt := PCharges.Maximum;

                                Amt := Amt * -1;



                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, PCharges."Charge Description", Amt, AccNo, Today, BalAccType,
                               BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                                if PCharges."Effect Excise Duty" = PCharges."effect excise duty"::Yes then begin
                                    GenSetup.TestField("Excise Duty G/L");
                                    GenSetup.TestField("Excise Duty (%)");
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Vendor;//"G/L Account";
                                    AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                                    TransType := Transtype::" ";
                                    // BalAccType:=BalAccType::"G/L Account";
                                    // BalAccNo :=GenSetup."Excise Duty G/L";
                                    BalAccType := Balacctype::Savings;
                                    BalAccNo := LoanApps."Disbursement Account No";
                                    Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;

                                    /*JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AccType,LoanNo,PCharges."Charge Description",Amt,AccNo,TODAY,BalAccType,
                                    BalAccNo, LoanApps."Loan No.",LoanApps."Global Dimension 1 Code",LoanApps."Global Dimension 2 Code",TransType,LoanApps."Loan No.",'','',0,'',0);
                              */
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, PCharges."Charge Description", Amt, AccNo, Today, Balacctype::"G/L Account",
                                         /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                                    LineNo := LineNo + 10000;
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, BalAccType, LoanNo, CopyStr((PCharges."Charge Description" + '-Excise Duty'), 1, 50), -Amt, BalAccNo, Today, Balacctype::"G/L Account",
                                          /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);


                                end;



                            until PCharges.Next = 0;
                        end;
                    until OtherCommitments.Next = 0;
                end;

                //RECOVER SHARE CAPITAL
                GenSetup.Get();
                PCharges.Reset;
                PCharges.SetRange(PCharges."Product Code", LoanApps."Loan Product Type");
                PCharges.SetRange(PCharges."Charge Type", PCharges."charge type"::"Share Capital");
                if PCharges.Find('-') then begin
                    repeat
                        if (PCharges."Charge Method" = PCharges."charge method"::"% of Amount") then
                            Amt := (LoanApps."Approved Amount" * (PCharges.Percentage / 100))
                        else if PCharges."Charge Method" = PCharges."charge method"::"Flat Amount" then
                            Amt := PCharges."Charge Amount"
                        else if PCharges."Charge Method" = PCharges."charge method"::Staggered then begin
                            PCharges.TestField(PCharges."Staggered Charge Code");
                            TariffDetails.Reset;
                            TariffDetails.SetRange(TariffDetails.Code, PCharges."Staggered Charge Code");
                            if TariffDetails.Find('-') then begin
                                repeat
                                    if (LoanApps."Approved Amount" >= TariffDetails."Lower Limit") and (LoanApps."Approved Amount" <= TariffDetails."Upper Limit") then begin
                                        if TariffDetails."Use Percentage" = true then begin
                                            Amt := LoanApps."Approved Amount" * TariffDetails.Percentage * 0.01;
                                        end else begin
                                            Amt := TariffDetails."Charge Amount";
                                        end;
                                    end;
                                until TariffDetails.Next = 0;
                            end;
                        end;
                        if Amt < PCharges.Minimum then
                            Amt := PCharges.Minimum;
                        if Amt > PCharges.Maximum then
                            Amt := PCharges.Maximum;
                        //CREDIT Share Capital Account
                        AccNo := '';
                        ShareCapAccNo := '';
                        ShareCapitalBal := 0;
                        ShareCapAcc.Reset;
                        ShareCapAcc.SetRange(ShareCapAcc."Member No.", LoanApps."Member No.");
                        ShareCapAcc.SetRange(ShareCapAcc."Product Category", ShareCapAcc."product category"::"Share Capital");
                        if ShareCapAcc.Find('-') then begin
                            ShareCapAcc.CalcFields("Balance (LCY)");
                            ShareCapitalBal := ShareCapAcc."Balance (LCY)";
                            ShareCapAccNo := ShareCapAcc."No."
                        end else
                            Error(Text0004, LoanApps."Member No.");
                        if ShareCapitalBal < GenSetup."Minimum Share Capital" then
                            Amt := GenSetup."Minimum Share Capital" - ShareCapitalBal else
                            Amt := 0;
                        //debit savings
                        LineNo := LineNo + 10000;
                        AccType := Acctype::Savings;//AccType::"G/L Account";
                        AccNo := LoanApps."Disbursement Account No";//PCharges."Charges G_L Account";
                        TransType := Transtype::" ";

                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, PCharges."Charge Description", Amt, AccNo, Today, BalAccType,
                        BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                        //CREDIT SHARE CAPITAL ACCOUNT
                        LineNo := LineNo + 10000;
                        AccType := Acctype::Savings;//AccType::"G/L Account";
                        AccNo := ShareCapAccNo;//LoanApps."Disbursement Account No";//PCharges."Charges G_L Account";
                        TransType := Transtype::" ";
                        Amt := Amt * -1;
                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, PCharges."Charge Description", Amt, AccNo, Today, BalAccType,
                        BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                        //If excise duty involved
                        if PCharges."Effect Excise Duty" = PCharges."effect excise duty"::Yes then begin
                            GenSetup.TestField("Excise Duty G/L");
                            GenSetup.TestField("Excise Duty (%)");
                            LineNo := LineNo + 10000;
                            AccType := Acctype::Vendor;//"G/L Account";
                            AccNo := GenSetup."excise duty vendor No 20%";//'VEND0108';//GenSetup."Excise Duty G/L";
                            TransType := Transtype::" ";
                            //BalAccType:=BalAccType::"G/L Account";
                            //BalAccNo :=GenSetup."Excise Duty G/L";
                            BalAccType := Balacctype::Savings;
                            BalAccNo := LoanApps."Disbursement Account No";
                            Amt := Amt * GenSetup."Excise Duty (%)" * 0.01;

                            /*JournalPosting.PostJournal(Jtemplate,JBatch,LineNo,AccType,LoanNo,PCharges."Charge Description",Amt,AccNo,TODAY,BalAccType,
                            BalAccNo, LoanApps."Loan No.",LoanApps."Global Dimension 1 Code",LoanApps."Global Dimension 2 Code",TransType,LoanApps."Loan No.",'','',0,'',0);
                          */
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, PCharges."Charge Description", Amt, AccNo, Today, Balacctype::"G/L Account",
                             /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                            LineNo := LineNo + 10000;
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, BalAccType, LoanNo, CopyStr((PCharges."Charge Description" + '-Excise Duty'), 1, 50), -Amt, BalAccNo, Today, Balacctype::"G/L Account",
                                  /*BalAccNo*/'', LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                        end;
                    until PCharges.Next = 0;
                end;
                //END OF PCHARGES SHARE CAPITAL

                //recovery of sharecapital for share capital loan
                if LoanApps."Share Capital Loan" = true
                  then begin
                    //debit savings
                    LineNo := LineNo + 10000;
                    AccType := Acctype::Savings;
                    AccNo := LoanApps."Disbursement Account No";
                    TransType := Transtype::" ";
                    BalAccType := Balacctype::"G/L Account";
                    BalAccNo := '';
                    Amt := LoanApps."Approved Amount";

                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, 'Share Capital Loan', Amt, AccNo, Today, BalAccType,
                  BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                    //Credit deposits
                    //MESSAGE('Amt 1 %1',amt);
                    AccNo := '';
                    ShareCapAcc.Reset;
                    ShareCapAcc.SetRange(ShareCapAcc."Member No.", LoanApps."Member No.");
                    ShareCapAcc.SetRange(ShareCapAcc."Product Category", ShareCapAcc."product category"::"Share Capital");
                    if ShareCapAcc.Find('-') then
                        ShareCapAccNo := ShareCapAcc."No."
                    else
                        Error(Text0004, LoanApps."Member No.");
                    //credit share capital
                    //AdviceShares(SavAcc,LoanApps."Loans - Deposit Purchase");
                    LineNo := LineNo + 10000;
                    AccType := Acctype::Savings;
                    TransType := Transtype::" ";
                    AccNo := ShareCapAccNo;
                    BalAccType := Balacctype::"G/L Account";
                    BalAccNo := '';
                    Amt := LoanApps."Approved Amount";

                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanNo, 'Share Capital Loan', -Amt, AccNo, Today, BalAccType,
                  BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);
                    // MESSAGE('Amt 1 %1',amt);
                end;
                //Get if interest due is posted on disbursement from setups

                if ProdFac.Get(LoanApps."Loan Product Type") then begin
                    if ProdFac."Compute Interest Due on Postin" = ProdFac."compute interest due on postin"::"Full Interest" then begin
                        Amt := 0;
                        LineNo := LineNo + 10000;
                        AccType := Acctype::Credit;
                        AccNo := LoanApps."Loan Account";
                        TransType := Transtype::"Interest Due";
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := ProdFac."Loan Receivable Account[G/L]";//."Loan Interest Account [G/L]";
                        Amt := LoanApps."Amount To Disburse" * LoanApps.Interest / 12 * 0.01;
                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanApps."Loan No.", 'Interest Due' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                        BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                    end else if ProdFac."Compute Interest Due on Postin" = ProdFac."compute interest due on postin"::"Pro-rata" then begin
                        //PRORATED DAYS
                        EndMonth := CalcDate('-1D', CalcDate('1M', Dmy2date(1, Date2dmy(Today, 2), Date2dmy(Today, 3))));
                        RemainingDays := DaysPast + (EndMonth - Today) + 1;
                        TMonthDays := Date2dmy(EndMonth, 1);
                        Amt := 0;
                        LineNo := LineNo + 10000;
                        AccType := Acctype::Credit;
                        AccNo := LoanApps."Loan Account";
                        TransType := Transtype::"Interest Due";
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := ProdFac."Loan Receivable Account[G/L]";//."Loan Interest Account [G/L]";
                        Amt := LoanApps."Amount To Disburse" * LoanApps.Interest / 12 * 0.01 * RemainingDays / TMonthDays;
                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanApps."Loan No.", 'Interest Due' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                        BalAccNo, LoanApps."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, LoanApps."Loan No.", '', '', 0, '', 0);

                    end;

                    //Bill if Upfront Bill
                    if ProdFac."Compute Bills on Posting" = ProdFac."compute bills on posting"::"Full Amount" then begin
                        Amt := 0;
                        LineNo := LineNo + 10000;
                        AccType := Acctype::Credit;
                        AccNo := LoanApps."Loan Account";
                        TransType := Transtype::Bills;
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := ProdFac."Bill Account Paid";
                        Amt := LoanApps."Amount To Disburse";
                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanApps."Loan No.", 'Bills' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                        BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                    end else
                        if ProdFac."Compute Bills on Posting" = ProdFac."compute bills on posting"::"One Installment" then begin
                            Amt := 0;
                            LineNo := LineNo + 10000;
                            AccType := Acctype::Credit;
                            AccNo := LoanApps."Loan Account";
                            TransType := Transtype::Bills;
                            BalAccType := Balacctype::"G/L Account";
                            BalAccNo := ProdFac."Bill Account Paid";
                            Amt := LoanApps.Repayment;//-LoanApps."Loan Interest Repayment";
                            if Amt > 0 then begin
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanApps."Loan No.", 'Bills' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);
                            end;
                            //END;

                        end;
                end;

                Members.Get(LoanApps."Member No.");
                SendSMS.SendSms(Sourcetype::"Loan Posted", Members."Mobile Phone No", 'Your Loan of ' + Format(LoanApps."Approved Amount") + ' ' + 'has been credited to your account'
                            , LoanApps."Loan No.", LoanApps."Disbursement Account No", false);



                LoanApps.Advice := true;
                LoanApps."Advice Type" := LoanApps."advice type"::"Fresh Loan";
                LoanApps.Posted := true;
                LoanApps."Disbursement Date" := Today;
                LoanApps.Modify;

                AdviceLoan(LoanApps."Loan No.", true);

            end;
        end;

        //Post New
        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
        GenJournalLine.SetRange("Journal Batch Name", JBatch);
        if GenJournalLine.Find('-') then begin
            Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJournalLine);
        end;

        Message('Batch posted successfully.');

    end;


    procedure "PostLoan Subsequent Disbursements"(BatchNo: Code[20])
    var
        PartialDisb: Record "Partial Disbursement Schedule";
    begin

        Temp.Get(UserId);

        Jtemplate := Temp."Loans Template";
        JBatch := Temp."Loans Batch";

        if Jtemplate = '' then begin
            Error('Ensure the Loans Template is set up in Cash Office Setup');
        end;
        if JBatch = '' then begin
            Error('Ensure the Loans Batch is set up in the Cash Office Setup')
        end;

        //PRORATED DAYS


        EndMonth := CalcDate('-1D', CalcDate('1M', Dmy2date(1, Date2dmy(Today, 2), Date2dmy(Today, 3))));
        RemainingDays := (EndMonth - Today) + 1;
        TMonthDays := Date2dmy(EndMonth, 1);
        //PRORATED DAYS

        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
        GenJournalLine.SetRange("Journal Batch Name", JBatch);
        GenJournalLine.DeleteAll;



        BatchLines.Reset;
        BatchLines.SetRange(BatchLines.No, BatchNo);
        BatchLines.SetRange(BatchLines.Posted, false);
        if BatchLines.Find('-') then
            repeat
                if LoanApps.Get(BatchLines."Loan No.") then begin

                    if CustomerRecord.Get(LoanApps."Member No.") then begin

                        if LoanApps.Posted = false then
                            Error('Loan status must be posted for you to process this. - ' + LoanApps."Loan No.");




                        ///RunningDate:=Batches."Posting Date";

                        //Generate and post Approved Loan Amount
                        if not GenBatch.Get(Jtemplate, JBatch) then begin
                            GenBatch.Init;
                            GenBatch."Journal Template Name" := Jtemplate;
                            GenBatch.Name := JBatch;
                            GenBatch.Insert;
                        end;

                        //Check that loan not fully disburses
                        LoanApps.CalcFields(LoanApps."Total Disbursed", LoanApps."Outstanding Interest");
                        //MESSAGE(FORMAT(LoanApps."Total Disbursed"));
                        if LoanApps."Total Disbursed" + BatchLines."Disbursement Amount" > (LoanApps."Approved Amount" + LoanApps."Outstanding Interest") then
                            Error(Text0001, LoanApps."Loan No.");


                        AccType := Acctype::Credit;
                        AccNo := LoanApps."Loan Account";
                        TransType := Transtype::Loan;
                        BalAccType := Balacctype::"G/L Account";
                        BalAccNo := '';
                        Amt := 0;
                        LineNo := LineNo + 10000;
                        Descr := '';
                        Descr := ProdFac."Product Description" + ' ' + 'Subsequent Loan';
                        Descr := CopyStr(Descr, 1, 50);

                        //Approved amount
                        if BatchLines."Disbursement Amount" > 0 then
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, BatchLines."Disbursement Amount", AccNo, Today, BalAccType,
                          BalAccNo, LoanApps."Loan No.", '', '', TransType, LoanApps."Loan No.", '', '', 0, '', 0);


                        PartialDisb.Reset;
                        PartialDisb.SetRange(PartialDisb."Loan No.", BatchLines."Loan No.");
                        PartialDisb.SetRange(PartialDisb."Entry No", BatchLines."Disbursement Serial - PD");
                        if PartialDisb.Find('-') then begin
                            if (PartialDisb."Disbursement Destination" = PartialDisb."disbursement destination"::Cheque) or (PartialDisb."Disbursement Destination" = PartialDisb."disbursement destination"::MPesa) then begin


                                AccNo := '';
                                Amt := 0;
                                AccType := Acctype::"Bank Account";

                                if PartialDisb."Disbursement Destination" = PartialDisb."disbursement destination"::MPesa then
                                    AccNo := Temp."MPESA Disbursement A/c"
                                else
                                    AccNo := Temp."Cheque Disbursement A/c";
                                TransType := Transtype::" ";
                                LineNo := LineNo + 10000;
                                Descr := '';
                                Descr := ProdFac."Product Description" + ' ' + 'Subsequent Loan';
                                Descr := CopyStr(Descr, 1, 50);
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, -PartialDisb.Amount, AccNo,
                                Today, BalAccType, BalAccNo, '', '', '', TransType, '', '', '', 0, '', 0);
                                //Get if interest due is posted on disbursement from setups

                                if ProdFac.Get(LoanApps."Loan Product Type") then begin
                                    if ProdFac."Compute Interest Due on Postin" = ProdFac."compute interest due on postin"::"Full Interest" then begin
                                        Amt := 0;
                                        LineNo := LineNo + 10000;
                                        AccType := Acctype::Credit;
                                        AccNo := LoanApps."Loan Account";
                                        TransType := Transtype::"Interest Due";
                                        BalAccType := Balacctype::"G/L Account";
                                        BalAccNo := ProdFac."Loan Receivable Account[G/L]";//."Loan Interest Account [G/L]";
                                        Amt := LoanApps."Amount To Disburse" * LoanApps.Interest / 12 * 0.01;
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Due - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                        BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                                    end else if ProdFac."Compute Interest Due on Postin" = ProdFac."compute interest due on postin"::"Pro-rata" then begin
                                        //PRORATED DAYS
                                        EndMonth := CalcDate('-1D', CalcDate('1M', Dmy2date(1, Date2dmy(Today, 2), Date2dmy(Today, 3))));
                                        RemainingDays := DaysPast + (EndMonth - Today) + 1;
                                        TMonthDays := Date2dmy(EndMonth, 1);
                                        Amt := 0;
                                        LineNo := LineNo + 10000;
                                        AccType := Acctype::Credit;
                                        AccNo := LoanApps."Loan Account";
                                        TransType := Transtype::"Interest Due";
                                        BalAccType := Balacctype::"G/L Account";
                                        BalAccNo := ProdFac."Loan Receivable Account[G/L]";//."Loan Interest Account [G/L]";
                                        Amt := LoanApps."Amount To Disburse" * LoanApps.Interest / 12 * 0.01 * RemainingDays / TMonthDays;
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Due - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                        BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                                    end;
                                end;

                            end else begin

                                AccNo := LoanApps."Disbursement Account No";
                                AccType := Acctype::Savings;
                                BalAccType := Balacctype::"G/L Account";
                                BalAccNo := '';
                                TransType := Transtype::" ";
                                BalAccType := Balacctype::"G/L Account";
                                LineNo := LineNo + 10000;
                                Descr := '';
                                Descr := ProdFac."Product Description" + ' ' + 'Subsequent Loan';
                                Descr := CopyStr(Descr, 1, 50);
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, Descr, -PartialDisb.Amount, AccNo,
                                Today, BalAccType, BalAccNo, '', '', '', TransType, '', '', '', 0, '', 0);
                            end;

                            //Get if interest due is posted on disbursement from setups

                            if ProdFac.Get(LoanApps."Loan Product Type") then begin
                                if ProdFac."Compute Interest Due on Postin" = ProdFac."compute interest due on postin"::"Full Interest" then begin
                                    Amt := 0;
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Credit;
                                    AccNo := LoanApps."Loan Account";
                                    TransType := Transtype::"Interest Due";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := ProdFac."Loan Receivable Account[G/L]";//."Loan Interest Account [G/L]";
                                    Amt :=/*LoanApps."Amount To Disburse"*/PartialDisb.Amount * LoanApps.Interest / 12 * 0.01;
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Due - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                    BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                                end else if ProdFac."Compute Interest Due on Postin" = ProdFac."compute interest due on postin"::"Pro-rata" then begin
                                    //PRORATED DAYS
                                    EndMonth := CalcDate('-1D', CalcDate('1M', Dmy2date(1, Date2dmy(Today, 2), Date2dmy(Today, 3))));
                                    RemainingDays := DaysPast + (EndMonth - Today) + 1;
                                    TMonthDays := Date2dmy(EndMonth, 1);
                                    Amt := 0;
                                    LineNo := LineNo + 10000;
                                    AccType := Acctype::Credit;
                                    AccNo := LoanApps."Loan Account";
                                    TransType := Transtype::"Interest Due";
                                    BalAccType := Balacctype::"G/L Account";
                                    BalAccNo := ProdFac."Loan Receivable Account[G/L]";//."Loan Interest Account [G/L]";
                                    Amt :=/*LoanApps."Amount To Disburse"*/PartialDisb.Amount * LoanApps.Interest / 12 * 0.01 * RemainingDays / TMonthDays;
                                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, BatchNo, 'Interest Due - ' + LoanApps."Loan No.", Amt, AccNo, Today, BalAccType,
                                    BalAccNo, BatchLines."Loan No.", LoanApps."Global Dimension 1 Code", LoanApps."Global Dimension 2 Code", TransType, BatchLines."Loan No.", '', '', 0, '', 0);

                                end;
                            end;
                        end;



                    end;
                end;
            until BatchLines.Next = 0;




        //Post New
        JournalPosting.CompletePosting(Jtemplate, JBatch);


        //Update if succefully posted

        if Batches.Get(BatchNo) then begin
            Post := false;
            Post := JournalPostingSucc.PostedSuccessfully;
        end;

        if Post = true then begin
            BatchLines.Reset;
            BatchLines.SetRange(No, BatchNo);
            if BatchLines.Find('-') then begin
                repeat
                    LoanApps.Reset;
                    LoanApps.SetRange("Batch No.", BatchNo);
                    if LoanApps.Find('-') then begin
                        repeat
                            LoanApps.Advice := true;
                            LoanApps."Advice Type" := LoanApps."advice type"::"Fresh Loan";
                            LoanApps.Posted := true;
                            LoanApps."Disbursement Date" := Today;
                            AdviceLoan(LoanApps."Loan No.", false);
                        until LoanApps.Next = 0;
                    end;
                    BatchLines."Time Posted" := Time;
                    BatchLines."Date Posted" := Today;
                    BatchLines.Posted := true;
                    BatchLines.Modify;
                    if Batches.Get(BatchNo) then begin
                        Batches.Posted := true;
                        Batches."Posted By" := UserId;
                        Batches.Modify;
                    end;




                    PartialDisb.Reset;
                    PartialDisb.SetRange(PartialDisb."Loan No.", BatchLines."Loan No.");
                    PartialDisb.SetRange(PartialDisb."Entry No", BatchLines."Disbursement Serial - PD");
                    if PartialDisb.Find('-') then begin
                        PartialDisb.Posted := true;
                        PartialDisb.Modify;
                    end;

                until BatchLines.Next = 0;
            end;
        end;

        //kigen

    end;


    procedure PostLien(PeriodFilter: Date; LoanApp: Record Loans)
    var
        SavingsAccounts: Record "Savings Accounts";
        GlobalDim1: Code[20];
        GlobalDim2: Code[20];
        ProductFactory: Record "Product Factory";
        AvailableBal: Decimal;
        Amt: Decimal;
        RunBal: Decimal;
    begin
        Temp.Get(UserId);
        Temp.TestField(Temp."Loans Template");
        Temp.TestField(Temp."Loans Batch");

        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
        GenJournalLine.SetRange("Journal Batch Name", JBatch);
        GenJournalLine.DeleteAll;

        LoanApps.Reset;
        LoanApps.SetRange(LoanApps."Loan No.", LoanApp."Loan No.");
        LoanApps.SetFilter(LoanApps.Posted, '%1', true);
        LoanApps.SetFilter(LoanApps."Date Filter", '%1', PeriodFilter);
        if LoanApps.Find('-') then begin
            LoanApps.CalcFields(LoanApps."Outstanding Interest", LoanApps."Outstanding Bills", LoanApps."Outstanding Balance");
            if (LoanApps."Outstanding Bills" > 0) or (LoanApps."Outstanding Interest" > 0) then begin

                if SavingsAccounts.Get(LoanApps."Disbursement Account No") then begin
                    SavingsAccounts.SetFilter(SavingsAccounts.Blocked, '%1', SavingsAccounts.Blocked::" ");
                    SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)", SavingsAccounts."Authorised Over Draft",
                                               SavingsAccounts."Uncleared Cheques", SavingsAccounts."ATM Transactions");
                    GlobalDim1 := SavingsAccounts."Global Dimension 1 Code";
                    GlobalDim2 := SavingsAccounts."Global Dimension 2 Code";

                    if ProductFactory.Get(SavingsAccounts."Product Type") then
                        AvailableBal := (SavingsAccounts."Balance (LCY)" + SavingsAccounts."Authorised Over Draft") -
                                       (SavingsAccounts."Uncleared Cheques" + SavingsAccounts."ATM Transactions" + ProductFactory."Minimum Balance" + TCharges);


                    if LoanApps."Outstanding Interest" > 0 then begin
                        if AvailableBal > LoanApps."Outstanding Interest" then
                            Amt := LoanApps."Outstanding Interest"
                        else
                            Amt := AvailableBal;

                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanApps."Loan No.", 'Interest Due Lien' + LoanApps."Loan No.", -Amt, AccNo, Today, BalAccType,
                                                   BalAccNo, LoanApps."Loan No.", '', '', TransType, '', '', '', 0, '', 0);
                        RunBal -= Abs(Amt);
                    end;

                    if LoanApps."Outstanding Bills" > 0 then begin
                        if RunBal > LoanApps."Outstanding Bills" then
                            Amt := LoanApps."Outstanding Bills"
                        else
                            Amt := RunBal;

                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, LoanApps."Loan No.", 'Repayment - Lien' + LoanApps."Loan No.", -Amt, AccNo, Today, BalAccType,
                                                   BalAccNo, LoanApps."Loan No.", '', '', TransType, '', '', '', 0, '', 0);
                    end;

                    JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AccType, SavingsAccounts."No.", 'Repayment - Lien' + LoanApps."Loan No.", -Amt, AccNo, Today, BalAccType,
                                               BalAccNo, LoanApps."Loan No.", '', '', TransType, '', '', '', 0, '', 0);


                end;

            end;

        end;
    end;


    procedure BusinessLoan(Loans: Record Loans)
    var
        BusinessIncome: Record "Business Income";
        ProductFactory: Record "Product Factory";
    begin
        begin
            BusinessIncome.Reset;
            BusinessIncome.SetRange(BusinessIncome."Loan No.", Loans."Loan No.");
            if BusinessIncome.Find('-') then begin
                BusinessIncome.CalcSums(BusinessIncome."Average Amount (Internal)", "Average Amount (External)");
                if ProductFactory.Get(Loans."Loan Product Type") then begin
                    ProductFactory.TestField(ProductFactory."Computation %");
                    Loans."Recommended Amount" := (BusinessIncome."Average Amount (Internal)" + BusinessIncome."Average Amount (External)") * (ProductFactory."Computation %" / 100);
                    Loans.Modify;
                end;
            end;
        end;
    end;


    procedure AdviceLoan(LoanNo: Code[20]; Topup: Boolean)
    var
        iEntryNo: Integer;
        CheckoffAdvice: Record "Checkoff Advice Line";
        PaymentMethods: Record "Payment Methods";
        Memb: Record Members;
        Loans: Record Loans;
        InterestAmount: Decimal;
        InterestTotalsFlat: Decimal;
        NoOfMonths: Integer;
    begin
        if Loans.Get(LoanNo) then
            Loans.CalcFields(Loans."Outstanding Balance");
        //InterestAmount:=((Loans."Outstanding Balance"*Loans.Interest/1200)/Loans.Installments);
        if InterestAmount < 0 then
            InterestAmount := 0;

        CheckoffAdvice.Reset;
        CheckoffAdvice.SetRange(CheckoffAdvice."Advice Date", Today);
        CheckoffAdvice.SetRange(CheckoffAdvice."Loan No.", Loans."Loan No.");
        if CheckoffAdvice.Find('-') then
            CheckoffAdvice.DeleteAll;

        iEntryNo := 0;
        CheckoffAdvice.Reset;
        if CheckoffAdvice.Find('+') then
            iEntryNo := CheckoffAdvice."Entry No" + 1;

        CheckoffAdvice.Init;
        CheckoffAdvice."Entry No" := iEntryNo;
        CheckoffAdvice."Account No." := Loans."Loan Account";
        CheckoffAdvice."Product Type" := Loans."Loan Product Type";
        CheckoffAdvice.Validate("Product Type");
        CheckoffAdvice."Loan No." := Loans."Loan No.";
        if Memb.Get(Loans."Member No.") then
            CheckoffAdvice."ID No." := Memb."ID No.";
        CheckoffAdvice."Member No." := Loans."Member No.";
        CheckoffAdvice.Validate("Member No.");
        CheckoffAdvice."Employer Code" := Memb."Employer Code";
        //CheckoffAdvice.VALIDATE(CheckoffAdvice."Member No.");
        CheckoffAdvice.Names := Loans."Member Name";
        if Loans."Employer Loan No." <> '' then
            CheckoffAdvice."Employer Account No." := Loans."Employer Loan No."
        else
            CheckoffAdvice."Employer Account No." := Loans."Loan No.";
        CheckoffAdvice."Loan No." := Loans."Loan No.";

        //Different Mode of Payment***************
        PaymentMethods.Reset;
        PaymentMethods.SetRange(PaymentMethods."Loan No.", Loans."Loan No.");
        PaymentMethods.SetRange(PaymentMethods."Member No.", Loans."Member No.");
        PaymentMethods.SetRange(PaymentMethods."Payment Method", PaymentMethods."payment method"::Checkoff);
        if PaymentMethods.Find('-') then
            CheckoffAdvice."Amount On" := PaymentMethods.Amount
        else
            CheckoffAdvice."Amount On" := Loans.Repayment;//-InterestAmount;

        if Topup = true then begin
            CheckoffAdvice."Amount Off" := Loans.Repayment;
            CheckoffAdvice."Amount On" := 0;

            if Loans."Interest Calculation Method" = Loans."interest calculation method"::"Reducing Flat" then begin
                InterestTotalsFlat := ((Loans.Repayment * Loans.Installments) - Loans."Approved Amount") / Loans.Installments;
                NoOfMonths := ROUND((Loans."Approved Amount" - Loans."Outstanding Balance") / (Loans.Repayment - InterestTotalsFlat), 1, '>');
                CheckoffAdvice."Balance Off" := Loans.Repayment * NoOfMonths;//Loans."Outstanding Balance";
            end else
                CheckoffAdvice."Balance Off" := Loans."Outstanding Balance";
            CheckoffAdvice.Interest := 0;
            CheckoffAdvice."Balance On" := 0;
        end else begin
            /* IF Loans."Outstanding Interest">InterestAmount THEN
               CheckoffAdvice.Interest:=Loans."Outstanding Interest"

               ELSE*/
            CheckoffAdvice.Interest := InterestAmount;
            CheckoffAdvice."Balance On" := Loans.Repayment * Loans.Installments;//Loans."Outstanding Balance";
            CheckoffAdvice."Balance Off" := 0;
            CheckoffAdvice."Amount Off" := 0;
        end;
        CheckoffAdvice."Advice Date" := Today;
        CheckoffAdvice."Payroll No" := Memb."Payroll/Staff No./Farm No.";
        CheckoffAdvice.Interest := Loans."Loan Interest Repayment";
        if Topup = false then
            CheckoffAdvice."Advice Type" := CheckoffAdvice."advice type"::"New Loan"
        else
            CheckoffAdvice."Advice Type" := CheckoffAdvice."advice type"::Stoppage;
        CheckoffAdvice.Insert;

    end;

    local procedure AdviceShares(SavingsAccounts: Record "Savings Accounts"; BalanceOff: Decimal)
    var
        CheckoffAdvice: Record "Checkoff Advice Line";
        iEntryNo: Integer;
        SavingsAccount: Record "Savings Accounts";
    begin
        begin
            iEntryNo := 0;
            CheckoffAdvice.Reset;
            if CheckoffAdvice.Find('+') then
                iEntryNo := CheckoffAdvice."Entry No" + 1;

            CheckoffAdvice.Init;
            CheckoffAdvice."Entry No" := iEntryNo;
            CheckoffAdvice."Account No." := SavingsAccounts."No.";
            CheckoffAdvice."Member No." := SavingsAccounts."Member No.";
            CheckoffAdvice.Validate(CheckoffAdvice."Member No.");
            CheckoffAdvice."Payroll No" := SavingsAccounts."Payroll/Staff No./Farm No.";
            SavingsAccount.Reset;
            SavingsAccount.SetRange("No.", SavingsAccounts."No.");
            if SavingsAccount.Find('-') then begin

                CheckoffAdvice."Amount On" := SavingsAccount."Pledge Amount";
                CheckoffAdvice."Amount Off" := SavingsAccount."Pledge Amount";
                SavingsAccount.CalcFields("Balance (LCY)");
                CheckoffAdvice."Balance On" := SavingsAccount."Balance (LCY)" + BalanceOff;
            end;
            CheckoffAdvice."Advice Method" := CheckoffAdvice."advice method"::Changes;
            CheckoffAdvice."Advice Date" := Today;
            CheckoffAdvice."ID No." := SavingsAccounts."ID No.";
            CheckoffAdvice."Employer Code" := SavingsAccounts."Employer Code";
            CheckoffAdvice.Names := SavingsAccounts.Name;
            if SavingsAccounts."Employer Account No" <> '' then
                CheckoffAdvice."Employer Account No." := SavingsAccounts."Employer Account No"
            else
                CheckoffAdvice."Employer Account No." := SavingsAccounts."No.";
            CheckoffAdvice."Product Type" := SavingsAccounts."Product Type";
            CheckoffAdvice."Advice Type" := CheckoffAdvice."advice type"::Variations;

            CheckoffAdvice.Insert;
        end;
    end;


    procedure GenerateSchedule(TheLoan: Text)
    var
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
        RSchedule: Record "Loan Repayment Schedule";
        LoansR: Record Loans;
    begin
        //Delete schedule
        RSchedule.Reset;
        RSchedule.SetRange(RSchedule."Loan No.", TheLoan);
        RSchedule.DeleteAll;

        QCounter := 0;
        QCounter := 3;

        LoansR.Reset;
        LoansR.SetRange(LoansR."Loan No.", TheLoan);
        if LoansR.Find('-') then begin

            LoansR.TestField("Disbursement Date");
            LoansR.TestField("Repayment Start Date");


            LoanAmount := LoansR."Approved Amount";
            InterestRate := LoansR.Interest;
            RepayPeriod := LoansR.Installments;
            InitialInstal := LoansR.Installments;
            LBalance := LoansR."Approved Amount";
            RunDate := LoansR."Repayment Start Date";

            InstalNo := 0;



            //Repayment Frequency


            repeat
                InstalNo := InstalNo + 1;




                //kma
                if LoansR."Interest Calculation Method" = LoansR."interest calculation method"::Amortised then begin
                    LoansR.TestField(Interest);
                    LoansR.TestField(Installments);
                    TotalMRepay := ROUND((InterestRate / 12 / 100) / (1 - Power((1 + (InterestRate / 12 / 100)), -(RepayPeriod))) * (LoanAmount), 0.01, '>');
                    LInterest := ROUND(LBalance / 100 / 12 * InterestRate, 0.01, '>');
                    LPrincipal := TotalMRepay - LInterest;
                end;

                if LoansR."Interest Calculation Method" = LoansR."interest calculation method"::"Straight Line" then begin
                    LoansR.TestField(Interest);
                    LoansR.TestField(Installments);
                    LPrincipal := LoanAmount / RepayPeriod;
                    LInterest := (InterestRate / 12 / 100) * LoanAmount;
                    //Grace Period Interest
                    //LInterest:=(LInterest*InitialInstal)/(InitialInstal-InitialGraceInt);
                end;

                if LoansR."Interest Calculation Method" = LoansR."interest calculation method"::"Reducing Balance" then begin
                    LoansR.TestField(Interest);
                    LoansR.TestField(Installments);
                    LPrincipal := LoanAmount / RepayPeriod;
                    LInterest := (InterestRate / 12 / 100) * LBalance;
                end;

                if LoansR."Interest Calculation Method" = LoansR."interest calculation method"::"Reducing Flat" then begin
                    LoansR.TestField(LoansR.Repayment);
                    if LBalance < LoansR.Repayment then
                        LPrincipal := LBalance
                    else
                        LPrincipal := ROUND(LoansR.Repayment, 1, '>');
                    LInterest := ROUND(LoansR.Interest, 1, '>');
                end;
                //kma

                //Grace Period
                if GrPrinciple > 0 then begin
                    LPrincipal := 0
                end else begin
                    //IF "Instalment Period" <> InPeriod THEN
                    LBalance := LBalance - LPrincipal;

                end;

                if GrInterest > 0 then LInterest := 0;

                GrPrinciple := GrPrinciple - 1;
                GrInterest := GrInterest - 1;

                Evaluate(RepayCode, Format(InstalNo));


                RSchedule.Init;
                RSchedule."Repayment Code" := RepayCode;
                RSchedule."Loan No." := LoansR."Loan No.";
                RSchedule."Loan Amount" := LoanAmount;
                RSchedule."Instalment No" := InstalNo;
                RSchedule."Repayment Date" := RunDate;
                RSchedule."Member No." := LoansR."Member No.";
                RSchedule."Loan Category" := LoansR."Loan Product Type";
                RSchedule."Monthly Repayment" := LInterest + LPrincipal;
                RSchedule."Monthly Interest" := LInterest;
                RSchedule."Principal Repayment" := LPrincipal;
                RSchedule.Insert;


                //Repayment Frequency.
                case LoansR."Repayment Frequency" of
                    LoansR."repayment frequency"::Daily:
                        RunDate := CalcDate('1D', RunDate);
                    LoansR."repayment frequency"::Weekly:
                        RunDate := CalcDate('1W', RunDate);
                    LoansR."repayment frequency"::Monthly:
                        RunDate := CalcDate('1M', RunDate);
                    LoansR."repayment frequency"::Quarterly:
                        RunDate := CalcDate('1Q', RunDate);
                    LoansR."repayment frequency"::"Bi-Annual":
                        RunDate := CalcDate('6M', RunDate);
                    LoansR."repayment frequency"::Yearly:
                        RunDate := CalcDate('1Y', RunDate);
                end;

            until LBalance < 1

        end;

        Commit;
    end;


    procedure "CreateLoan Account2"(MemberNo: Code[20]; ProdType: Code[20]; Entryno: Integer) LoanAcc: Code[20]
    var
        ProdFac: Record "Product Factory";
        Loans: Record Loans;
        Accounts: Record "Credit Accounts";
        Member: Record Members;
    begin

        if ProdFac.Get(ProdType) then begin
            if (ProdFac."Nature of Loan Type" = ProdFac."nature of loan type"::Normal) or (ProdFac."Nature of Loan Type" = ProdFac."nature of loan type"::" ") then begin
                // IF CONFIRM('Are you sure you want to create Loan Account',TRUE) = FALSE THEN
                // EXIT;
            end;


            AcctNo := ProdFac."Account No. Prefix" + MemberNo + ProdFac."Account No. Suffix" + Format(Entryno);
            // IF ProdType='L17' THEN BEGIN
            // MSACCOLoans.RESET;
            // MSACCOLoans.SETFILTER("Entry no",'>%1',0);
            // IF MSACCOLoans.FIND('+') THEN BEGIN
            //  AccNo:=AccNo+FORMAT(MSACCOLoans."Entry no");
            //  END;
            // END;
            if Accounts.Get(AcctNo) then
                Error('The account no. %1 for %2 already exists', Accounts."No.", Accounts.Name);


            if Member.Get(MemberNo) then begin

                Accounts.Init;
                Accounts."No." := AcctNo;
                Accounts."Date of Birth" := Member."Date of Birth";
                Accounts.Name := Member."First Name" + ' ' + Member."Second Name" + ' ' + Member."Last Name";
                Accounts.Validate(Accounts.Name);
                Accounts."ID No." := Member."ID No.";
                Accounts."Mobile Phone No" := Member."Mobile Phone No";
                Accounts."Member No." := MemberNo;
                Accounts."Passport No." := Member."Passport No.";
                Accounts."Employer Code" := Member."Employer Code";
                Accounts.Status := Accounts.Status::New;
                Accounts."Account Category" := Member."Account Category";
                Accounts."Date of Birth" := Member."Date of Birth";
                Accounts."Current Address" := Member."Current Address";
                Accounts.City := Member.City;
                Accounts."Phone No." := Member."Phone No.";
                Accounts."Payroll/Staff No./Farm No." := Member."Payroll/Staff No./Farm No.";
                Accounts."Employer Code" := Member."Employer Code";
                Accounts."Post Code" := Member."Post Code";
                Accounts.County := Member.County;
                Accounts."E-Mail" := Member."E-Mail";
                Accounts."Product Type" := ProdFac."Product ID";//*
                Accounts."Product Name" := ProdFac."Product Description";
                Accounts."Customer Posting Group" := ProdFac."Product Posting Group";
                Accounts.Insert(true);
            end;
            exit(AcctNo);
        end;
    end;
}
