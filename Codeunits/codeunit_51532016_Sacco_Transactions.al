#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532016 "Sacco Transactions"
{

    trigger OnRun()
    begin
        ClearCheques;
        ClearOverDraft;
        ClearLien;
    end;

    var
        Temp: Record "Banking User Template";
        Jtemplate: Code[10];
        JBatch: Code[10];
        LineNo: Integer;
        EntrNo: Integer;
        BalAccountType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        GenJLine: Record "Gen. Journal Line";
        Post: Boolean;
        JournlPosted: Codeunit po;
        GenSetup: Record "General Set-Up";
        STORegister: Record "Standing Order Register";
        SendSMS: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit","Chq Book";
        SavingsACC: Record "Savings Accounts";
        MobileNo: Code[20];
        AccTypes: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        AccNo: Code[20];
        ErrPosted: label 'This document has not been approved';
        MsgOnConfirmDialog: label 'Are you want to Post this Application?';
        AccountTypes: Record "Product Factory";
        smtpMail: Codeunit Email;
        smtpSetup: Record "E-Mail Notification";
        Loans: Record Loans;
        Memb: Record Members;
        CTransLines: Record "Cashier Transaction Lines";
        ProductFactory: Record "Product Factory";
        TransactionTypes: Record "Transaction Types";
        "Descending": Boolean;
        ProductType: Record "Product Factory";
        UserSetup: Record "User Setup";
        JournalPosting: Codeunit "Journal Posting";
        Vend: Record Vendor;
        LoanRecoveryLines: Record "Loan Recovery Lines";
        balance1: Decimal;
        AccountNumber: Code[20];
        LoanRecoveryHeader1: Record "Loan Recovery Header1";

    local procedure "*********Cashier Transactions********"()
    begin
    end;


    procedure InitPost(CashierTrans: Record "Cashier Transactions")
    var
        Temp: Record "Banking User Template";
        Jtemplate: Code[30];
        JBatch: Code[30];
        UserSetup: Record "User Setup";
        DBranch: Code[20];
        DActivity: Code[20];
        Tillno: Code[20];
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in User Setup';
        Text0004: label 'The transaction has already been posted.';
        Text0005: label 'Cannot post a Transaction being processed by %1';
        Text0006: label 'Please specify the Account No';
        Text0007: label 'Please specify an amount greater than zero.';
        Text0008: label 'Please select the transaction type.';
        CmemberNo: Code[20];
        Text0009: label 'Ensure the Cashier Member No is set up in Banking User Setup';
        Text0010: label 'You are not authorised to transact your own account';
        Text0011: label 'Ensure the Cashier Shortage Account is set up in Banking User Setup';
        Text0012: label 'Ensure the Cashier Excess Account iis set up in Banking User Setup';
        Excess: Code[20];
        Shortage: Code[20];
        Text0013: label 'The Transaction date must be today, please reset to proceed';
    begin
        with CashierTrans do begin

            //Cyrus

            if Posted = true then
                Error(Text0004);

            if "Transaction Date" <> Today then
                Error(Text0013);

            Temp.Get(UserId);

            Jtemplate := Temp."Cashier Journal Template";
            JBatch := Temp."Cashier Journal Batch";
            Tillno := Temp."Default  Bank";
            CmemberNo := Temp."Member No.";
            Excess := Temp."Excess Account";
            Shortage := Temp."Shortage Account";

            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;

            if Tillno = '' then begin
                Error(Text0003);
            end;

            if CmemberNo = '' then begin
                Error(Text0009);
            end;

            if Shortage = '' then begin
                Error(Text0011);
            end;

            if Excess = '' then begin
                Error(Text0012);
            end;


            CheckTillCurrency(Tillno, "Currency Code");
            /*
            IF CmemberNo="Member No." THEN BEGIN

            "Attempted Self Transaction":=TRUE;

            MODIFY;

            MESSAGE(Text0010);

            EXIT;
            END;
            */



            if Cashier <> UpperCase(UserId) then
                Error(Text0005, Cashier);
            /*
            Memb.RESET;
            Memb.SETRANGE("No.", "Member No.");
            IF Memb.FINDFIRST THEN BEGIN
              Memb.TESTFIELD("Global Dimension 1 Code");
              Memb.TESTFIELD("Global Dimension 2 Code");
              DBranch:=Memb."Global Dimension 2 Code";
              DActivity:=Memb."Global Dimension 1 Code";
            END;

            */

            UserSetup.Reset;
            UserSetup.SetRange(UserSetup."User ID", UpperCase(UserId));
            if UserSetup.Find('-') then begin
                UserSetup.TestField(UserSetup."Global Dimension 2 Code");
                UserSetup.TestField(UserSetup."Global Dimension 1 Code");
                DBranch := UserSetup."Global Dimension 2 Code";
                DActivity := UserSetup."Global Dimension 1 Code";
            end;


            if "Account No" = '' then
                Error(Text0006);

            if Amount <= 0 then
                Error(Text0007);

            if "Transaction Type" = '' then
                Error(Text0008);

            CalcFields("Allocated Amount");

            if Type = Type::"Credit Cheque" then begin

                TestField("Member No.");
                TestField("Cheque Type");
                TestField("Cheque No");
                TestField("Cheque Date");

                if (Amount < "Allocated Amount") or ("Allocated Amount" = 0) then
                    Error('Amount Allocated must be less than the amount');
                PostChequeDep(CashierTrans, Jtemplate, JBatch, DBranch, DActivity);
            end;

            if Type = Type::"Credit Receipt" then begin
                TestField("Member No.");
                //for credit receipt only
                Loans.Reset;
                Loans.SetRange(Loans."Member No.", "Member No.");
                if Loans.FindFirst then begin
                    Loans.TestField("Global Dimension 1 Code");
                    Loans.TestField("Global Dimension 2 Code");
                    DBranch := Loans."Global Dimension 2 Code";
                    DActivity := Loans."Global Dimension 1 Code";
                end;
                if Amount <> "Allocated Amount" then
                    Error('Allocated amount must be equall to the transaction amount.');
            end;

            if Type = Type::"Cheque Deposit" then begin
                TestField("Cheque Type");
                TestField("Cheque No");
                TestField("Cheque Date");

                PostChequeDep(CashierTrans, Jtemplate, JBatch, DBranch, DActivity);

                exit;
            end;

            if Type = Type::"Bankers Cheque" then begin

                TestField("Bankers Cheque No");
                TestField("Bank Account");
                PostBankersCheq(CashierTrans, Jtemplate, JBatch, DBranch, DActivity);

                exit;
            end;
            // IF Type=Type::"Cash Withdrawal" THEN BEGIN
            // IF SavingsACC.GET("Account No") THEN BEGIN
            // IF "FingerPrint Verified"=FALSE THEN
            // ERROR('You must verify fingureprints');
            // END;
            // END;
            //prevent withdrawal from dormant
            if Type = Type::"Cash Withdrawal" then begin
                if SavingsACC.Get("Account No") then begin
                    if SavingsACC.Status = SavingsACC.Status::Dormant then
                        Error('You cannot withdraw from a dormant account');
                end;
            end;
            //prevent withdrawal from dormant

            if (Type = Type::"Cash Deposit") or (Type = Type::"Cash Withdrawal") or (Type = Type::"Credit Receipt") then begin

                PostCashDepWith(CashierTrans, Jtemplate, JBatch, Tillno, DBranch, DActivity);


                exit;
            end;

            if (Type = Type::Other) then begin
                PostOtherCharges(CashierTrans, Jtemplate, JBatch, Tillno, DBranch, DActivity);
            end;


            if (Type = Type::Lien) then begin

                PostLien(CashierTrans);


                exit;
            end;

        end;

    end;

    local procedure PostCashDepWith(CashierTrans: Record "Cashier Transactions"; JTemplate: Code[20]; JBatch: Code[20]; TillNo: Code[20]; DBranch: Code[20]; DActivity: Code[20])
    var
        GenSetup: Record "General Set-Up";
        Acc: Record "Savings Accounts";
        BankSetup: Record "Banking User Template";
        BankAccount: Record "Bank Account";
        CurrentTellerAmount: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        Account: Record "Savings Accounts";
        AccountTypes: Record "Product Factory";
        Text0001: label 'This account has been blocked from receiving payments.';
        Text0002: label 'You need to add more money from the treasury since your balance has gone below the teller replenishing level.';
        Text0003: label 'You do not have enough money to carry out this transaction.';
        Text0004: label 'You need to transfer money back to the treasury since your balance has gone above the teller maximum withholding.';
        Text0005: label 'You need to transfer money back to the treasury since your balance has gone above the teller maximum withholding.';
        Text0006: label 'You cannot withdraw more than your allowed limit of %1 unless authorised.';
        Text0007: label 'You cannot withdraw more than the available balance unless authorised.';
        Text0008: label 'You cannot deposit more than your allowed limit of %1 unless authorised.';
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        Trans: Record "Cashier Transactions";
        ProdType: Record "Product Factory";
        TransType: Record "Transaction Types";
        Employer: Record Customer;
        Text0009: label ' of KSHS.';
        Text0010: label ' of type ';
        Text0011: label ' COMPLETED on ';
        Text0012: label ' on your account ';
        Text0013: label ' at ';
        Text0014: label 'The limit for cashier ';
        Text0015: label ' of till ';
        Text0016: label ' has gone below the replenishing levels of ';
        Text0017: label ' has gone above the replenishing levels of ';
        Text0018: label 'Transaction Aborted';
        Text0019: label '.Get M-Lainisha App.https://bit.ly/3ooyMEO';
        SmsAmt: Decimal;
    begin

        with CashierTrans do begin

            GenSetup.Get;
            smtpSetup.Get;

            if Type = Type::"Cash Deposit" then begin
                Acc.Reset;
                Acc.SetRange(Acc."Product Category", Acc."product category"::"Registration Fee");
                Acc.SetRange(Acc."Member No.", "Member No.");
                if Acc.Find('-') then begin
                    Acc.CalcFields(Acc."Balance (LCY)");
                    ProdType.Reset;
                    ProdType.SetRange(ProdType."Product Category", ProdType."product category"::"Registration Fee");
                    if ProdType.Find('-') then begin
                        if Acc."Balance (LCY)" < ProdType."Minimum Balance" then
                            Message('Kindly Note that the Member has not settled the registration fee');
                    end;
                end else
                    Error('Member does not have a registration fee account please create one before proceeding');

                if "Product Category" = "product category"::"Registration Fee" then begin
                    Acc.Reset;
                    Acc.SetRange(Acc."Product Category", Acc."product category"::"Registration Fee");
                    Acc.SetRange(Acc."Member No.", "Member No.");
                    if Acc.Find('-') then begin
                        Acc.CalcFields(Acc."Balance (LCY)");
                        ProdType.Reset;
                        ProdType.SetRange(ProdType."Product Category", ProdType."product category"::"Registration Fee");
                        if ProdType.Find('-') then begin
                            if Acc."Balance (LCY)" > (ProdType."Minimum Balance" + Amount) then
                                Error('Kindly Note that this will lead to an overpayment in registration fee for this member');
                        end;
                    end;
                end;


            end;




            if Type = Type::"Cash Withdrawal" then begin
                GenSetup.TestField("Sms Charge Amount");
                if Acc.Get("Account No") then begin
                    if Acc.Blocked = Acc.Blocked::Debit then
                        Error(Text0001);
                end;


                if Status <> Status::Approved then begin
                    if "Available Balance" < Amount then begin
                        //IF "FingerPrint Verified"=FALSE THEN
                        Message(Text0007);
                        //  area specific to stima sacco
                        // Error(Text0018);


                        if Confirm('Do you want to send this transaction for approval?', false) = true then begin

                            VarVariant := CashierTrans;
                            if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                                CustomApprovals.OnSendDocForApproval(VarVariant);
                        end;
                        exit;
                    end;
                end;


            end;
            //now
            /*IF Type = Type::"Cash Withdrawal" THEN BEGIN
              GenSetup.TESTFIELD("Sms Charge Amount");
            IF Acc.GET("Account No") THEN BEGIN
            IF Acc.Blocked = Acc.Blocked::Debit THEN
            ERROR(Text0001);
            END;


            IF Status<>Status::Approved THEN BEGIN
            //IF "Available Balance"< Amount THEN BEGIN
              IF "FingerPrint Verified"=FALSE THEN BEGIN
            MESSAGE(Text0007);///area specific to stima sacco
              ERROR(Text0018);


            IF CONFIRM('Do you want to send this transaction for approval?',FALSE) = TRUE THEN BEGIN

            VarVariant := CashierTrans;
            IF CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) THEN
              CustomApprovals.OnSendDocForApproval(VarVariant);
            END;
            EXIT;
            END;
            END;



            END;*/

            BankSetup.Get(UserId);

            BankAccount.Reset;
            BankAccount.SetRange(BankAccount."No.", TillNo);
            if BankAccount.Find('-') then begin
                BankAccount.CalcFields(BankAccount.Balance);

                CurrentTellerAmount := BankAccount.Balance;

                if CurrentTellerAmount - Amount < BankSetup."Min. Balance" then begin
                    //ERROR(Text0002);
                    Message(Text0002);
                    //send email
                    //**
                    /* smtpSetup.TESTFIELD(smtpSetup."Email Sender Name");smtpSetup.TESTFIELD(smtpSetup."Email Sender Address");BankSetup.TESTFIELD(BankSetup."Supervisor E-Mail");

                     smtpMail.CreateMessage(smtpSetup."Email Sender Name",smtpSetup."Email Sender Address",{'cyidah@coretec.co.ke'}BankSetup."Supervisor E-Mail",'NOTIFICATIONS','',TRUE);
                     smtpMail.AppendToBody('************DO NOT REPLY*************');
                     smtpMail.AppendToBody('<br><br>');
                     smtpMail.AppendToBody('Dear Sir/Madam');
                     smtpMail.AppendToBody('<br><br>');
                     smtpMail.AppendToBody(Text0014+USERID+Text0015+BankSetup."Default  Bank"+Text0016+FORMAT(BankSetup."Min. Balance")+Text0011+FORMAT(TODAY)+' '+FORMAT(TIME));
                     smtpMail.AppendToBody('<br><br>');
                     smtpMail.AppendToBody('Thanks & Regards');
                     smtpMail.AppendToBody('<br><br>');
                     smtpMail.AppendToBody('*****************************.');
                     smtpMail.AppendToBody('<br><br>');
                     smtpMail.AppendToBody(smtpSetup."Email Sender Name");
                     smtpMail.AppendToBody('<br><br>');
                     smtpMail.AppendToBody('<HR>');
                     smtpMail.AppendToBody('This is a system generated mail.');
                     smtpMail.Send;
                     //send email
                     */
                    //Commented coz stima do not want sms
                    //SendSMS.SendSms(SourceType::"Cashier Below Limit",BankSetup."Supervisor Mobile No",Text0014 +USERID+Text0015+BankSetup."Default  Bank"+Text0016+
                    //        FORMAT(BankSetup."Min. Balance")+Text0011+FORMAT(TODAY)+' '+FORMAT(TIME) ,BankSetup."Default  Bank",BankSetup."Default  Bank",FALSE);
                end;


                //uncomment to avoid teller overdrawing less than min bal
                if Type = Type::"Cash Withdrawal" then begin
                    if (CurrentTellerAmount - Amount) < BankSetup."Min. Balance" then
                        Error(Text0003 + 'Request for more money from the treasury');
                end;
                /*//**
                IF Type =Type::"Cash Withdrawal" THEN BEGIN
                IF (CurrentTellerAmount - Amount) < BankSetup."Min. Balance" THEN
                ERROR(Text0003);
                SendSMS.SendSms(SourceType::"Cashier Below Limit",BankSetup."Supervisor Mobile No",Text0014 +USERID+Text0015+BankSetup."Default  Bank"+Text0016+
                          FORMAT(BankSetup."Min. Balance")+Text0011+FORMAT(TODAY)+' '+FORMAT(TIME) ,BankSetup."Default  Bank",BankSetup."Default  Bank",FALSE);
                END;*/

                /*//**
                IF Type =Type::"Cash Withdrawal"  THEN BEGIN
                IF CurrentTellerAmount - Amount>=BankSetup."Max. Cashier Withholding" THEN
                MESSAGE(Text0004);
                smtpSetup.TESTFIELD(smtpSetup."Email Sender Name");smtpSetup.TESTFIELD(smtpSetup."Email Sender Address");BankSetup.TESTFIELD(BankSetup."Supervisor E-Mail");

                  smtpMail.CreateMessage(smtpSetup."Email Sender Name",smtpSetup."Email Sender Address",{'cyidah@coretec.co.ke'}BankSetup."Supervisor E-Mail",'NOTIFICATIONS','',TRUE);
                  smtpMail.AppendToBody('************DO NOT REPLY*************');
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody('Dear Sir/Madam');
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody(Text0014+USERID+Text0015+BankSetup."Default  Bank"+Text0017+FORMAT(BankSetup."Max. Cashier Withholding")+Text0011+FORMAT(TODAY)+' '+FORMAT(TIME));
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody('Thanks & Regards');
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody('*****************************.');
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody(smtpSetup."Email Sender Name");
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody('<HR>');
                  smtpMail.AppendToBody('This is a system generated mail.');
                  smtpMail.Send;
                //SendSMS.SendSms(SourceType::"Cashier Above Limit",BankSetup."Supervisor Mobile No",Text0014 +USERID+Text0015+BankSetup."Default  Bank"+Text0017+
                  //        FORMAT(BankSetup."Max. Cashier Withholding")+Text0011+FORMAT(TODAY)+' '+FORMAT(TIME) ,BankSetup."Default  Bank",BankSetup."Default  Bank",FALSE);
                END ELSE BEGIN
                IF CurrentTellerAmount + Amount>=BankSetup."Max. Cashier Withholding" THEN BEGIN
                MESSAGE(Text0005);

                smtpSetup.TESTFIELD(smtpSetup."Email Sender Name");smtpSetup.TESTFIELD(smtpSetup."Email Sender Address");BankSetup.TESTFIELD(BankSetup."Supervisor E-Mail");

                  smtpMail.CreateMessage(smtpSetup."Email Sender Name",smtpSetup."Email Sender Address",{'cyidah@coretec.co.ke'}BankSetup."Supervisor E-Mail",'NOTIFICATIONS','',TRUE);
                  smtpMail.AppendToBody('************DO NOT REPLY*************');
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody('Dear Sir/Madam');
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody(Text0014+USERID+Text0015+BankSetup."Default  Bank"+Text0017+FORMAT(BankSetup."Max. Cashier Withholding")+Text0011+FORMAT(TODAY)+' '+FORMAT(TIME));
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody('Thanks & Regards');
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody('*****************************.');
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody(smtpSetup."Email Sender Name");
                  smtpMail.AppendToBody('<br><br>');
                  smtpMail.AppendToBody('<HR>');
                  smtpMail.AppendToBody('This is a system generated mail.');
                  smtpMail.Send;
                  //SendSMS.SendSms(SourceType::"Cashier Above Limit",BankSetup."Supervisor Mobile No",Text0014 +USERID+Text0015+BankSetup."Default  Bank"+Text0017+
                    //      FORMAT(BankSetup."Max. Cashier Withholding")+Text0011+FORMAT(TODAY)+' '+FORMAT(TIME) ,BankSetup."Default  Bank",BankSetup."Default  Bank",FALSE);
                  END;
                END;
                */

                if Type = Type::"Cash Withdrawal" then begin
                    if Status <> Status::Approved then begin
                        if Amount > BankSetup."Max. Withdrawal Limit" then begin
                            Message(Text0006, BankSetup."Max. Withdrawal Limit");


                            if Confirm('Do you want to send this transaction for approval?', false) = true then begin
                                VarVariant := CashierTrans;
                                if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                                    CustomApprovals.OnSendDocForApproval(VarVariant);
                            end;
                            exit;
                        end;
                    end;
                end;


            end;

            if Type = Type::"Cash Deposit" then begin

                if Amount > BankSetup."Max. Deposit Limit" then begin
                    Message(Text0008, BankSetup."Max. Deposit Limit");

                    if Confirm('Do you want to send this transaction for approval?', false) = true then begin
                        VarVariant := CashierTrans;
                        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                            CustomApprovals.OnSendDocForApproval(VarVariant);
                    end;
                    exit;
                end;
            end;


            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            LineNo := LineNo + 10000;

            GenJournalLine.Init;
            GenJournalLine."Journal Template Name" := JTemplate;
            GenJournalLine."Journal Batch Name" := JBatch;
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Document No." := No;
            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
            GenJournalLine."Account No." := "Account No";
            GenJournalLine."External Document No." := "ID No";
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date" := "Transaction Date";
            GenJournalLine.Description := PadStr(Format(Type) + '-' + Remarks, 50);
            GenJournalLine."Currency Code" := "Currency Code";
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            if (Type = Type::"Cash Deposit") then
                GenJournalLine.Amount := -Amount
            else
                GenJournalLine.Amount := Amount;
            if (Type = Type::"Credit Receipt") then
                GenJournalLine.Amount := 0;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"Bank Account";
            GenJournalLine."Bal. Account No." := TillNo;
            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            if GenJournalLine.Amount <> 0 then
                GenJournalLine.Insert;


            //Charges
            TCharges := 0;

            TransactionCharges.Reset;
            TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
            if TransactionCharges.Find('-') then begin
                repeat

                    if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) or
                    (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Stamp Duty") then begin

                        LineNo := LineNo + 10000;

                        ChargeAmount := 0;
                        SmsAmt := 0;
                        if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                            ChargeAmount := (Amount * TransactionCharges."Percentage of Amount") * 0.01
                        else
                            ChargeAmount := TransactionCharges."Charge Amount";

                        if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                            TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                            TariffDetails.Reset;
                            TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                            if TariffDetails.Find('-') then begin
                                repeat
                                    if (Amount >= TariffDetails."Lower Limit") and (Amount <= TariffDetails."Upper Limit") then begin
                                        if TariffDetails."Use Percentage" = true then begin
                                            ChargeAmount := Amount * TariffDetails.Percentage * 0.01;
                                        end else begin
                                            ChargeAmount := TariffDetails."Charge Amount";
                                        end;
                                    end;
                                until TariffDetails.Next = 0;
                            end;
                        end;

                        if TariffDetails.Code = '04' then begin
                            //ChargeAmount-=GenSetup."Sms Charge Amount";
                            SmsAmt := GenSetup."Sms Charge Amount";
                        end;


                        //Dont charge Transactional Charges
                        if SavingsACC.Get("Account No") then begin
                            if Employer.Get(SavingsACC."Employer Code") then begin
                                if Employer."Dont Charge Transactions" then
                                    ChargeAmount := 0;
                            end;
                        end;
                        //Dont charge Transactional Charges

                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := JTemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := No;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No." := "Account No";
                        GenJournalLine."External Document No." := "ID No";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := "Transaction Date";
                        GenJournalLine.Description := TransactionCharges.Description;
                        GenJournalLine."Currency Code" := "Currency Code";
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := ChargeAmount;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := '';//TransactionCharges."G/L Account";
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                        GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                        //credit
                        LineNo += 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := JTemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := No;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                        GenJournalLine."Account No." := TransactionCharges."G/L Account";//Account No";
                        GenJournalLine."External Document No." := "ID No";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := "Transaction Date";
                        GenJournalLine.Description := TransactionCharges.Description;
                        GenJournalLine."Currency Code" := "Currency Code";
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := -(ChargeAmount - SmsAmt);
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := '';
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                        GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        //Sms
                        if SmsAmt > 0 then begin
                            GenSetup.TestField("Sms Charge Account");
                            LineNo += 10000;
                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := JTemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                            GenJournalLine."Account No." := GenSetup."Sms Charge Account";
                            GenJournalLine."External Document No." := "ID No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Sms ' + TransactionCharges.Description;
                            GenJournalLine."Currency Code" := "Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := -SmsAmt;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            GenJournalLine."Bal. Account No." := '';
                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;
                        end;

                        //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                        if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                          (TransactionCharges."Recover Excise Dutys" = true) then begin


                            //Excise Duty

                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := JTemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := "Account No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            GenJournalLine."Currency Code" := "Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;

                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := JTemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                            GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            GenJournalLine."Currency Code" := "Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;
                            TChargeAmount := TChargeAmount + ChargeAmount;
                        end;
                    end;
                until TransactionCharges.Next = 0;
            end;



            //Charge withdrawal Frequency
            if Type = Type::"Cash Withdrawal" then begin
                if Account.Get("Account No") then begin
                    if AccountTypes.Get(Account."Product Type") then begin
                        if Account."Last Withdrawal Date" = 0D then begin
                            Account."Last Withdrawal Date" := Today;
                            Account.Modify;
                        end else begin
                            if CalcDate(AccountTypes."Withdrawal Interval", Account."Last Withdrawal Date") > Today then begin
                                //IF CALCDATE(AccountTypes."Withdrawal Interval",Account."Last Withdrawal Date") <= CALCDATE('1D',TODAY) THEN BEGIN


                                //Charges
                                TCharges := 0;

                                TransactionCharges.Reset;
                                TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
                                if TransactionCharges.Find('-') then begin
                                    repeat

                                        if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Withdrawal Frequency") then begin

                                            LineNo := LineNo + 10000;

                                            ChargeAmount := 0;
                                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                                ChargeAmount := (Amount * TransactionCharges."Percentage of Amount") * 0.01
                                            else
                                                ChargeAmount := TransactionCharges."Charge Amount";

                                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                                                TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                                TariffDetails.Reset;
                                                TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                                if TariffDetails.Find('-') then begin
                                                    repeat
                                                        if (Amount >= TariffDetails."Lower Limit") and (Amount <= TariffDetails."Upper Limit") then begin
                                                            if TariffDetails."Use Percentage" = true then begin
                                                                ChargeAmount := Amount * TariffDetails.Percentage * 0.01;
                                                            end else begin
                                                                ChargeAmount := TariffDetails."Charge Amount";
                                                            end;
                                                        end;
                                                    until TariffDetails.Next = 0;
                                                end;
                                            end;


                                            //Dont charge Transactional Charges
                                            if SavingsACC.Get("Account No") then begin
                                                if Employer.Get(SavingsACC."Employer Code") then begin
                                                    if Employer."Dont Charge Transactions" then
                                                        ChargeAmount := 0;
                                                end;
                                            end;
                                            //Dont charge Transactional Charges

                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := JTemplate;
                                            GenJournalLine."Journal Batch Name" := JBatch;
                                            GenJournalLine."Document No." := No;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := "Account No";
                                            GenJournalLine."External Document No." := "ID No";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Posting Date" := "Transaction Date";
                                            GenJournalLine.Description := TransactionCharges.Description;
                                            GenJournalLine."Currency Code" := "Currency Code";
                                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                                            GenJournalLine.Amount := ChargeAmount;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                            GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                            if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                                              (TransactionCharges."Recover Excise Dutys" = true) then begin

                                                //Excise Duty

                                                /*LineNo:=LineNo+10000;

                                                GenJournalLine.INIT;
                                                GenJournalLine."Journal Template Name":=JTemplate;
                                                GenJournalLine."Journal Batch Name":=JBatch;
                                                GenJournalLine."Document No.":=No;
                                                GenJournalLine."Line No.":=LineNo;
                                                GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                                GenJournalLine."Account No.":="Account No";
                                                GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                                GenJournalLine."Posting Date":="Transaction Date";
                                                GenJournalLine.Description:='Excise Duty';
                                                GenJournalLine."Currency Code":="Currency Code";
                                                GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                                GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                                                GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                                GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                                GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                                                GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                                GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                                                GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                                                GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                                IF GenJournalLine.Amount<>0 THEN
                                                GenJournalLine.INSERT;*/
                                                LineNo := LineNo + 10000;

                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := JTemplate;
                                                GenJournalLine."Journal Batch Name" := JBatch;
                                                GenJournalLine."Document No." := No;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := "Account No";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Posting Date" := "Transaction Date";
                                                GenJournalLine.Description := 'Excise Duty';
                                                GenJournalLine."Currency Code" := "Currency Code";
                                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                                GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                                //VEND0108
                                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;

                                                LineNo := LineNo + 10000;

                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := JTemplate;
                                                GenJournalLine."Journal Batch Name" := JBatch;
                                                GenJournalLine."Document No." := No;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                                GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Posting Date" := "Transaction Date";
                                                GenJournalLine.Description := 'Excise Duty';
                                                GenJournalLine."Currency Code" := "Currency Code";
                                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                                GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                                //VEND0108
                                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;


                                                TChargeAmount := TChargeAmount + ChargeAmount;
                                            end;
                                        end;
                                    until TransactionCharges.Next = 0;
                                end;

                            end;
                            Account."Last Withdrawal Date" := Today;
                            Account.Modify;

                        end;
                    end;
                end;
            end;
            //Charge withdrawal Frequency



            //Penalty of maximum amount on transaction
            if Type = Type::"Cash Withdrawal" then begin
                if TransType.Get("Transaction Type") then begin

                    Trans.Reset;
                    Trans.SetRange(Trans."Transaction Date", Today);
                    Trans.SetRange(Trans."Account No", "Account No");
                    Trans.SetRange(Posted, true);
                    Trans.SetRange(Trans.Type, Trans.Type::"Cash Withdrawal");
                    if Trans.FindSet then begin
                        Trans.CalcSums(Trans.Amount);


                    end;
                end;

                if Trans.Amount > TransType."Upper Limit" then begin


                    //Charges
                    TCharges := 0;

                    TransactionCharges.Reset;
                    TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
                    if TransactionCharges.Find('-') then begin
                        repeat

                            if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Withdrawn Amount") then begin

                                LineNo := LineNo + 10000;

                                ChargeAmount := 0;
                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                    ChargeAmount := (Amount * TransactionCharges."Percentage of Amount") * 0.01
                                else
                                    ChargeAmount := TransactionCharges."Charge Amount";

                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                                    TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                    TariffDetails.Reset;
                                    TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                    if TariffDetails.Find('-') then begin
                                        repeat
                                            if (Amount >= TariffDetails."Lower Limit") and (Amount <= TariffDetails."Upper Limit") then begin
                                                if TariffDetails."Use Percentage" = true then begin
                                                    ChargeAmount := Amount * TariffDetails.Percentage * 0.01;
                                                end else begin
                                                    ChargeAmount := TariffDetails."Charge Amount";
                                                end;
                                            end;
                                        until TariffDetails.Next = 0;
                                    end;
                                end;


                                //Dont charge Transactional Charges
                                if SavingsACC.Get("Account No") then begin
                                    if Employer.Get(SavingsACC."Employer Code") then begin
                                        if Employer."Dont Charge Transactions" then
                                            ChargeAmount := 0;
                                    end;
                                end;
                                //Dont charge Transactional Charges

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := JTemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := No;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := "Account No";
                                GenJournalLine."External Document No." := "ID No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := "Transaction Date";
                                GenJournalLine.Description := TransactionCharges.Description;
                                GenJournalLine."Currency Code" := "Currency Code";
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := ChargeAmount;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                                  (TransactionCharges."Recover Excise Dutys" = true) then begin

                                    //Excise Duty

                                    /*LineNo:=LineNo+10000;

                                    GenJournalLine.INIT;
                                    GenJournalLine."Journal Template Name":=JTemplate;
                                    GenJournalLine."Journal Batch Name":=JBatch;
                                    GenJournalLine."Document No.":=No;
                                    GenJournalLine."Line No.":=LineNo;
                                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                    GenJournalLine."Account No.":="Account No";
                                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date":="Transaction Date";
                                    GenJournalLine.Description:='Excise Duty';
                                    GenJournalLine."Currency Code":="Currency Code";
                                    GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                    GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                                    GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                                    GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    IF GenJournalLine.Amount<>0 THEN
                                    GenJournalLine.INSERT;*/
                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := JTemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    GenJournalLine."Account No." := "Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := "Transaction Date";
                                    GenJournalLine.Description := 'Excise Duty';
                                    GenJournalLine."Currency Code" := "Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := JTemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                    GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := "Transaction Date";
                                    GenJournalLine.Description := 'Excise Duty';
                                    GenJournalLine."Currency Code" := "Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;


                                    TChargeAmount := TChargeAmount + ChargeAmount;
                                end;
                            end;
                        until TransactionCharges.Next = 0;
                    end;
                end;
            end;


            //Penalty of maximum amount on transaction


            if Type = Type::"Credit Receipt" then begin
                //for credit receipt only
                Loans.Reset;
                Loans.SetRange(Loans."Member No.", "Member No.");
                if Loans.FindFirst then begin
                    Loans.TestField("Global Dimension 1 Code");
                    Loans.TestField("Global Dimension 2 Code");
                    DBranch := Loans."Global Dimension 2 Code";
                    DActivity := Loans."Global Dimension 1 Code";
                end;
                PostCredit(CashierTrans, JTemplate, JBatch, TillNo, DBranch, DActivity);
            end;

            //Post New
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then begin
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
            end;
            //Post New

            Post := false;
            Post := JournlPosted.PostedSuccessfully();
            if Post then begin
                Posted := true;
                "Date Posted" := "Transaction Date";//TODAY;
                "Time Posted" := Time;
                "Posted By" := UserId;
                Modify;
            end;

            //Advice Loan -------------Advice Savings Accounts
            CTransLines.Reset;
            CTransLines.SetRange("Transaction No", No);
            if CTransLines.Find('-') then begin
                repeat
                    if Loans.Get(CTransLines."Loan No") then
                        Loans.Validate(Repayment);
                    if SavingsACC.Get(CTransLines."Account No") then
                        SavingsACC.Validate("Pledge Amount");
                until CTransLines.Next = 0;
            end;

            if SavingsACC.Get("Account No") then begin
                MobileNo := SavingsACC."Mobile Phone No";
            end;

            if Type = Type::"Cash Withdrawal" then
                SendSMS.SendSms(Sourcetype::"Cash Withdrawal Confirm", MobileNo, Format(Type) + Text0009 + Format(Amount) + Text0011 +
                           Format(Today) + ' ' + Format(Time) + Text0012 + Text0013 + COMPANYNAME + Text0019, "Account No", "Account No", false)
            else
                SendSMS.SendSms(Sourcetype::"Deposit Confirmation", MobileNo, Format(Type) + Text0009 + Format(Amount) + Text0011 +
                           Format(Today) + ' ' + Format(Time) + Text0012 + Text0013 + COMPANYNAME + Text0019, "Account No", "Account No", false);

        end;

    end;

    local procedure PostChequeDep(CashierTrans: Record "Cashier Transactions"; JTemplate: Code[20]; JBatch: Code[20]; DBranch: Code[20]; DActivity: Code[20])
    var
        GenSetup: Record "General Set-Up";
        Acc: Record "Savings Accounts";
        BankSetup: Record "Banking User Template";
        BankAccount: Record "Bank Account";
        CurrentTellerAmount: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        Account: Record "Savings Accounts";
        AccountTypes: Record "Product Factory";
        ChBank: Code[20];
        Trans: Record "Cashier Transactions";
    begin
        with CashierTrans do begin

            GenSetup.Get;

            ChBank := "Bank Account";

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            LineNo := LineNo + 10000;

            GenJournalLine.Init;
            GenJournalLine."Journal Template Name" := JTemplate;
            GenJournalLine."Journal Batch Name" := JBatch;
            GenJournalLine."Document No." := No;
            GenJournalLine."External Document No." := "Cheque No";
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
            GenJournalLine."Account No." := "Account No";
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date" := "Transaction Date";
            GenJournalLine.Description := PadStr("Transaction Description" + '-' + Remarks, 50);
            GenJournalLine."Currency Code" := "Currency Code";
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            GenJournalLine.Amount := -Amount;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            if GenJournalLine.Amount <> 0 then
                GenJournalLine.Insert;

            LineNo := LineNo + 10000;

            GenJournalLine.Init;
            GenJournalLine."Journal Template Name" := JTemplate;
            GenJournalLine."Journal Batch Name" := JBatch;
            GenJournalLine."Document No." := No;
            GenJournalLine."External Document No." := "Cheque No";
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
            GenJournalLine."Account No." := ChBank;
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date" := "Transaction Date";
            GenJournalLine.Description := "Account Name";
            GenJournalLine."Currency Code" := "Currency Code";
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            GenJournalLine.Amount := Amount;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            if GenJournalLine.Amount <> 0 then
                GenJournalLine.Insert;

            //Charges
            TCharges := 0;

            TransactionCharges.Reset;
            TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
            if TransactionCharges.Find('-') then begin
                repeat

                    if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) or
                    (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Stamp Duty") then begin

                        LineNo := LineNo + 10000;

                        ChargeAmount := 0;
                        if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                            ChargeAmount := (Amount * TransactionCharges."Percentage of Amount") * 0.01
                        else
                            ChargeAmount := TransactionCharges."Charge Amount";

                        if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                            TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                            TariffDetails.Reset;
                            TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                            if TariffDetails.Find('-') then begin
                                repeat
                                    if (Amount >= TariffDetails."Lower Limit") and (Amount <= TariffDetails."Upper Limit") then begin
                                        if TariffDetails."Use Percentage" = true then begin
                                            ChargeAmount := Amount * TariffDetails.Percentage * 0.01;
                                        end else begin
                                            ChargeAmount := TariffDetails."Charge Amount";
                                        end;
                                    end;
                                until TariffDetails.Next = 0;
                            end;
                        end;



                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := JTemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := No;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No." := "Account No";
                        GenJournalLine."External Document No." := "ID No";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := "Transaction Date";
                        GenJournalLine.Description := TransactionCharges.Description;
                        GenJournalLine."Currency Code" := "Currency Code";
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := ChargeAmount;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                        GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;


                        //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                        if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                          (TransactionCharges."Recover Excise Dutys" = true) then begin


                            //Excise Duty

                            /*LineNo:=LineNo+10000;

                            GenJournalLine.INIT;
                            GenJournalLine."Journal Template Name":=JTemplate;
                            GenJournalLine."Journal Batch Name":=JBatch;
                            GenJournalLine."Document No.":=No;
                            GenJournalLine."Line No.":=LineNo;
                            GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                            GenJournalLine."Account No.":="Account No";
                            GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date":="Transaction Date";
                            GenJournalLine.Description:='Excise Duty';
                            GenJournalLine."Currency Code":="Currency Code";
                            GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                            GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                            GenJournalLine.VALIDATE(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                            GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                            GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                            GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                            GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                            IF GenJournalLine.Amount<>0 THEN
                            GenJournalLine.INSERT;*/
                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := JTemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := "Account No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            GenJournalLine."Currency Code" := "Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;

                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := JTemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                            GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            GenJournalLine."Currency Code" := "Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;


                            TChargeAmount := TChargeAmount + ChargeAmount;
                        end;
                    end;
                until TransactionCharges.Next = 0;
            end;




            //Post New
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then begin
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
            end;

            //Post New

            Post := false;
            Post := JournlPosted.PostedSuccessfully();
            if Post then begin

                Posted := true;
                "Date Posted" := Today;
                "Time Posted" := Time;
                "Posted By" := UserId;
                Modify;
            end;


            //Advice Loan -------------Advice Savings Accounts
            CTransLines.Reset;
            CTransLines.SetRange("Transaction No", No);
            if CTransLines.Find('-') then begin
                repeat
                    if Loans.Get(CTransLines."Loan No") then
                        Loans.Validate(Repayment);
                    if SavingsACC.Get(CTransLines."Account No") then
                        SavingsACC.Validate("Pledge Amount");
                until CTransLines.Next = 0;
            end;
        end;

    end;

    local procedure PostBankersCheq(CashierTrans: Record "Cashier Transactions"; JTemplate: Code[20]; JBatch: Code[20]; DBranch: Code[20]; DActivity: Code[20])
    var
        Acc: Record "Savings Accounts";
        BankingTemp: Record "Banking User Template";
        Text0001: label 'This account has been blocked from receiving payments.';
        ChBank: Code[20];
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        TransactionCharges: Record "Transaction Charges";
        TCharges: Decimal;
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        GenSetup: Record "General Set-Up";
        TChargeAmount: Decimal;
        Text0002: label 'You cannot issue a Bankers cheque more than the available balance unless authorised.';
        BRegister: Record "Bankers Cheques Register";
    begin

        with CashierTrans do begin

            if Acc.Get("Account No") then begin
                if Acc.Blocked = Acc.Blocked::Debit then
                    Error(Text0001);
            end;
            //Kigen
            /*
            IF BankingTemp.GET(USERID) THEN BEGIN
            BankingTemp.TESTFIELD(BankingTemp."Bankers Cheque Account");
            ChBank:=BankingTemp."Bankers Cheque Account";
            END;
            */
            ChBank := "Bank Account";


            if Type = Type::"Bankers Cheque" then begin
                if "Available Balance" < Amount then begin

                    Message(Text0002);

                    exit;
                end;
            end;

            CheckBankersNo("Bankers Cheque No", "Global Dimension 2 Code", Amount);


            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            LineNo := LineNo + 10000;

            GenJournalLine.Init;
            GenJournalLine."Journal Template Name" := JTemplate;
            GenJournalLine."Journal Batch Name" := JBatch;
            GenJournalLine."Document No." := No;
            GenJournalLine."External Document No." := "Bankers Cheque No";
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
            GenJournalLine."Account No." := "Account No";
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date" := "Transaction Date";
            GenJournalLine.Description := "Transaction Description" + '-' + Payee;
            GenJournalLine."Currency Code" := "Currency Code";
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            GenJournalLine.Amount := Amount;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            if GenJournalLine.Amount <> 0 then
                GenJournalLine.Insert;

            LineNo := LineNo + 10000;

            GenJournalLine.Init;
            GenJournalLine."Journal Template Name" := JTemplate;
            GenJournalLine."Journal Batch Name" := JBatch;
            GenJournalLine."Document No." := No;
            GenJournalLine."External Document No." := "Bankers Cheque No";
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
            GenJournalLine."Account No." := ChBank;
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date" := "Transaction Date";
            GenJournalLine.Description := Payee + '-' + "Cheque No";
            GenJournalLine."Currency Code" := "Currency Code";
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            GenJournalLine.Amount := -Amount;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            if GenJournalLine.Amount <> 0 then
                GenJournalLine.Insert;



            //Charges
            TCharges := 0;
            GenSetup.Get;

            TransactionCharges.Reset;
            TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
            if TransactionCharges.Find('-') then begin
                repeat
                    LineNo := LineNo + 10000;

                    ChargeAmount := 0;
                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                        ChargeAmount := (Amount * TransactionCharges."Percentage of Amount") * 0.01
                    else
                        ChargeAmount := TransactionCharges."Charge Amount";

                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                        TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                        TariffDetails.Reset;
                        TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                        if TariffDetails.Find('-') then begin
                            repeat
                                if (Amount >= TariffDetails."Lower Limit") and (Amount <= TariffDetails."Upper Limit") then begin
                                    if TariffDetails."Use Percentage" = true then begin
                                        ChargeAmount := Amount * TariffDetails.Percentage * 0.01;
                                    end else begin
                                        ChargeAmount := TariffDetails."Charge Amount";
                                    end;
                                end;
                            until TariffDetails.Next = 0;
                        end;
                    end;



                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := JTemplate;
                    GenJournalLine."Journal Batch Name" := JBatch;
                    GenJournalLine."Document No." := No;
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := "Account No";
                    GenJournalLine."External Document No." := "ID No";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date" := "Transaction Date";
                    GenJournalLine.Description := TransactionCharges.Description;
                    GenJournalLine."Currency Code" := "Currency Code";
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount := ChargeAmount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;


                    //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                    if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                      (TransactionCharges."Recover Excise Dutys" = true) then begin


                        //Excise Duty

                        /*LineNo:=LineNo+10000;

                        GenJournalLine.INIT;
                        GenJournalLine."Journal Template Name":=JTemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":=No;
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                        GenJournalLine."Account No.":="Account No";
                        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":="Transaction Date";
                        GenJournalLine.Description:='Excise Duty';
                        GenJournalLine."Currency Code":="Currency Code";
                        GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                        GenJournalLine.VALIDATE(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                        GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                        GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                        IF GenJournalLine.Amount<>0 THEN
                        GenJournalLine.INSERT;*/
                        LineNo := LineNo + 10000;

                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := JTemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := No;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No." := "Account No";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := "Transaction Date";
                        GenJournalLine.Description := 'Excise Duty';
                        GenJournalLine."Currency Code" := "Currency Code";
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                        //VEND0108
                        //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                        GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        LineNo := LineNo + 10000;

                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := JTemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := No;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                        GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := "Transaction Date";
                        GenJournalLine.Description := 'Excise Duty';
                        GenJournalLine."Currency Code" := "Currency Code";
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                        //VEND0108
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                        GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;


                        TChargeAmount := TChargeAmount + ChargeAmount;
                    end;
                until TransactionCharges.Next = 0;
            end;

            //Post New
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then begin
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
            end;
            //Post New

            Post := false;
            Post := JournlPosted.PostedSuccessfully();
            if Post then begin
                Posted := true;
                "Date Posted" := Today;
                "Time Posted" := Time;
                "Posted By" := UserId;
                Modify;
            end;

            BRegister.Reset;
            BRegister.SetRange(BRegister."Cheque No.", "Bankers Cheque No");
            if BRegister.Find('-') then begin
                BRegister.Status := BRegister.Status::Approved;
                BRegister.Modify;
            end;


        end;

    end;

    local procedure PostCredit(CashierTrans: Record "Cashier Transactions"; JTemplate: Code[20]; JBatch: Code[20]; TillNo: Code[20]; DBranch: Code[20]; DActivity: Code[20])
    var
        CTransLines: Record "Cashier Transaction Lines";
        GenJournalLine: Record "Gen. Journal Line";
        UserSetup: Record "User Setup";
    begin
        with CashierTrans do begin
            if UserSetup.Get(UserId) then begin
                DActivity := UserSetup."Global Dimension 1 Code";
                DBranch := UserSetup."Global Dimension 2 Code";
            end;
            LineNo := LineNo + 10000;

            GenJournalLine.Init;
            GenJournalLine."Journal Template Name" := JTemplate;
            GenJournalLine."Journal Batch Name" := JBatch;
            GenJournalLine."Document No." := No;
            GenJournalLine."External Document No." := "Cheque No";
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
            GenJournalLine."Account No." := TillNo;
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date" := "Transaction Date";
            GenJournalLine.Description := Payee;
            GenJournalLine."Currency Code" := "Currency Code";
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            GenJournalLine.Amount := Amount;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            if GenJournalLine.Amount <> 0 then
                GenJournalLine.Insert;

            CTransLines.Reset;
            CTransLines.SetRange(CTransLines."Transaction No", No);
            if CTransLines.Find('-') then begin
                repeat
                    if Loans.Get(CTransLines."Loan No") then
                        DActivity := Loans."Global Dimension 1 Code";
                    ;
                    DBranch := Loans."Global Dimension 2 Code";
                    LineNo := LineNo + 10000;

                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := JTemplate;
                    GenJournalLine."Journal Batch Name" := JBatch;
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Document No." := No;
                    GenJournalLine."External Document No." := "Cheque No";
                    GenJournalLine."Posting Date" := "Transaction Date";
                    if CTransLines.Type = CTransLines.Type::Credit then
                        GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Credit
                    else if CTransLines.Type = CTransLines.Type::Savings then
                        GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Savings;
                    GenJournalLine.Description := 'Credit Receipt - ' + Format(CTransLines."Transaction Type");
                    GenJournalLine."Account No." := CTransLines."Account No";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Amount := -CTransLines.Amount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Currency Code" := "Currency Code";
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine."Transaction Type" := CTransLines."Transaction Type";
                    GenJournalLine."Loan No" := CTransLines."Loan No";
                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;



                    //Sort Bills
                    if CTransLines."Transaction Type" = CTransLines."transaction type"::Repayment then begin
                        if Loans.Get(CTransLines."Loan No") then
                            DActivity := Loans."Global Dimension 1 Code";
                        DBranch := Loans."Global Dimension 2 Code";
                        LineNo := LineNo + 10000;

                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := JTemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Document No." := No;
                        GenJournalLine."External Document No." := "Cheque No";
                        GenJournalLine."Posting Date" := "Transaction Date";
                        if CTransLines.Type = CTransLines.Type::Credit then
                            GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Credit
                        else if CTransLines.Type = CTransLines.Type::Savings then
                            GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Savings;
                        GenJournalLine.Description := 'Credit Receipt - ' + Format(CTransLines."transaction type"::Bills);
                        GenJournalLine."Account No." := CTransLines."Account No";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine.Amount := -CTransLines.Amount;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Currency Code" := "Currency Code";
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine."Transaction Type" := CTransLines."transaction type"::Bills;
                        GenJournalLine."Loan No" := CTransLines."Loan No";
                        GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                        GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        ProductFactory.Get(CTransLines."Product Type");
                        GenJournalLine."Bal. Account No." := ProductFactory."Bill Account Paid";
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                    end;
                //End of Bills
                until CTransLines.Next = 0;
            end;
        end;
    end;


    procedure PostTCIssue(TCTrans: Record "Treasury Cashier Transactions")
    var
        Text0004: label 'The money has already been issued.';
        BankingSetup: Record "Banking User Template";
        Text0005: label 'You do not have permission to transact on this teller till/Account.';
        Banks: Record "Bank Account";
        BankBal: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        Temp: Record "Banking User Template";
        JTemplate: Code[20];
        JBatch: Code[20];
        TillNo: Code[50];
        DBranch: Code[20];
        DActivity: Code[20];
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in User Setup';
        UserSetup: Record "User Setup";
        Text0007: label 'Please specify an amount greater than zero.';
        ToAccount: Code[50];
        FromAccount: Code[50];
        Text0008: label 'Coinage Amount must be equal to the amount';
    begin

        with TCTrans do begin



            //Cyrus
            Temp.Get(UserId);

            JTemplate := Temp."Cashier Journal Template";
            JBatch := Temp."Cashier Journal Batch";
            TillNo := Temp."Default  Bank";


            if JTemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;

            if TillNo = '' then begin
                Error(Text0003);
            end;


            CheckTillCurrency(TillNo, "Currency Code");

            UserSetup.Reset;
            UserSetup.SetRange(UserSetup."User ID", UpperCase(UserId));
            if UserSetup.Find('-') then begin
                UserSetup.TestField(UserSetup."Global Dimension 2 Code");
                UserSetup.TestField(UserSetup."Global Dimension 1 Code");
                DBranch := UserSetup."Global Dimension 2 Code";
                DActivity := UserSetup."Global Dimension 1 Code";
            end;

            TestField(Amount);
            TestField("From Account");
            TestField("To Account");

            if Amount <= 0 then
                Error(Text0007);

            if Amount <> "Total Cash on Treasury Coinage" then
                Error(Text0008);

            if ("Transaction Type" = "transaction type"::"Issue To Teller") or
            ("Transaction Type" = "transaction type"::"Return To Treasury") or
            ("Transaction Type" = "transaction type"::"Inter Teller Transfers") or
            ("Transaction Type" = "transaction type"::"Branch Treasury Transactions") or
            ("Transaction Type" = "transaction type"::"End of Day Return to Treasury")

             then begin

                if Issued = Issued::Yes then
                    Error(Text0004);



                BankingSetup.Reset;
                BankingSetup.SetRange(BankingSetup.UserID, "From Account");
                if BankingSetup.Find('-') then begin
                    if UpperCase(UserId) <> BankingSetup.UserID then
                        Error(Text0005);
                end;


                Banks.Reset;
                Banks.SetRange(Banks."No.", TillNo);
                if Banks.Find('-') then begin
                    Banks.CalcFields(Banks."Balance (LCY)");
                    BankBal := Banks."Balance (LCY)";
                    if Type = Type::" " then begin
                        if (Amount) > BankBal then
                            Error('You cannot issue more than the account balance.')
                    end else
                        if Type = Type::Excess then begin
                            if (Amount - "Excess/Shortage Amount") > BankBal then
                                Error('You cannot issue more than the account balance.')
                        end else
                            if Type = Type::Shortage then begin
                                if (Amount + "Excess/Shortage Amount") > BankBal then begin
                                    Error('You cannot issue more than the account balance.')
                                end;
                            end;
                end;

                if Confirm('Are you sure you want to make this issue?', false) = true then begin
                    Issued := Issued::Yes;
                    "Date Issued" := Today;
                    "Time Issued" := Time;
                    "Issued By" := UpperCase(UserId);
                    Modify;
                end;
                Message('Money successfully issued/Returned.');
            end else

                if "Transaction Type" = "transaction type"::"Return To Bank" then begin
                    TestField(Amount);
                    TestField("From Account");
                    TestField("To Account");


                    BankingSetup.Reset;
                    BankingSetup.SetRange(BankingSetup.UserID, "From Account");
                    if BankingSetup.Find('-') then begin
                        FromAccount := BankingSetup."Default  Bank";
                    end;

                    ToAccount := "To Account";

                    Banks.Reset;
                    Banks.SetRange(Banks."No.", FromAccount);//"From Account");
                    if Banks.Find('-') then begin
                        Banks.CalcFields("Balance (LCY)");
                        if Amount > Banks."Balance (LCY)" then
                            Error('You cannot receive more than balance in ' + "From Account")
                    end;

                    Banks.Reset;
                    Banks.SetRange(Banks."No.", FromAccount);
                    if Banks.Find('-') then begin
                        Banks.CalcFields(Banks."Balance (LCY)", Banks.Balance);
                        BankBal := Banks.Balance;//Banks."Balance (LCY)";
                        if Amount > BankBal then begin
                            Error('You cannot return more than the account balance.')
                        end;
                    end;

                    if Confirm('Are you sure you want to make this return?', false) = false then
                        exit;


                    //Delete any items present
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange(GenJournalLine."Journal Template Name", JTemplate);
                    GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", JBatch);
                    GenJournalLine.DeleteAll;


                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := JTemplate;
                    GenJournalLine."Journal Batch Name" := JBatch;
                    GenJournalLine."Document No." := No;
                    GenJournalLine."External Document No." := "External Document No.";
                    GenJournalLine."Line No." := 10000;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                    GenJournalLine."Account No." := FromAccount;
                    GenJournalLine."Posting Date" := TCTrans."Posting Date";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := Description;
                    GenJournalLine."Currency Code" := "Currency Code";
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount := -Amount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"Bank Account";
                    GenJournalLine."Bal. Account No." := ToAccount;
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    GenJournalLine.Reset;
                    GenJournalLine.SetRange(GenJournalLine."Journal Template Name", JTemplate);
                    GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", JBatch);
                    if GenJournalLine.Find('-') then
                        Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJournalLine);

                    Post := false;
                    Post := JournlPosted.PostedSuccessfully();
                    if Post then begin
                        Posted := true;
                        "Date Posted" := Today;
                        "Time Posted" := Time;
                        "Posted By" := UpperCase(UserId);
                        Received := Received::Yes;
                        "Date Received" := Today;
                        "Time Received" := Time;
                        "Received By" := UpperCase(UserId);
                        Modify;
                    end;
                end else
                    Message('Only applicable for teller, treasury & Bank Issues/Returns.');

        end;
    end;


    procedure PostTCReceive(TCTrans: Record "Treasury Cashier Transactions")
    var
        CurrentTellerAmount: Decimal;
        BankingSetup: Record "Banking User Template";
        Banks: Record "Bank Account";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        Temp: Record "Banking User Template";
        JTemplate: Code[20];
        JBatch: Code[20];
        TillNo: Code[20];
        DBranch: Code[20];
        DActivity: Code[20];
        UserSetup: Record "User Setup";
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in User Setup';
        Text0007: label 'Please specify an amount greater than zero.';
        ToAccount: Code[20];
        FromAccount: Code[20];
        ShortageAcc: Code[20];
        ExcessAcc: Code[20];
    begin

        with TCTrans do begin

            //Cyrus

            Temp.Get(UserId);

            JTemplate := Temp."Cashier Journal Template";
            JBatch := Temp."Cashier Journal Batch";
            TillNo := Temp."Default  Bank";

            if JTemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;

            if TillNo = '' then begin
                Error(Text0003);
            end;

            CheckTillCurrency(TillNo, "Currency Code");

            UserSetup.Reset;
            UserSetup.SetRange(UserSetup."User ID", UpperCase(UserId));
            if UserSetup.Find('-') then begin
                UserSetup.TestField(UserSetup."Global Dimension 2 Code");
                UserSetup.TestField(UserSetup."Global Dimension 1 Code");
                DBranch := UserSetup."Global Dimension 2 Code";
                DActivity := UserSetup."Global Dimension 1 Code";
            end;

            TestField(Amount);
            TestField("From Account");
            TestField("To Account");

            if Amount <= 0 then
                Error(Text0007);


            if "Transaction Type" = "transaction type"::"Receive From Bank" then begin
                TestField("External Document No.");

                BankingSetup.Reset;
                BankingSetup.SetRange(BankingSetup.UserID, "To Account");
                if BankingSetup.Find('-') then begin
                    ToAccount := BankingSetup."Default  Bank";
                end;
                FromAccount := "From Account";

            end;



            CurrentTellerAmount := 0;

            if Posted then
                Error('The transaction has already been received and posted.');


            if ("Transaction Type" = "transaction type"::"Issue To Teller") or
               ("Transaction Type" = "transaction type"::"Branch Treasury Transactions") or
              ("Transaction Type" = "transaction type"::"Return To Treasury") or
              ("Transaction Type" = "transaction type"::"End of Day Return to Treasury") or
               ("Transaction Type" = "transaction type"::"Inter Teller Transfers")

               then begin
                if Issued = Issued::No then
                    Error('The issue has not yet been made and therefore you cannot continue with this transaction.');


                BankingSetup.Reset;
                BankingSetup.SetRange(BankingSetup.UserID, "To Account");
                if BankingSetup.Find('-') then begin
                    if UpperCase(UserId) <> BankingSetup.UserID then
                        Error('You do not have permission to transact on this teller till/Account.');

                    ToAccount := BankingSetup."Default  Bank";

                    Banks.Reset;
                    Banks.SetRange(Banks."No.", ToAccount);
                    if Banks.Find('-') then begin
                        Banks.CalcFields(Banks."Balance (LCY)");
                        CurrentTellerAmount := Banks."Balance (LCY)";

                        if CurrentTellerAmount + Amount > BankingSetup."Max. Cashier Withholding" then
                            Error('The transaction will result in the teller having a balance more than the maximum allowable therefor terminated.');

                        /*
                        IF Type=Type::" " THEN BEGIN
                        IF CurrentTellerAmount+Amount>BankingSetup."Max. Cashier Withholding" THEN
                        ERROR('The transaction will result in the teller having a balance more than the maximum allowable therefor terminated.');
                        END ELSE
                        IF Type=Type::Excess THEN BEGIN
                        IF CurrentTellerAmount+Amount+"Excess/Shortage Amount">BankingSetup."Max. Cashier Withholding" THEN
                        ERROR('The transaction will result in the teller having a balance more than the maximum allowable therefor terminated.');
                        END ELSE
                        IF Type=Type::Shortage THEN BEGIN
                        IF CurrentTellerAmount+Amount-"Excess/Shortage Amount">BankingSetup."Max. Cashier Withholding" THEN
                        ERROR('The transaction will result in the teller having a balance more than the maximum allowable therefor terminated.');
                        END;
                        */
                    end;
                end;

                BankingSetup.Reset;
                BankingSetup.SetRange(BankingSetup.UserID, "From Account");
                if BankingSetup.Find('-') then begin
                    FromAccount := BankingSetup."Default  Bank";
                    ExcessAcc := BankingSetup."Excess Account";
                    ShortageAcc := BankingSetup."Shortage Account";
                end;

            end;



            if Confirm('Are you sure you want to make this receipt?', false) = false then exit;

            //Delete any items present
            GenJournalLine.Reset;
            GenJournalLine.SetRange(GenJournalLine."Journal Template Name", JTemplate);
            GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            //==Post Normal

            LineNo += 10000;
            GenJournalLine.Init;
            GenJournalLine."Journal Template Name" := JTemplate;
            GenJournalLine."Journal Batch Name" := JBatch;
            GenJournalLine."Document No." := No;
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
            GenJournalLine."Account No." := FromAccount;
            GenJournalLine."External Document No." := "External Document No.";
            GenJournalLine."Posting Date" := TCTrans."Posting Date";
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine.Description := Description;
            GenJournalLine."Currency Code" := "Currency Code";
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            if Type = Type::Excess then
                GenJournalLine.Amount := -(Amount - "Excess/Shortage Amount")
            else if Type = Type::Shortage then
                GenJournalLine.Amount := -Amount
            else if Type = Type::" " then
                GenJournalLine.Amount := -Amount;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"Bank Account";
            GenJournalLine."Bal. Account No." := ToAccount;
            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            if GenJournalLine.Amount <> 0 then
                GenJournalLine.Insert;
            //END;


            //Posting Excess
            if Type = Type::Excess then begin

                LineNo += 10000;
                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := JTemplate;
                GenJournalLine."Journal Batch Name" := JBatch;
                GenJournalLine."Document No." := No;
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                GenJournalLine."Account No." := ToAccount;
                GenJournalLine."External Document No." := "External Document No.";
                GenJournalLine."Posting Date" := TCTrans."Posting Date";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine.Description := 'Excess From Cashier';
                GenJournalLine."Currency Code" := "Currency Code";
                GenJournalLine.Validate(GenJournalLine."Currency Code");
                GenJournalLine.Amount := "Excess/Shortage Amount";
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::Customer;
                GenJournalLine."Bal. Account No." := ExcessAcc;
                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

            end;
            //Posting Excess


            //Posting Shortage
            if Type = Type::Shortage then begin

                LineNo += 10000;
                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := JTemplate;
                GenJournalLine."Journal Batch Name" := JBatch;
                GenJournalLine."Document No." := No;
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                GenJournalLine."Account No." := ToAccount;
                GenJournalLine."External Document No." := "External Document No.";
                GenJournalLine."Posting Date" := TCTrans."Posting Date";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine.Description := 'Shortage From Cashier';
                GenJournalLine."Currency Code" := "Currency Code";
                GenJournalLine.Validate(GenJournalLine."Currency Code");
                GenJournalLine.Amount := "Excess/Shortage Amount";
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::Customer;
                GenJournalLine."Bal. Account No." := ShortageAcc;
                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

            end;
            //Posting Shortage

            GenJournalLine.Reset;
            GenJournalLine.SetRange(GenJournalLine."Journal Template Name", JTemplate);
            GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);

            Post := false;
            Post := JournlPosted.PostedSuccessfully();
            if Post then begin
                Posted := true;
                "Date Posted" := Today;
                "Time Posted" := Time;
                "Posted By" := UpperCase(UserId);
                Received := Received::Yes;
                "Date Received" := Today;
                "Time Received" := Time;
                "Received By" := UpperCase(UserId);
                Modify;
            end;
        end;

    end;


    procedure ClearCheques()
    var
        Transactions: Record "Cashier Transactions";
        GenJournalLine: Record "Gen. Journal Line";
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        Loans: Record Loans;
    begin
        Temp.Get(UserId);
        GenSetup.Get;


        Jtemplate := Temp."Cashier Journal Template";
        JBatch := Temp."Cashier Journal Batch";


        if Jtemplate = '' then begin
            Error(Text0001);
        end;

        if JBatch = '' then begin
            Error(Text0002);
        end;


        Transactions.Reset;
        Transactions.SetRange(Posted, true);
        Transactions.SetRange(Transactions.Select, true);
        Transactions.SetRange(Transactions."Cheque Status", Transactions."cheque status"::Pending);
        if Transactions.Find('-') then begin
            repeat

                if (Transactions.Type = Transactions.Type::"Cheque Deposit") or (Transactions.Type = Transactions.Type::"Credit Cheque") then begin
                    //IF Transactions."Expected Maturity Date"<= TODAY THEN BEGIN


                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    GenJournalLine.DeleteAll;
                    //Charges
                    TCharges := 0;
                    TransactionTypes.Reset;
                    TransactionTypes.SetRange(TransactionTypes.Code, Transactions."Clearing Charge");
                    if TransactionTypes.Find('-') then begin
                        TransactionCharges.Reset;
                        TransactionCharges.SetRange(TransactionCharges."Transaction Type", TransactionTypes.Code);
                        if TransactionCharges.Find('-') then begin
                            repeat
                                LineNo := LineNo + 10000;

                                ChargeAmount := 0;
                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                    ChargeAmount := (Transactions.Amount * TransactionCharges."Percentage of Amount") * 0.01
                                else
                                    ChargeAmount := TransactionCharges."Charge Amount";

                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                                    TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                    TariffDetails.Reset;
                                    TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                    if TariffDetails.Find('-') then begin
                                        repeat
                                            if (Transactions.Amount >= TariffDetails."Lower Limit") and (Transactions.Amount <= TariffDetails."Upper Limit") then begin
                                                if TariffDetails."Use Percentage" = true then begin
                                                    ChargeAmount := Transactions.Amount * TariffDetails.Percentage * 0.01;
                                                end else begin
                                                    ChargeAmount := TariffDetails."Charge Amount";
                                                end;
                                            end;
                                        until TariffDetails.Next = 0;
                                    end;
                                end;



                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := Transactions.No;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Transactions."Account No";
                                GenJournalLine."External Document No." := Transactions."ID No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := Transactions."Transaction Date";
                                GenJournalLine.Description := TransactionCharges.Description;
                                GenJournalLine."Currency Code" := Transactions."Currency Code";
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := ChargeAmount;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                if TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty" then begin

                                    //Excise Duty

                                    /*LineNo:=LineNo+10000;

                                    GenJournalLine.INIT;
                                    GenJournalLine."Journal Template Name":=Jtemplate;
                                    GenJournalLine."Journal Batch Name":=JBatch;
                                    GenJournalLine."Document No.":=Transactions.No;
                                    GenJournalLine."Line No.":=LineNo;
                                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                    GenJournalLine."Account No.":=Transactions."Account No";
                                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date":=Transactions."Transaction Date";
                                    GenJournalLine.Description:='Excise Duty';
                                    GenJournalLine."Currency Code":=Transactions."Currency Code";
                                    GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                    GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                                    GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code":=Transactions."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code":=Transactions."Global Dimension 2 Code";
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    IF GenJournalLine.Amount<>0 THEN
                                    GenJournalLine.INSERT;*/
                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := Transactions.No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    GenJournalLine."Account No." := Transactions."Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := Transactions."Transaction Date";
                                    GenJournalLine.Description := 'Excise Duty';
                                    GenJournalLine."Currency Code" := Transactions."Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := Transactions.No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                    GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := Transactions."Transaction Date";
                                    GenJournalLine.Description := 'Excise Duty';
                                    GenJournalLine."Currency Code" := Transactions."Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;


                                    TChargeAmount := TChargeAmount + ChargeAmount;
                                end;
                            until TransactionCharges.Next = 0;
                        end;
                    end;


                    //Recover Discounting
                    if Transactions."Discounted Amount" > 0 then begin

                        Loans.Reset;
                        Loans.SetRange(Loans.Remarks, Transactions.No);
                        Loans.SetRange(Loans."Member No.", Transactions."Member No.");
                        Loans.SetRange(Loans.Posted, true);
                        if Loans.Find('-') then begin
                            repeat

                                Loans.CalcFields(Loans."Outstanding Balance");

                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Document No." := Transactions.No;
                                GenJournalLine."External Document No." := Loans."Loan No.";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Credit;
                                GenJournalLine."Account No." := Loans."Loan Account";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine.Description := 'Discounting Loan Recovery';
                                GenJournalLine.Amount := -Loans."Outstanding Balance";
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                GenJournalLine."Loan No" := Loans."Loan No.";
                                GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;



                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Document No." := Transactions.No;
                                GenJournalLine."External Document No." := Loans."Loan No.";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Savings;
                                GenJournalLine."Account No." := Transactions."Account No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine.Description := 'Discounting Loan Recovery';
                                GenJournalLine.Amount := (Loans."Outstanding Balance");
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                            until Loans.Next = 0;

                        end else
                            Error('Discounting loan for %1 not found.', Transactions.No);
                    end;

                    //Recover Discounting



                    //Post New
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    if GenJournalLine.Find('-') then begin
                        Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                    end;
                    //Post New

                    Transactions."Cheque Status" := Transactions."cheque status"::Honoured;
                    Transactions."Date Cleared" := Today;
                    Transactions."Cleared By" := UserId;
                    Transactions.Modify;

                end;
            //END;
            until Transactions.Next = 0;
        end;

    end;


    procedure ClearChequesNew(ChequeClearence: Record "Cheque Clearence")
    var
        Transactions: Record "Cashier Transactions";
        GenJournalLine: Record "Gen. Journal Line";
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        Loans: Record Loans;
    begin
        with ChequeClearence do begin
            Temp.Get(UserId);
            GenSetup.Get;


            Jtemplate := Temp."Cashier Journal Template";
            JBatch := Temp."Cashier Journal Batch";


            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;


            Transactions.Reset;
            //Transactions.SETRANGE(Posted,TRUE);
            Transactions.SetRange(No, ChequeClearence."Transaction No");
            if Transactions.Find('-') then begin
                if (Transactions.Type = Transactions.Type::"Cheque Deposit") or (Transactions.Type = Transactions.Type::"Credit Cheque") then begin
                    //IF Transactions."Expected Maturity Date"<= TODAY THEN BEGIN
                    //MESSAGE('gere');

                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    GenJournalLine.DeleteAll;
                    //Charges
                    TCharges := 0;
                    TransactionTypes.Reset;
                    TransactionTypes.SetRange(TransactionTypes.Code, Transactions."Clearing Charge");
                    if TransactionTypes.Find('-') then begin
                        TransactionCharges.Reset;
                        TransactionCharges.SetRange(TransactionCharges."Transaction Type", TransactionTypes.Code);
                        if TransactionCharges.Find('-') then begin
                            repeat
                                LineNo := LineNo + 10000;

                                ChargeAmount := 0;
                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                    ChargeAmount := (Transactions.Amount * TransactionCharges."Percentage of Amount") * 0.01
                                else
                                    ChargeAmount := TransactionCharges."Charge Amount";

                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                                    TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                    TariffDetails.Reset;
                                    TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                    if TariffDetails.Find('-') then begin
                                        repeat
                                            if (Transactions.Amount >= TariffDetails."Lower Limit") and (Transactions.Amount <= TariffDetails."Upper Limit") then begin
                                                if TariffDetails."Use Percentage" = true then begin
                                                    ChargeAmount := Transactions.Amount * TariffDetails.Percentage * 0.01;
                                                end else begin
                                                    ChargeAmount := TariffDetails."Charge Amount";
                                                end;
                                            end;
                                        until TariffDetails.Next = 0;
                                    end;
                                end;



                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := Transactions.No;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Transactions."Account No";
                                GenJournalLine."External Document No." := Transactions."ID No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := Transactions."Transaction Date";
                                GenJournalLine.Description := TransactionCharges.Description;
                                GenJournalLine."Currency Code" := Transactions."Currency Code";
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := ChargeAmount;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                if TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty" then begin

                                    //Excise Duty

                                    /*LineNo:=LineNo+10000;

                                    GenJournalLine.INIT;
                                    GenJournalLine."Journal Template Name":=Jtemplate;
                                    GenJournalLine."Journal Batch Name":=JBatch;
                                    GenJournalLine."Document No.":=Transactions.No;
                                    GenJournalLine."Line No.":=LineNo;
                                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                    GenJournalLine."Account No.":=Transactions."Account No";
                                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date":=Transactions."Transaction Date";
                                    GenJournalLine.Description:='Excise Duty';
                                    GenJournalLine."Currency Code":=Transactions."Currency Code";
                                    GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                    GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                                    GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code":=Transactions."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code":=Transactions."Global Dimension 2 Code";
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    IF GenJournalLine.Amount<>0 THEN
                                    GenJournalLine.INSERT;
                                    */
                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    GenJournalLine."Account No." := Transactions."Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := Transactions."Transaction Date";
                                    GenJournalLine.Description := 'Excise Duty';
                                    GenJournalLine."Currency Code" := "Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                    GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := Transactions."Transaction Date";
                                    GenJournalLine.Description := 'Excise Duty';
                                    GenJournalLine."Currency Code" := "Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;
                                    TChargeAmount := TChargeAmount + ChargeAmount;
                                end;
                            until TransactionCharges.Next = 0;
                        end;
                    end;


                    //Recover Discounting
                    if Transactions."Discounted Amount" > 0 then begin

                        Loans.Reset;
                        Loans.SetRange(Loans.Remarks, Transactions.No);
                        Loans.SetRange(Loans."Member No.", Transactions."Member No.");
                        Loans.SetRange(Loans.Posted, true);
                        if Loans.Find('-') then begin
                            repeat

                                Loans.CalcFields(Loans."Outstanding Balance");

                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Document No." := Transactions.No;
                                GenJournalLine."External Document No." := Loans."Loan No.";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Credit;
                                GenJournalLine."Account No." := Loans."Loan Account";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine.Description := 'Discounting Loan Recovery';
                                GenJournalLine.Amount := -Loans."Outstanding Balance";
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                GenJournalLine."Loan No" := Loans."Loan No.";
                                GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;



                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Document No." := Transactions.No;
                                GenJournalLine."External Document No." := Loans."Loan No.";
                                GenJournalLine."Posting Date" := Today;
                                GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Savings;
                                GenJournalLine."Account No." := Transactions."Account No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine.Description := 'Discounting Loan Recovery';
                                GenJournalLine.Amount := (Loans."Outstanding Balance");
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Shortcut Dimension 1 Code" := Transactions."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Transactions."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                            until Loans.Next = 0;

                        end else
                            Error('Discounting loan for %1 not found.', Transactions.No);
                    end;

                    //Recover Discounting



                    //Post New
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    if GenJournalLine.Find('-') then begin
                        Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                    end;
                    //Post New

                    Transactions."Cheque Status" := Transactions."cheque status"::Honoured;
                    Transactions."Date Cleared" := Today;
                    Transactions."Cleared By" := UserId;
                    Transactions.Modify;

                    "Cheque Status" := "cheque status"::Honoured;
                    "Date Cleared" := Today;
                    "Cleared By" := UserId;
                    ChequeClearence.Posted := true;
                    "Posted By" := UserId;
                    "Date Posted" := Today;
                    "Time Posted" := Time;
                    Modify;

                end;
                //END;
            end;
        end;

    end;


    procedure StopCheque(CashierTrans: Record "Cashier Transactions")
    var
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        GenJournalLine: Record "Gen. Journal Line";
        ChargeAmount: Decimal;
        ChequeType: Record "Cheque Types";
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        TransType: Record "Transaction Types";
    begin
        with CashierTrans do begin

            Temp.Get(UserId);
            GenSetup.Get;

            Jtemplate := Temp."Cashier Journal Template";
            JBatch := Temp."Cashier Journal Batch";


            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;

            if Type <> Type::"Cheque Deposit" then
                Error('Only applicable to cheques');

            if "Cheque Status" <> "cheque status"::Pending then
                Error('Cheque already processed.');

            if Confirm('Are you sure you want to stop the Cheque? reversal charges will apply', true) = false then
                exit;



            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;



            //Reverse Entry
            LineNo := LineNo + 10000;

            GenJournalLine.Init;
            GenJournalLine."Journal Template Name" := Jtemplate;
            GenJournalLine."Journal Batch Name" := JBatch;
            GenJournalLine."Document No." := No;
            GenJournalLine."External Document No." := "Cheque No";
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
            GenJournalLine."Account No." := "Account No";
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date" := Today;
            GenJournalLine.Description := 'Unpaid Cheque Reversal';
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            GenJournalLine.Amount := Amount;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            if GenJournalLine.Amount <> 0 then
                GenJournalLine.Insert;

            LineNo := LineNo + 10000;

            GenJournalLine.Init;
            GenJournalLine."Journal Template Name" := Jtemplate;
            GenJournalLine."Journal Batch Name" := JBatch;
            GenJournalLine."Document No." := No;
            GenJournalLine."External Document No." := "Cheque No";
            GenJournalLine."Line No." := LineNo;
            GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
            GenJournalLine."Account No." := "Bank Account";//BankCodes;
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date" := Today;
            GenJournalLine.Description := CopyStr("Member No." + ' ' + "Account Name", 1, 30);
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            GenJournalLine.Amount := -Amount;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            if GenJournalLine.Amount <> 0 then
                GenJournalLine.Insert;


            //Charges
            TCharges := 0;

            TransType.Reset;
            TransType.SetRange(TransType.Type, TransType.Type::"Bounced Cheque");
            if TransType.Find('-') then begin


                TransactionCharges.Reset;
                TransactionCharges.SetRange(TransactionCharges."Transaction Type", TransType.Code);
                if TransactionCharges.Find('-') then begin
                    repeat

                        if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) or
                        (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Stamp Duty") then begin

                            LineNo := LineNo + 10000;

                            ChargeAmount := 0;
                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                ChargeAmount := (Amount * TransactionCharges."Percentage of Amount") * 0.01
                            else
                                ChargeAmount := TransactionCharges."Charge Amount";

                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                                TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                TariffDetails.Reset;
                                TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                if TariffDetails.Find('-') then begin
                                    repeat
                                        if (Amount >= TariffDetails."Lower Limit") and (Amount <= TariffDetails."Upper Limit") then begin
                                            if TariffDetails."Use Percentage" = true then begin
                                                ChargeAmount := Amount * TariffDetails.Percentage * 0.01;
                                            end else begin
                                                ChargeAmount := TariffDetails."Charge Amount";
                                            end;
                                        end;
                                    until TariffDetails.Next = 0;
                                end;
                            end;



                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := "Account No";
                            GenJournalLine."External Document No." := "ID No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := TransactionCharges.Description;
                            GenJournalLine."Currency Code" := "Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := ChargeAmount;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                            GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;


                            //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                            if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty")
                              and (TransactionCharges."Recover Excise Dutys" = true) then begin

                                //Excise Duty

                                /*LineNo:=LineNo+10000;

                                GenJournalLine.INIT;
                                GenJournalLine."Journal Template Name":=Jtemplate;
                                GenJournalLine."Journal Batch Name":=JBatch;
                                GenJournalLine."Document No.":=No;
                                GenJournalLine."Line No.":=LineNo;
                                GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                GenJournalLine."Account No.":="Account No";
                                GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date":="Transaction Date";
                                GenJournalLine.Description:='Excise Duty';
                                GenJournalLine."Currency Code":="Currency Code";
                                GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                                GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                                GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code":="Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code":="Global Dimension 2 Code";
                                GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                IF GenJournalLine.Amount<>0 THEN
                                GenJournalLine.INSERT;
                                */
                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := No;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := "Account No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := "Transaction Date";
                                GenJournalLine.Description := 'Excise Duty';
                                GenJournalLine."Currency Code" := "Currency Code";
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                //VEND0108
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := No;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := "Transaction Date";
                                GenJournalLine.Description := 'Excise Duty';
                                GenJournalLine."Currency Code" := "Currency Code";
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                //VEND0108
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                TChargeAmount := TChargeAmount + ChargeAmount;
                            end;

                        end;
                    until TransactionCharges.Next = 0;
                end;
            end;






            //Post
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then begin
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
            end;
            //Post

            "Cheque Status" := "cheque status"::Stopped;
            "Date Cleared" := Today;
            "Cleared By" := UserId;
            Modify;

        end;

    end;


    procedure CheckTillCurrency(BankAcc: Code[20]; CurrCode: Code[20])
    var
        BankAcct: Record "Bank Account";
    begin
        BankAcct.Reset;
        BankAcct.SetRange(BankAcct."No.", BankAcc);
        if BankAcct.Find('-') then begin
            if BankAcct."Currency Code" <> CurrCode then begin
                if BankAcct."Currency Code" = '' then
                    Error('This bank [%1:- %2] can only transact in LOCAL Currency', BankAcct."No.", BankAcct.Name)
                else
                    Error('This bank [%1:- %2] can only transact in %3', BankAcct."No.", BankAcct.Name, BankAcct."Currency Code");
            end;
        end;
    end;

    local procedure CheckBankersNo(ChequeNo: Code[20]; GlobalDim2: Code[20]; TAmount: Decimal)
    var
        Bregister: Record "Bankers Cheques Register";
    begin
        Bregister.Reset;
        Bregister.SetRange(Bregister.Status, Bregister.Status::Pending);
        //Bregister.SETRANGE(Bregister."Global Dimension 2 Code",GlobalDim2);
        Bregister.SetRange(Bregister."Cheque No.", ChequeNo);
        if Bregister.Find('-') = false then
            Error('Bankers cheque no has already been used');

        Bregister.Reset;
        Bregister.SetRange(Bregister.Status, Bregister.Status::Pending);
        Bregister.SetRange(Bregister."Global Dimension 2 Code", GlobalDim2);
        Bregister.SetRange(Bregister."Cheque No.", ChequeNo);
        if Bregister.Find('-') then begin
            if Bregister."Leaf Limit Amount" < TAmount then
                Error('Bankers cheque amount cannot be more than the leaf limit of %1', Bregister."Leaf Limit Amount");
        end;
    end;


    procedure PostTransfers(ACTransfer: Record "Account Transfer Header")
    var
        Text0001: label 'Ensure the Transfer Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        Text0003: label 'A transfer of ';
        Text0004: label 'The transaction has already been posted.';
        BSched: Record "Account Transfer Source";
        BSchedDestin: Record "Account Transfer Destination";
        GenJournalLine: Record "Gen. Journal Line";
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        Member: Record Members;
        MobNo: Code[20];
        Text0005: label ' has been effected on your account at ';
        Employer: Record Customer;
        Loans: Record Loans;
        Gdim1: Code[20];
        GDim2: Code[20];
        Text0006: label 'Your Monthly commission of ';
    begin
        with ACTransfer do begin

            //Cyrus
            if Posted = true then
                Error(Text0004);

            Temp.Get(UserId);

            Jtemplate := Temp."Transfer Journal Template";
            JBatch := Temp."Transfer Journal Batch";


            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;

            TestField(Remarks);

            if "Total Debits" <> "Total Credits" then
                Error('Debits must be equal to credits, please cheque your schedule');

            if Confirm('Are you sure you want to transfer schedule?', false) = true then begin

                GenJournalLine.Reset;
                GenJournalLine.SetRange(GenJournalLine."Journal Template Name", Jtemplate);
                GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", JBatch);
                GenJournalLine.DeleteAll;

                if Member.Get("Member No") then begin
                    Member.TestField("Global Dimension 1 Code");
                    Member.TestField("Global Dimension 2 Code");
                    Gdim1 := "Global Dimension 1 Code";
                    GDim2 := "Global Dimension 2 Code";
                end;

                BSched.Reset;
                BSched.SetRange(BSched."No.", No);
                if BSched.Find('-') then begin
                    repeat
                        if Loans.Get(BSched."Source Loan No.") then begin
                            Gdim1 := Loans."Global Dimension 1 Code";
                            GDim2 := Loans."Global Dimension 2 Code";
                        end;
                        LineNo := LineNo + 10001;

                        // UPDATE Source Account
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := No;
                        GenJournalLine."External Document No." := BSched."External Document No.";
                        GenJournalLine."Line No." := LineNo;
                        if BSched."Source Account Type" = BSched."source account type"::Customer then begin
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Customer;
                        end else
                            if BSched."Source Account Type" = BSched."source account type"::Credit then begin
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                GenJournalLine."Transaction Type" := BSched."Source Transaction Type";
                                GenJournalLine."Loan No" := BSched."Source Loan No.";
                            end else
                                if BSched."Source Account Type" = BSched."source account type"::Vendor then begin
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                end else
                                    if BSched."Source Account Type" = BSched."source account type"::Savings then begin
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    end else
                                        if BSched."Source Account Type" = BSched."source account type"::"G/L Account" then begin
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                                        end else
                                            if BSched."Source Account Type" = BSched."source account type"::"Bank Account" then begin
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                                            end;
                        GenJournalLine."Account No." := BSched."Source Account No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := "Transaction Date";
                        GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;//"Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := GDim2;//"Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine.Description :=/*BSched."Source Account Name";*/Remarks;
                        GenJournalLine.Amount := BSched."Source Amount";
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;


                        // Post Bills
                        //post bill entry
                        if BSched."Source Transaction Type" = BSched."source transaction type"::Repayment then begin
                            if Loans.Get(BSched."Source Loan No.") then begin
                                Gdim1 := Loans."Global Dimension 1 Code";
                                GDim2 := Loans."Global Dimension 2 Code";
                            end;

                            LineNo := LineNo + 10001;
                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                            GenJournalLine."Account No." := BSched."Source Account No.";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Bill Repayment';
                            GenJournalLine.Amount := BSched."Source Amount" * 1;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                            GenJournalLine."Loan No" := BSched."Source Loan No.";
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            Loans.Get(BSched."Source Loan No.");
                            ProductType.Get(Loans."Loan Product Type");
                            GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                            GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;//"Global Dimension 1 Code";
                            GenJournalLine."Shortcut Dimension 2 Code" := GDim2;//"Global Dimension 2 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;
                            //post bill entry
                        end;
                    until BSched.Next = 0;
                end;



                BSchedDestin.Reset;
                BSchedDestin.SetRange(BSchedDestin."No.", No);
                if BSchedDestin.Find('-') then begin
                    repeat
                        if Loans.Get(BSchedDestin."Destination Loan No.") then begin
                            Gdim1 := Loans."Global Dimension 1 Code";
                            GDim2 := Loans."Global Dimension 2 Code";
                        end;
                        LineNo := LineNo + 10001;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := No;
                        GenJournalLine."External Document No." := BSchedDestin."External Document No.";
                        GenJournalLine."Line No." := LineNo;
                        if BSchedDestin."Destination Account Type" = BSchedDestin."destination account type"::Customer then begin
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Customer;
                        end else
                            if BSchedDestin."Destination Account Type" = BSchedDestin."destination account type"::Credit then begin
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                GenJournalLine."Transaction Type" := BSchedDestin."Destination Transaction Type";
                                GenJournalLine."Loan No" := BSchedDestin."Destination Loan No.";
                            end else
                                if BSchedDestin."Destination Account Type" = BSchedDestin."destination account type"::Vendor then begin
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                end else
                                    if BSchedDestin."Destination Account Type" = BSchedDestin."destination account type"::"G/L Account" then begin
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                                    end else
                                        if BSchedDestin."Destination Account Type" = BSchedDestin."destination account type"::Savings then begin
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                        end else
                                            if BSchedDestin."Destination Account Type" = BSchedDestin."destination account type"::"Bank Account" then begin
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                                            end;

                        GenJournalLine."Account No." := BSchedDestin."Destination Account No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := "Transaction Date";
                        GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;//"Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := GDim2;//"Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine.Description :=/*BSchedDestin."Destination Account Name";*/Remarks;
                        GenJournalLine.Amount := -BSchedDestin."Destination Amount";
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        // Post Bills
                        //post bill entry
                        if BSchedDestin."Destination Transaction Type" = BSchedDestin."destination transaction type"::Repayment then begin
                            if Loans.Get(BSchedDestin."Destination Loan No.") then begin
                                Gdim1 := Loans."Global Dimension 1 Code";
                                GDim2 := Loans."Global Dimension 2 Code";
                            end;
                            LineNo := LineNo + 1001;
                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                            GenJournalLine."Account No." := BSchedDestin."Destination Account No.";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Bill Repayment';
                            GenJournalLine.Amount := BSchedDestin."Destination Amount" * -1;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                            GenJournalLine."Loan No" := BSchedDestin."Destination Loan No.";
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            Loans.Get(BSchedDestin."Destination Loan No.");
                            ProductType.Get(Loans."Loan Product Type");
                            Loans.CalcFields("Outstanding Balance", "Outstanding Bills", "Outstanding Interest");
                            GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                            GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;//"Global Dimension 1 Code";
                            GenJournalLine."Shortcut Dimension 2 Code" := GDim2;//"Global Dimension 2 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;
                            //post bill entry
                        end;

                    until BSchedDestin.Next = 0;
                end;

                //**************

                BSched.Reset;
                BSched.SetRange(BSched."No.", No);
                BSched.SetRange(BSched."Source Account Type", BSched."source account type"::Savings);
                if BSched.Find('-') then begin
                    repeat
                        if Loans.Get(BSched."Source Loan No.") then begin
                            Gdim1 := Loans."Global Dimension 1 Code";
                            GDim2 := Loans."Global Dimension 2 Code";
                        end;
                        GenSetup.Get;

                        //Charges
                        TCharges := 0;

                        TransactionCharges.Reset;
                        TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
                        if TransactionCharges.Find('-') then begin
                            repeat

                                if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) then begin

                                    ChargeAmount := 0;
                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                        ChargeAmount := (BSched."Source Amount" * TransactionCharges."Percentage of Amount") * 0.01
                                    else
                                        ChargeAmount := TransactionCharges."Charge Amount";

                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                                        TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                        TariffDetails.Reset;
                                        TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                        if TariffDetails.Find('-') then begin
                                            repeat
                                                if (BSched."Source Amount" >= TariffDetails."Lower Limit") and (BSched."Source Amount" <= TariffDetails."Upper Limit") then begin
                                                    if TariffDetails."Use Percentage" = true then begin
                                                        ChargeAmount := BSched."Source Amount" * TariffDetails.Percentage * 0.01;
                                                    end else begin
                                                        ChargeAmount := TariffDetails."Charge Amount";
                                                    end;
                                                end;
                                            until TariffDetails.Next = 0;
                                        end;
                                    end;

                                    LineNo := LineNo + 1001;
                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    GenJournalLine."Account No." := BSched."Source Account No.";
                                    GenJournalLine."External Document No." := BSched."External Document No.";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := "Transaction Date";
                                    GenJournalLine.Description := TransactionCharges.Description;
                                    //GenJournalLine."Currency Code":="Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := ChargeAmount;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;//"Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := GDim2;//"Global Dimension 2 Code";
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;


                                    //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                    if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty")
                                      and (TransactionCharges."Recover Excise Dutys" = true) then begin

                                        //Excise Duty

                                        /*LineNo:=LineNo+10001;

                                        GenJournalLine.INIT;
                                        GenJournalLine."Journal Template Name":=Jtemplate;
                                        GenJournalLine."Journal Batch Name":=JBatch;
                                        GenJournalLine."Document No.":=No;
                                        GenJournalLine."Line No.":=LineNo;
                                        GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                        GenJournalLine."Account No.":=BSched."Source Account No.";
                                        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date":="Transaction Date";
                                        GenJournalLine.Description:='Excise Duty';
                                        //GenJournalLine."Currency Code":="Currency Code";
                                        GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                        GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                                        GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                        GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                        GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                                        GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                        GenJournalLine."Shortcut Dimension 1 Code":=Gdim1;
                                        GenJournalLine."Shortcut Dimension 2 Code":=GDim2;
                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                        IF GenJournalLine.Amount<>0 THEN
                                        GenJournalLine.INSERT;

                                        */
                                        LineNo := LineNo + 10000;

                                        GenJournalLine.Init;
                                        GenJournalLine."Journal Template Name" := Jtemplate;
                                        GenJournalLine."Journal Batch Name" := JBatch;
                                        GenJournalLine."Document No." := No;
                                        GenJournalLine."Line No." := LineNo;
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                        GenJournalLine."Account No." := BSched."Source Account No.";//"Account No";
                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date" := "Transaction Date";
                                        GenJournalLine.Description := 'Excise Duty';
                                        //GenJournalLine."Currency Code":="Currency Code";//"Currency Code";
                                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                                        GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                        //VEND0108
                                        //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                        GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;
                                        GenJournalLine."Shortcut Dimension 2 Code" := GDim2;
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                        if GenJournalLine.Amount <> 0 then
                                            GenJournalLine.Insert;

                                        LineNo := LineNo + 10000;

                                        GenJournalLine.Init;
                                        GenJournalLine."Journal Template Name" := Jtemplate;
                                        GenJournalLine."Journal Batch Name" := JBatch;
                                        GenJournalLine."Document No." := No;
                                        GenJournalLine."Line No." := LineNo;
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                        GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date" := "Transaction Date";
                                        GenJournalLine.Description := 'Excise Duty';
                                        //GenJournalLine."Currency Code":="Currency Code";
                                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                                        GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                        //VEND0108
                                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                        GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;
                                        GenJournalLine."Shortcut Dimension 2 Code" := GDim2;
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                        if GenJournalLine.Amount <> 0 then
                                            GenJournalLine.Insert;

                                        TChargeAmount := TChargeAmount + ChargeAmount;
                                    end;
                                end;
                            until TransactionCharges.Next = 0;
                        end;


                        //***************************Charge Withdrawal Frequency**********************************

                        if SavingsACC.Get(BSched."Source Account No.") then begin
                            if AccountTypes.Get(SavingsACC."Product Type") then begin

                                if SavingsACC."Last Withdrawal Date" = 0D then begin
                                    SavingsACC."Last Withdrawal Date" := Today;
                                    SavingsACC.Modify;
                                end else begin
                                    if CalcDate(AccountTypes."Withdrawal Interval", SavingsACC."Last Withdrawal Date") > Today then begin
                                        //IF CALCDATE(AccountTypes."Withdrawal Interval",Account."Last Withdrawal Date") <= CALCDATE('1D',TODAY) THEN BEGIN

                                        GenSetup.Get;
                                        //Charges
                                        TCharges := 0;

                                        TransactionCharges.Reset;
                                        TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
                                        if TransactionCharges.Find('-') then begin
                                            repeat

                                                if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Withdrawal Frequency") then begin

                                                    LineNo := LineNo + 10001;

                                                    ChargeAmount := 0;
                                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                                        ChargeAmount := (BSched."Source Amount" * TransactionCharges."Percentage of Amount") * 0.01
                                                    else
                                                        ChargeAmount := TransactionCharges."Charge Amount";

                                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                                                        TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                                        TariffDetails.Reset;
                                                        TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                                        if TariffDetails.Find('-') then begin
                                                            repeat
                                                                if (BSched."Source Amount" >= TariffDetails."Lower Limit") and (BSched."Source Amount" <= TariffDetails."Upper Limit") then begin
                                                                    if TariffDetails."Use Percentage" = true then begin
                                                                        ChargeAmount := BSched."Source Amount" * TariffDetails.Percentage * 0.01;
                                                                    end else begin
                                                                        ChargeAmount := TariffDetails."Charge Amount";
                                                                    end;
                                                                end;
                                                            until TariffDetails.Next = 0;
                                                        end;
                                                    end;


                                                    //Dont charge Transactional Charges
                                                    if SavingsACC.Get(BSched."Source Account No.") then begin
                                                        if Employer.Get(SavingsACC."Employer Code") then begin
                                                            if Employer."Dont Charge Transactions" then
                                                                ChargeAmount := 0;
                                                        end;
                                                    end;
                                                    //Dont charge Transactional Charges

                                                    GenJournalLine.Init;
                                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                                    GenJournalLine."Journal Batch Name" := JBatch;
                                                    GenJournalLine."Document No." := No;
                                                    GenJournalLine."Line No." := LineNo;
                                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                    GenJournalLine."Account No." := BSched."Source Account No.";
                                                    //GenJournalLine."External Document No.":="ID No";
                                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                                    GenJournalLine."Posting Date" := "Transaction Date";
                                                    GenJournalLine.Description := TransactionCharges.Description;
                                                    //GenJournalLine."Currency Code":="Currency Code";
                                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                                    GenJournalLine.Amount := ChargeAmount;
                                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                    GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                                    GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;
                                                    GenJournalLine."Shortcut Dimension 2 Code" := GDim2;
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                    if GenJournalLine.Amount <> 0 then
                                                        GenJournalLine.Insert;


                                                    //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                                    if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                                                      (TransactionCharges."Recover Excise Dutys" = true) then begin

                                                        //Excise Duty

                                                        /*LineNo:=LineNo+10001;

                                                        GenJournalLine.INIT;
                                                        GenJournalLine."Journal Template Name":=Jtemplate;
                                                        GenJournalLine."Journal Batch Name":=JBatch;
                                                        GenJournalLine."Document No.":=No;
                                                        GenJournalLine."Line No.":=LineNo;
                                                        GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                                        GenJournalLine."Account No.":=BSched."Source Account No.";;
                                                        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                                        GenJournalLine."Posting Date":="Transaction Date";
                                                        GenJournalLine.Description:='Excise Duty';
                                                        //GenJournalLine."Currency Code":="Currency Code";
                                                        GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                                        GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                                                        GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                                        GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                                        GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                                                        GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                                        GenJournalLine."Shortcut Dimension 1 Code":=Gdim1;
                                                        GenJournalLine."Shortcut Dimension 2 Code":=GDim2;
                                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                                        IF GenJournalLine.Amount<>0 THEN
                                                        GenJournalLine.INSERT;
                                                        */
                                                        LineNo := LineNo + 10000;

                                                        GenJournalLine.Init;
                                                        GenJournalLine."Journal Template Name" := Jtemplate;
                                                        GenJournalLine."Journal Batch Name" := JBatch;
                                                        GenJournalLine."Document No." := No;
                                                        GenJournalLine."Line No." := LineNo;
                                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                        GenJournalLine."Account No." := BSched."Source Account No.";//"Account No";
                                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                                        GenJournalLine."Posting Date" := "Transaction Date";
                                                        GenJournalLine.Description := 'Excise Duty';
                                                        //GenJournalLine."Currency Code":="Currency Code";
                                                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                                                        GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                                        //VEND0108
                                                        //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                                        GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;
                                                        GenJournalLine."Shortcut Dimension 2 Code" := GDim2;
                                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                        if GenJournalLine.Amount <> 0 then
                                                            GenJournalLine.Insert;

                                                        LineNo := LineNo + 10000;

                                                        GenJournalLine.Init;
                                                        GenJournalLine."Journal Template Name" := Jtemplate;
                                                        GenJournalLine."Journal Batch Name" := JBatch;
                                                        GenJournalLine."Document No." := No;
                                                        GenJournalLine."Line No." := LineNo;
                                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                                        GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                                        GenJournalLine."Posting Date" := "Transaction Date";
                                                        GenJournalLine.Description := 'Excise Duty';
                                                        //GenJournalLine."Currency Code":="Currency Code";
                                                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                                                        GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                                        //VEND0108
                                                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                                        GenJournalLine."Shortcut Dimension 1 Code" := Gdim1;
                                                        GenJournalLine."Shortcut Dimension 2 Code" := GDim2;
                                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                        if GenJournalLine.Amount <> 0 then
                                                            GenJournalLine.Insert;

                                                        TChargeAmount := TChargeAmount + ChargeAmount;
                                                    end;
                                                end;
                                            until TransactionCharges.Next = 0;
                                        end;
                                    end;
                                    SavingsACC."Last Withdrawal Date" := Today;
                                    SavingsACC.Modify;

                                end;
                            end;
                        end;

                    //***************************Charge Withdrawal Frequency**********************************
                    until BSched.Next = 0;
                end;

                //**************

                //Post
                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                GenJournalLine.SetRange("Journal Batch Name", JBatch);
                if GenJournalLine.Find('-') then begin
                    Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                end;
                //Post


                Posted := true;
                Modify;

                if BSched."Source Account Type" = BSched."source account type"::Vendor then begin
                    if Vend.Get(BSched."Source Account No.") then begin
                        MobNo := Vend."Phone No.";
                    end;
                    CalcFields("Total Debits");
                    SendSMS.SendSms(Sourcetype::"InterAccount Transfer", MobNo, Text0006 + Format("Total Debits") + Text0005 + COMPANYNAME + ' ' + Format(Today) + ' ' + Format(Time), MobNo, MobNo, false);
                end;
            end;

            /*IF BSched."Source Account Type" =BSched."Source Account Type"::Vendor THEN BEGIN
              IF Vend.GET(BSched."Source Account No.") THEN BEGIN
                MobNo:=Vend."Phone No.";
                 END;
                    CALCFIELDS("Total Debits");
                    SendSMS.SendSms(SourceType::"InterAccount Transfer",MobNo,Text0003 +FORMAT("Total Debits")+Text0005+COMPANYNAME+' '+FORMAT(TODAY)+' '+FORMAT(TIME) ,MobNo,MobNo,FALSE);
              END;
            END;*/

            BSchedDestin.Reset;
            BSchedDestin.SetRange(BSchedDestin."No.", No);
            if BSchedDestin.Find('-') then begin
                repeat
                    //Advice Savings Accounts
                    if SavingsACC.Get(BSchedDestin."Destination Account No.") then begin
                        SavingsACC.Validate("Pledge Amount");
                    end;

                    //Advice
                    if Loans.Get(BSchedDestin."Destination Loan No.") then
                        Loans.Validate(Repayment);
                until BSchedDestin.Next = 0;
            end;

        end;

    end;


    procedure ChequeDiscounting(CashierTrans: Record "Cashier Transactions")
    var
        Text0001: label 'Ensure the Cheque Discounting Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cheque Discounting Batch is set up in Banking User Setup';
        GenJournalLine: Record "Gen. Journal Line";
        Loans: Record Loans;
        ProdF: Record "Product Factory";
        LoanProcess: Codeunit "Loans Process";
        AcctsNo: Code[20];
        Accounts: Record "Credit Accounts";
        LnAccount: Code[20];
        ProdType: Record "Product Factory";
    begin
        with CashierTrans do begin

            Temp.Get(UserId);
            GenSetup.Get;


            Jtemplate := Temp."Cheque Discounting Template";
            JBatch := Temp."Cheque Discounting Batch";


            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;

            if Type <> Type::"Cheque Deposit" then
                Error('You can only discount cheques.');

            if "Cheque Status" <> "cheque status"::Pending then
                Error('Cheque already processed.');

            if "Discounting Amount" < 1 then
                Error('Please enter the amount you want to discount.');


            if Confirm('Are you sure you want to discount this cheque?', true) = false then
                exit;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;


            Loans.Reset;
            Loans.SetRange(Loans.Remarks, No);
            Loans.SetRange(Loans."Member No.", "Member No.");
            Loans.SetRange(Loans.Posted, false);
            if Loans.Find('-') then
                Loans.DeleteAll;




            Loans."Loan No." := '';
            Loans."Member No." := "Member No.";
            Loans."Disbursement Account No" := "Account No";

            //fetch Cheque Discounting Product
            ProdF.Reset;
            ProdF.SetRange(ProdF."Type of Discounting", ProdF."type of discounting"::"Cheque Discounting");
            ProdF.SetRange(ProdF."Product Class Type", ProdF."product class type"::Loan);
            if ProdF.Find('-') then begin
                Loans."Loan Product Type" := ProdF."Product ID";
                AcctsNo := ProdF."Account No. Prefix" + "Member No.";
            end;
            //fetch Cheque Discounting Product

            if Accounts.Get(AcctsNo) = false then begin
                AcctsNo := LoanProcess."CreateLoan Account"("Member No.", ProdF."Product ID");

                Loans."Loan Account" := AcctsNo;
            end else
                Loans."Loan Account" := AcctsNo;
            Loans."Application Date" := Today;
            Loans.Interest := ProdF."Interest Rate (Min.)";
            Loans."Requested Amount" := "Discounting Amount";
            Loans."Approved Amount" := "Discounting Amount";
            Loans.Status := Loans.Status::Approved;
            Loans."Disbursement Date" := Today;
            Loans.Remarks := No;
            Loans.Insert(true);



            Loans.Reset;
            Loans.SetRange(Loans.Remarks, No);
            Loans.SetRange(Loans."Member No.", "Member No.");
            Loans.SetRange(Loans.Posted, false);
            if Loans.Find('-') then begin

                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := Jtemplate;
                GenJournalLine."Journal Batch Name" := JBatch;
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Document No." := Loans."Loan No.";
                GenJournalLine."Posting Date" := Today;
                GenJournalLine."External Document No." := No;
                GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Credit;
                GenJournalLine."Account No." := Loans."Loan Account";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine.Description := 'Principle Amount';
                GenJournalLine.Amount := "Discounting Amount";
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Loan;
                GenJournalLine."Loan No" := Loans."Loan No.";
                GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;


                Loans.Posted := true;
                Loans.Modify;

                //Discount
                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := Jtemplate;
                GenJournalLine."Journal Batch Name" := JBatch;
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Document No." := Loans."Loan No.";
                GenJournalLine."Posting Date" := Today;
                GenJournalLine."External Document No." := "Cheque No";
                GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Savings;
                GenJournalLine."Account No." := "Account No";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine.Description := 'Discounted Cheque';
                GenJournalLine.Amount := -"Discounting Amount";
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

                //Discounting Commision
                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := Jtemplate;
                GenJournalLine."Journal Batch Name" := JBatch;
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Document No." := Loans."Loan No.";
                GenJournalLine."Posting Date" := Today;
                GenJournalLine."External Document No." := "Cheque No";
                GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Savings;
                GenJournalLine."Account No." := "Account No";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine.Description := 'Discounting Commission';
                GenJournalLine.Amount := ROUND("Discounting Amount" * (Loans.Interest / 100), 0.01, '>');
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;


                //Interest
                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := Jtemplate;
                GenJournalLine."Journal Batch Name" := JBatch;
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                GenJournalLine."Account No." := Loans."Loan Account";
                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Due";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Document No." := Loans."Loan No.";
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'Interest Due';
                GenJournalLine.Amount := ROUND("Discounting Amount" * (Loans.Interest / 100), 0.01, '>');
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                if ProdType.Get(Loans."Loan Product Type") then
                    GenJournalLine."Bal. Account No." := ProdType."Loan Receivable Account[G/L]";
                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                GenJournalLine."Loan No" := Loans."Loan No.";
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;


                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := Jtemplate;
                GenJournalLine."Journal Batch Name" := JBatch;
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Document No." := Loans."Loan No.";
                GenJournalLine."Posting Date" := Today;
                GenJournalLine."External Document No." := No;
                GenJournalLine."Account Type" := GenJournalLine."bal. account type"::Credit;
                GenJournalLine."Account No." := Loans."Loan Account";
                ;
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine.Description := 'Interest Paid';
                GenJournalLine.Amount := -ROUND("Discounting Amount" * (Loans.Interest / 100), 0.01, '>');
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                GenJournalLine."Loan No" := Loans."Loan No.";
                GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;




                //Post New
                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                GenJournalLine.SetRange("Journal Batch Name", JBatch);
                if GenJournalLine.Find('-') then begin
                    Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                end;
                //Post New

                "Discounted Amount" := "Discounted Amount" + "Discounting Amount";
                "Discounting Amount" := 0;
                Modify;

            end;
        end;
    end;

    local procedure PostLien(CashierTrans: Record "Cashier Transactions")
    var
        GenSetup: Record "General Set-Up";
        Acc: Record "Savings Accounts";
        BankSetup: Record "Banking User Template";
        BankAccount: Record "Bank Account";
        CurrentTellerAmount: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        Account: Record "Savings Accounts";
        AccountTypes: Record "Product Factory";
        Text0001: label 'This account has been blocked from receiving payments.';
        Text0002: label 'You need to add more money from the treasury since your balance has gone below the teller replenishing level.';
        Text0003: label 'You do not have enough money to carry out this transaction.';
        Text0004: label 'You need to transfer money back to the treasury since your balance has gone above the teller maximum withholding.';
        Text0005: label 'You need to transfer money back to the treasury since your balance has gone above the teller maximum withholding.';
        Text0006: label 'You cannot withdraw more than your allowed limit of %1 unless authorised.';
        Text0007: label 'You cannot withdraw more than the available balance unless authorised.';
        Text0008: label 'You cannot deposit more than your allowed limit of %1 unless authorised.';
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        Trans: Record "Cashier Transactions";
        ProdType: Record "Product Factory";
        TransType: Record "Transaction Types";
    begin

        with CashierTrans do begin

            if Confirm('Are you sure you want to place lien on this account? ', false) = true then begin

                Posted := true;
                "Date Posted" := Today;
                "Time Posted" := Time;
                "Posted By" := UserId;
                Modify;

                Message('Lien placed successfully');
            end;
        end;
    end;


    procedure ClearLien()
    var
        Transactions: Record "Cashier Transactions";
        GenJournalLine: Record "Gen. Journal Line";
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        Loans: Record Loans;
    begin
        Temp.Get(UserId);
        GenSetup.Get;


        Jtemplate := Temp."Cashier Journal Template";
        JBatch := Temp."Cashier Journal Batch";


        if Jtemplate = '' then begin
            Error(Text0001);
        end;

        if JBatch = '' then begin
            Error(Text0002);
        end;


        Transactions.Reset;
        Transactions.SetRange(Transactions."Cheque Status", Transactions."cheque status"::Pending);
        Transactions.SetRange(Transactions.Type, Transactions.Type::Lien);
        if Transactions.Find('-') then begin
            repeat

                if Transactions."Expected Maturity Date" <= Today then begin


                    Transactions."Cheque Status" := Transactions."cheque status"::Honoured;
                    Transactions."Date Cleared" := Today;
                    Transactions."Cleared By" := UserId;
                    Transactions.Modify;

                end;

            until Transactions.Next = 0;
        end;
    end;


    procedure PostBankChequeCharges(BankCheque: Record "Cheque Book Application")
    var
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        LineNo: Integer;
        TariffDetails: Record "Tiered Charges Lines";
        ChargeAmount: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        AvailBal: Decimal;
        MinBalance: Decimal;
        Account: Record "Savings Accounts";
        ProdType: Record "Product Factory";
        Vend: Record "Savings Accounts";
        MobNo: Code[20];
        Text0003: label 'Your account has insufficient funds to cater for cheque book charges ';
    begin
        with BankCheque do begin

            Temp.Get(UserId);
            GenSetup.Get;


            Jtemplate := Temp."Cashier Journal Template";
            JBatch := Temp."Cashier Journal Batch";


            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;



            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;
            //Charges
            TCharges := 0;

            TransactionCharges.Reset;
            TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
            if TransactionCharges.Find('-') then begin
                repeat

                    if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) or
                    (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Stamp Duty") then begin

                        LineNo := LineNo + 10000;

                        ChargeAmount := 0;
                        //IF TransactionCharges."Charge Type"=TransactionCharges."Charge Type"::"% of Amount" = TRUE THEN
                        //ChargeAmount:=(Amount*TransactionCharges."Percentage of Amount")*0.01
                        //ELSE
                        ChargeAmount := TransactionCharges."Charge Amount";

                        /*
                        IF TransactionCharges."Charge Type" = TransactionCharges."Charge Type"::Staggered THEN BEGIN

                        TransactionCharges.TESTFIELD(TransactionCharges."Staggered Charge Code");

                        TariffDetails.RESET;
                        TariffDetails.SETRANGE(TariffDetails.Code,TransactionCharges."Staggered Charge Code");
                        IF TariffDetails.FIND('-') THEN BEGIN
                        REPEAT
                        IF (Amount >= TariffDetails."Lower Limit") AND (Amount <= TariffDetails."Upper Limit") THEN BEGIN
                        IF TariffDetails."Use Percentage"=TRUE THEN BEGIN
                          ChargeAmount:=Amount*TariffDetails.Percentage*0.01;
                        END ELSE BEGIN
                        ChargeAmount := TariffDetails."Charge Amount";
                        END;
                        END;
                        UNTIL TariffDetails.NEXT =0;
                        END;
                        END;
                        */

                        //cheque available balance
                        AvailBal := 0;
                        MinBalance := 0;

                        if Account.Get("Account No.") then begin
                            Account.CalcFields(Account.Balance, Account."Uncleared Cheques", Account."Authorised Over Draft", Account."Lien Placed");

                            ProdType.Reset;
                            ProdType.SetRange(ProdType."Product ID", Account."Product Type");
                            if ProdType.Find('-') then begin
                                MinBalance := ProdType."Minimum Balance";

                                AvailBal := (Account.Balance + Account."Authorised Over Draft") - (MinBalance + Account."Uncleared Cheques" + Account."Lien Placed");

                                if AvailBal < ChargeAmount then
                                    Error('The transaction will result in overdrawing account %1', "Account No.");
                                MobNo := '';

                                if Vend.Get("Account No.") then begin
                                    MobNo := Vend."Transactional Mobile No";
                                end;

                                /*
                               SendSMS.SendSms(SourceType::"Chq Book",MobNo,Text0003 +FORMAT(TODAY)+' '+FORMAT(TIME)
                               +' '+COMPANYNAME,"No.","No.",FALSE);*/

                            end;
                        end;
                        //cheque available balance


                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := "No.";
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No." := "Account No.";
                        GenJournalLine."External Document No." := "ID No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := TransactionCharges.Description;
                        //GenJournalLine."Currency Code":="Currency Code";
                        //GenJournalLine.VALIfDATE(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := ChargeAmount;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                        //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                        //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                        //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;


                        //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                        if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                          (TransactionCharges."Recover Excise Dutys" = true) then begin


                            //Excise Duty

                            /*LineNo:=LineNo+10000;

                            GenJournalLine.INIT;
                            GenJournalLine."Journal Template Name":=Jtemplate;
                            GenJournalLine."Journal Batch Name":=JBatch;
                            GenJournalLine."Document No.":="No.";
                            GenJournalLine."Line No.":=LineNo;
                            GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                            GenJournalLine."Account No.":="Account No.";
                            GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date":=TODAY;//"Transaction Date";
                            GenJournalLine.Description:='Excise Duty';
                            //GenJournalLine."Currency Code":="Currency Code";
                            //GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                            GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                            GenJournalLine.VALIDATE(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                            GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                            GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                            //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                            //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                            //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                            //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                            IF GenJournalLine.Amount<>0 THEN
                            GenJournalLine.INSERT;

                            */
                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := "No.";
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := "Account No.";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := Today;//"Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            //GenJournalLine."Currency Code":="Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                            //GenJournalLine."Shortcut Dimension 1 Code":=Gdim1;
                            //GenJournalLine."Shortcut Dimension 2 Code":=GDim2;
                            //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                            //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;

                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := "No.";
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                            GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := Today;//"Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            //GenJournalLine."Currency Code":="Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                            // GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                            // GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                            // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                            // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;

                        end;
                    end;
                until TransactionCharges.Next = 0;
            end;

            //Post New
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then begin
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
            end;
            //Post New


            "Cheque Book charges Posted" := true;
            Modify;

            Message('Charges posted successfully');

        end;

    end;

    local procedure PostOtherCharges(CashierTrans: Record "Cashier Transactions"; JTemplate: Code[20]; JBatch: Code[20]; TillNo: Code[20]; DBranch: Code[20]; DActivity: Code[20])
    var
        GenSetup: Record "General Set-Up";
        Acc: Record "Savings Accounts";
        BankSetup: Record "Banking User Template";
        BankAccount: Record "Bank Account";
        CurrentTellerAmount: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        Account: Record "Savings Accounts";
        AccountTypes: Record "Product Factory";
        Text0001: label 'This account has been blocked from receiving payments.';
        Text0002: label 'You need to add more money from the treasury since your balance has gone below the teller replenishing level.';
        Text0003: label 'You do not have enough money to carry out this transaction.';
        Text0004: label 'You need to transfer money back to the treasury since your balance has gone above the teller maximum withholding.';
        Text0005: label 'You need to transfer money back to the treasury since your balance has gone above the teller maximum withholding.';
        Text0006: label 'You cannot withdraw more than your allowed limit of %1 unless authorised.';
        Text0007: label 'You cannot withdraw more than the available balance unless authorised.';
        Text0008: label 'You cannot deposit more than your allowed limit of %1 unless authorised.';
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        Trans: Record "Cashier Transactions";
        ProdType: Record "Product Factory";
        TransType: Record "Transaction Types";
        Text0009: label 'You have done a transaction of KSHS. ';
        Text0010: label ' of type ';
        Text0011: label ' on ';
        Text0012: label ' on your account ';
        Text0013: label ' at ';
        Text0014: label 'The limit for cashier ';
        Text0015: label ' of till ';
        Text0016: label ' has gone below the replenishing levels of ';
        Text0017: label ' has gone above the replenishing levels of ';
        Text0018: label 'Transaction Aborted';
        Employer: Record Customer;
    begin

        with CashierTrans do begin

            GenSetup.Get;
            smtpSetup.Get;

            CurrentTellerAmount := BankAccount.Balance;

            if CurrentTellerAmount - CashierTrans.Amount < BankSetup."Min. Balance" then
                Message(Text0002);


            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            TCharges := 0;

            TransactionCharges.Reset;
            TransactionCharges.SetRange(TransactionCharges."Transaction Type", CashierTrans."Transaction Type");
            if TransactionCharges.Find('-') then begin
                repeat

                    if (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::Normal) or
                    (TransactionCharges."Transaction Charge Category" = TransactionCharges."transaction charge category"::"Stamp Duty") then begin

                        LineNo := LineNo + 10000;

                        ChargeAmount := 0;
                        if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                            ChargeAmount := (CashierTrans.Amount * TransactionCharges."Percentage of Amount") * 0.01
                        else
                            ChargeAmount := TransactionCharges."Charge Amount";

                        if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                            TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                            TariffDetails.Reset;
                            TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                            if TariffDetails.Find('-') then begin
                                repeat
                                    if (CashierTrans.Amount >= TariffDetails."Lower Limit") and (CashierTrans.Amount <= TariffDetails."Upper Limit") then begin
                                        if TariffDetails."Use Percentage" = true then begin
                                            ChargeAmount := CashierTrans.Amount * TariffDetails.Percentage * 0.01;
                                        end else
                                            ChargeAmount := TariffDetails."Charge Amount";
                                    end;
                                until TariffDetails.Next = 0;
                            end;
                        end;


                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := JTemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := CashierTrans.No;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                        GenJournalLine."Account No." := TillNo;
                        GenJournalLine."External Document No." := CashierTrans."ID No";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := CashierTrans."Transaction Date";
                        GenJournalLine.Description := TransactionCharges.Description;
                        GenJournalLine."Currency Code" := CashierTrans."Currency Code";
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := ChargeAmount;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                        GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;


                        //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                        if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                          (TransactionCharges."Recover Excise Dutys" = true) then begin


                            //Excise Duty

                            /*LineNo:=LineNo+10000;

                            GenJournalLine.INIT;
                            GenJournalLine."Journal Template Name":=JTemplate;
                            GenJournalLine."Journal Batch Name":=JBatch;
                            GenJournalLine."Document No.":=CashierTrans.No;
                            GenJournalLine."Line No.":=LineNo;
                            GenJournalLine."Account Type":=GenJournalLine."Account Type"::"Bank Account";
                            GenJournalLine."Account No.":=TillNo;
                            GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date":=CashierTrans."Transaction Date";
                            GenJournalLine.Description:='Excise Duty';
                            GenJournalLine."Currency Code":=CashierTrans."Currency Code";
                            GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                            GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                            GenJournalLine.VALIDATE(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                            GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                            GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                            GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                            GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                            IF GenJournalLine.Amount<>0 THEN
                            GenJournalLine.INSERT;
                            */
                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := JTemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";//GenJournalLine."Account Type"::Savings;
                            GenJournalLine."Account No." := TillNo;
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := CashierTrans."Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            GenJournalLine."Currency Code" := CashierTrans."Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;

                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := JTemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := No;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                            GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            GenJournalLine."Currency Code" := "Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity;
                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;

                            TChargeAmount := TChargeAmount + ChargeAmount;
                        end;
                    end;
                until TransactionCharges.Next = 0;
            end;


            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);

            Post := false;
            Post := JournlPosted.PostedSuccessfully();

            if Post then begin
                CashierTrans.Posted := true;
                CashierTrans."Date Posted" := CashierTrans."Transaction Date";//TODAY;
                CashierTrans."Time Posted" := Time;
                CashierTrans."Posted By" := UserId;
                CashierTrans.Modify;
            end;
        end;

    end;

    local procedure "**********Salary Processing***********"()
    begin
    end;


    procedure PostSalary(SalHeaD: Record "Salary Header")
    var
        SalLines: Record "Salary Lines";
        GenJournalLine: Record "Gen. Journal Line";
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        JBatch: Code[20];
        Text0001: label 'Ensure the Salary  Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Salary Journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in User Setup';
        Text0004: label 'The transaction has already been posted.';
        RunBal: Decimal;
        Gensetup: Record "General Set-Up";
        LineNo: Integer;
        PDate: Date;
        DocNo: Code[20];
        PostingRemarks: Text[50];
        DActivity2: Code[20];
        DBranch2: Code[20];
        Account: Record "Savings Accounts";
        AvailableBal: Decimal;
        ProductF: Record "Product Factory";
        SalFee: Decimal;
        SalProcessingHeader: Record "Salary Header";
        SalGLAccount: Code[20];
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        MemberNo: Code[20];
        Salaccno: Code[20];
        Text0005: label 'An amount of ';
        Text0006: label ' has been credited to your account at ';
        Text0007: label ' on ';
        "**********************": Integer;
        STCharges: Decimal;
        STransactionCharges: Record "Transaction Charges";
        SChargeAmount: Decimal;
        STariffDetails: Record "Tiered Charges Lines";
        PledgeAmount: Decimal;
        Acc: Record "Savings Accounts";
        ProdType: Record "Product Factory";
        regfeetodeduct: Decimal;
    begin
        with SalHeaD do begin

            //Cyrus
            if Posted = true then
                Error(Text0004);



            Temp.Get(UserId);
            Jtemplate := Temp."Salary Journal Template";
            JBatch := Temp."Salary Journal Batch";

            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            CalcFields("Total Count", "Scheduled Amount");

            RunBal := 0;

            Gensetup.Get;

            LineNo := LineNo + 10000;
            //TotSal:=TotSal+SalLines.Amount;
            TestField(Remarks);
            TestField("Document No");
            TestField("Posting date");
            TestField(Amount);
            if (ROUND("Scheduled Amount", 0.01, '=')) <> Amount then
                Error('Scheduled amount and Amount must be the same');

            PDate := "Posting date";
            DocNo := "Document No";
            PostingRemarks := Remarks;
            if Confirm('Are you sure you want to post Salaries?', false) = false then
                exit;

            SalLines.Reset;
            SalLines.SetRange(SalLines."Salary Header No.", No);
            SalLines.SetRange(Posted, false);
            if SalLines.Find('-') then begin
                repeat

                    MemberNo := '';
                    Salaccno := '';

                    MemberNo := SalLines."Member No.";
                    Salaccno := SalLines."Account No.";

                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    GenJournalLine.DeleteAll;

                    if Account.Get(SalLines."Account No.") then begin

                        DActivity2 := Account."Global Dimension 1 Code";
                        DBranch2 := Account."Global Dimension 2 Code";

                        //Check Account Bal
                        AvailableBal := 0;
                        Account.CalcFields(Account.Balance, Account."Authorised Over Draft", Account."Uncleared Cheques");

                        AvailableBal := ((Account.Balance + Account."Authorised Over Draft") - (Account."ATM Transactions" + Account."Uncleared Cheques"));
                        if ProductF.Get(Account."Product Type") then
                            AvailableBal := AvailableBal - ProductF."Minimum Balance";

                        RunBal :=/*AvailableBal+*/SalLines.Amount;
                        //RunBal:=SalLines.Amount;

                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                        //GenJournalLine."External Document No.":=SalLines."Branch Reff.";
                        GenJournalLine."Posting Date" := PDate;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No." := SalLines."Account No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine.Description := PostingRemarks;
                        GenJournalLine.Amount := -SalLines.Amount;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                        GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;//USERID;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                        //GenJournalLine."External Document No.":=SalLines."Branch Reff.";
                        GenJournalLine."Posting Date" := PDate;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine.Description := PostingRemarks;//'Salary';
                        GenJournalLine."Account Type" := "Account Type";
                        if SalProcessingHeader.Get(SalLines."Salary Header No.") then begin
                            GenJournalLine."Account No." := SalProcessingHeader."Account No";
                        end;
                        GenJournalLine.Amount := SalLines.Amount;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                        GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        //Destination Charges
                        //Charges
                        TCharges := 0;
                        ChargeAmount := 0;


                        TransactionCharges.Reset;
                        TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Destination Transaction Type");
                        if TransactionCharges.Find('-') then begin
                            repeat
                                LineNo := LineNo + 10000;
                                ChargeAmount := 0;
                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                    ChargeAmount := (SalLines.Amount * TransactionCharges."Percentage of Amount") * 0.01
                                else
                                    ChargeAmount := TransactionCharges."Charge Amount";
                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                                    TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                                    TariffDetails.Reset;
                                    TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                    if TariffDetails.Find('-') then begin
                                        repeat
                                            if (SalLines.Amount >= TariffDetails."Lower Limit") and (SalLines.Amount <= TariffDetails."Upper Limit") then begin
                                                if TariffDetails."Use Percentage" = true then begin
                                                    ChargeAmount := SalLines.Amount * TariffDetails.Percentage * 0.01;
                                                end else begin
                                                    ChargeAmount := TariffDetails."Charge Amount";
                                                end;
                                            end;
                                        until TariffDetails.Next = 0;
                                    end;
                                end;
                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := SalLines."Account No.";
                                //GenJournalLine."External Document No.":="ID No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine.Description := TransactionCharges.Description;
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := ChargeAmount;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;
                                RunBal := RunBal - GenJournalLine.Amount;

                                //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                                (TransactionCharges."Recover Excise Dutys" = true) then begin
                                    //Excise Duty
                                    /*LineNo:=LineNo+10000;
                                    GenJournalLine.INIT;
                                    GenJournalLine."Journal Template Name":=Jtemplate;
                                    GenJournalLine."Journal Batch Name":=JBatch;
                                    GenJournalLine."Document No.":=COPYSTR(DocNo,1,14);
                                    GenJournalLine."Line No.":=LineNo;
                                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                    GenJournalLine."Account No.":=SalLines."Account No.";
                                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date":=PDate;
                                    GenJournalLine.Description:='Excise Duty';
                                    GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount:=(ChargeAmount*Gensetup."Excise Duty (%)")*0.01;
                                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                    GenJournalLine."Bal. Account No.":=Gensetup."Excise Duty G/L";
                                    GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                    GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    IF GenJournalLine.Amount<>0 THEN
                                    GenJournalLine.INSERT;
                                    */
                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    GenJournalLine."Account No." := SalLines."Account No.";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := PDate;
                                    GenJournalLine.Description := 'Excise Duty';
                                    //GenJournalLine."Currency Code":="Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := (ChargeAmount * Gensetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                    GenJournalLine."Account No." := Gensetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := PDate;
                                    GenJournalLine.Description := 'Excise Duty';
                                    //GenJournalLine."Currency Code":="Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := -(ChargeAmount * Gensetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    RunBal := RunBal - GenJournalLine.Amount;

                                    TCharges := TCharges + ChargeAmount;
                                end;
                            until TransactionCharges.Next = 0;
                        end;
                        //end of destination charges
                        //Source Charges
                        //Charges
                        STCharges := 0;
                        STransactionCharges.Reset;
                        STransactionCharges.SetRange(STransactionCharges."Transaction Type", "Source Transaction Type");
                        if STransactionCharges.Find('-') then begin
                            repeat
                                LineNo := LineNo + 10000;
                                SChargeAmount := 0;
                                if STransactionCharges."Charge Type" = STransactionCharges."charge type"::"% of Amount" = true then
                                    SChargeAmount := (Amount * STransactionCharges."Percentage of Amount") * 0.01
                                else
                                    SChargeAmount := STransactionCharges."Charge Amount";
                                if STransactionCharges."Charge Type" = STransactionCharges."charge type"::Staggered then begin
                                    STransactionCharges.TestField(STransactionCharges."Staggered Charge Code");
                                    STariffDetails.Reset;
                                    STariffDetails.SetRange(STariffDetails.Code, STransactionCharges."Staggered Charge Code");
                                    if STariffDetails.Find('-') then begin
                                        repeat
                                            if (Amount >= STariffDetails."Lower Limit") and (Amount <= STariffDetails."Upper Limit") then begin
                                                if STariffDetails."Use Percentage" = true then begin
                                                    SChargeAmount := Amount * STariffDetails.Percentage * 0.01;
                                                end else begin
                                                    SChargeAmount := STariffDetails."Charge Amount";
                                                end;
                                            end;
                                        until STariffDetails.Next = 0;
                                    end;
                                end;
                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := JBatch;
                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := SalHeaD."Account Type";
                                GenJournalLine."Account No." := SalHeaD."Account No";
                                //GenJournalLine."External Document No.":="ID No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine.Description := CopyStr((STransactionCharges.Description + '-' + SalLines."Account No."), 1, 50);
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := SChargeAmount;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := STransactionCharges."G/L Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;
                                //RunBal:=RunBal-GenJournalLine.Amount;

                                //IF NOT STransactionCharges."Transaction Charge Category" THEN  BEGIN

                                if (STransactionCharges."Transaction Charge Category" <> STransactionCharges."transaction charge category"::"Stamp Duty") and
                                (STransactionCharges."Recover Excise Dutys" = true) then begin
                                    //Excise Duty
                                    /*LineNo:=LineNo+10000;
                                    GenJournalLine.INIT;
                                    GenJournalLine."Journal Template Name":=Jtemplate;
                                    GenJournalLine."Journal Batch Name":=JBatch;
                                    GenJournalLine."Document No.":=COPYSTR(DocNo,1,14);
                                    GenJournalLine."Line No.":=LineNo;
                                    GenJournalLine."Account Type":=SalHeaD."Account Type";
                                    GenJournalLine."Account No.":=SalHeaD."Account No";
                                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date":=PDate;
                                    GenJournalLine.Description:=COPYSTR((STransactionCharges.Description+'-'+SalLines."Account No."+'-'+'Excise Duty'),1,50);
                                    GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount:=(SChargeAmount *Gensetup."Excise Duty (%)")*0.01;
                                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                    GenJournalLine."Bal. Account No.":=Gensetup."Excise Duty G/L";
                                    GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                    GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    IF GenJournalLine.Amount<>0 THEN
                                    GenJournalLine.INSERT;*/
                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := SalHeaD."Account Type";
                                    GenJournalLine."Account No." := SalHeaD."Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := PDate;
                                    GenJournalLine.Description := 'Excise Duty';
                                    //GenJournalLine."Currency Code":="Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := (/*ChargeAmount*/ SChargeAmount * Gensetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                    GenJournalLine."Account No." := Gensetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := PDate;
                                    GenJournalLine.Description := 'Excise Duty';
                                    //GenJournalLine."Currency Code":="Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := -(/*ChargeAmount*/ SChargeAmount * Gensetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    // RunBal:=RunBal-GenJournalLine.Amount;

                                    STCharges := STCharges + SChargeAmount;
                                end;
                            until STransactionCharges.Next = 0;
                        end;
                        //end of source charges
                        if SalHeaD."Payment Type" = SalHeaD."payment type"::Salaries then
                            PostSalaryLoans(SalHeaD, DocNo, PDate, DActivity2, DBranch2, Jtemplate, JBatch, RunBal, MemberNo, LineNo, Salaccno) else
                            if SalHeaD."Payment Type" = SalHeaD."payment type"::"Annual Payout" then
                                PostSalaryLoansPayout(SalHeaD, DocNo, PDate, DActivity2, DBranch2, Jtemplate, JBatch, RunBal, MemberNo, LineNo, Salaccno);// ELSE
                                                                                                                                                          //   IF RunBal> 0 THEN BEGIN
                                                                                                                                                          //   Acc.RESET;
                                                                                                                                                          //  Acc.SETRANGE(Acc."Product Category",Acc."Product Category"::"Registration Fee");
                                                                                                                                                          //  Acc.SETRANGE(Acc."Member No.",SalLines."Member No.");
                                                                                                                                                          //  IF Acc.FIND('-') THEN BEGIN
                                                                                                                                                          //    Acc.CALCFIELDS(Acc."Balance (LCY)");
                                                                                                                                                          //    regfeetodeduct:=0;
                                                                                                                                                          //    ProdType.RESET;
                                                                                                                                                          //    ProdType.SETRANGE(ProdType."Product Category",ProdType."Product Category"::"Registration Fee");
                                                                                                                                                          //    IF ProdType.FIND('-') THEN BEGIN
                                                                                                                                                          //      IF Acc."Balance (LCY)"<ProdType."Minimum Balance" THEN
                                                                                                                                                          //      regfeetodeduct:=ABS(ProdType."Minimum Balance"-Acc."Balance (LCY)");
                                                                                                                                                          //       // MESSAGE('Kindly Note that the Member has not settled the registration fee');
                                                                                                                                                          //    END;
                                                                                                                                                          //    IF regfeetodeduct>RunBal THEN regfeetodeduct:=RunBal;
                                                                                                                                                          //     ///registration fee
                                                                                                                                                          //    GenJournalLine.RESET;
                                                                                                                                                          //    GenJournalLine.SETRANGE("Journal Template Name",Jtemplate);
                                                                                                                                                          //    GenJournalLine.SETRANGE("Journal Batch Name",JBatch);
                                                                                                                                                          //    IF GenJournalLine.FINDLAST THEN
                                                                                                                                                          //      LineNo:=GenJournalLine."Line No."+10000;
                                                                                                                                                          //
                                                                                                                                                          // GenJournalLine.INIT;
                                                                                                                                                          // GenJournalLine."Journal Template Name":=Jtemplate;
                                                                                                                                                          // GenJournalLine."Journal Batch Name":=JBatch;
                                                                                                                                                          // GenJournalLine."Document No.":=No;
                                                                                                                                                          // GenJournalLine."Line No.":=LineNo;
                                                                                                                                                          // GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                                                                                                                                          // GenJournalLine."Account No.":=SalLines."Account No.";
                                                                                                                                                          // IF SavingsACC.GET(SalLines."Account No.") THEN BEGIN
                                                                                                                                                          // Account.RESET;
                                                                                                                                                          // Account.SETRANGE("Member No.",SavingsACC."Member No.");
                                                                                                                                                          // Account.SETRANGE("Product Type",'EF');
                                                                                                                                                          // IF Account.FIND('-') THEN BEGIN
                                                                                                                                                          // GenJournalLine."Account No.":=Account."No.";
                                                                                                                                                          // END;
                                                                                                                                                          // END;
                                                                                                                                                          //   // GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                                                                                                                                          //    GenJournalLine."Posting Date":=PDate;
                                                                                                                                                          //
                                                                                                                                                          // GenJournalLine.Description:='Entrance Fee';
                                                                                                                                                          // //GenJournalLine."Currency Code":="Currency Code";
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                                                                                                                                          // GenJournalLine.Amount:=-regfeetodeduct;//(ChargeAmount*Gensetup."Excise Duty (%)")*0.01;
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                                                                                                                                          // GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                                                                                                                                          // //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                                                                                                                                          // //VEND0108
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                                                                                                                                          //    GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                                                                                                                                          //    GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                                                                                                                                          // IF GenJournalLine.Amount<>0 THEN
                                                                                                                                                          // GenJournalLine.INSERT;
                                                                                                                                                          //
                                                                                                                                                          // LineNo:=LineNo+10000;
                                                                                                                                                          //
                                                                                                                                                          // GenJournalLine.INIT;
                                                                                                                                                          // GenJournalLine."Journal Template Name":=Jtemplate;
                                                                                                                                                          // GenJournalLine."Journal Batch Name":=JBatch;
                                                                                                                                                          // GenJournalLine."Document No.":=No;
                                                                                                                                                          // GenJournalLine."Line No.":=LineNo;
                                                                                                                                                          // GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                                                                                                                                          // GenJournalLine."Account No.":=SalLines."Account No.";//'500-200-109';//Gensetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                                                                                                                                          // GenJournalLine."Posting Date":=PDate;
                                                                                                                                                          // GenJournalLine.Description:='Entrance Fee';
                                                                                                                                                          // //GenJournalLine."Currency Code":="Currency Code";
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                                                                                                                                          // GenJournalLine.Amount:=regfeetodeduct;//(ChargeAmount*Gensetup."Excise Duty (%)")*0.01;
                                                                                                                                                          // GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                                                                                                                                          // //GenJournalLine."Bal. Account No.":=SalLines."Account No.";//GenSetup."Excise Duty G/L";//
                                                                                                                                                          // //VEND0108
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                                                                                                                                          //    GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                                                                                                                                          //    GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                                                                                                                                          // //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                                                                                                                                          // IF GenJournalLine.Amount<>0 THEN
                                                                                                                                                          // GenJournalLine.INSERT;
                                                                                                                                                          //
                                                                                                                                                          //    RunBal:=RunBal-GenJournalLine.Amount;
                                                                                                                                                          //    END;
                                                                                                                                                          //    //registration fee
                                                                                                                                                          // END;

                        if Account.Get(SalLines."Account No.") then begin
                            Account."Loan Disbursement Account" := true;
                            Account.Modify;
                        end;
                        /*GenJournalLine.RESET;
                     GenJournalLine.SETRANGE("Journal Template Name",Jtemplate);
                     GenJournalLine.SETRANGE("Journal Batch Name",JBatch);
                     IF GenJournalLine.FIND('-') THEN BEGIN
                     CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post New",GenJournalLine);
                     END;

                     SalLines.Posted:=TRUE;
                     SalLines."Posted By":=USERID;
                     SalLines.MODIFY;
                     COMMIT;*///*
                    end;

                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    if GenJournalLine.Find('-') then begin
                        Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                    end;

                    SalLines.Posted := true;
                    SalLines."Posted By" := UserId;
                    SalLines."Posting Date" := Today;
                    SalLines."Posting Time" := Time;
                    SalLines.Modify;
                    Commit;//*
                           //LAINISHA FIX FIRST EXISTING ISSUE OF DUPLICATE SMS BEFORE ENABLING
                           /*
                           IF Account.GET(SalLines."Account No.") THEN BEGIN
                            Memb.GET(Account."Member No.");
                             SendSMS.SendSms(SourceType::"Salary Processing",Memb."Mobile Phone No"{Account."Transactional Mobile No"},Text0005 +FORMAT(SalLines.Amount)+Text0006+COMPANYNAME
                             +Text0007+FORMAT(TODAY)+' '+FORMAT(TIME) ,SalLines."Account No.",SalLines."Account No.",FALSE);
                            END;
                            */
                until SalLines.Next = 0;
            end;

            Posted := true;
            "Posted By" := UserId;

            Modify;




            Message('The salary batch has been posted successfully');

        end;

    end;

    local procedure PostSalaryLoans(SalHeaD: Record "Salary Header"; DocNo: Code[20]; PDate: Date; DActivity2: Code[20]; DBranch2: Code[20]; Jtemplate: Code[20]; Jbatch: Code[20]; RunBal: Decimal; MemberNo: Code[20]; LineNo: Integer; Salaccno: Code[20])
    var
        Loans: Record Loans;
        Interest: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LRepayment: Decimal;
        SalLines: Record "Salary Lines";
        CreditLedger: Record "Credit Ledger Entry";
        ProductType: Record "Product Factory";
        LoanRecoveryModes: Record "Loan Recovery Modes";
        ProductTypeII: Record "Product Factory";
        CuttoffDate: Date;
    begin
        with SalHeaD do begin
            CuttoffDate := SalHeaD."Posting date";
            if ("Recovery priorityyy" = "recovery priorityyy"::" ") then begin
                Loans.Reset;
                Loans.SetCurrentkey("Loans Category-SASRA", "Recovery Priority");
                // Loans.SETFILTER("Loan Product Type",'<>%1','L21');
                Loans.SetAscending("Loans Category-SASRA", Descending);
                Loans.SetRange(Loans."Member No.", MemberNo);
                if Loans.Find('-') then begin
                    repeat
                        //Added to farmers DB
                        //check the recovery modes
                        if ProductTypeII.Get(Loans."Loan Product Type") then begin
                            if ProductTypeII."Special Recovery Cut off" = true then
                                CuttoffDate := SalHeaD."Special Loan Cut off Date" else
                                CuttoffDate := SalHeaD."Last Loan Issue Date";
                        end;
                        if Loans."Disbursement Date" <= CuttoffDate then begin
                            //      /
                            LoanRecoveryModes.Reset;
                            LoanRecoveryModes.SetRange("Loan No.", Loans."Loan No.");
                            LoanRecoveryModes.SetRange(Code, SalHeaD."Income Type");
                            if LoanRecoveryModes.Find('-') then begin
                                DActivity2 := Loans."Global Dimension 1 Code";
                                DBranch2 := Loans."Global Dimension 2 Code";

                                if RunBal > 0 then begin
                                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", Loans."Outstanding Bills");
                                    if Loans."Outstanding Interest" > 0 then begin
                                        Interest := 0;
                                        Interest := Loans."Outstanding Interest";

                                        if Interest > 0 then begin
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Loans."Loan Account";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Interest Paid';
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest * -1
                                            else
                                                GenJournalLine.Amount := RunBal * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Salaccno;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := PadStr('Interest Paid -  - ' + Loans."Loan Product Type Name", 50);
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest
                                            else
                                                GenJournalLine.Amount := RunBal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                            RunBal := RunBal - Abs(GenJournalLine.Amount);
                                        end;
                                    end;
                                end;


                                if RunBal > 0 then begin
                                    if Loans."Outstanding Balance" > 0 then begin

                                        //cater for first time loans being recovered before billing
                                        CreditLedger.Reset;
                                        CreditLedger.SetRange(CreditLedger."Loan No", Loans."Loan No.");
                                        CreditLedger.SetRange(CreditLedger."Transaction Type", CreditLedger."transaction type"::Bills);
                                        if CreditLedger.Find('-') = false then begin


                                            LRepayment := 0;
                                            LRepayment := Loans.Repayment;//-Interest;

                                            if LRepayment > 0 then begin
                                                if LRepayment > Loans."Outstanding Balance" then
                                                    LRepayment := Loans."Outstanding Balance";

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                GenJournalLine."Account No." := Loans."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment';
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment * -1
                                                else
                                                    GenJournalLine.Amount := RunBal * -1;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;


                                                if ProductType.Get(Loans."Loan Product Type") then begin

                                                    //post bill entry
                                                    LineNo := LineNo + 10000;
                                                    GenJournalLine.Init;
                                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                                    GenJournalLine."Journal Batch Name" := Jbatch;
                                                    GenJournalLine."Line No." := LineNo;
                                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                    GenJournalLine."Account No." := Loans."Loan Account";
                                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                                    GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                    GenJournalLine."Posting Date" := PDate;
                                                    GenJournalLine.Description := 'Bill Repayment';
                                                    if RunBal > LRepayment then
                                                        GenJournalLine.Amount := LRepayment * -1
                                                    else
                                                        GenJournalLine.Amount := RunBal * -1;
                                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                                    GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                                                    GenJournalLine."Loan No" := Loans."Loan No.";
                                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                    GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                                                    GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                    GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                    if GenJournalLine.Amount <> 0 then
                                                        GenJournalLine.Insert;
                                                    //post bill entry


                                                end;




                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := Salaccno;
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment
                                                else
                                                    GenJournalLine.Amount := RunBal;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                                RunBal := RunBal - GenJournalLine.Amount;



                                            end;
                                        end else begin

                                            //cater for first time loans being recovered before billing
                                            Loans.CalcFields(Loans."Outstanding Bills");
                                            LRepayment := 0;
                                            LRepayment := Loans."Outstanding Bills";//-Interest;

                                            if LRepayment > 0 then begin
                                                if LRepayment > Loans."Outstanding Balance" then
                                                    LRepayment := Loans."Outstanding Balance";

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                GenJournalLine."Account No." := Loans."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment';
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment * -1
                                                else
                                                    GenJournalLine.Amount := RunBal * -1;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;


                                                if ProductType.Get(Loans."Loan Product Type") then begin

                                                    //post bill entry
                                                    LineNo := LineNo + 10000;
                                                    GenJournalLine.Init;
                                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                                    GenJournalLine."Journal Batch Name" := Jbatch;
                                                    GenJournalLine."Line No." := LineNo;
                                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                    GenJournalLine."Account No." := Loans."Loan Account";
                                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                                    GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                    GenJournalLine."Posting Date" := PDate;
                                                    GenJournalLine.Description := 'Bill Repayment';
                                                    if RunBal > LRepayment then
                                                        GenJournalLine.Amount := LRepayment * -1
                                                    else
                                                        GenJournalLine.Amount := RunBal * -1;
                                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                                    GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                                                    GenJournalLine."Loan No" := Loans."Loan No.";
                                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                    GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                                                    GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                    GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                    if GenJournalLine.Amount <> 0 then
                                                        GenJournalLine.Insert;
                                                    //post bill entry


                                                end;

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := Salaccno;
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment
                                                else
                                                    GenJournalLine.Amount := RunBal;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                                RunBal := RunBal - GenJournalLine.Amount;



                                            end;
                                        end;
                                    end;

                                end;
                            end;
                        end;
                    //END;//end of farmers
                    until Loans.Next = 0;
                end;
            end;
            if ("Recovery priorityyy" = "recovery priorityyy"::L08) then begin
                Loans.Reset;
                Loans.SetCurrentkey("Loans Category-SASRA", "Recovery Priority");
                Loans.SetFilter("Loan Product Type", '<>%1', 'L21');
                Loans.SetAscending("Loans Category-SASRA", Descending);
                Loans.SetRange(Loans."Member No.", MemberNo);
                // Loans.SETRANGE(Loans."Disbursement Date",0D,"Last Loan Issue Date");
                //Loans.SETRANGE(Loans."Recovery Mode",Loans."Recovery Mode"::Salary);
                if Loans.Find('-') then begin
                    repeat
                        //Added to farmers DB
                        //check the recovery modes
                        if ProductTypeII.Get(Loans."Loan Product Type") then begin
                            if ProductTypeII."Special Recovery Cut off" = true then
                                CuttoffDate := SalHeaD."Special Loan Cut off Date" else
                                CuttoffDate := SalHeaD."Last Loan Issue Date";
                        end;
                        if Loans."Disbursement Date" <= CuttoffDate then begin
                            //      /
                            LoanRecoveryModes.Reset;
                            LoanRecoveryModes.SetRange("Loan No.", Loans."Loan No.");
                            LoanRecoveryModes.SetRange(Code, SalHeaD."Income Type");
                            if LoanRecoveryModes.Find('-') then begin
                                DActivity2 := Loans."Global Dimension 1 Code";
                                DBranch2 := Loans."Global Dimension 2 Code";

                                if RunBal > 0 then begin
                                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", Loans."Outstanding Bills");
                                    if Loans."Outstanding Interest" > 0 then begin
                                        Interest := 0;
                                        Interest := Loans."Outstanding Interest";

                                        if Interest > 0 then begin
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Loans."Loan Account";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Interest Paid';
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest * -1
                                            else
                                                GenJournalLine.Amount := RunBal * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Salaccno;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := PadStr('Interest Paid -  - ' + Loans."Loan Product Type Name", 50);
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest
                                            else
                                                GenJournalLine.Amount := RunBal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                            RunBal := RunBal - Abs(GenJournalLine.Amount);
                                        end;
                                    end;
                                end;


                                if RunBal > 0 then begin
                                    if Loans."Outstanding Balance" > 0 then begin

                                        //cater for first time loans being recovered before billing
                                        CreditLedger.Reset;
                                        CreditLedger.SetRange(CreditLedger."Loan No", Loans."Loan No.");
                                        CreditLedger.SetRange(CreditLedger."Transaction Type", CreditLedger."transaction type"::Bills);
                                        if CreditLedger.Find('-') = false then begin


                                            LRepayment := 0;
                                            LRepayment := Loans.Repayment;//-Interest;

                                            if LRepayment > 0 then begin
                                                if LRepayment > Loans."Outstanding Balance" then
                                                    LRepayment := Loans."Outstanding Balance";

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                GenJournalLine."Account No." := Loans."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment';
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment * -1
                                                else
                                                    GenJournalLine.Amount := RunBal * -1;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;


                                                if ProductType.Get(Loans."Loan Product Type") then begin

                                                    //post bill entry
                                                    LineNo := LineNo + 10000;
                                                    GenJournalLine.Init;
                                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                                    GenJournalLine."Journal Batch Name" := Jbatch;
                                                    GenJournalLine."Line No." := LineNo;
                                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                    GenJournalLine."Account No." := Loans."Loan Account";
                                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                                    GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                    GenJournalLine."Posting Date" := PDate;
                                                    GenJournalLine.Description := 'Bill Repayment';
                                                    if RunBal > LRepayment then
                                                        GenJournalLine.Amount := LRepayment * -1
                                                    else
                                                        GenJournalLine.Amount := RunBal * -1;
                                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                                    GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                                                    GenJournalLine."Loan No" := Loans."Loan No.";
                                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                    GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                                                    GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                    GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                    if GenJournalLine.Amount <> 0 then
                                                        GenJournalLine.Insert;
                                                    //post bill entry


                                                end;




                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := Salaccno;
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment
                                                else
                                                    GenJournalLine.Amount := RunBal;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                                RunBal := RunBal - GenJournalLine.Amount;



                                            end;
                                        end else begin

                                            //cater for first time loans being recovered before billing
                                            Loans.CalcFields(Loans."Outstanding Bills");
                                            LRepayment := 0;
                                            LRepayment := Loans."Outstanding Bills";//-Interest;

                                            if LRepayment > 0 then begin
                                                if LRepayment > Loans."Outstanding Balance" then
                                                    LRepayment := Loans."Outstanding Balance";

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                GenJournalLine."Account No." := Loans."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment';
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment * -1
                                                else
                                                    GenJournalLine.Amount := RunBal * -1;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;


                                                if ProductType.Get(Loans."Loan Product Type") then begin

                                                    //post bill entry
                                                    LineNo := LineNo + 10000;
                                                    GenJournalLine.Init;
                                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                                    GenJournalLine."Journal Batch Name" := Jbatch;
                                                    GenJournalLine."Line No." := LineNo;
                                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                    GenJournalLine."Account No." := Loans."Loan Account";
                                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                                    GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                    GenJournalLine."Posting Date" := PDate;
                                                    GenJournalLine.Description := 'Bill Repayment';
                                                    if RunBal > LRepayment then
                                                        GenJournalLine.Amount := LRepayment * -1
                                                    else
                                                        GenJournalLine.Amount := RunBal * -1;
                                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                                    GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                                                    GenJournalLine."Loan No" := Loans."Loan No.";
                                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                    GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                                                    GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                    GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                    if GenJournalLine.Amount <> 0 then
                                                        GenJournalLine.Insert;
                                                    //post bill entry


                                                end;

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := Salaccno;
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment
                                                else
                                                    GenJournalLine.Amount := RunBal;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                                RunBal := RunBal - GenJournalLine.Amount;



                                            end;
                                        end;
                                    end;

                                end;
                            end;
                        end;
                    //END;//end of farmers
                    until Loans.Next = 0;
                end;
            end;
            //now
            if "Recovery priorityyy" = "recovery priorityyy"::L21 then begin
                Loans.Reset;
                Loans.SetCurrentkey("Loans Category-SASRA", "Recovery Priority");
                Loans.SetFilter("Loan Product Type", '<>%1', 'L08');
                Loans.SetAscending("Loans Category-SASRA", Descending);
                Loans.SetRange(Loans."Member No.", MemberNo);
                // Loans.SETRANGE(Loans."Disbursement Date",0D,"Last Loan Issue Date");
                //Loans.SETRANGE(Loans."Recovery Mode",Loans."Recovery Mode"::Salary);
                if Loans.Find('-') then begin
                    repeat
                        //Added to farmers DB
                        //check the recovery modes
                        if ProductTypeII.Get(Loans."Loan Product Type") then begin
                            if ProductTypeII."Special Recovery Cut off" = true then
                                CuttoffDate := SalHeaD."Special Loan Cut off Date" else
                                CuttoffDate := SalHeaD."Last Loan Issue Date";
                        end;
                        if Loans."Disbursement Date" <= CuttoffDate then begin
                            //      /
                            LoanRecoveryModes.Reset;
                            LoanRecoveryModes.SetRange("Loan No.", Loans."Loan No.");
                            LoanRecoveryModes.SetRange(Code, SalHeaD."Income Type");
                            if LoanRecoveryModes.Find('-') then begin
                                DActivity2 := Loans."Global Dimension 1 Code";
                                DBranch2 := Loans."Global Dimension 2 Code";

                                if RunBal > 0 then begin
                                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", Loans."Outstanding Bills");
                                    if Loans."Outstanding Interest" > 0 then begin
                                        Interest := 0;
                                        Interest := Loans."Outstanding Interest";

                                        if Interest > 0 then begin
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Loans."Loan Account";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Interest Paid';
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest * -1
                                            else
                                                GenJournalLine.Amount := RunBal * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Salaccno;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := PadStr('Interest Paid -  - ' + Loans."Loan Product Type Name", 50);
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest
                                            else
                                                GenJournalLine.Amount := RunBal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                            RunBal := RunBal - Abs(GenJournalLine.Amount);
                                        end;
                                    end;
                                end;


                                if RunBal > 0 then begin
                                    if Loans."Outstanding Balance" > 0 then begin

                                        //cater for first time loans being recovered before billing
                                        CreditLedger.Reset;
                                        CreditLedger.SetRange(CreditLedger."Loan No", Loans."Loan No.");
                                        CreditLedger.SetRange(CreditLedger."Transaction Type", CreditLedger."transaction type"::Bills);
                                        if CreditLedger.Find('-') = false then begin


                                            LRepayment := 0;
                                            LRepayment := Loans.Repayment;//-Interest;

                                            if LRepayment > 0 then begin
                                                if LRepayment > Loans."Outstanding Balance" then
                                                    LRepayment := Loans."Outstanding Balance";

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                GenJournalLine."Account No." := Loans."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment';
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment * -1
                                                else
                                                    GenJournalLine.Amount := RunBal * -1;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;


                                                if ProductType.Get(Loans."Loan Product Type") then begin

                                                    //post bill entry
                                                    LineNo := LineNo + 10000;
                                                    GenJournalLine.Init;
                                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                                    GenJournalLine."Journal Batch Name" := Jbatch;
                                                    GenJournalLine."Line No." := LineNo;
                                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                    GenJournalLine."Account No." := Loans."Loan Account";
                                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                                    GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                    GenJournalLine."Posting Date" := PDate;
                                                    GenJournalLine.Description := 'Bill Repayment';
                                                    if RunBal > LRepayment then
                                                        GenJournalLine.Amount := LRepayment * -1
                                                    else
                                                        GenJournalLine.Amount := RunBal * -1;
                                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                                    GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                                                    GenJournalLine."Loan No" := Loans."Loan No.";
                                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                    GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                                                    GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                    GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                    if GenJournalLine.Amount <> 0 then
                                                        GenJournalLine.Insert;
                                                    //post bill entry


                                                end;




                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := Salaccno;
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment
                                                else
                                                    GenJournalLine.Amount := RunBal;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                                RunBal := RunBal - GenJournalLine.Amount;



                                            end;
                                        end else begin

                                            //cater for first time loans being recovered before billing
                                            Loans.CalcFields(Loans."Outstanding Bills");
                                            LRepayment := 0;
                                            LRepayment := Loans."Outstanding Bills";//-Interest;

                                            if LRepayment > 0 then begin
                                                if LRepayment > Loans."Outstanding Balance" then
                                                    LRepayment := Loans."Outstanding Balance";

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                GenJournalLine."Account No." := Loans."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment';
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment * -1
                                                else
                                                    GenJournalLine.Amount := RunBal * -1;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;


                                                if ProductType.Get(Loans."Loan Product Type") then begin

                                                    //post bill entry
                                                    LineNo := LineNo + 10000;
                                                    GenJournalLine.Init;
                                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                                    GenJournalLine."Journal Batch Name" := Jbatch;
                                                    GenJournalLine."Line No." := LineNo;
                                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                    GenJournalLine."Account No." := Loans."Loan Account";
                                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                                    GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                    GenJournalLine."Posting Date" := PDate;
                                                    GenJournalLine.Description := 'Bill Repayment';
                                                    if RunBal > LRepayment then
                                                        GenJournalLine.Amount := LRepayment * -1
                                                    else
                                                        GenJournalLine.Amount := RunBal * -1;
                                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                                    GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                                                    GenJournalLine."Loan No" := Loans."Loan No.";
                                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                    GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                                                    GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                    GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                    if GenJournalLine.Amount <> 0 then
                                                        GenJournalLine.Insert;
                                                    //post bill entry

                                                end;

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := Salaccno;
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment
                                                else
                                                    GenJournalLine.Amount := RunBal;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                                RunBal := RunBal - GenJournalLine.Amount;



                                            end;
                                        end;
                                    end;

                                end;
                            end;
                        end;
                    //END;//end of farmers
                    until Loans.Next = 0;
                end;
            end;
        end;


        PostSalarySTO(SalHeaD, DocNo, PDate, DActivity2, DBranch2, Jtemplate, Jbatch, RunBal, MemberNo, LineNo, Salaccno);
        PostOtherPayments(SalHeaD, DocNo, PDate, DActivity2, DBranch2, Jtemplate, Jbatch, RunBal, MemberNo, LineNo, Salaccno);
    end;

    local procedure PostSalaryLoansPayout(SalHeaD: Record "Salary Header"; DocNo: Code[20]; PDate: Date; DActivity2: Code[20]; DBranch2: Code[20]; Jtemplate: Code[20]; Jbatch: Code[20]; RunBal: Decimal; MemberNo: Code[20]; LineNo: Integer; Salaccno: Code[20])
    var
        Loans: Record Loans;
        Interest: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LRepayment: Decimal;
        SalLines: Record "Salary Lines";
        CreditLedger: Record "Credit Ledger Entry";
        ProductType: Record "Product Factory";
        LoanRecoveryModes: Record "Loan Recovery Modes";
        Divisor: Decimal;
        MyRunBal: Decimal;
        ProductTypeII: Record "Product Factory";
        CuttoffDate: Date;
    begin
        with SalHeaD do begin
            CuttoffDate := SalHeaD."Posting date";
            if "Recovery priorityyy" = "recovery priorityyy"::" " then begin
                Loans.Reset;
                Loans.SetCurrentkey("Loans Category-SASRA", "Recovery Priority");
                //Loans.SETFILTER("Loan Product Type",'<>%1','L08');
                Loans.SetAscending("Loans Category-SASRA", Descending);
                Loans.SetRange(Loans."Member No.", MemberNo);
                if Loans.Find('-') then begin
                    repeat
                        // ERROR(Loans."Loan No.");
                        if ProductTypeII.Get(Loans."Loan Product Type") then begin
                            if ProductTypeII."Special Recovery Cut off" = true then
                                CuttoffDate := SalHeaD."Special Loan Cut off Date" else
                                CuttoffDate := SalHeaD."Last Loan Issue Date";
                        end;
                        if Loans."Disbursement Date" <= CuttoffDate then begin

                            //Added to farmers DB
                            //check the recovery modes
                            LoanRecoveryModes.Reset;
                            LoanRecoveryModes.SetRange("Loan No.", Loans."Loan No.");
                            LoanRecoveryModes.SetRange(Code, SalHeaD."Income Type");
                            if LoanRecoveryModes.Find('-') then begin

                                if RunBal > 0 then begin
                                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", Loans."Outstanding Bills");
                                    if Loans."Outstanding Interest" > 0 then begin

                                        Interest := 0;
                                        Interest := Loans."Outstanding Interest";

                                        if Interest > 0 then begin
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Loans."Loan Account";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Interest Paid';
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest * -1
                                            else
                                                GenJournalLine.Amount := RunBal * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Salaccno;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := PadStr('Interest Paid -  - ' + Loans."Loan Product Type Name", 50);
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest
                                            else
                                                GenJournalLine.Amount := RunBal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                            RunBal := RunBal - Abs(GenJournalLine.Amount);
                                        end;
                                    end;
                                end;


                                if RunBal > 0 then begin
                                    if Loans."Outstanding Balance" > 0 then begin
                                        //cater for first time loans being recovered before billing
                                        //CreditLedger.RESET;
                                        //CreditLedger.SETRANGE(CreditLedger."Loan No",Loans."Loan No.");
                                        //CreditLedger.SETRANGE(CreditLedger."Transaction Type",CreditLedger."Transaction Type"::Bills);
                                        // IF CreditLedger.FIND('-') = FALSE THEN BEGIN
                                        Divisor := 0;
                                        Divisor := ROUND((Loans.Installments / 12), 1, '>');
                                        LRepayment := 0;
                                        LRepayment := Loans."Approved Amount" / Divisor;//Loans.Repayment-Interest;

                                        if LRepayment > 0 then begin
                                            if LRepayment > Loans."Outstanding Balance" then
                                                LRepayment := Loans."Outstanding Balance";
                                            //  ERROR(FORMAT(LRepayment));
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Loans."Loan Account";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Loan Repayment';
                                            if RunBal > LRepayment then
                                                GenJournalLine.Amount := LRepayment * -1
                                            else
                                                GenJournalLine.Amount := RunBal * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;


                                            if ProductType.Get(Loans."Loan Product Type") then begin

                                                //post bill entry
                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                GenJournalLine."Account No." := Loans."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Bill Repayment';
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment * -1
                                                else
                                                    GenJournalLine.Amount := RunBal * -1;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                                //post bill entry


                                            end;




                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Salaccno;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                            if RunBal > LRepayment then
                                                GenJournalLine.Amount := LRepayment
                                            else
                                                GenJournalLine.Amount := RunBal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                            RunBal := RunBal - GenJournalLine.Amount;



                                        end;
                                    end;


                                end;
                            end;
                        end;
                    //END;//end of farmers
                    until Loans.Next = 0;
                end;
            end;
            if "Recovery priorityyy" = "recovery priorityyy"::L21 then begin
                Loans.Reset;
                Loans.SetCurrentkey("Loans Category-SASRA", "Recovery Priority");
                Loans.SetFilter("Loan Product Type", '<>%1', 'L08');
                Loans.SetAscending("Loans Category-SASRA", Descending);
                Loans.SetRange(Loans."Member No.", MemberNo);
                //Loans.SETRANGE(Loans."Disbursement Date",0D,"Last Loan Issue Date");
                //  Loans.SETRANGE(Loans."Recovery Mode",Loans."Recovery Mode"::Salary);
                if Loans.Find('-') then begin
                    repeat
                        // ERROR(Loans."Loan No.");
                        if ProductTypeII.Get(Loans."Loan Product Type") then begin
                            if ProductTypeII."Special Recovery Cut off" = true then
                                CuttoffDate := SalHeaD."Special Loan Cut off Date" else
                                CuttoffDate := SalHeaD."Last Loan Issue Date";
                        end;
                        if Loans."Disbursement Date" <= CuttoffDate then begin

                            //Added to farmers DB
                            //check the recovery modes
                            LoanRecoveryModes.Reset;
                            LoanRecoveryModes.SetRange("Loan No.", Loans."Loan No.");
                            LoanRecoveryModes.SetRange(Code, SalHeaD."Income Type");
                            if LoanRecoveryModes.Find('-') then begin

                                if RunBal > 0 then begin
                                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", Loans."Outstanding Bills");
                                    if Loans."Outstanding Interest" > 0 then begin

                                        Interest := 0;
                                        Interest := Loans."Outstanding Interest";

                                        if Interest > 0 then begin
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Loans."Loan Account";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Interest Paid';
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest * -1
                                            else
                                                GenJournalLine.Amount := RunBal * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Salaccno;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := PadStr('Interest Paid -  - ' + Loans."Loan Product Type Name", 50);
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest
                                            else
                                                GenJournalLine.Amount := RunBal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                            RunBal := RunBal - Abs(GenJournalLine.Amount);
                                        end;
                                    end;
                                end;


                                if RunBal > 0 then begin
                                    if Loans."Outstanding Balance" > 0 then begin
                                        //cater for first time loans being recovered before billing
                                        //CreditLedger.RESET;
                                        //CreditLedger.SETRANGE(CreditLedger."Loan No",Loans."Loan No.");
                                        //CreditLedger.SETRANGE(CreditLedger."Transaction Type",CreditLedger."Transaction Type"::Bills);
                                        // IF CreditLedger.FIND('-') = FALSE THEN BEGIN
                                        Divisor := 0;
                                        Divisor := ROUND((Loans.Installments / 12), 1, '>');
                                        LRepayment := 0;
                                        LRepayment := Loans."Approved Amount" / Divisor;//Loans.Repayment-Interest;

                                        if LRepayment > 0 then begin
                                            if LRepayment > Loans."Outstanding Balance" then
                                                LRepayment := Loans."Outstanding Balance";
                                            //  ERROR(FORMAT(LRepayment));
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Loans."Loan Account";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Loan Repayment';
                                            if RunBal > LRepayment then
                                                GenJournalLine.Amount := LRepayment * -1
                                            else
                                                GenJournalLine.Amount := RunBal * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;


                                            if ProductType.Get(Loans."Loan Product Type") then begin

                                                //post bill entry
                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                GenJournalLine."Account No." := Loans."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Bill Repayment';
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment * -1
                                                else
                                                    GenJournalLine.Amount := RunBal * -1;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                                //post bill entry


                                            end;




                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Salaccno;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                            if RunBal > LRepayment then
                                                GenJournalLine.Amount := LRepayment
                                            else
                                                GenJournalLine.Amount := RunBal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                            RunBal := RunBal - GenJournalLine.Amount;



                                        end;
                                    end;



                                end;
                            end;
                        end;
                    //END;//end of farmers
                    until Loans.Next = 0;
                end;
            end else if "Recovery priorityyy" = "recovery priorityyy"::L08 then begin
                Loans.Reset;
                Loans.SetCurrentkey("Loans Category-SASRA", "Recovery Priority");
                Loans.SetFilter("Loan Product Type", '<>%1', 'L21');
                Loans.SetAscending("Loans Category-SASRA", Descending);
                Loans.SetRange(Loans."Member No.", MemberNo);
                //Loans.SETRANGE(Loans."Disbursement Date",0D,"Last Loan Issue Date");
                //  Loans.SETRANGE(Loans."Recovery Mode",Loans."Recovery Mode"::Salary);
                if Loans.Find('-') then begin
                    repeat
                        // ERROR(Loans."Loan No.");
                        if ProductTypeII.Get(Loans."Loan Product Type") then begin
                            if ProductTypeII."Special Recovery Cut off" = true then
                                CuttoffDate := SalHeaD."Special Loan Cut off Date" else
                                CuttoffDate := SalHeaD."Last Loan Issue Date";
                        end;
                        if Loans."Disbursement Date" <= CuttoffDate then begin

                            //Added to farmers DB
                            //check the recovery modes
                            LoanRecoveryModes.Reset;
                            LoanRecoveryModes.SetRange("Loan No.", Loans."Loan No.");
                            LoanRecoveryModes.SetRange(Code, SalHeaD."Income Type");
                            if LoanRecoveryModes.Find('-') then begin

                                if RunBal > 0 then begin
                                    Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", Loans."Outstanding Bills");
                                    if Loans."Outstanding Interest" > 0 then begin

                                        Interest := 0;
                                        Interest := Loans."Outstanding Interest";

                                        if Interest > 0 then begin
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Loans."Loan Account";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Interest Paid';
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest * -1
                                            else
                                                GenJournalLine.Amount := RunBal * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Salaccno;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := PadStr('Interest Paid -  - ' + Loans."Loan Product Type Name", 50);
                                            if RunBal > Interest then
                                                GenJournalLine.Amount := Interest
                                            else
                                                GenJournalLine.Amount := RunBal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                            RunBal := RunBal - Abs(GenJournalLine.Amount);
                                        end;
                                    end;
                                end;


                                if RunBal > 0 then begin
                                    if Loans."Outstanding Balance" > 0 then begin
                                        //cater for first time loans being recovered before billing
                                        //CreditLedger.RESET;
                                        //CreditLedger.SETRANGE(CreditLedger."Loan No",Loans."Loan No.");
                                        //CreditLedger.SETRANGE(CreditLedger."Transaction Type",CreditLedger."Transaction Type"::Bills);
                                        // IF CreditLedger.FIND('-') = FALSE THEN BEGIN
                                        Divisor := 0;
                                        Divisor := ROUND((Loans.Installments / 12), 1, '>');
                                        LRepayment := 0;
                                        LRepayment := Loans."Approved Amount" / Divisor;//Loans.Repayment-Interest;

                                        if LRepayment > 0 then begin
                                            if LRepayment > Loans."Outstanding Balance" then
                                                LRepayment := Loans."Outstanding Balance";
                                            //  ERROR(FORMAT(LRepayment));
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Loans."Loan Account";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Loan Repayment';
                                            if RunBal > LRepayment then
                                                GenJournalLine.Amount := LRepayment * -1
                                            else
                                                GenJournalLine.Amount := RunBal * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;


                                            if ProductType.Get(Loans."Loan Product Type") then begin

                                                //post bill entry
                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                                GenJournalLine."Account No." := Loans."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Bill Repayment';
                                                if RunBal > LRepayment then
                                                    GenJournalLine.Amount := LRepayment * -1
                                                else
                                                    GenJournalLine.Amount := RunBal * -1;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Bills;
                                                GenJournalLine."Loan No" := Loans."Loan No.";
                                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                GenJournalLine."Bal. Account No." := ProductType."Bill Account Paid";
                                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                                //post bill entry


                                            end;




                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                            GenJournalLine."Account No." := Salaccno;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                            if RunBal > LRepayment then
                                                GenJournalLine.Amount := LRepayment
                                            else
                                                GenJournalLine.Amount := RunBal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := Loans."Loan No.";
                                            GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                            GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                            RunBal := RunBal - GenJournalLine.Amount;



                                        end;
                                    end;

                                    /*
                                  //cater for first time loans being recovered before billing
                                  Divisor:=0;
                                   Divisor:=ROUND((Loans.Installments/12),1,'>');
                                  LRepayment:=0;
                                  LRepayment:=Loans."Approved Amount"/Divisor;//Loans.Repayment-Interest;
                                  //LRepayment:=0;
                                  //LRepayment:=Loans."Outstanding Bills"-Interest;

                                  IF LRepayment > 0 THEN BEGIN
                                  IF LRepayment > Loans."Outstanding Balance" THEN
                                  LRepayment:=Loans."Outstanding Balance";

                                  LineNo:=LineNo+10000;
                                  GenJournalLine.INIT;
                                  GenJournalLine."Journal Template Name":=Jtemplate;
                                  GenJournalLine."Journal Batch Name":=Jbatch;
                                  GenJournalLine."Line No.":=LineNo;
                                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::Credit;
                                  GenJournalLine."Account No.":=Loans."Loan Account";
                                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                  GenJournalLine."Document No.":=COPYSTR(DocNo,1,14);
                                  GenJournalLine."Posting Date":=PDate;
                                  GenJournalLine.Description:='Loan Repayment';
                                  IF RunBal > LRepayment THEN
                                  GenJournalLine.Amount:=LRepayment*-1
                                  ELSE
                                  GenJournalLine.Amount:=RunBal*-1;
                                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                  GenJournalLine."Transaction Type":=GenJournalLine."Transaction Type"::Repayment;
                                  GenJournalLine."Loan No":=Loans."Loan No.";
                                  GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                  GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                  IF GenJournalLine.Amount<>0 THEN
                                  GenJournalLine.INSERT;

                                  IF ProductType.GET(Loans."Loan Product Type") THEN BEGIN

                                  //post bill entry
                                  LineNo:=LineNo+10000;
                                  GenJournalLine.INIT;
                                  GenJournalLine."Journal Template Name":=Jtemplate;
                                  GenJournalLine."Journal Batch Name":=Jbatch;
                                  GenJournalLine."Line No.":=LineNo;
                                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::Credit;
                                  GenJournalLine."Account No.":=Loans."Loan Account";
                                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                  GenJournalLine."Document No.":=COPYSTR(DocNo,1,14);
                                  GenJournalLine."Posting Date":=PDate;
                                  GenJournalLine.Description:='Bill Repayment';
                                  IF RunBal > LRepayment THEN
                                  GenJournalLine.Amount:=LRepayment*-1
                                  ELSE
                                  GenJournalLine.Amount:=RunBal*-1;
                                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                  GenJournalLine."Transaction Type":=GenJournalLine."Transaction Type"::Bills;
                                  GenJournalLine."Loan No":=Loans."Loan No.";
                                  GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                  GenJournalLine."Bal. Account No.":=ProductType."Bill Account Paid";
                                  GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                  GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                  IF GenJournalLine.Amount<>0 THEN
                                  GenJournalLine.INSERT;
                                  //post bill entry
                                  END;

                                  LineNo:=LineNo+10000;
                                  GenJournalLine.INIT;
                                  GenJournalLine."Journal Template Name":=Jtemplate;
                                  GenJournalLine."Journal Batch Name":=Jbatch;
                                  GenJournalLine."Line No.":=LineNo;
                                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                  GenJournalLine."Account No.":=Salaccno;
                                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                  GenJournalLine."Document No.":=COPYSTR(DocNo,1,14);
                                  GenJournalLine."Posting Date":=PDate;
                                  GenJournalLine.Description:=PADSTR('Loan Repayment - ' + Loans."Loan Product Type Name",50);
                                  IF RunBal > LRepayment THEN
                                  GenJournalLine.Amount:=LRepayment
                                  ELSE
                                  GenJournalLine.Amount:=RunBal;
                                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                  GenJournalLine."Loan No":=Loans."Loan No.";
                                  GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                  GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                  IF GenJournalLine.Amount<>0 THEN
                                  GenJournalLine.INSERT;
                                  RunBal:=RunBal-GenJournalLine.Amount;
                              END;
                              */

                                end;
                            end;
                        end;
                    //END;//end of farmers
                    until Loans.Next = 0;
                end;
            end;
        end;

        //ERROR('yyyyy %1' ,RunBal);
        PostSalarySTO(SalHeaD, DocNo, PDate, DActivity2, DBranch2, Jtemplate, Jbatch, RunBal, MemberNo, LineNo, Salaccno);
        PostSalaryPledges(SalHeaD, DocNo, PDate, DActivity2, DBranch2, Jtemplate, Jbatch, RunBal, MemberNo, LineNo, Salaccno);
        PostOtherPayments(SalHeaD, DocNo, PDate, DActivity2, DBranch2, Jtemplate, Jbatch, RunBal, MemberNo, LineNo, Salaccno);
        PostRegistrationFee(SalHeaD, DocNo, PDate, DActivity2, DBranch2, Jtemplate, Jbatch, RunBal, MemberNo, LineNo, Salaccno);

    end;

    local procedure PostOtherPayments(SalHeaD: Record "Salary Header"; DocNo: Code[20]; PDate: Date; DActivity2: Code[20]; DBranch2: Code[20]; Jtemplate: Code[20]; Jbatch: Code[20]; RunBal: Decimal; MemberNo: Code[20]; LineNo: Integer; Salaccno: Code[20])
    var
        Loans: Record Loans;
        Interest: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LRepayment: Decimal;
        SalLines: Record "Salary Lines";
        CreditLedger: Record "Credit Ledger Entry";
        ProductType: Record "Product Factory";
        LoanRecoveryModes: Record "Loan Recovery Modes";
        Divisor: Decimal;
        MyRunBal: Decimal;
        TCharges: Decimal;
        ChargeAmount: Decimal;
        SalFee: Decimal;
        SalProcessingHeader: Record "Salary Header";
        SalGLAccount: Code[20];
        TransactionCharges: Record "Transaction Charges";
        TariffDetails: Record "Tiered Charges Lines";
        "**********************": Integer;
        STCharges: Decimal;
        STransactionCharges: Record "Transaction Charges";
        SChargeAmount: Decimal;
        STariffDetails: Record "Tiered Charges Lines";
        PledgeAmount: Decimal;
    begin
        with SalHeaD do begin

            GenSetup.Get;
            PledgeAmount := 0;
            SalLines.Reset;
            SalLines.SetRange(SalLines."Salary Header No.", SalHeaD.No);
            SalLines.SetRange(SalLines."Account No.", Salaccno);
            if SalLines.Find('-') then begin
                repeat
                    if RunBal < SalLines."Other Payments" then
                        PledgeAmount := RunBal else
                        PledgeAmount := SalLines."Other Payments";

                    if PledgeAmount > 55 then begin


                        //Charges
                        //Lnguru
                        //Destination Charges
                        //Charges
                        TCharges := 0;
                        TransactionCharges.Reset;
                        TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Other Charges Type");
                        if TransactionCharges.Find('-') then begin
                            repeat
                                ChargeAmount := 0;
                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                    ChargeAmount := (Amount * TransactionCharges."Percentage of Amount") * 0.01
                                else
                                    ChargeAmount := TransactionCharges."Charge Amount";
                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                                    TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                                    TariffDetails.Reset;
                                    TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                    if TariffDetails.Find('-') then begin
                                        repeat
                                            if (Amount >= TariffDetails."Lower Limit") and (Amount <= TariffDetails."Upper Limit") then begin
                                                if TariffDetails."Use Percentage" = true then begin
                                                    ChargeAmount := Amount * TariffDetails.Percentage * 0.01;
                                                end else begin
                                                    ChargeAmount := TariffDetails."Charge Amount";
                                                end;
                                            end;
                                        until TariffDetails.Next = 0;
                                    end;
                                end;
                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := SalLines."Account No.";
                                //GenJournalLine."External Document No.":="ID No";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine.Description := TransactionCharges.Description;
                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := ChargeAmount;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;
                                RunBal := RunBal - GenJournalLine.Amount;

                                //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                                if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                                (TransactionCharges."Recover Excise Dutys" = true) then begin
                                    //Excise Duty
                                    /*LineNo:=LineNo+10000;
                                    GenJournalLine.INIT;
                                    GenJournalLine."Journal Template Name":=Jtemplate;
                                    GenJournalLine."Journal Batch Name":=Jbatch;
                                    GenJournalLine."Document No.":=COPYSTR(DocNo,1,14);
                                    GenJournalLine."Line No.":=LineNo;
                                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                    GenJournalLine."Account No.":=SalLines."Account No.";
                                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date":=PDate;
                                    GenJournalLine.Description:='Excise Duty';
                                    GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                    GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                                    GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                    GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    IF GenJournalLine.Amount<>0 THEN
                                    GenJournalLine.INSERT;*/
                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := Jbatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    GenJournalLine."Account No." := SalLines."Account No.";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := PDate;
                                    GenJournalLine.Description := 'Excise Duty';
                                    //GenJournalLine."Currency Code":="Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := Jbatch;
                                    GenJournalLine."Document No." := No;
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                    GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := PDate;
                                    GenJournalLine.Description := 'Excise Duty';
                                    //GenJournalLine."Currency Code":="Currency Code";
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                    //VEND0108
                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                    GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                    GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    RunBal := RunBal - GenJournalLine.Amount;

                                    TCharges := TCharges + ChargeAmount;
                                end;
                            until TransactionCharges.Next = 0;
                        end;
                        //end of destination charges

                        //Lnguru



                        LineNo := LineNo + 10000;
                        // MESSAGE('one %1',PledgeAmount);
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := Jbatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Posting Date" := PDate;
                        GenJournalLine."Document No." := DocNo;
                        GenJournalLine."External Document No." := "External payments Account No";
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine.Validate(GenJournalLine."Account No.", SalLines."Account No.");
                        GenJournalLine.Description := CopyStr(("External payments Account Name" + "External payments Account No"), 1, 50);
                        GenJournalLine.Validate(GenJournalLine.Amount, PledgeAmount);
                        //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                        //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.",TransactionCharges."G/L Account");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", DActivity2);
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", DBranch2);
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;


                        LineNo := LineNo + 10000;
                        //MESSAGE('Two %1',LineNo);
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := Jbatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Posting Date" := PDate;
                        GenJournalLine."Document No." := DocNo;
                        GenJournalLine."External Document No." := SalLines."Account No.";
                        GenJournalLine."Account Type" := "External payments Account Type";//GenJournalLine."Account Type"::Savings;
                        GenJournalLine.Validate(GenJournalLine."Account No.", "External payments Account No");
                        GenJournalLine.Description := CopyStr(("External payments Account Name" + '-' + SalLines."Account No."), 1, 50);
                        ;
                        GenJournalLine.Validate(GenJournalLine.Amount, (PledgeAmount * -1));
                        //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                        //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.",GenSetup."Excise Duty G/L");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", DActivity2);
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", DBranch2);
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                        RunBal := RunBal - Abs(GenJournalLine.Amount);
                    end;
                until SalLines.Next = 0;
            end;

        end;

    end;

    local procedure PostSalarySTO(SalHeaD: Record "Salary Header"; DocNo: Code[20]; PDate: Date; DActivity2: Code[20]; DBranch2: Code[20]; Jtemplate: Code[20]; Jbatch: Code[20]; RunBal: Decimal; MemberNo: Code[20]; LineNo: Integer; Salaccno: Code[20])
    var
        StandingOrderHeader: Record "Standing Order Header";
        SavingsAccounts: Record "Savings Accounts";
        ProductFactory: Record "Product Factory";
        AvailableBal: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        BalAccountType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        StandingOrdDeductStatus: Option " ",Successfull,"Partial Deduction",Failed;
        StandingOrdSRegister: Record "Standing Order Register";
        TCharges: Decimal;
        SalLines: Record "Salary Lines";
        STOHeaderNo: Code[20];
        StandingOrderLines: Record "Standing Order Lines";
        LoanApps: Record Loans;
        LoanInterest: Decimal;
        LoanPrinciple: Decimal;
        STOHead: Record "Standing Order Header";
        STOlinesname: Text[80];
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        STORecoveryModes: Record "STO Recovery Modes";
    begin
        with SalHeaD do begin

            GenSetup.Get;

            StandingOrderHeader.Reset;
            StandingOrderHeader.SetCurrentkey(StandingOrderHeader."No.");
            StandingOrderHeader.SetRange(StandingOrderHeader."Member No.", MemberNo);
            StandingOrderHeader.SetRange(StandingOrderHeader.Status, StandingOrderHeader.Status::Approved);
            //StandingOrderHeader.SETRANGE(StandingOrderHeader."Income Type",StandingOrderHeader."Income Type"::"1");
            if StandingOrderHeader.Find('-') then begin //*Header Info
                repeat
                    //Added for farmers
                    STORecoveryModes.Reset;
                    STORecoveryModes.SetRange("STO No.", StandingOrderHeader."No.");
                    STORecoveryModes.SetRange(Code, SalHeaD."Income Type");
                    if STORecoveryModes.Find('-') then begin

                        STOHeaderNo := '';
                        STOHeaderNo := StandingOrderHeader."No.";
                        /*
                        //*
                        StandingOrdSRegister.RESET;
                        StandingOrdSRegister.SETRANGE(StandingOrdSRegister."Date Processed",TODAY);
                        IF StandingOrdSRegister.FIND('-') THEN
                        StandingOrdSRegister.DELETEALL;

                       //*
                       */

                        if not StandingOrderHeader."Allow Partial Deduction" then begin


                            if RunBal < StandingOrderHeader.Amount then begin

                                UpdateStandingOrderRegister('', Today, StandingOrderHeader."No.", '', StandingOrderHeader."Source Account No.", StandingOrderHeader."Source Account Name",
                                                                StandingOrderHeader."Member No.", StandingOrderHeader."Payroll/Staff No.", StandingOrderHeader."Allow Partial Deduction",
                                                                Standingorddeductstatus::Failed, StandingOrderHeader.Amount, 0, StandingOrderHeader."Effective/Start Date", StandingOrderHeader."Duration (Months)",
                                                                StandingOrderHeader."Frequency (Months)", StandingOrderHeader."End Date", StandingOrderHeader.Description, StandingOrderHeader."Transfered to EFT", false, StandingOrderHeader."No.");

                                //Sto Charges on failure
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

                                            LineNo := LineNo + 10000;

                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := Jtemplate;
                                            GenJournalLine."Journal Batch Name" := Jbatch;
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Posting Date" := PDate;
                                            GenJournalLine."Document No." := DocNo;
                                            GenJournalLine."External Document No." := StandingOrderHeader."No.";
                                            GenJournalLine."Account Type" := StandingOrderHeader."Source Account Type";
                                            GenJournalLine.Validate(GenJournalLine."Account No.", StandingOrderHeader."Source Account No.");
                                            GenJournalLine.Description := TransactionCharges.Description;
                                            GenJournalLine.Validate(GenJournalLine.Amount, ChargeAmount);
                                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.", TransactionCharges."G/L Account");
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", DActivity2);
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", DBranch2);
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;


                                            if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                                                (TransactionCharges."Recover Excise Dutys" = true) then begin
                                                //Excise
                                                /*LineNo:=LineNo+10000;
                                                GenJournalLine.INIT;
                                                GenJournalLine."Journal Template Name":=Jtemplate;
                                                GenJournalLine."Journal Batch Name":=Jbatch;
                                                GenJournalLine."Line No.":=LineNo;
                                                GenJournalLine."Posting Date":=PDate;
                                                GenJournalLine."Document No.":=DocNo;
                                                GenJournalLine."External Document No.":=StandingOrderHeader."No.";
                                                GenJournalLine."Account Type":=StandingOrderHeader."Source Account Type";
                                                GenJournalLine.VALIDATE(GenJournalLine."Account No.",StandingOrderHeader."Source Account No.");
                                                GenJournalLine.Description:='Excise Duty';//TransactionCharges.Description;
                                                GenJournalLine.VALIDATE(GenJournalLine.Amount,(ChargeAmount*GenSetup."Excise Duty (%)")*0.01);
                                                GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                                GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.",GenSetup."Excise Duty G/L");
                                                GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code",DActivity2);
                                                GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code",DBranch2);
                                                IF GenJournalLine.Amount<>0 THEN
                                                GenJournalLine.INSERT;*/
                                                LineNo := LineNo + 10000;

                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Document No." := No;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := StandingOrderHeader."Source Account Type";
                                                GenJournalLine."Account No." := StandingOrderHeader."Source Account No.";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine.Description := 'Excise Duty';
                                                //GenJournalLine."Currency Code":="Currency Code";
                                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                                GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                                //VEND0108
                                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                                //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                                                //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;

                                                LineNo := LineNo + 10000;

                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Document No." := No;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                                GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Posting Date" := PDate;//"Transaction Date";
                                                GenJournalLine.Description := 'Excise Duty';
                                                //GenJournalLine."Currency Code":="Currency Code";
                                                GenJournalLine.Validate(GenJournalLine."Currency Code");
                                                GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                                //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                                //VEND0108
                                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                                //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                                                //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;

                                                //Excise
                                            end;
                                            TChargeAmount += ChargeAmount;
                                        end;
                                    until TransactionCharges.Next = 0;
                                end;
                                TCharges := TChargeAmount;


                                //Sto Charges on failure
                            end else begin

                                UpdateStandingOrderRegister('', Today, StandingOrderHeader."No.", '', StandingOrderHeader."Source Account No.", StandingOrderHeader."Source Account Name",
                                                                StandingOrderHeader."Member No.", StandingOrderHeader."Payroll/Staff No.", StandingOrderHeader."Allow Partial Deduction",
                                                                Standingorddeductstatus::Successfull, StandingOrderHeader.Amount, StandingOrderHeader.Amount, StandingOrderHeader."Effective/Start Date", StandingOrderHeader."Duration (Months)",
                                                                StandingOrderHeader."Frequency (Months)", StandingOrderHeader."End Date", StandingOrderHeader.Description, StandingOrderHeader."Transfered to EFT", false, StandingOrderHeader."No.");


                                STOlinesname := '';

                                //*Line Posting
                                StandingOrderLines.Reset;
                                //StandingOrderLines.SETCURRENTKEY("Destination Account Type","Destination Account Type"::Internal);
                                StandingOrderLines.SetRange(StandingOrderLines."Document No.", STOHeaderNo);

                                if StandingOrderLines.Find('-') then begin
                                    repeat

                                        STOlinesname := StandingOrderLines."Destination Account Name";

                                        case StandingOrderLines."Destination Account Type" of
                                            //*Credit Entries
                                            StandingOrderLines."destination account type"::Credit:
                                                begin

                                                    LoanApps.Reset;
                                                    LoanApps.SetRange(LoanApps."Loan No.", StandingOrderLines."Loan No.");
                                                    //LoanApps.SETFILTER(LoanApps."Outstanding Interest",'>0');
                                                    if LoanApps.Find('-') then begin
                                                        LoanApps.CalcFields(LoanApps."Outstanding Interest", LoanApps."Outstanding Balance");

                                                        LineNo := LineNo + 10000;

                                                        GenJournalLine.Init;
                                                        GenJournalLine."Journal Template Name" := Jtemplate;
                                                        GenJournalLine."Journal Batch Name" := Jbatch;
                                                        GenJournalLine."Line No." := LineNo;
                                                        GenJournalLine."Posting Date" := PDate;
                                                        GenJournalLine."Document No." := DocNo;
                                                        GenJournalLine."External Document No." := StandingOrderHeader."No.";
                                                        GenJournalLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                        GenJournalLine.Validate(GenJournalLine."Account No.", StandingOrderLines."Destination Account No.");
                                                        //GenJournalLine.Description:='Destination:-'+LoanApps."Loan No."+'-'+StandingOrderLines."Destination Account Name";
                                                        GenJournalLine.Description := PadStr('STO:-' + LoanApps."Loan No." + '-' + Format(StandingOrderHeader."Source Account Name"), 50);
                                                        if LoanApps."Outstanding Interest" > StandingOrderLines.Amount then begin
                                                            LoanInterest := StandingOrderLines.Amount;
                                                            LoanPrinciple := 0;
                                                        end else begin
                                                            LoanPrinciple := StandingOrderLines.Amount - LoanApps."Outstanding Interest";
                                                            LoanInterest := LoanApps."Outstanding Interest";
                                                        end;
                                                        GenJournalLine.Validate(GenJournalLine.Amount, -LoanInterest);
                                                        GenJournalLine.Validate(GenJournalLine."Loan No", StandingOrderLines."Loan No.");
                                                        GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", LoanApps."Global Dimension 1 Code");
                                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", LoanApps."Global Dimension 2 Code");
                                                        if GenJournalLine.Amount <> 0 then
                                                            GenJournalLine.Insert;
                                                        RunBal -= Abs(GenJournalLine.Amount);

                                                        if LoanPrinciple > LoanApps."Outstanding Balance" then
                                                            LoanPrinciple := LoanApps."Outstanding Balance";

                                                        LineNo := LineNo + 10000;

                                                        GenJournalLine.Init;
                                                        GenJournalLine."Journal Template Name" := Jtemplate;
                                                        GenJournalLine."Journal Batch Name" := Jbatch;
                                                        GenJournalLine."Line No." := LineNo;
                                                        GenJournalLine."Posting Date" := PDate;
                                                        GenJournalLine."Document No." := DocNo;
                                                        GenJournalLine."External Document No." := StandingOrderHeader."No.";
                                                        GenJournalLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                        GenJournalLine.Validate(GenJournalLine."Account No.", StandingOrderLines."Destination Account No.");
                                                        //GenJournalLine.Description:='Destination:-'+LoanApps."Loan No."+'-'+StandingOrderLines."Destination Account Name";
                                                        GenJournalLine.Description := PadStr('STO:-' + LoanApps."Loan No." + '-' + Format(StandingOrderHeader."Source Account Name"), 50);
                                                        GenJournalLine.Validate(GenJournalLine.Amount, -LoanPrinciple);
                                                        GenJournalLine.Validate(GenJournalLine."Loan No", StandingOrderLines."Loan No.");
                                                        GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", LoanApps."Global Dimension 1 Code");
                                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", LoanApps."Global Dimension 2 Code");
                                                        if GenJournalLine.Amount <> 0 then
                                                            GenJournalLine.Insert;
                                                        RunBal -= Abs(GenJournalLine.Amount);
                                                    end;
                                                end;//Credit Entries

                                            //*Internal,External Entries
                                            StandingOrderLines."destination account type"::External, StandingOrderLines."destination account type"::Internal:
                                                begin

                                                    LineNo := LineNo + 10000;

                                                    GenJournalLine.Init;
                                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                                    GenJournalLine."Journal Batch Name" := Jbatch;

                                                    GenJournalLine."Line No." := LineNo;

                                                    GenJournalLine."Posting Date" := PDate;
                                                    GenJournalLine."Document No." := DocNo;
                                                    GenJournalLine."External Document No." := StandingOrderHeader."No.";

                                                    case StandingOrderLines."Destination Account Type" of

                                                        StandingOrderLines."destination account type"::External:
                                                            begin
                                                                GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                                                                GenJournalLine.Validate(GenJournalLine."Account No.", GenSetup."External STO Account No.");
                                                            end;


                                                        StandingOrderLines."destination account type"::Internal:
                                                            begin
                                                                GenJournalLine."Account Type" := StandingOrderLines."Destination Account Type";
                                                                GenJournalLine.Validate(GenJournalLine."Account No.", StandingOrderLines."Destination Account No.");
                                                            end;
                                                    end;

                                                    //GenJournalLine.Description:='Destination:-'+StandingOrderLines."Destination Account Name";
                                                    GenJournalLine.Description := PadStr('STO:-' + Format(StandingOrderHeader."No.") + '-' + Format(StandingOrderHeader."Source Account Name"), 50);

                                                    if RunBal >= StandingOrderLines.Amount then
                                                        GenJournalLine.Validate(GenJournalLine.Amount, -StandingOrderLines.Amount)
                                                    else
                                                        GenJournalLine.Validate(GenJournalLine.Amount, -RunBal);

                                                    GenJournalLine.Validate(GenJournalLine."Loan No", StandingOrderLines."Loan No.");
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", DActivity2);
                                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", DBranch2);
                                                    if GenJournalLine.Amount <> 0 then
                                                        GenJournalLine.Insert;
                                                    RunBal -= Abs(GenJournalLine.Amount);
                                                end;//*Internal,External Entries


                                        end;
                                    until StandingOrderLines.Next = 0;
                                end;


                                //*Header Posting

                                if STOHead.Get(STOHeaderNo) then begin
                                    LineNo := LineNo + 10000;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := Jbatch;

                                    GenJournalLine."Line No." := LineNo;

                                    GenJournalLine."Posting Date" := PDate;
                                    GenJournalLine."Document No." := DocNo;
                                    GenJournalLine."External Document No." := STOHead."No.";
                                    GenJournalLine."Account Type" := STOHead."Source Account Type";
                                    GenJournalLine.Validate(GenJournalLine."Account No.", STOHead."Source Account No.");
                                    //GenJournalLine.Description:='Source:-'+STOHead."Source Account Name";
                                    GenJournalLine.Description := PadStr('STO:-' + Format(STOHead."No.") + '-' + Format(STOlinesname), 50);
                                    GenJournalLine.Validate(GenJournalLine.Amount, STOHead.Amount);
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", DActivity2);
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", DBranch2);
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;




                                end;




                            end;
                        end;
                        //end of recovery modes for farmers
                    end;
                until StandingOrderHeader.Next = 0;
            end;//*Header Info
        end;



        //PostLoansArreas(SalHeaD,DocNo,PDate,DActivity2,DBranch2,Jtemplate,Jbatch,RunBal,MemberNo,LineNo,Salaccno);

    end;

    local procedure PostSalaryPledges(SalHeaD: Record "Salary Header"; DocNo: Code[20]; PDate: Date; DActivity2: Code[20]; DBranch2: Code[20]; Jtemplate: Code[20]; Jbatch: Code[20]; RunBal: Decimal; MemberNo: Code[20]; LineNo: Integer; Salaccno: Code[20])
    var
        StandingOrderHeader: Record "Standing Order Header";
        SavingsAccounts: Record "Savings Accounts";
        ProductFactory: Record "Product Factory";
        AvailableBal: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        BalAccountType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        StandingOrdDeductStatus: Option " ",Successfull,"Partial Deduction",Failed;
        StandingOrdSRegister: Record "Standing Order Register";
        TCharges: Decimal;
        SalLines: Record "Salary Lines";
        STOHeaderNo: Code[20];
        StandingOrderLines: Record "Standing Order Lines";
        LoanApps: Record Loans;
        LoanInterest: Decimal;
        LoanPrinciple: Decimal;
        STOHead: Record "Standing Order Header";
        STOlinesname: Text[80];
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        STORecoveryModes: Record "STO Recovery Modes";
        PledgeAmount: Decimal;
        MemberCategory: Record "Member Category";
        Sav: Record "Savings Accounts";
        RequiredShareCap: Decimal;
        DepositAcc: Code[20];
    begin
        with SalHeaD do begin
            GenSetup.Get;
            PledgeAmount := 0;
            SalLines.Reset;
            SalLines.SetRange(SalLines."Salary Header No.", SalHeaD.No);
            if SalLines.Find('-') then begin
                repeat
                    if Memb.Get(MemberNo) then begin
                        SavingsAccounts.Reset;
                        SavingsAccounts.SetRange("Member No.", MemberNo);
                        SavingsAccounts.SetRange("Loan Disbursement Account", false);
                        SavingsAccounts.SetFilter("Pledge Amount", '>%1', 0);
                        // SavingsAccounts.SETRANGE("Product Category",SavingsAccounts."Product Category"::"Deposit Contribution");
                        if SavingsAccounts.Find('-') then begin
                            repeat

                                if RunBal < SavingsAccounts."Pledge Amount" then
                                    PledgeAmount := RunBal else
                                    PledgeAmount := SavingsAccounts."Pledge Amount";
                                LineNo := LineNo + 10000;
                                //ERROR(FORMAT(RunBal));
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine."Document No." := DocNo;
                                GenJournalLine."External Document No." := SavingsAccounts."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine.Validate(GenJournalLine."Account No.", Salaccno);
                                GenJournalLine.Description := 'Pledge- ' + Format(SavingsAccounts."Product Category");
                                GenJournalLine.Validate(GenJournalLine.Amount, PledgeAmount);
                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.",TransactionCharges."G/L Account");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", DActivity2);
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", DBranch2);
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine."Document No." := DocNo;
                                GenJournalLine."External Document No." := SavingsAccounts."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine.Validate(GenJournalLine."Account No.", SavingsAccounts."No.");
                                GenJournalLine.Description := 'Pledge- ' + Format(SavingsAccounts."Product Category");
                                GenJournalLine.Validate(GenJournalLine.Amount, (PledgeAmount * -1));
                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.",GenSetup."Excise Duty G/L");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", DActivity2);
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", DBranch2);
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;
                                RunBal := RunBal - Abs(GenJournalLine.Amount);
                                if SavingsAccounts."Product Category" = SavingsAccounts."product category"::"Deposit Contribution" then begin
                                    DepositAcc := SavingsAccounts."No.";
                                end;
                                //   UNTIL SavingsAccounts.NEXT=0;
                                //  END;
                                //Get Share Capital Minimum
                                if DepositAcc <> '' then begin
                                    if MemberCategory.Get(Memb."Member Category") then begin
                                        RequiredShareCap := 0;
                                        Sav.Reset;
                                        Sav.SetRange(Sav."Member No.", Memb."No.");
                                        Sav.SetRange(Sav."Product Category", Sav."product category"::"Share Capital");
                                        if Sav.Find('-') then begin
                                            Sav.CalcFields(Balance, "Balance (LCY)");
                                            RequiredShareCap := MemberCategory."Share Capital" - Sav."Balance (LCY)";
                                            if RequiredShareCap < 0 then RequiredShareCap := 0;
                                            if RequiredShareCap > PledgeAmount then RequiredShareCap := PledgeAmount;
                                            RequiredShareCap := 0;

                                            //ERROR(FORMAT(RunBal));
                                            if RequiredShareCap > 0 then begin
                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine."Document No." := DocNo;
                                                GenJournalLine."External Document No." := Sav."No.";
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine.Validate(GenJournalLine."Account No.", DepositAcc);
                                                GenJournalLine.Description := 'Share Capital Transfer';
                                                GenJournalLine.Validate(GenJournalLine.Amount, RequiredShareCap);
                                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.",TransactionCharges."G/L Account");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", DActivity2);
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", DBranch2);
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;


                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := Jtemplate;
                                                GenJournalLine."Journal Batch Name" := Jbatch;
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Posting Date" := PDate;
                                                GenJournalLine."Document No." := DocNo;
                                                GenJournalLine."External Document No." := Sav."No.";
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine.Validate(GenJournalLine."Account No.", Sav."No.");
                                                GenJournalLine.Description := 'Share Capital Transfer';
                                                GenJournalLine.Validate(GenJournalLine.Amount, (RequiredShareCap * -1));
                                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.",GenSetup."Excise Duty G/L");
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code", DActivity2);
                                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code", DBranch2);
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;
                                            end;
                                        end;
                                    end;
                                end;
                                SavingsAccounts."Pledge Amount" := 0;
                                SavingsAccounts.Modify;
                            until SavingsAccounts.Next = 0;
                        end;
                    end;// End of Member
                until SalLines.Next = 0;
            end;
        end;
    end;

    local procedure PostLoansArreas(SalHeaD: Record "Salary Header"; DocNo: Code[20]; PDate: Date; DActivity2: Code[20]; DBranch2: Code[20]; Jtemplate: Code[20]; Jbatch: Code[20]; RunBal: Decimal; MemberNo: Code[20]; LineNo: Integer; Salaccno: Code[20])
    var
        Loans: Record Loans;
        Interest: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LRepayment: Decimal;
        SalLines: Record "Salary Lines";
    begin
        with SalHeaD do begin

            Loans.Reset;
            Loans.SetRange(Loans."Member No.", MemberNo);
            //Loans.SETRANGE(Loans."Recovery Mode",Loans."Recovery Mode"::Salary);
            if Loans.Find('-') then begin
                repeat
                    if RunBal > 0 then begin
                        Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", Loans."Outstanding Bills");
                        if Loans."Outstanding Interest" > 0 then begin
                            Interest := 0;
                            Interest := Loans."Outstanding Interest";

                            if Interest > 0 then begin
                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                GenJournalLine."Account No." := Loans."Loan Account";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine.Description := 'Interest Paid';
                                if RunBal > Interest then
                                    GenJournalLine.Amount := Interest * -1
                                else
                                    GenJournalLine.Amount := RunBal * -1;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                GenJournalLine."Loan No" := Loans."Loan No.";
                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Salaccno;
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine.Description := 'Interest Paid - ' + Loans."Loan Product Type";
                                if RunBal > Interest then
                                    GenJournalLine.Amount := Interest
                                else
                                    GenJournalLine.Amount := RunBal;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Loan No" := Loans."Loan No.";
                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;
                                RunBal := RunBal - GenJournalLine.Amount;
                            end;
                        end;
                    end;

                    if RunBal > 0 then begin
                        if Loans."Outstanding Balance" > 0 then begin
                            LRepayment := 0;
                            LRepayment := Loans."Outstanding Bills";

                            if LRepayment > 0 then begin
                                if LRepayment > Loans."Outstanding Balance" then
                                    LRepayment := Loans."Outstanding Balance";

                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                GenJournalLine."Account No." := Loans."Loan Account";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine.Description := 'Loan Repayment';
                                if RunBal > LRepayment then
                                    GenJournalLine.Amount := LRepayment * -1
                                else
                                    GenJournalLine.Amount := RunBal * -1;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                GenJournalLine."Loan No" := Loans."Loan No.";
                                GenJournalLine."Shortcut Dimension 1 Code" := Loans."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Loans."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Salaccno;
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Document No." := CopyStr(DocNo, 1, 14);
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine.Description := 'Loan Repayment - ' + Loans."Loan Product Type";
                                if RunBal > LRepayment then
                                    GenJournalLine.Amount := LRepayment
                                else
                                    GenJournalLine.Amount := RunBal;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Loan No" := Loans."Loan No.";
                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;
                                RunBal := RunBal - GenJournalLine.Amount;
                            end;
                        end;
                    end;

                until Loans.Next = 0;
            end;
        end;
    end;

    local procedure PostRegistrationFee(SalHeaD: Record "Salary Header"; DocNo: Code[20]; PDate: Date; DActivity2: Code[20]; DBranch2: Code[20]; Jtemplate: Code[20]; Jbatch: Code[20]; RunBal: Decimal; MemberNo: Code[20]; LineNo: Integer; Salaccno: Code[20])
    var
        StandingOrderHeader: Record "Standing Order Header";
        SavingsAccounts: Record "Savings Accounts";
        ProductFactory: Record "Product Factory";
        AvailableBal: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        BalAccountType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        StandingOrdDeductStatus: Option " ",Successfull,"Partial Deduction",Failed;
        StandingOrdSRegister: Record "Standing Order Register";
        TCharges: Decimal;
        SalLines: Record "Salary Lines";
        STOHeaderNo: Code[20];
        StandingOrderLines: Record "Standing Order Lines";
        LoanApps: Record Loans;
        LoanInterest: Decimal;
        LoanPrinciple: Decimal;
        STOHead: Record "Standing Order Header";
        STOlinesname: Text[80];
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TChargeAmount: Decimal;
        STORecoveryModes: Record "STO Recovery Modes";
        PledgeAmount: Decimal;
        MemberCategory: Record "Member Category";
        Sav: Record "Savings Accounts";
        RequiredShareCap: Decimal;
        DepositAcc: Code[20];
        Acc: Record "Savings Accounts";
        regfeetodeduct: Decimal;
        ProdType: Record "Product Factory";
        Account: Record "Savings Accounts";
    begin
        with SalHeaD do begin
            GenSetup.Get;
            SalLines.Reset;
            SalLines.SetRange(SalLines."Salary Header No.", SalHeaD.No);
            if SalLines.Find('-') then begin
                repeat
                    if Memb.Get(MemberNo) then begin
                        if RunBal > 0 then begin
                            Acc.Reset;
                            Acc.SetRange(Acc."Product Category", Acc."product category"::"Registration Fee");
                            Acc.SetRange(Acc."Member No.", SalLines."Member No.");
                            if Acc.Find('-') then begin
                                Acc.CalcFields(Acc."Balance (LCY)");
                                regfeetodeduct := 0;
                                ProdType.Reset;
                                ProdType.SetRange(ProdType."Product Category", ProdType."product category"::"Registration Fee");
                                if ProdType.Find('-') then begin
                                    if Acc."Balance (LCY)" < ProdType."Minimum Balance" then
                                        regfeetodeduct := Abs(ProdType."Minimum Balance" - Acc."Balance (LCY)");
                                    // MESSAGE('Kindly Note that the Member has not settled the registration fee');
                                end;
                                if regfeetodeduct > RunBal then regfeetodeduct := RunBal;
                                ///registration fee
                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                                GenJournalLine.SetRange("Journal Batch Name", Jbatch);
                                if GenJournalLine.FindLast then
                                    LineNo := GenJournalLine."Line No." + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := DocNo;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := SalLines."Account No.";
                                if SavingsACC.Get(SalLines."Account No.") then begin
                                    Account.Reset;
                                    Account.SetRange("Member No.", SavingsACC."Member No.");
                                    Account.SetRange("Product Type", 'EF');
                                    if Account.Find('-') then begin
                                        GenJournalLine."Account No." := Account."No.";
                                    end;
                                end;
                                // GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := PDate;

                                GenJournalLine.Description := 'Entrance Fee';
                                //GenJournalLine."Currency Code":="Currency Code";
                                //GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := -regfeetodeduct;//(ChargeAmount*Gensetup."Excise Duty (%)")*0.01;
                                                                         //GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                //VEND0108
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := DocNo;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := SalLines."Account No.";//'500-200-109';//Gensetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                                                                       //GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := PDate;
                                GenJournalLine.Description := 'Entrance Fee';
                                //GenJournalLine."Currency Code":="Currency Code";
                                //GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                GenJournalLine.Amount := regfeetodeduct;//(ChargeAmount*Gensetup."Excise Duty (%)")*0.01;
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":=SalLines."Account No.";//GenSetup."Excise Duty G/L";//
                                //VEND0108
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := DActivity2;
                                GenJournalLine."Shortcut Dimension 2 Code" := DBranch2;
                                //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                RunBal := RunBal - GenJournalLine.Amount;
                            end;
                        end;
                    end;
                until SalLines.Next = 0;
            end;
        end;
    end;


    procedure UpdateStandingOrderRegister(RNo: Code[10]; RDateProcessed: Date; RDocNo: Code[10]; RNoSeries: Code[10]; RSourceAccountNo: Code[20]; RSourceAccountName: Text; RMemberNo: Code[20]; RStaffNo: Code[10]; RPartialDeduction: Boolean; RDeductionStatus: Option " ",Successfull,"Partial Deduction",Failed; RDeductionAmount: Decimal; RAmountDeducted: Decimal; RStartDate: Date; RDuration: DateFormula; RFrequency: DateFormula; REndDate: Date; Rremarks: Code[50]; Reft: Boolean; RTransferEft: Boolean; STONo: Code[20])
    var
        LineNo: Code[10];
        StandingOrdSRegister: Record "Standing Order Register";
    begin
        //*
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
        //StandingOrdSRegister."Destination Account Type":=Destinacctype;
        StandingOrdSRegister.Insert(true);
    end;

    local procedure "**********Over Draft Processing*******"()
    begin
    end;


    procedure PostOverDraft(Overdraft: Record "Over Draft Authorisation")
    var
        Text0001: label 'Ensure the Overdraft Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Overdraft Journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in User Setup';
        Text0004: label 'The transaction has already been posted.';
        TCharges: Integer;
        TransactionCharges: Record "Transaction Charges";
        LineNo: Integer;
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        GenJournalLine: Record "Gen. Journal Line";
        TChargeAmount: Decimal;
        GenSetup: Record "General Set-Up";
    begin

        with Overdraft do begin

            //Cyrus
            if Posted = true then
                Error(Text0004);

            Temp.Get(UserId);
            GenSetup.Get;

            Jtemplate := Temp."Over Draft Template";
            JBatch := Temp."Over Draft Batch";


            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;


            if Status <> Status::Approved then
                Error('You cannot post an application being processed.');

            TestField("Account No.");
            TestField("Effective/Start Date");
            TestField(Duration);
            TestField("Expiry Date");
            TestField("Requested Amount");
            TestField("Approved Amount");
            TestField("Overdraft Interest %");


            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            if Confirm('Are you sure you want to charge overdraft issue fee.', false) = false then
                exit;

            //Charges
            TCharges := 0;

            TransactionCharges.Reset;
            TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
            if TransactionCharges.Find('-') then begin
                repeat
                    LineNo := LineNo + 10000;

                    ChargeAmount := 0;
                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                        ChargeAmount := ("Approved Amount" * TransactionCharges."Percentage of Amount") * 0.01
                    else
                        ChargeAmount := TransactionCharges."Charge Amount";

                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin

                        TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                        TariffDetails.Reset;
                        TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                        if TariffDetails.Find('-') then begin
                            repeat
                                if ("Approved Amount" >= TariffDetails."Lower Limit") and ("Approved Amount" <= TariffDetails."Upper Limit") then begin
                                    if TariffDetails."Use Percentage" = true then begin
                                        ChargeAmount := "Approved Amount" * TariffDetails.Percentage * 0.01;
                                    end else begin
                                        ChargeAmount := TariffDetails."Charge Amount";
                                    end;
                                end;
                            until TariffDetails.Next = 0;
                        end;
                    end;



                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := Jtemplate;
                    GenJournalLine."Journal Batch Name" := JBatch;
                    GenJournalLine."Document No." := "No.";
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := "Account No.";
                    GenJournalLine."External Document No." := "Account No.";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := TransactionCharges.Description;
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount := ChargeAmount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;


                    //IF NOT TransactionCharges."Transaction Charge Category" THEN  BEGIN

                    if TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty" then begin

                        //Excise Duty

                        /*LineNo:=LineNo+10000;

                        GenJournalLine.INIT;
                        GenJournalLine."Journal Template Name":=Jtemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":="No.";
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                        GenJournalLine."Account No.":="Account No.";
                        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":=TODAY;
                        GenJournalLine.Description:='Excise Duty';
                        GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                        GenJournalLine.VALIDATE(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                        GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code":="Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code":="Global Dimension 2 Code";
                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                        IF GenJournalLine.Amount<>0 THEN
                        GenJournalLine.INSERT;
                        */
                        LineNo := LineNo + 10000;

                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := "No.";
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No." := "Account No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Today;//"Transaction Date";
                        GenJournalLine.Description := 'Excise Duty';
                        //GenJournalLine."Currency Code":="Currency Code";
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                        //VEND0108
                        //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        LineNo := LineNo + 10000;

                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := "No.";
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                        GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Today;//"Transaction Date";
                        GenJournalLine.Description := 'Excise Duty';
                        //GenJournalLine."Currency Code":="Currency Code";
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                        //VEND0108
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        TChargeAmount := TChargeAmount + ChargeAmount;
                    end;
                until TransactionCharges.Next = 0;
            end;


            //Post New
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then begin
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
            end;

            //Post New

            Posted := true;
            Modify;

            Message('Overdraft charges posted successfully.');

        end;

    end;

    local procedure ClearOverDraft()
    var
        OverDraft: Record "Over Draft Authorisation";
    begin

        OverDraft.Reset;
        OverDraft.SetRange(OverDraft.Expired, false);
        if OverDraft.Find('-') then begin
            if OverDraft."Expiry Date" <= Today then begin
                OverDraft.Expired := true;
                OverDraft.Modify;
            end;
        end;
    end;

    local procedure "************Fixed Deposit**************"()
    begin
    end;

    local procedure CalculateFDInterest(Account: Record "Savings Accounts"; RunDate: Date)
    var
        InterestAmount: Decimal;
        InterestBuffer: Record "Interest Buffer";
        IntBufferNo: Integer;
        AccountTypes: Record "Product Factory";
        FixedDepType: Record "Fixed Deposit Type";
        FDInterestCalc: Record "FD Interest Calculation Rules";
        IntRate: Decimal;
        FDDays: Integer;
    begin

        InterestAmount := 0;
        InterestBuffer.Reset;
        if InterestBuffer.Find('+') then
            IntBufferNo := InterestBuffer.No;


        if AccountTypes.Get(Account."Product Type") then begin
            if AccountTypes."Product Category" = AccountTypes."product category"::"Fixed Deposit" = true then begin
                if FixedDepType.Get(Account."Fixed Deposit Type") then begin

                    FDInterestCalc.Reset;
                    FDInterestCalc.SetRange(FDInterestCalc.Code, Account."Fixed Deposit Type");
                    if FDInterestCalc.Find('-') then begin
                        Account.CalcFields("Balance (LCY)");
                        repeat
                            if (FDInterestCalc."Minimum Amount" <= Account."Balance (LCY)") and
                            (Account."Balance (LCY)" <= FDInterestCalc."Maximum Amount") then
                                if Account."Neg. Interest Rate" = 0 then begin
                                    IntRate := FDInterestCalc."Interest Rate";
                                end else begin
                                    IntRate := Account."Neg. Interest Rate";
                                end;

                        until FDInterestCalc.Next = 0;
                    end;

                    FDDays := CalcDate(FixedDepType.Duration, RunDate) - RunDate;
                    //FDDays:=Account."FD Duration";
                    InterestAmount := Account."Balance (LCY)" * IntRate * 0.01 * (FDDays / 365);
                    InterestAmount := ROUND(InterestAmount, 1.0, '<');



                    IntBufferNo := IntBufferNo + 1;

                    InterestBuffer.Init;
                    InterestBuffer."Account No" := Account."No.";
                    InterestBuffer.No := IntBufferNo;
                    InterestBuffer."Product Type" := Account."Product Type";
                    InterestBuffer."Interest Date" := RunDate;
                    InterestBuffer."Interest Amount" := InterestAmount;
                    InterestBuffer.Description := 'FD INT - ' + Format(Account."FD Maturity Date", 0, ' <Day,2>-<Month Text,3>-<Year4> ');
                    InterestBuffer.Description := UpperCase(InterestBuffer.Description);
                    InterestBuffer."User ID" := UserId;
                    if InterestBuffer."Interest Amount" <> 0 then
                        InterestBuffer.Insert(true);
                end;
            end;
        end;
    end;


    procedure RollOver(Account: Record "Savings Accounts"; RunDate: Date; Jtemplate: Code[10]; Jbatch: Code[10])
    var
        AccountTypes: Record "Product Factory";
        FDType: Record "Fixed Deposit Type";
        GenJournalLine: Record "Gen. Journal Line";
        InterestBuffer: Record "Interest Buffer";
        Text0001: label 'Your Fixed deposit of ';
        Text0002: label ' has matured and transfered to your savings account ';
    begin

        if Account.Blocked <> Account.Blocked::All then begin
            Account.CalcFields(Account."Balance (LCY)");
            if AccountTypes.Get(Account."Product Type") then begin
                if AccountTypes."Product Category" = AccountTypes."product category"::"Fixed Deposit" = true then begin
                    if AccountTypes."Earns Interest" = true then
                        Account.TestField(Account."FD Maturity Date");
                    if Account."FD Maturity Date" <= RunDate then begin
                        if FDType.Get(Account."Fixed Deposit Type") then begin
                            CalculateFDInterest(Account, RunDate);

                            AccountTypes.Reset;
                            AccountTypes.SetRange(AccountTypes."Product ID", Account."Product Type");
                            if AccountTypes.Find('-') then begin

                                LineNo := LineNo + 10000;
                                Account.CalcFields("Untranfered Interest");

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'FD Interest - ' + Format(Account."FD Maturity Date", 0, ' <Day,2>-<Month Text,3>-<Year4> ');
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := -Account."Untranfered Interest";
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                AccountTypes.TestField(AccountTypes."Interest Payable Account");
                                GenJournalLine."Bal. Account No." := AccountTypes."Interest Payable Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                //Withholding tax
                                LineNo := LineNo + 10000;

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'Withholding Tax';
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := Account."Untranfered Interest" * (AccountTypes."WithHolding Tax" / 100);
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                AccountTypes.TestField(AccountTypes."Withholding Tax Account");
                                GenJournalLine."Bal. Account No." := AccountTypes."Withholding Tax Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                //Withholding tax

                                //Transfer to savings
                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'Transfer to Savings';
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := (Account."Balance (LCY)" + Account."Untranfered Interest") - (Account."Untranfered Interest" * (AccountTypes."WithHolding Tax" / 100));
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":=AccountTypes."Interest Tax Account";
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."Savings Account No.";//Account."No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'Transfer from fixed';
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := ((Account."Balance (LCY)" + Account."Untranfered Interest") - (Account."Untranfered Interest" * (AccountTypes."WithHolding Tax" / 100))) * -1;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":=AccountTypes."Interest Tax Account";
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                //Transfer to savings


                                //Post New
                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                                GenJournalLine.SetRange("Journal Batch Name", Jbatch);
                                if GenJournalLine.Find('-') then begin
                                    Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                                end;

                                //Post New


                                SendSMS.SendSms(Sourcetype::"Fixed Deposit Maturity", Account."Transactional Mobile No", Text0001 + Format(Account."Balance (LCY)") + Text0002
                                + Format(Today) + ' ' + Format(Time), Account."No.", Account."No.", false);

                                FixedHistory(Account);


                                InterestBuffer.Reset;
                                InterestBuffer.SetRange(InterestBuffer."Account No", Account."No.");
                                if InterestBuffer.Find('-') then
                                    InterestBuffer.ModifyAll(InterestBuffer.Transferred, true);

                                Account."FD Maturity Date" := CalcDate(FDType.Duration, Account."FD Maturity Date");
                                //Account."FD Maturity Instructions" := Account."FD Maturity Instructions"::"Transfer to Savings";
                                Account."Fixed Deposit Status" := Account."fixed deposit status"::Closed;
                                Account.Modify;




                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;


    procedure Renew(Account: Record "Savings Accounts"; RunDate: Date; Jtemplate: Code[10]; Jbatch: Code[10])
    var
        AccountTypes: Record "Product Factory";
        FDType: Record "Fixed Deposit Type";
        GenJournalLine: Record "Gen. Journal Line";
        InterestBuffer: Record "Interest Buffer";
        Text0001: label 'Your Fixed deposit of ';
        Text0002: label ' has matured and interest transfered to your savings account and principal renewed ';
    begin

        if Account.Blocked <> Account.Blocked::All then begin
            if AccountTypes.Get(Account."Product Type") then begin
                if AccountTypes."Product Category" = AccountTypes."product category"::"Fixed Deposit" = true then begin
                    if AccountTypes."Earns Interest" = true then
                        Account.TestField("FD Maturity Date");
                    if Account."FD Maturity Date" <= RunDate then begin
                        if FDType.Get(Account."Fixed Deposit Type") then begin
                            CalculateFDInterest(Account, RunDate);
                            AccountTypes.Reset;
                            AccountTypes.SetRange(AccountTypes."Product ID", Account."Product Type");
                            if AccountTypes.Find('-') then begin
                                Account.TestField("Savings Account No.");


                                LineNo := LineNo + 10000;
                                Account.CalcFields("Untranfered Interest");

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."No.";
                                //GenJournalLine."Account No.":=Account."Savings Account No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'FD Interest - ' + Format(Account."FD Maturity Date", 0, ' <Day,2>-<Month Text,3>-<Year4> ');
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := -Account."Untranfered Interest";
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                AccountTypes.TestField(AccountTypes."Interest Payable Account");
                                GenJournalLine."Bal. Account No." := AccountTypes."Interest Payable Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                //Withholding tax
                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'Withholding Tax';
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := Account."Untranfered Interest" * (AccountTypes."WithHolding Tax" / 100);
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                AccountTypes.TestField(AccountTypes."Withholding Tax Account");
                                GenJournalLine."Bal. Account No." := AccountTypes."Withholding Tax Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                //Withholding tax

                                //Transfer to savings
                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'Transfer to Savings';
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := Account."Untranfered Interest" - (Account."Untranfered Interest" * (AccountTypes."WithHolding Tax" / 100));
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":=AccountTypes."Interest Tax Account";
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."Savings Account No.";//Account."No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'Transfer from fixed';
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := (Account."Untranfered Interest" - (Account."Untranfered Interest" * (AccountTypes."WithHolding Tax" / 100))) * -1;
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                //GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                //GenJournalLine."Bal. Account No.":=AccountTypes."Interest Tax Account";
                                //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                //Transfer to savings


                                //Post New
                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                                GenJournalLine.SetRange("Journal Batch Name", Jbatch);
                                if GenJournalLine.Find('-') then begin
                                    Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                                end;


                                SendSMS.SendSms(Sourcetype::"Fixed Deposit Maturity", Account."Transactional Mobile No", Text0001 + Format(Account."Balance (LCY)") + Text0002
                                + Format(Today) + ' ' + Format(Time), Account."No.", Account."No.", false);


                                FixedHistory(Account);

                                //Post New
                                InterestBuffer.Reset;
                                InterestBuffer.SetRange(InterestBuffer."Account No", Account."No.");
                                if InterestBuffer.Find('-') then
                                    InterestBuffer.ModifyAll(InterestBuffer.Transferred, true);

                                Account."FD Maturity Date" := CalcDate(FDType.Duration, Account."FD Maturity Date");
                                //Account."Fixed Deposit Status" := Account."Fixed Deposit Status"::Renewed;
                                Account."FD Date Renewed" := Today;
                                Account.Modify;

                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;


    procedure CloseNonRenewable(Account: Record "Savings Accounts"; RunDate: Date; Jtemplate: Code[10]; Jbatch: Code[10])
    var
        AccountTypes: Record "Product Factory";
        FDType: Record "Fixed Deposit Type";
        GenJournalLine: Record "Gen. Journal Line";
        InterestBuffer: Record "Interest Buffer";
        Text0001: label 'Your Fixed deposit of ';
        Text0002: label ' has matured and has been renewed ';
    begin

        if Account.Blocked <> Account.Blocked::All then begin

            if AccountTypes.Get(Account."Product Type") then begin
                if AccountTypes."Product Category" = AccountTypes."product category"::"Fixed Deposit" = true then begin
                    if AccountTypes."Earns Interest" = true then
                        Account.TestField("FD Maturity Date");
                    if Account."FD Maturity Date" <= RunDate then begin
                        if FDType.Get(Account."Fixed Deposit Type") then begin
                            CalculateFDInterest(Account, RunDate);

                            AccountTypes.Reset;
                            AccountTypes.SetRange(AccountTypes."Product ID", Account."Product Type");
                            if AccountTypes.Find('-') then begin
                                Account.TestField("Savings Account No.");

                                LineNo := LineNo + 10000;
                                Account.CalcFields("Untranfered Interest");

                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."No.";
                                // GenJournalLine."Account No.":=Account."Savings Account No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'FD Interest - ' + Format(Account."FD Maturity Date", 0, ' <Day,2>-<Month Text,3>-<Year4> ');
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := -Account."Untranfered Interest";
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                AccountTypes.TestField(AccountTypes."Interest Payable Account");
                                GenJournalLine."Bal. Account No." := AccountTypes."Interest Payable Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;


                                //Withholding tax
                                LineNo := LineNo + 10000;
                                GenJournalLine.Init;
                                GenJournalLine."Journal Template Name" := Jtemplate;
                                GenJournalLine."Line No." := LineNo;
                                GenJournalLine."Journal Batch Name" := Jbatch;
                                GenJournalLine."Document No." := 'FD INTEREST';
                                GenJournalLine."External Document No." := Account."No.";
                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                GenJournalLine."Account No." := Account."No.";
                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                GenJournalLine."Posting Date" := RunDate;
                                GenJournalLine.Description := 'Withholding Tax';
                                GenJournalLine.Description := UpperCase(GenJournalLine.Description);
                                GenJournalLine.Amount := Account."Untranfered Interest" * (AccountTypes."WithHolding Tax" / 100);
                                GenJournalLine.Validate(GenJournalLine.Amount);
                                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                AccountTypes.TestField(AccountTypes."Withholding Tax Account");
                                GenJournalLine."Bal. Account No." := AccountTypes."Withholding Tax Account";
                                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                GenJournalLine."Shortcut Dimension 1 Code" := Account."Global Dimension 1 Code";
                                GenJournalLine."Shortcut Dimension 2 Code" := Account."Global Dimension 2 Code";
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                if GenJournalLine.Amount <> 0 then
                                    GenJournalLine.Insert;

                                //Withholding tax




                                //Post New
                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                                GenJournalLine.SetRange("Journal Batch Name", Jbatch);
                                if GenJournalLine.Find('-') then begin
                                    Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                                end;

                                //Post New

                                SendSMS.SendSms(Sourcetype::"Fixed Deposit Maturity", Account."Transactional Mobile No", Text0001 + Format(Account."Balance (LCY)") + Text0002
                                + Format(Today) + ' ' + Format(Time), Account."No.", Account."No.", false);

                                FixedHistory(Account);

                                InterestBuffer.Reset;
                                InterestBuffer.SetRange(InterestBuffer."Account No", Account."No.");
                                if InterestBuffer.Find('-') then
                                    InterestBuffer.ModifyAll(InterestBuffer.Transferred, true);

                                //Account."FD Maturity Date":=Account."FD Maturity Date";
                                Account."FD Maturity Date" := CalcDate(FDType.Duration, Account."FD Maturity Date");
                                Account."FD Date Renewed" := Today;
                                //Account."Fixed Deposit Status" := Account."Fixed Deposit Status"::Closed;
                                Account.Modify;

                            end;
                        end;
                    end;
                end;
            end;
        end;
    end;


    procedure FixedHistory(Account: Record "Savings Accounts")
    var
        FixedHistory: Record "Fixed Deposit History";
        FixedHistNo: Integer;
    begin

        FixedHistory.Reset;
        if FixedHistory.Find('+') then
            FixedHistNo := FixedHistory.No;

        FixedHistNo := FixedHistNo + 1;

        FixedHistory.Init;
        FixedHistory.No := FixedHistNo;
        FixedHistory."Account No." := Account."No.";
        FixedHistory."Interest Earned" := Account."Untranfered Interest";
        FixedHistory."Fixed Deposit Type" := Account."Fixed Deposit Type";
        FixedHistory."Fixed Amount" := Account."Balance (LCY)";
        FixedHistory."FD Maturity Date" := Account."FD Maturity Date";
        FixedHistory."FD Duration" := Account."FD Duration";
        FixedHistory."FD Maturity Instructions" := Account."FD Maturity Instructions";
        FixedHistory."Registration Date" := Account."Registration Date";
        FixedHistory."Neg. Interest Rate" := Account."Neg. Interest Rate";
        FixedHistory.Insert;

    end;

    local procedure "****************Sacco_ Bank Cheque Posting***********************"()
    begin
    end;


    procedure PostCheques(ChReceiptH: Record "Cheque Receipts")
    var
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Salary Journal Batch is set up in Banking User Setup';
        GenJournalLine: Record "Gen. Journal Line";
        ChqRecLines: Record "Cheque Issue Lines";
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        CheqReg: Record "Cheques Register";
        AvailBal: Decimal;
        MinBalance: Decimal;
        Account: Record "Savings Accounts";
        ProdType: Record "Product Factory";
        MobNo: Code[20];
        Text0003: label 'Your Cheque of Amount ';
        Text0004: label ' has been paid ';
    begin
        with ChReceiptH do begin

            Temp.Get(UserId);
            Jtemplate := Temp."Cashier Journal Template";
            JBatch := Temp."Cashier Journal Batch";

            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            ///////

            if Confirm('Are you sure you want post cheques', true) = true then begin



                ChqRecLines.Reset;
                ChqRecLines.SetRange(ChqRecLines."Chq Receipt No", "No.");
                ChqRecLines.SetRange(ChqRecLines.Status, ChqRecLines.Status::Pending);

                if ChqRecLines.Find('-') then begin
                    repeat

                        if ChqRecLines."Un pay Code" = '' then begin
                            //Cheque Amounts

                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := "No.";
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := ChqRecLines."Account No.";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine."External Document No." := ChqRecLines."Cheque Serial No";
                            GenJournalLine.Description := 'Cheque Issued' + ChqRecLines."Cheque Serial No";
                            GenJournalLine.Amount := ChqRecLines.Amount;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            //GenJournalLine."Shortcut Dimension 1 Code":='';
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"Bank Account";
                            GenJournalLine."Bal. Account No." := "Clearing Bank";
                            //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;


                            //Charges
                            TCharges := 0;
                            TransactionCharges.Reset;
                            TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Transaction Type");
                            if TransactionCharges.Find('-') then begin
                                repeat
                                    LineNo := LineNo + 10000;
                                    ChargeAmount := 0;
                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" = true then
                                        ChargeAmount := (ChqRecLines.Amount * TransactionCharges."Percentage of Amount") * 0.01
                                    else
                                        ChargeAmount := TransactionCharges."Charge Amount";
                                    if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                                        TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                                        TariffDetails.Reset;
                                        TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                        if TariffDetails.Find('-') then begin
                                            repeat
                                                if (ChqRecLines.Amount >= TariffDetails."Lower Limit") and (ChqRecLines.Amount <= TariffDetails."Upper Limit") then begin
                                                    if TariffDetails."Use Percentage" = true then begin
                                                        ChargeAmount := ChqRecLines.Amount * TariffDetails.Percentage * 0.01;
                                                    end else begin
                                                        ChargeAmount := TariffDetails."Charge Amount";
                                                    end;
                                                end;
                                            until TariffDetails.Next = 0;
                                        end;
                                    end;

                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := Jtemplate;
                                    GenJournalLine."Journal Batch Name" := JBatch;
                                    GenJournalLine."Document No." := "No.";
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    GenJournalLine."Account No." := ChqRecLines."Account No.";
                                    //GenJournalLine."External Document No.":="ID No";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Posting Date" := "Transaction Date";
                                    GenJournalLine.Description := TransactionCharges.Description;
                                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                                    GenJournalLine.Amount := ChargeAmount;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                    GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                    //GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                    //GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;



                                    if (TransactionCharges."Transaction Charge Category" <> TransactionCharges."transaction charge category"::"Stamp Duty") and
                                    (TransactionCharges."Recover Excise Dutys" = true) then begin
                                        //Excise Duty
                                        /*LineNo:=LineNo+10000;
                                        GenJournalLine.INIT;
                                        GenJournalLine."Journal Template Name":=Jtemplate;
                                        GenJournalLine."Journal Batch Name":=JBatch;
                                        GenJournalLine."Document No.":="No.";
                                        GenJournalLine."Line No.":=LineNo;
                                        GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                                        GenJournalLine."Account No.":=ChqRecLines."Account No.";
                                        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date":="Transaction Date";
                                        GenJournalLine.Description:='Excise Duty';
                                        GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
                                        GenJournalLine.Amount:=(ChargeAmount*GenSetup."Excise Duty (%)")*0.01;
                                        GenJournalLine.VALIDATE(GenJournalLine.Amount);
                                        GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                                        GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                                        GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                       // GenJournalLine."Shortcut Dimension 1 Code":=DActivity2;
                                        //GenJournalLine."Shortcut Dimension 2 Code":=DBranch2;
                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                        IF GenJournalLine.Amount<>0 THEN
                                        GenJournalLine.INSERT;
                                        */
                                        LineNo := LineNo + 10000;

                                        GenJournalLine.Init;
                                        GenJournalLine."Journal Template Name" := Jtemplate;
                                        GenJournalLine."Journal Batch Name" := JBatch;
                                        GenJournalLine."Document No." := "No.";
                                        GenJournalLine."Line No." := LineNo;
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                        GenJournalLine."Account No." := ChqRecLines."Account No.";//"Account No";
                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date" := "Transaction Date";
                                        GenJournalLine.Description := 'Excise Duty';
                                        // GenJournalLine."Currency Code":="Currency Code";
                                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                                        GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                        //VEND0108
                                        // //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                                        // GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                                        // GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                        if GenJournalLine.Amount <> 0 then
                                            GenJournalLine.Insert;

                                        LineNo := LineNo + 10000;

                                        GenJournalLine.Init;
                                        GenJournalLine."Journal Template Name" := Jtemplate;
                                        GenJournalLine."Journal Batch Name" := JBatch;
                                        GenJournalLine."Document No." := "No.";
                                        GenJournalLine."Line No." := LineNo;
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                        GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date" := "Transaction Date";
                                        GenJournalLine.Description := 'Excise Duty';
                                        // GenJournalLine."Currency Code":="Currency Code";
                                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                                        GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                                        //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                                        //VEND0108
                                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                                        // GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                                        // GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                        if GenJournalLine.Amount <> 0 then
                                            GenJournalLine.Insert;

                                        TCharges := TCharges + ChargeAmount;
                                    end;
                                until TransactionCharges.Next = 0;
                            end;


                            AvailBal := 0;
                            MinBalance := 0;

                            if Account.Get(ChqRecLines."Account No.") then begin
                                Account.CalcFields(Account.Balance, Account."Uncleared Cheques", Account."Authorised Over Draft", Account."Lien Placed");

                                ProdType.Reset;
                                ProdType.SetRange(ProdType."Product ID", Account."Product Type");
                                if ProdType.Find('-') then begin
                                    MinBalance := ProdType."Minimum Balance";

                                    AvailBal := (Account.Balance + Account."Authorised Over Draft") - (MinBalance + Account."Uncleared Cheques" + Account."Lien Placed");

                                    if AvailBal < ChqRecLines.Amount then
                                        Error('The transaction will result in overdrawing account %1', ChqRecLines."Account No.");
                                end;
                            end;
                        end;
                    until ChqRecLines.Next = 0;
                end;


                //Post New
                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                GenJournalLine.SetRange("Journal Batch Name", JBatch);
                if GenJournalLine.Find('-') then begin
                    Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                end;

                //Mark cheque book register
                ChqRecLines.Reset;
                ChqRecLines.SetRange(ChqRecLines."Chq Receipt No", "No.");
                ChqRecLines.SetRange(ChqRecLines.Status, ChqRecLines.Status::Pending);
                if ChqRecLines.Find('-') then begin
                    repeat
                        CheqReg.Reset;
                        CheqReg.SetRange(CheqReg."Cheque No.", ChqRecLines."Cheque Serial No");
                        if CheqReg.Find('-') then begin
                            CheqReg.Status := CheqReg.Status::Approved;
                            CheqReg."Approval Date" := Today;
                            CheqReg.Modify;
                        end;


                        if Account.Get(ChqRecLines."Account No.") then begin
                            MobNo := Account."Transactional Mobile No";
                        end;


                        SendSMS.SendSms(Sourcetype::"Chq Book", MobNo, Text0003 + Format(ChqRecLines.Amount) + Text0004 + Format(Today) + ' ' + Format(Time)
                        + ' ' + COMPANYNAME, "No.", "No.", false);


                    until ChqRecLines.Next = 0;
                end;


                Posted := true;
                "Posted By" := UserId;
                Modify;

                Message('Transaction Posted Successfully');


            end;
            //////

        end;

    end;


    procedure PostUnpayCheques(ChReceiptH: Record "Cheque Receipts")
    var
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Salary Journal Batch is set up in Banking User Setup';
        GenJournalLine: Record "Gen. Journal Line";
        ChqRecLines: Record "Cheque Issue Lines";
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        CheqReg: Record "Cheques Register";
        ChequeCodes: Record "Cheque Return Codes";
        MobNo: Code[20];
        Account: Record "Savings Accounts";
        Text0003: label 'Your Cheque of Amount ';
        Text0004: label ' has been bounced ';
    begin
        with ChReceiptH do begin

            Temp.Get(UserId);
            Jtemplate := Temp."Cashier Journal Template";
            JBatch := Temp."Cashier Journal Batch";

            if Jtemplate = '' then begin
                Error(Text0001);
            end;

            if JBatch = '' then begin
                Error(Text0002);
            end;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            /////////

            if Confirm('Are you sure you want to unpay accounts', false) = true then begin

                if UpperCase(UserId) = UpperCase("Posted By") then
                    Error('This must be done by another user');

                if Posted = false then
                    Error('It must be posted first');

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                GenJournalLine.SetRange("Journal Batch Name", JBatch);
                GenJournalLine.DeleteAll;

                ChqRecLines.Reset;
                ChqRecLines.SetRange(ChqRecLines."Chq Receipt No", "No.");
                ChqRecLines.SetRange(ChqRecLines.Status, ChqRecLines.Status::Pending);
                if ChqRecLines.Find('-') then begin
                    repeat

                        if ChqRecLines."Un pay Code" <> '' then begin


                            //Cheque Amounts

                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := "No.";
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := ChqRecLines."Account No.";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine."External Document No." := ChqRecLines."Cheque Serial No";
                            GenJournalLine.Description := 'Cheque Issued' + ChqRecLines."Cheque Serial No";
                            GenJournalLine.Amount := ChqRecLines.Amount * -1;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            //GenJournalLine."Shortcut Dimension 1 Code":='FOSA';
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"Bank Account";
                            GenJournalLine."Bal. Account No." := "Clearing Bank";
                            //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;

                            //Post cheque processing charges

                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := "No.";
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := ChqRecLines."Account No.";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine."External Document No." := ChqRecLines."Cheque Serial No";
                            GenJournalLine.Description := 'Cheque unpay Commision';
                            GenJournalLine.Amount := ChqRecLines."Un Pay Charge Amount";
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            //GenJournalLine."Shortcut Dimension 1 Code":='FOSA';
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            if ChequeCodes.Get(ChqRecLines."Un pay Code") then begin
                                ChequeCodes.TestField(ChequeCodes."Bounced Charges GL Account");
                                GenJournalLine."Bal. Account No." := ChequeCodes."Bounced Charges GL Account";
                            end;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;

                            //Excise duty
                            GenSetup.Get;

                            /*LineNo:=LineNo+10000;

                            GenJournalLine.INIT;
                            GenJournalLine."Journal Template Name":=Jtemplate;
                            GenJournalLine."Journal Batch Name":=JBatch;
                            GenJournalLine."Document No.":="No.";
                            GenJournalLine."Line No.":=LineNo;
                            GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                            GenJournalLine."Account No.":=ChqRecLines."Account No.";
                            GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date":="Transaction Date";
                            GenJournalLine."External Document No.":=ChqRecLines."Cheque Serial No";
                            GenJournalLine.Description:='Excise Duty';
                            GenJournalLine.Amount:=ChqRecLines."Un Pay Charge Amount"*(GenSetup."Excise Duty (%)"/100);
                            GenJournalLine.VALIDATE(GenJournalLine.Amount);
                            //GenJournalLine."Shortcut Dimension 1 Code":='FOSA';
                            GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                            GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                            GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                            IF GenJournalLine.Amount<>0 THEN
                            GenJournalLine.INSERT;*/
                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := "No.";
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."External Document No." := ChqRecLines."Cheque Serial No";
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                            GenJournalLine."Account No." := ChqRecLines."Account No.";//"Account No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            // GenJournalLine."Currency Code":="Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                            // GenJournalLine."Shortcut Dimension 1 Code":=DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;

                            LineNo := LineNo + 10000;

                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := Jtemplate;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Document No." := "No.";
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                            GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Posting Date" := "Transaction Date";
                            GenJournalLine.Description := 'Excise Duty';
                            // GenJournalLine."Currency Code":="Currency Code";
                            GenJournalLine.Validate(GenJournalLine."Currency Code");
                            GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                            //VEND0108
                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                            // GenJournalLine."Shortcut Dimension 1 Code":=DBranch;
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then
                                GenJournalLine.Insert;


                        end;


                        if Account.Get(ChqRecLines."Account No.") then begin
                            MobNo := Account."Transactional Mobile No";
                        end;


                        SendSMS.SendSms(Sourcetype::"Chq Book", MobNo, Text0003 + Format(ChqRecLines.Amount) + Text0004 + Format(Today) + ' ' + Format(Time)
                        + ' ' + COMPANYNAME, "No.", "No.", false);
                    until ChqRecLines.Next = 0;
                end;


                //Post New
                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                GenJournalLine.SetRange("Journal Batch Name", JBatch);
                if GenJournalLine.Find('-') then begin
                    Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                end;



                "Unpaid By" := UserId;
                Unpaid := true;
                Modify;
            end;
            ////////

        end;

    end;

    local procedure "***********************************"()
    begin
    end;


    procedure getTransferStandingOrderLines(ElectronicFundsH: Record "EFT Transfer Header")
    var
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in User Setup';
        StandingOrdHdr: Record "Standing Order Header";
        StandingOrdLine: Record "Standing Order Lines";
        Text0004: label 'The transaction has already been Processed.';
        ElectronicFundsL: Record "EFT Transfer Lines";
    begin
        /*WITH ElectronicFundsH DO BEGIN
        IF ElectronicFundsH.Status = ElectronicFundsH.Status::Transferred THEN
         ERROR(Text0004);
        
        ElectronicFundsH.TESTFIELD(ElectronicFundsH."Account No.");
        ElectronicFundsH.TESTFIELD(ElectronicFundsH."Start Date");
        ElectronicFundsH.TESTFIELD(ElectronicFundsH."End Date");
        
        ElectronicFundsL.RESET;
        ElectronicFundsL.SETRANGE(ElectronicFundsL."Document No.",ElectronicFundsH."No.");
        ElectronicFundsL.SETFILTER(ElectronicFundsL."Standing Order Register No",'<>%1','');
        IF ElectronicFundsL.FIND('-') THEN
        ElectronicFundsL.DELETEALL;
        
          STORegister.RESET;
          STORegister.SETRANGE(STORegister.EFT,TRUE);
          STORegister.SETRANGE(STORegister."Date Processed",ElectronicFundsH."Start Date",ElectronicFundsH."End Date");
          STORegister.SETRANGE(STORegister."Transfered to EFT",FALSE);
          IF STORegister.FIND('-') THEN BEGIN
           REPEAT
             StandingOrdLine.RESET;
             StandingOrdLine.SETRANGE(StandingOrdLine."Document No.",STORegister."Document No.");
             StandingOrdLine.SETFILTER(StandingOrdLine."Destination Account Type",'%1',StandingOrdLine."Destination Account Type"::External);
             StandingOrdLine.SETFILTER(StandingOrdLine."Destination Account No.",ElectronicFundsH."Account No.");
             IF StandingOrdLine.FIND('-') THEN BEGIN
              REPEAT
                IF StandingOrdHdr.GET(StandingOrdLine."Document No.") THEN
                EntrNo+=1;
                ElectronicFundsL.INIT;
                ElectronicFundsL.No:=EntrNo;
                ElectronicFundsL."Document No.":=ElectronicFundsH."No.";
                ElectronicFundsL."Entered By":=USERID;
                ElectronicFundsL."Account Type":=StandingOrdHdr."Source Account Type";
                ElectronicFundsL.VALIDATE(ElectronicFundsL."Account No.",StandingOrdHdr."Source Account No.");
                ElectronicFundsL."External Account Name":=PADSTR(STORegister.Remarks,50);
                ElectronicFundsL.VALIDATE(ElectronicFundsL."Don't Charge",FALSE);
                ElectronicFundsL."Phone No.":='';
                ElectronicFundsL.VALIDATE(ElectronicFundsL.Amount,StandingOrdLine.Amount);
                ElectronicFundsL.VALIDATE(ElectronicFundsL."Bank Code",StandingOrdLine."Bank Code");
                ElectronicFundsL."Branch Code":=StandingOrdLine."Branch Code";
                //StandingOrdLine."Bank Account No."
                ElectronicFundsL."Standing Order Register No":=STORegister."No.";
                ElectronicFundsL.INSERT;
              UNTIL StandingOrdLine.NEXT=0;
             END;
           UNTIL STORegister.NEXT=0;
          END;
        END;
        */

    end;


    procedure ElectronicFundsProcessing(ElectronicFundsH: Record "EFT Transfer Header")
    var
        Text002: label 'Your application for fund transfer has been effect by ';
        Text003: label 'Follow up using Reference No. ';
        Text004: label 'The transaction has already been Processed.';
        ElectronicFundsL: Record "EFT Transfer Lines";
        Text005: label 'Destnation account name of staff no %1 more than 28 characters.';
        Text006: label 'Destnation account of staff no %1 more than 14 characters.';
        Text007: label 'Posted successfully.';
        ChargeAmount: Decimal;
        TChargeAmount: Decimal;
        TransactionCharges: Record "Transaction Charges";
        TariffDetails: Record "Tiered Charges Lines";
        TCharges: Decimal;
        FundTransfer: label 'Fund Transfer';
        MobileNo: Code[20];
        CashierTransactions: Record "Cashier Transactions";
        ChargesNet: Decimal;
    begin
        GenSetup.Get();
        Temp.Get(UserId);
        Temp.TestField(Temp."Cashier Journal Template");
        Temp.TestField(Temp."Cashier Journal Batch");
        Jtemplate := Temp."Cashier Journal Template";
        JBatch := Temp."Cashier Journal Batch";

        GenJLine.Reset;
        GenJLine.SetRange(GenJLine."Journal Template Name", Jtemplate);
        GenJLine.SetRange(GenJLine."Journal Batch Name", JBatch);
        GenJLine.DeleteAll;

        with ElectronicFundsH do begin
            if ElectronicFundsH.Status = ElectronicFundsH.Status::Transferred then
                Error(Text004);
            ElectronicFundsH.CalcFields(ElectronicFundsH."Record Total");

            ElectronicFundsL.Reset;
            ElectronicFundsL.SetRange(ElectronicFundsL."Document No.", ElectronicFundsH."No.");
            if ElectronicFundsL.Find('-') then begin
                repeat
                    ElectronicFundsL.TestField(ElectronicFundsL."Account No.");
                    ElectronicFundsL.TestField(ElectronicFundsL."Account Name");
                    ElectronicFundsL.TestField(ElectronicFundsL.Amount);
                    ElectronicFundsL.TestField(ElectronicFundsL."Bank Code");
                    //ElectronicFundsL.TESTFIELD(ElectronicFundsL."Branch Code");
                    ElectronicFundsL.TestField(ElectronicFundsL."Bank Name");

                    if StrLen(ElectronicFundsL."Account Name") > 28 then
                        Error(Text005, ElectronicFundsL."Account No.");

                    if StrLen(ElectronicFundsL."External Account No.") > 14 then
                        Error(Text006, ElectronicFundsL."External Account No.");

                    if ElectronicFundsL."Standing Order No" <> '' then begin
                        AccNo := GenSetup."External STO Account No.";
                        AccTypes := Acctypes::"G/L Account";

                    end else begin
                        AccNo := ElectronicFundsL."Account No.";
                        AccTypes := Acctypes::Savings;
                    end;

                    //Line Posting
                    ElectronicFundsJournal(Jtemplate, JBatch, Today, ElectronicFundsH."No.", '', AccTypes, AccNo,
                                           PadStr('EFT To Account ' + ElectronicFundsL."External Account No.", 50), ElectronicFundsL.Amount, '', '', BalAccountType, '');

                    //Charge Posting
                    if not ElectronicFundsL."Don't Charge" then begin
                        ChargeAmount := 0;
                        ChargesNet := 0;
                        TransactionCharges.Reset;
                        TransactionCharges.SetRange(TransactionCharges."Transaction Type", ElectronicFundsH."Transaction Type");
                        if TransactionCharges.Find('-') then begin
                            repeat
                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" then
                                    ChargeAmount += (ElectronicFundsL.Amount * TransactionCharges."Percentage of Amount") * 0.01
                                else
                                    ChargeAmount += TransactionCharges."Charge Amount";

                                if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                                    TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
                                    TariffDetails.Reset;
                                    TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                    if TariffDetails.Find('-') then begin
                                        repeat
                                            if (ChargeAmount >= TariffDetails."Lower Limit") and (ChargeAmount <= TariffDetails."Upper Limit") then begin
                                                if TariffDetails."Use Percentage" then
                                                    ChargeAmount += ElectronicFundsL.Amount * TariffDetails.Percentage * 0.01
                                                else
                                                    ChargeAmount += TariffDetails."Charge Amount";
                                            end;
                                        until TariffDetails.Next = 0;
                                    end;
                                end;
                                //DEBIT ACCOUNT
                                ElectronicFundsJournal(Jtemplate, JBatch, Today, ElectronicFundsH."No.", '', ElectronicFundsL."Account Type", ElectronicFundsL."Account No.",
                                                       PadStr(TransactionCharges.Description, 50), ElectronicFundsL."Charge Amount", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", Balaccounttype::"G/L Account", '');
                                ChargesNet := ChargeAmount;//(ChargeAmount-ElectronicFundsL."Excise Duty")*-1;
                                                           //CREDIT GL
                                ElectronicFundsJournal(Jtemplate, JBatch, Today, ElectronicFundsH."No.", '', ElectronicFundsL."account type"::"G/L Account", TransactionCharges."G/L Account",
                                                        PadStr(FundTransfer + ' :- ' + TransactionCharges.Description, 50), ChargesNet * -1, "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", Balaccounttype::"G/L Account", '');

                                //CREDIT Excise Duty GL
                                GenSetup.Get;
                                ElectronicFundsJournal(Jtemplate, JBatch, Today, ElectronicFundsH."No.", '', ElectronicFundsL."account type"::"G/L Account", GenSetup."Excise Duty G/L",
                                                        PadStr(FundTransfer + ' :- ' + 'Excise Duty', 50), ChargesNet * -(GenSetup."Excise Duty (%)" / 100), "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", Balaccounttype::"G/L Account", '');

                            until TransactionCharges.Next = 0;
                            TCharges := ChargeAmount;
                        end;
                        /*
                          //Excise Duty on Charge Posting
                          GenSetup.GET;
                        {  ElectronicFundsJournal(Jtemplate,JBatch,TODAY,ElectronicFundsH."No.",'',ElectronicFundsL."Account Type",ElectronicFundsL."Account No.",
                                                 PADSTR('Excise Duty :- ' + FundTransfer +' - '+ ElectronicFundsL."Account No.",50),TCharges*(GenSetup."Excise Duty (%)"/100),"Shortcut Dimension 1 Code","Shortcut Dimension 2 Code",
                                                 BalAccountType::"G/L Account",GenSetup."Excise Duty G/L");}
                          ElectronicFundsJournal(Jtemplate,JBatch,TODAY,ElectronicFundsH."No.",'',ElectronicFundsL."Account Type"::"G/L Account",{ElectronicFundsL."Account No."}GenSetup."Excise Duty G/L",
                          PADSTR('Excise Duty :- ' + FundTransfer +' - '+ ElectronicFundsL."Account No.",50),ElectronicFundsL."Excise Duty"*-1{TCharges*(GenSetup."Excise Duty (%)"/100)},"Shortcut Dimension 1 Code","Shortcut Dimension 2 Code",
                          BalAccountType::"G/L Account",{GenSetup."Excise Duty G/L"}'');
                          */
                    end;
                until ElectronicFundsL.Next = 0;
            end;

            //Header Posting
            ElectronicFundsJournal(Jtemplate, JBatch, Today, ElectronicFundsH."No.", '', ElectronicFundsH."Account Type", ElectronicFundsH."Account No.",
                                   PadStr(Format(ElectronicFundsH."Document Type"), 50), -ElectronicFundsH."Record Total", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", BalAccountType, '');
        end;
        GenJLine.Reset;
        GenJLine.SetRange(GenJLine."Journal Template Name", Jtemplate);
        GenJLine.SetRange(GenJLine."Journal Batch Name", JBatch);
        if GenJLine.Find('-') then begin
            Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJLine);
        end;

        Post := false;
        Post := JournlPosted.PostedSuccessfully;
        if Post then begin

            ElectronicFundsL.Reset;
            ElectronicFundsL.SetRange(ElectronicFundsL."Document No.", ElectronicFundsH."No.");
            ElectronicFundsL.SetRange(ElectronicFundsL.Transferred, false);
            if ElectronicFundsL.Find('-') then begin
                repeat

                    case ElectronicFundsL."Account Type" of
                        ElectronicFundsL."account type"::Savings:
                            begin
                                if SavingsACC.Get(ElectronicFundsL."Account No.") then
                                    if SavingsACC."Mobile Phone No" <> '' then
                                        MobileNo := SavingsACC."Mobile Phone No";

                                SendSMS.SendSms(Sourcetype::"EFT Effected", MobileNo, Text002 + COMPANYNAME + ', ' + Text003 +
                                                ElectronicFundsH."No.", ElectronicFundsH."No.", SavingsACC."No.", false);
                            end;
                    end;


                    //ElectronicFundsL.Transferred:=TRUE; ElectronicFundsL.MODIFY;

                    //* Mark the standing order register has transfered
                    STORegister.Reset;
                    STORegister.SetRange(STORegister."No.", ElectronicFundsL."Standing Order Register No");
                    STORegister.SetRange(STORegister."Transfered to EFT", false);
                    if STORegister.Find('-') then begin
                        STORegister."Transfered to EFT" := true;
                        STORegister.Modify;
                    end;
                    CashierTransactions.Reset;
                    CashierTransactions.SetRange("Account No", ElectronicFundsL."Account No.");
                    CashierTransactions.SetRange(Amount, (ElectronicFundsL.Amount + ElectronicFundsL."Charge Amount"));
                    CashierTransactions.SetRange(Remarks, 'EFT Amount');
                    CashierTransactions.SetRange(Payee, ElectronicFundsL."Document No.");
                    CashierTransactions.SetRange("Cheque Status", CashierTransactions."cheque status"::Pending);

                    if CashierTransactions.Find('-')
                      then begin
                        repeat
                            //ERROR('here');
                            CashierTransactions."Cheque Status" := CashierTransactions."cheque status"::Honoured;
                            CashierTransactions.Modify;
                        until CashierTransactions.Next = 0;
                    end
                until ElectronicFundsL.Next = 0;
            end;

            ElectronicFundsH.Status := ElectronicFundsH.Status::Transferred;
            ElectronicFundsH."Date Transferred" := Today;
            ElectronicFundsH."Time Transferred" := Time;
            ElectronicFundsH."Transferred By" := UserId;
            ElectronicFundsH.Modify;


        end;
        Message(Text007);

    end;


    procedure ElectronicFundsJournal(Jtemplate: Code[10]; JBatch: Code[10]; PostingDate: Date; DocNo: Code[10]; ExtDocNo: Code[10]; AccountType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit; AccountNo: Code[20]; Desc: Text; JnlAmount: Decimal; GlobalDim1: Code[10]; GlobalDim2: Code[10]; BalAccountType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit; BalAccountNo: Code[20])
    var
        Text0001: label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in User Setup';
    begin
        LineNo += 1;
        GenJLine.Init;
        GenJLine."Journal Template Name" := Jtemplate;
        GenJLine."Journal Batch Name" := JBatch;
        GenJLine."Line No." := LineNo;
        GenJLine."Posting Date" := PostingDate;
        GenJLine."Document No." := DocNo;
        GenJLine."External Document No." := ExtDocNo;
        GenJLine."Account Type" := AccountType;
        GenJLine.Validate(GenJLine."Account No.", AccountNo);
        GenJLine.Description := Desc;
        GenJLine.Validate(GenJLine.Amount, JnlAmount);
        GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", GlobalDim1);
        GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", GlobalDim2);
        GenJLine."Bal. Account Type" := BalAccountType;
        GenJLine.Validate(GenJLine."Bal. Account No.", BalAccountNo);
        if GenJLine.Amount <> 0 then
            GenJLine.Insert;
    end;

    local procedure "******************************Ma Interests"()
    begin
    end;


    procedure GenerateSavingssInterest(SavingsInterestHeader: Record "Savings Interest Header")
    var
        InterestBuffer: Record "Savings Interest Buffer";
        InterestBuffer2: Record "Savings Interest Buffer";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        PeriodicActivities: Codeunit "Periodic Activities";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        SavingsAccounts: Record "Savings Accounts";
        FromDateS: Text[100];
        ToDateS: Text[100];
        DateFilter: Text[100];
        ProductFactory: Record "Product Factory";
        ProductFactoryCode: Code[20];
        InterestRate: Decimal;
        PayableAccount: Code[20];
        ExpenseAccount: Code[20];
        BankingUserTemplate: Record "Banking User Template";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        JTemp: Code[20];
        JBatch: Code[20];
        PageEditable: Boolean;
        Members: Record Members;
        ErrNotApproved: label 'This document has not been approved';
        ErrNoEntries: label 'This Document has no Lines to post';
        MSGEntriesGenerated: label 'Entries Generated Successfully';
        MSGConfirmation: label 'Confirm interest Generation for period starting %1 and Ending %2';
        ErrPosted: label 'This document has already been posted';
        IntDays: Integer;
        BalAccount: Record "Savings Accounts";
        Bal: Decimal;
        Account: Record "Savings Accounts";
        IntRate: Decimal;
        LowestBal: Decimal;
        MinBal: Boolean;
        RIntDays: Integer;
        AsAt: Date;
        StartDate: Date;
        AccruedInt: Decimal;
        Turn: Integer;
        diaProgress: Dialog;
        intProgress: Integer;
        timProgress: Time;
        intProgressI: Integer;
        intProgressTotal: Integer;
        Counter1: Integer;
        GeneratingDividends: label 'Generating Interest :';
        Counter2: Integer;
        PercentComplete: Decimal;
        MonthDays: Integer;
    begin
        with SavingsInterestHeader do begin
            TestField(Posted, false);
            TestField("Start Date");
            TestField("End Date");
            TestField(Description);
            TestField("Responsibility Center");
            TestField("Shortcut Dimension 1 Code");
            TestField("Document No.");
            TestField("Shortcut Dimension 2 Code");
            AsAt := "Start Date";
            // Turn:=0;
            IntDays := 0;
            RIntDays := 0;
            MonthDays := 0;

            if not Confirm(MSGConfirmation, true, "Start Date", "End Date") then
                exit;
            //Delete entries
            InterestBuffer2.Reset;
            InterestBuffer2.SetRange(InterestBuffer2.No, "No.");
            if InterestBuffer2.Find('-') then
                InterestBuffer2.DeleteAll;
            Counter2 := SavingsAccounts.Count * 30;
            // diaProgress.OPEN(GeneratingDividends+'@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@',intProgress);
            diaProgress.Open('@1@@@@@@@@@@@\#2############');
            Evaluate(FromDateS, Format("Start Date"));
            Evaluate(ToDateS, Format("End Date"));
            DateFilter :=/*FromDateS*/'01/01/2005' + '..' + ToDateS;
            MonthDays := (CalcDate('<CM>', "Start Date") - "Start Date") + 1;
            SavingsAccounts.Reset;
            //SavingsAccounts.SETRANGE("No.",'L01-00003');
            SavingsAccounts.SetFilter(SavingsAccounts."Date Filter", DateFilter);
            if SavingsAccounts.Find('-') then begin
                repeat
                    if ProductFactory.Get(SavingsAccounts."Product Type") then begin//Product Factory Found
                        ProductFactoryCode := ProductFactory."Product ID";
                        if (ProductFactory."Product Class Type" = ProductFactory."product class type"::Savings) and (ProductFactory."Product Category" = ProductFactory."product category"::" ")
                          and (ProductFactory."Earns Interest" = true) then begin//Product Factory Prime
                            Counter1 += 1;
                            PercentComplete := ROUND(Counter1 / Counter2 * 10000, 1);
                            // diaProgress.UPDATE(1,ROUND((Counter1/Counter2),1,'>')*10000);
                            diaProgress.Update(1, PercentComplete);
                            diaProgress.Update(2, PercentComplete);
                            SavingsAccounts.CalcFields(SavingsAccounts.Balance);
                            if SavingsAccounts.Balance > 0 then begin//BAL>0
                                Turn := 0;
                                IntDays := ("End Date" - "Start Date") + 1;
                                RIntDays := IntDays;
                                LowestBal := 0;

                                InterestRate := ProductFactory."Interest Rate (Min.)";
                                PayableAccount := ProductFactory."Interest Payable Account";
                                ExpenseAccount := ProductFactory."Interest Expense Account";
                                repeat
                                    RIntDays := RIntDays - 1;
                                    DateFilter := '01/01/2005' + '..' + Format(AsAt);
                                    // MESSAGE(DateFilter);
                                    Account.Reset;
                                    Account.SetRange(Account."No.", SavingsAccounts."No.");
                                    Account.SetFilter(Account."Date Filter", DateFilter);
                                    if Account.Find('-') then begin//Account found
                                        Account.CalcFields(Account."Net Change (LCY)", Account."Balance (LCY)");
                                        Bal := Account."Net Change (LCY)";
                                        // MESSAGE('Bal is %1',Bal);
                                        if Account."Net Change (LCY)" >= ProductFactory."Interest Calc Min Balance" then begin // Balalnce is greater then bal in Product
                                            IntRate := ProductFactory."Interest Rate (Min.)";
                                            if Turn = 0 then
                                                LowestBal := Bal//Account."Net Change (LCY)"
                                            else if LowestBal > Bal/*Account."Net Change (LCY)"*/ then
                                                LowestBal := Bal;//Account."Net Change (LCY)";
                                                                 //  MESSAGE('Lowest Bal %1',LowestBal);
                                        end; // Balalnce is greater then bal in Product
                                    end;//end of Account found
                                        //Turn:=Turn+1;
                                    Turn += 1;
                                    AsAt := CalcDate('1D', AsAt);
                                until RIntDays = 0;
                                //**************************************************************************************************************************************
                                InterestBuffer.Init;
                                InterestBuffer.No := "No.";
                                InterestBuffer."Account No" := SavingsAccounts."No.";
                                InterestBuffer.Name := SavingsAccounts.Name;
                                InterestBuffer."Account Type" := InterestBuffer."account type"::Savings;
                                InterestBuffer."Bal. Account Type" := InterestBuffer."bal. account type"::"G/L Account";
                                InterestBuffer."Payable Account" := PayableAccount;
                                InterestBuffer."Expense Account" := ExpenseAccount;
                                InterestBuffer."Account Balance" := LowestBal;//SavingsAccounts.Balance;
                                InterestBuffer.Blocked := SavingsAccounts.Blocked;
                                InterestBuffer.Description := Description;
                                InterestBuffer."Interest Date" := CalcDate('<CM>', "Start Date");
                                InterestBuffer."Interest Rate" := InterestRate;
                                InterestBuffer."Interest Amount" := LowestBal/*SavingsAccounts.Balance*/* ((InterestRate * MonthDays) / 36500);
                                InterestBuffer."Product Factory Code" := ProductFactoryCode;
                                if Members.Get(SavingsAccounts."Member No.") then begin
                                    InterestBuffer."Shortcut Dimension 1 Code" := Members."Global Dimension 1 Code";//SavingsAccounts."Global Dimension 1 Code";
                                    InterestBuffer."Shortcut Dimension 2 Code" := Members."Global Dimension 2 Code";//SavingsAccounts."Global Dimension 2 Code";
                                end;
                                InterestBuffer."User ID" := UserId;
                                if InterestBuffer."Interest Amount" <> 0 then
                                    InterestBuffer.Insert(true);
                            end;//BAL>0

                        end;//end of prime account
                    end;//End of Product Factory
                until SavingsAccounts.Next = 0;
            end;
            diaProgress.Close;
        end;
        Message(MSGEntriesGenerated);

    end;


    procedure PostSavingsInterest(SavingsInterestHeader: Record "Savings Interest Header")
    var
        InterestBuffer: Record "Savings Interest Buffer";
        InterestBuffer2: Record "Savings Interest Buffer";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        PeriodicActivities: Codeunit "Periodic Activities";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        SavingsAccounts: Record "Savings Accounts";
        FromDateS: Text[100];
        ToDateS: Text[100];
        DateFilter: Text[100];
        ProductFactory: Record "Product Factory";
        ProductFactoryCode: Code[20];
        InterestRate: Decimal;
        PayableAccount: Code[20];
        ExpenseAccount: Code[20];
        BankingUserTemplate: Record "Banking User Template";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        JTemp: Code[20];
        JBatch: Code[20];
        PageEditable: Boolean;
        Members: Record Members;
        ErrNotApproved: label 'This document has not been approved';
        ErrNoEntries: label 'This Document has no Lines to post';
        MSGEntriesGenerated: label 'Entries Generated Successfully';
        MSGConfirmation: label 'Confirm interest Generation for period starting %1 and Ending %2';
        ErrPosted: label 'This document has already been posted';
    begin

        if not Confirm('Do you want to post the journal lines?') = true then exit;

        with SavingsInterestHeader do begin
            if Posted = true then
                Error(ErrPosted);
            if Status <> Status::Approved then
                Error(ErrNotApproved);
            CalcFields("Distributed Amount");
            if "Distributed Amount" = 0 then
                Error(ErrNoEntries);
            if BankingUserTemplate.Get(UserId) then begin
                JTemp := BankingUserTemplate."Interest Account Template";
                JBatch := BankingUserTemplate."Interest Account Batch";
            end;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemp);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then
                GenJournalLine.DeleteAll;

            InterestBuffer.Reset;
            InterestBuffer.SetRange(InterestBuffer.No, "No.");
            if InterestBuffer.Find('-') then begin
                repeat
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := JTemp;
                    GenJournalLine."Journal Batch Name" := JBatch;
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Account No." := InterestBuffer."Expense Account";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := "Document No.";
                    GenJournalLine."Posting Date" := "Posting Date";
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := InterestBuffer."Interest Amount";
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No." := InterestBuffer."Payable Account";
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    GenJournalLine."Shortcut Dimension 1 Code" := InterestBuffer."Shortcut Dimension 1 Code";
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code" := InterestBuffer."Shortcut Dimension 2 Code";
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;
                until InterestBuffer.Next = 0;
            end;

            //Post New
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemp);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then begin
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
            end;
            Message('Posted Successfully');
            Posted := true;
            "Posted By" := UserId;
            "Posting Date" := Today;
            Modify;
        end;
    end;


    procedure GenerateEndYearInterest(EndYearTransferHeader: Record "End Year Transfer Header")
    var
        InterestBuffer: Record "End Year Interest Buffer";
        InterestBuffer2: Record "End Year Interest Buffer";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        PeriodicActivities: Codeunit "Periodic Activities";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        SavingsAccounts: Record "Savings Accounts";
        FromDateS: Text[100];
        ToDateS: Text[100];
        DateFilter: Text[100];
        ProductFactory: Record "Product Factory";
        ProductFactoryCode: Code[20];
        InterestRate: Decimal;
        PayableAccount: Code[20];
        ExpenseAccount: Code[20];
        BankingUserTemplate: Record "Banking User Template";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        JTemp: Code[20];
        JBatch: Code[20];
        PageEditable: Boolean;
        Members: Record Members;
        SavingsInterestBuffer: Record "Savings Interest Buffer";
        IntEarned: Decimal;
        ErrNotApproved: label 'This document has not been approved';
        ErrNoEntries: label 'This Document has no Lines to post';
        MSGEntriesGenerated: label 'Entries Generated Successfully';
        MSGConfirmation: label 'Confirm interest Generation for period starting %1 and Ending %2';
        ErrPosted: label 'This document has already been posted';
    begin
        with EndYearTransferHeader do begin
            TestField("Start Date");
            TestField("End Date");
            TestField(Description);
            TestField("Responsibility Center");
            TestField("Shortcut Dimension 1 Code");
            TestField("Document No.");
            TestField("Shortcut Dimension 2 Code");
            IntEarned := 0;

            if not Confirm(MSGConfirmation, true, "Start Date", "End Date") then
                exit else begin
                InterestBuffer2.Reset;
                InterestBuffer2.SetRange(InterestBuffer2.No, "No.");
                if InterestBuffer2.Find('-') then
                    if Posted = false then
                        InterestBuffer2.DeleteAll else
                        Error(ErrPosted);

                IntEarned := 0;
                SavingsAccounts.Reset;
                //SavingsAccounts.SETRANGE(SavingsAccounts.Status,SavingsAccounts.Status::New);
                if SavingsAccounts.Find('-') then begin
                    //SavingsAccounts.CALCFIELDS("Savings Interest Earned");
                    repeat
                        // IF SavingsAccounts."Savings Interest Earned">0 THEN
                        //  BEGIN
                        IntEarned := 0;
                        if ProductFactory.Get(SavingsAccounts."Product Type") then begin
                            ProductFactoryCode := ProductFactory."Product ID";
                            InterestRate := ProductFactory."Interest Rate (Min.)";
                            PayableAccount := ProductFactory."Interest Payable Account";
                            ExpenseAccount := ProductFactory."Interest Expense Account";
                        end;
                        /*
                                SavingsInterestBuffer.RESET;
                                SavingsInterestBuffer.SETRANGE(SavingsInterestBuffer."Account No",SavingsAccounts."No.");
                                IF SavingsInterestBuffer.FIND('-') THEN
                                  BEGIN
                                    IntEarned:=0;
                                    REPEAT
                                      IF (InterestBuffer."Interest Date">="Start Date") AND (InterestBuffer."Interest Date"<="End Date") THEN
                                      IntEarned+=SavingsInterestBuffer."Interest Amount";
                                      UNTIL SavingsInterestBuffer.NEXT=0;
                                    END;
                        */
                        SavingsInterestBuffer.SetCurrentkey(SavingsInterestBuffer."Account No", SavingsInterestBuffer."Interest Date");
                        SavingsInterestBuffer.SetRange(SavingsInterestBuffer."Account No", SavingsAccounts."No.");
                        SavingsInterestBuffer.SetRange(SavingsInterestBuffer."Interest Date", "Start Date", "End Date");
                        SavingsInterestBuffer.CalcSums(SavingsInterestBuffer."Interest Amount");
                        IntEarned := SavingsInterestBuffer."Interest Amount";
                        //IF IntEarned<>0 THEN
                        // MESSAGE('here %1',IntEarned);
                        InterestBuffer.Init;
                        InterestBuffer."Account No" := SavingsAccounts."No.";
                        InterestBuffer."Account Type" := InterestBuffer."account type"::Savings;
                        SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                        InterestBuffer."Account Balance" := SavingsAccounts."Balance (LCY)";
                        InterestBuffer."Bal. Account Type" := InterestBuffer."bal. account type"::"G/L Account";
                        InterestBuffer.Blocked := SavingsAccounts.Blocked;
                        InterestBuffer.Description := Description;
                        InterestBuffer."Interest Amount" := IntEarned;
                        InterestBuffer."Interest Date" := "End Date";
                        InterestBuffer.Name := SavingsAccounts.Name;
                        InterestBuffer.No := "No.";
                        InterestBuffer."Payable Account" := PayableAccount;
                        InterestBuffer."Product Factory Code" := SavingsAccounts."Product Type";
                        if Members.Get(SavingsAccounts."Member No.") then begin
                            InterestBuffer."Shortcut Dimension 1 Code" := Members."Global Dimension 1 Code";
                            InterestBuffer."Shortcut Dimension 2 Code" := Members."Global Dimension 2 Code";
                        end;
                        InterestBuffer."User ID" := UserId;
                        if InterestBuffer."Interest Amount" <> 0 then
                            InterestBuffer.Insert(true);
                    //END;
                    until SavingsAccounts.Next = 0;
                end;
            end;
            Message(MSGEntriesGenerated);
        end;

    end;


    procedure PostEndYearInterest(EndYearTransferHeader: Record "End Year Transfer Header")
    var
        InterestBuffer: Record "End Year Interest Buffer";
        InterestBuffer2: Record "End Year Interest Buffer";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        PeriodicActivities: Codeunit "Periodic Activities";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        SavingsAccounts: Record "Savings Accounts";
        FromDateS: Text[100];
        ToDateS: Text[100];
        DateFilter: Text[100];
        ProductFactory: Record "Product Factory";
        ProductFactoryCode: Code[20];
        InterestRate: Decimal;
        PayableAccount: Code[20];
        ExpenseAccount: Code[20];
        BankingUserTemplate: Record "Banking User Template";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        JTemp: Code[20];
        JBatch: Code[20];
        PageEditable: Boolean;
        Members: Record Members;
        SavingsInterestBuffer: Record "Savings Interest Buffer";
        IntEarned: Decimal;
        ErrNotApproved: label 'This document has not been approved';
        ErrNoEntries: label 'This Document has no Lines to post';
        MSGEntriesGenerated: label 'Entries Generated Successfully';
        MSGConfirmation: label 'Confirm interest Generation for period starting %1 and Ending %2';
        ErrPosted: label 'This document has already been posted';
        MSGPostedSuccessfully: label 'Posted Successfully.';
        Sav: Record "Savings Accounts";
    begin
        with EndYearTransferHeader do begin
            if Status <> Status::Approved then
                Error(ErrNotApproved);
            if Posted = true then
                Error(ErrPosted);
            CalcFields("Distributed Amount");
            if "Distributed Amount" = 0 then
                Error(ErrNoEntries);
            if BankingUserTemplate.Get(UserId) then begin
                JTemp := BankingUserTemplate."Interest Account Template";
                JBatch := BankingUserTemplate."Interest Account Batch";
            end;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemp);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then
                GenJournalLine.DeleteAll;

            InterestBuffer.Reset;
            InterestBuffer.SetRange(InterestBuffer.No, "No.");
            if InterestBuffer.Find('-') then begin
                repeat
                    //Credit Account
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := JTemp;
                    GenJournalLine."Journal Batch Name" := JBatch;
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := InterestBuffer."Account Type";
                    GenJournalLine."Account No." := InterestBuffer."Account No";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := "Document No.";
                    GenJournalLine."Posting Date" := "Posting Date";
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := -InterestBuffer."Interest Amount";
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type" := InterestBuffer."Bal. Account Type";
                    GenJournalLine."Bal. Account No." := InterestBuffer."Payable Account";
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    GenJournalLine."Shortcut Dimension 1 Code" := InterestBuffer."Shortcut Dimension 1 Code";
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code" := InterestBuffer."Shortcut Dimension 2 Code";
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Withholding Tax
                    ProductFactory.Get(InterestBuffer."Product Factory Code");
                    Sav.Reset;
                    Sav.SetRange("No.", InterestBuffer."Account No");
                    if Sav.Find('-') then begin

                        Memb.Reset;
                        Memb.SetRange("No.", Sav."Member No.");
                        Memb.SetRange("Tax Exempted", false);
                        if Memb.Find('-') then begin

                            LineNo := LineNo + 10000;
                            GenJournalLine.Init;
                            GenJournalLine."Journal Template Name" := JTemp;
                            GenJournalLine."Journal Batch Name" := JBatch;
                            GenJournalLine."Line No." := LineNo;
                            GenJournalLine."Account Type" := InterestBuffer."Account Type";
                            GenJournalLine."Account No." := InterestBuffer."Account No";
                            GenJournalLine.Validate(GenJournalLine."Account No.");
                            GenJournalLine."Document No." := "Document No.";
                            GenJournalLine."Posting Date" := "Posting Date";
                            GenJournalLine.Description := Description;
                            ProductFactory.Get(InterestBuffer."Product Factory Code");
                            GenJournalLine.Amount := InterestBuffer."Interest Amount" * (ProductFactory."WithHolding Tax" / 100);
                            GenJournalLine.Validate(GenJournalLine.Amount);
                            GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                            GenJournalLine."Bal. Account No." := ProductFactory."Withholding Tax Account";
                            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                            GenJournalLine."Shortcut Dimension 1 Code" := InterestBuffer."Shortcut Dimension 1 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                            GenJournalLine."Shortcut Dimension 2 Code" := InterestBuffer."Shortcut Dimension 2 Code";
                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                            if GenJournalLine.Amount <> 0 then begin
                                ProductFactory.TestField("Withholding Tax Account");
                                GenJournalLine.Insert;
                            end;
                        end;
                    end;
                until InterestBuffer.Next = 0;
            end;

            //Post New
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemp);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then begin
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJournalLine);
            end;
            Message(MSGPostedSuccessfully);
            Posted := true;
            "Posted By" := UserId;
            "Posting Date" := Today;
            Modify;
        end;
    end;


    procedure CollectATM(ATMApplications: Record "ATM Linking Applications")
    var
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        SavingsAccounts: Record "Savings Accounts";
        PeriodicActivities: Codeunit "Periodic Activities";
        BankingUserTemplate: Record "Banking User Template";
        JTemp: Code[20];
        JBatch: Code[20];
        ErrDocNotApproved: label 'This document has not been approved.';
        ErrLink: label 'Kindly Charge the ATM Fee.';
        ErrAlreadyCollected: label 'The ATM Card has already been collected.';
        CONFIRMIssue: label 'Are you sure you want to issue Card?';
        MSGOperationSuc: label 'Operation effected successfully.';
    begin
        with ATMApplications do begin
            if Status <> Status::Approved then Error(ErrDocNotApproved);
            if "ATM Charges Applied" <> true then Error(ErrLink);
            if Collected = true then
                Error(ErrAlreadyCollected);

            if Confirm(CONFIRMIssue, false) = true then begin

                Collected := true;
                "Card Issued" := true;
                "Date Collected" := Today;
                "Card Issued By" := UserId;
                "Card Status" := "card status"::Active;
                "Date Activated" := Today;
                Modify;

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."No.", "Account No");
                if SavingsAccounts.Find('-') then begin
                    //MESSAGE(FORMAT(SavingsAccounts."No."));
                    SavingsAccounts."ATM No." := "Card No";
                    SavingsAccounts.Modify;
                end;

                Message(MSGOperationSuc);
            end;
        end;
    end;


    procedure LinkATM(AtmLinkingApplications: Record "ATM Linking Applications")
    var
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        SavingsAccounts: Record "Savings Accounts";
        PeriodicActivities: Codeunit "Periodic Activities";
        BankingUserTemplate: Record "Banking User Template";
        JTemp: Code[20];
        JBatch: Code[20];
        ErrPosted: label 'This document has not been approved.';
        ErrChargeATM: label 'Kindly Charge the ATM Fee.';
        ConfrmATMLink: label 'Are you sure you want to Link This ATM Card?';
        ErrATMLinked: label 'This ATM card is already linked.';
        MSGATMCardLinked: label 'ATM Card Successfully linked.';
        ErrOperationCancelled: label 'Operation cancelled';
        Txt004: label 'Your account has been linked to Sacco Link ATM.';
        ATMLinkingStatistics: Record "ATM Linking  Statistics";
        AtmApplications: Record "ATM Applications";
    begin
        with AtmLinkingApplications do begin

            TestField("Card No");
            TestField("ATM Application No.");

            AtmApplications.Get("ATM Application No.");

            "ATM Charges Applied" := AtmApplications."ATM Charges Applied" or AtmApplications."Has Prepaid Charges";

            if Status <> Status::Approved then Error(ErrPosted);

            if not "ATM Charges Applied" then Error(ErrChargeATM);

            if not Confirm(ConfrmATMLink, true) then Error(ErrOperationCancelled);

            if ("ATM Linked" = true) and ("ATM Delinked" = false) then Error(ErrATMLinked);

            SavingsAccounts.Get("Account No");
            SavingsAccounts."ATM No." := "Card No";
            SavingsAccounts.Modify;

            "Linked Date" := Today;
            "Linked By" := UserId;
            "ATM Delinked Date" := Today;
            "Card Status" := "card status"::Active;
            "ATM Linked" := true;
            "ATM Delinked" := false;
            Modify;


            AtmApplications."ATM Delinked" := "ATM Delinked";
            AtmApplications."ATM Linked" := "ATM Linked";
            AtmApplications.Modify;

            ATMLinkingStatistics.Init;
            ATMLinkingStatistics."Account No." := SavingsAccounts."No.";
            ATMLinkingStatistics."Activity Date" := Today;
            ATMLinkingStatistics."ATM Application No." := "ATM Application No.";
            ATMLinkingStatistics."Linking Type" := ATMLinkingStatistics."linking type"::Linking;
            ATMLinkingStatistics."User ID" := UserId;
            ATMLinkingStatistics."Activity Time" := Time;
            ATMLinkingStatistics.Insert(true);

            if SavingsACC.Get(AtmLinkingApplications."Account No") then begin
                SendSMS.SendSms(Sourcetype::"ATM Collection", SavingsACC."Mobile Phone No", Txt004, AtmLinkingApplications."No.", SavingsAccounts."No.", false);
            end;

            Message(MSGATMCardLinked);

        end;
    end;


    procedure DeLinkATM(AtmLinkingApplications: Record "ATM Linking Applications")
    var
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        SavingsAccounts: Record "Savings Accounts";
        PeriodicActivities: Codeunit "Periodic Activities";
        BankingUserTemplate: Record "Banking User Template";
        JTemp: Code[20];
        JBatch: Code[20];
        ConfrmATMLink: label 'Are you sure you want to delink This ATM Card?';
        ErrATMLinked: label 'This ATM card is already dellinked.';
        MSGATMCardLinked: label 'ATM Card Successfully delinked.';
        ErrOperationCancelled: label 'Operation cancelled';
        Txt004: label 'Your Account has been Delinked from ATM. In case of any query contact your branch.';
        ATMLinkingStatistics: Record "ATM Linking  Statistics";
        // [RunOnClient]
        //Window: dotnet Interaction;
        MyComment: Text;
        AtmApplications: Record "ATM Applications";
        ErrNotLinked: label 'This ATM has not been Linked Yet';
    begin
        with AtmLinkingApplications do begin

            TestField("Card No");
            TestField("ATM Application No.");

            if "ATM Delinked" then Error(ErrATMLinked);

            if not "ATM Linked" then Error(ErrNotLinked);

            if Status <> Status::Approved then Error(ErrPosted);

            if not Confirm(ConfrmATMLink, true) then Error(ErrOperationCancelled);

            //TODO MyComment := Window.InputBox('Enter reason for delinking ATM Card for ' + "Account Name", 'account:' + "Account No", '', 100, 100);
            if MyComment = '' then Error('Kindly Enter reason for delinking');

            SavingsAccounts.Get("Account No");

            "ATM Delinked Date" := Today;
            "Delinked By" := UserId;
            "ATM Delinked" := true;
            "ATM Linked" := false;
            "Card Status" := "card status"::Frozen;
            Modify;

            SavingsAccounts."ATM No." := '';
            SavingsAccounts.Modify;

            AtmApplications.Get("ATM Application No.");
            AtmApplications."ATM Delinked" := "ATM Delinked";
            AtmApplications."ATM Linked" := "ATM Linked";
            AtmApplications.Modify;

            ATMLinkingStatistics.Init;
            ATMLinkingStatistics."Account No." := SavingsAccounts."No.";
            ATMLinkingStatistics."Activity Date" := Today;
            ATMLinkingStatistics."ATM Application No." := "ATM Application No.";
            ATMLinkingStatistics."Linking Type" := ATMLinkingStatistics."linking type"::Delinking;
            ATMLinkingStatistics."User ID" := UserId;
            ATMLinkingStatistics."Activity Time" := Time;
            ATMLinkingStatistics."Reason for change" := MyComment;
            ATMLinkingStatistics.Insert(true);

            //send sms
            if SavingsACC.Get(AtmLinkingApplications."Account No") then begin
                SendSMS.SendSms(Sourcetype::"ATM Collection", SavingsACC."Mobile Phone No", Txt004, AtmLinkingApplications."No.", SavingsAccounts."No.", false);
            end;

            Message(MSGATMCardLinked);

        end;
    end;


    procedure ChargeATMFee(var ATMApplications: Record "ATM Applications")
    var
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        SavingsAccounts: Record "Savings Accounts";
        PeriodicActivities: Codeunit "Periodic Activities";
        BankingUserTemplate: Record "Banking User Template";
        JTemp: Code[20];
        JBatch: Code[20];
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        CashierTransactions: Record "Cashier Transactions";
        Txt004: label 'Your ATM Card application has been received and is being processed.';
        ErrCharges: label 'Transaction Charges for Type %1 Not Found. Ensure the Charges Setup is Complete';
    begin
        with ATMApplications do begin

            TestField(Status, Status::Approved);
            TestField("ATM Charges Applied", false);
            TestField("Charge Code");

            Temp.Get(UserId);
            Temp.TestField("ATM Charges Journal Batch");
            Temp.TestField("ATM Charges Journal Template");

            JBatch := Temp."ATM Charges Journal Batch";
            Jtemplate := Temp."ATM Charges Journal Template";

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.Find('-') then GenJournalLine.DeleteAll;

            TransactionCharges.Reset;
            TransactionCharges.SetRange("Transaction Type", "Charge Code");
            if not TransactionCharges.FindFirst then Error(ErrCharges, "Charge Code");

            repeat

                LineNo := LineNo + 10000;

                TransactionCharges.TestField("G/L Account");

                TransactionCharges.TestField("Charge Amount");

                ChargeAmount := TransactionCharges."Charge Amount";

                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := Jtemplate;
                GenJournalLine."Journal Batch Name" := JBatch;
                GenJournalLine."Document No." := ATMApplications."No.";
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                GenJournalLine."Account No." := ATMApplications."Account No";
                GenJournalLine."External Document No." := ATMApplications."Customer ID";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := TransactionCharges.Description;
                GenJournalLine.Validate(GenJournalLine."Currency Code");
                GenJournalLine.Amount := ChargeAmount;
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                GenJournalLine."Shortcut Dimension 1 Code" := ATMApplications."Shortcut Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := ATMApplications."Shortcut Dimension 2 Code";
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then GenJournalLine.Insert;

                if TransactionCharges."Recover Excise Dutys" then begin

                    GenSetup.Get;
                    GenSetup.TestField("Excise Duty (%)");
                    GenSetup.TestField("Excise Duty G/L");

                    /*LineNo:=LineNo+10000;

                    GenJournalLine.INIT;
                    GenJournalLine."Journal Template Name":=Jtemplate;
                    GenJournalLine."Journal Batch Name":=JBatch;
                    GenJournalLine."Document No.":=ATMApplications."No.";
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                    GenJournalLine."Account No.":=ATMApplications."Account No";
                    GenJournalLine."External Document No.":=ATMApplications."Customer ID";
                    GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=TODAY;
                    GenJournalLine.Description:=COPYSTR(STRSUBSTNO('Excise Duty: %1',TransactionCharges.Description),1,50);
                    GenJournalLine.Amount:=ROUND(ChargeAmount * (GenSetup."Excise Duty (%)"/100),0.01,'=');
                    GenJournalLine.VALIDATE(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";
                    GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                    GenJournalLine."Shortcut Dimension 1 Code":=ATMApplications."Shortcut Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code":=ATMApplications."Shortcut Dimension 2 Code";
                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    IF GenJournalLine.Amount<>0 THEN GenJournalLine.INSERT;
                    */
                    LineNo := LineNo + 10000;

                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := Jtemplate;
                    GenJournalLine."Journal Batch Name" := JBatch;
                    GenJournalLine."Document No." := "No.";
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := ATMApplications."Account No";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := CopyStr(StrSubstNo('Excise Duty: %1', TransactionCharges.Description), 1, 50);//'Excise Duty';
                                                                                                                                // GenJournalLine."Currency Code":="Currency Code";
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount := (ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                    //VEND0108
                    //GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                    // GenJournalLine."Shortcut Dimension 1 Code":=DBranch;
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    LineNo := LineNo + 10000;

                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := Jtemplate;
                    GenJournalLine."Journal Batch Name" := JBatch;
                    GenJournalLine."Document No." := "No.";
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                    GenJournalLine."Account No." := GenSetup."excise duty vendor No 20%";//'VEND0108';//"Account No";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := CopyStr(StrSubstNo('Excise Duty: %1', TransactionCharges.Description), 1, 50);//'Excise Duty';
                                                                                                                                // GenJournalLine."Currency Code":="Currency Code";
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount := -(ChargeAmount * GenSetup."Excise Duty (%)") * 0.01;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                    //GenJournalLine."Bal. Account No.":=GenSetup."Excise Duty G/L";//
                    //VEND0108
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    // GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                    // GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                end;

            until TransactionCharges.Next = 0;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", Jtemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.FindFirst then Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJournalLine);

            CashierTransactions.Reset;
            CashierTransactions.SetRange(CashierTransactions."Account No", ATMApplications."Account No");
            CashierTransactions.SetRange(Remarks, 'ATM Application Charges');
            if CashierTransactions.Find('-') then
                repeat
                    CashierTransactions."Cheque Status" := CashierTransactions."cheque status"::Honoured;
                    CashierTransactions.Modify;
                until CashierTransactions.Next = 0;

            if SavingsACC.Get(ATMApplications."Account No") then begin
                SendSMS.SendSms(Sourcetype::"ATM Collection", SavingsACC."Mobile Phone No", Txt004, ATMApplications."No.", SavingsAccounts."No.", false);
            end;

            "ATM Charged Date" := Today;
            "ATM Charges Applied" := true;
            Modify;

        end;

    end;

    local procedure "-"()
    begin
    end;


    procedure StatementCharges(SavingsAccounts: Record "Savings Accounts")
    var
        AvailableBal: Decimal;
        LineN: Integer;
        DocumentNo: Code[10];
        ExtDocumentNo: Code[10];
        DescriptionText: text;
    begin
        Temp.Get(UserId);
        Jtemplate := Temp."Cashier Journal Template";
        JBatch := Temp."Cashier Journal Batch";

        GenJLine.Reset;
        GenJLine.SetRange(GenJLine."Journal Template Name", Jtemplate);
        GenJLine.SetRange(GenJLine."Journal Batch Name", JBatch);
        GenJLine.DeleteAll;

        if SavingsAccounts.Find('-') then begin
            SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)", SavingsAccounts."Authorised Over Draft",
                                       SavingsAccounts."Uncleared Cheques", SavingsAccounts."ATM Transactions");

            AvailableBal := (SavingsAccounts."Balance (LCY)" + SavingsAccounts."Authorised Over Draft") -
                            (SavingsAccounts."Uncleared Cheques" + SavingsAccounts."ATM Transactions");//+MinBalance)


        end;
    end;

    local procedure "--"()
    begin
    end;


    procedure PostBBFClaims(BBFHeader: Record "Payments Header")
    var
        JournalPosting: Codeunit "Journal Posting";
        Template: Code[10];
        Batch: Code[10];
        OfficeTemp: Record "Cash Office User Template";
        ClaimLines: Record "BBF Claim Lines";
        GeneralSetUp: Record "General Set-Up";
        LineNo: Integer;
        KinDetails: Record "Next of KIN";
        ErrorOnPayMode: label 'Pay mode must be Bank or Cheque';
        MsgOnCompletePosting: label 'Application No. -%1- successfully posted.';
        SavingsAccounts: Record "Savings Accounts";
        CreditAccounts: Record "Credit Accounts";
        AccType: Integer;
        BBFRequisationLines: Record "BBF Requisation Header";
    begin

        with BBFHeader
          do begin

            TestField(Posted, false);
            TestField(Status, Status::Approved);
            TestField("Payment Release Date", Today);

            // IF NOT ("Pay Mode"<>"Pay Mode"::Cheque) OR ("Pay Mode"<>"Pay Mode"::"Custom 4") THEN ERROR(ErrorOnPayMode);

            CalcFields("Total Payment Amount BBF");
            GeneralSetUp.Get();
            GeneralSetUp.TestField("Benevolent Claim Account");
            TestField("Global Dimension 1 Code");
            TestField("Shortcut Dimension 2 Code");
            // TESTFIELD("Payment Narration");

            Temp.Get(UserId);

            Temp.TestField("Cashier Journal Template");
            Temp.TestField("Cashier Journal Batch");

            Template := Temp."Cashier Journal Template";
            Batch := Temp."Cashier Journal Batch";

            if Confirm(MsgOnConfirmDialog, true) = false then
                exit;

            JournalPosting.ClearJournalLines(Template, Batch);

            ClaimLines.Reset;
            ClaimLines.SetRange("Line No.", "No.");
            ClaimLines.SetRange(Posted, false);
            //ClaimLines.SETRANGE(Deceased,FALSE);
            if ClaimLines.Find('-') then begin
                repeat

                    ClaimLines.TestField(Name);
                    ClaimLines.TestField("Account No");
                    ClaimLines.TestField("BBF Entitlement Paid");


                    if CreditAccounts.Get(ClaimLines."Account No") then
                        AccType := 7
                    else
                        AccType := 6;

                    if ClaimLines."BBF Entitlement Code" = '' then begin
                        LineNo := LineNo + 1;
                        JournalPosting.PostJournal(Template, Batch, LineNo, AccType, "No.", PadStr(ClaimLines.Name + ' Pay Acc No.' + ClaimLines."Account No", 50), ClaimLines."BBF Entitlement Paid" * -1,
                        ClaimLines."Account No", "Payment Release Date", 0, '', '',
                        "Global Dimension 1 Code", "Shortcut Dimension 2 Code", ClaimLines."Transaction Type", ClaimLines."Loan No.",
                        '', '', 0, '', 0);
                    end else begin
                        LineNo := LineNo + 1;
                        JournalPosting.PostJournal(Template, Batch, LineNo, 0, "No.", PadStr(ClaimLines.Name + ' Pay Acc No.' + ClaimLines."Account No", 50), ClaimLines."BBF Entitlement Paid" * -1,
                        GeneralSetUp."Benevolent Claim Account", "Payment Release Date", 0, '', '',
                        "Global Dimension 1 Code", "Shortcut Dimension 2 Code", ClaimLines."Transaction Type", ClaimLines."Loan No.",
                        '', '', 0, '', 0);
                    end;

                    ClaimLines.Posted := true;
                    ClaimLines.Deceased := true;
                    ClaimLines.Modify;

                    KinDetails.Reset;
                    KinDetails.SetRange(Name, ClaimLines."Next of Kin");
                    KinDetails.SetRange("Account No", ClaimLines."Member No");
                    if KinDetails.Find('-') then begin
                        KinDetails.Deceased := true;
                        KinDetails.Modify;//(Deceased,TRUE);
                                          //KinDetails.MODIFYALL(Deceased,TRUE);
                    end;
                until ClaimLines.Next = 0;

                //Debit Bank
                BBFHeader.CalcFields("Total Payment Amount BBF");
                LineNo := LineNo + 1;
                JournalPosting.PostJournal(Template, Batch, LineNo, BBFHeader."Account Type", "No.", PadStr(ClaimLines.Name, 50), "Total Payment Amount BBF",
                "Account No.", "Payment Release Date", 0, '', '',
                "Global Dimension 1 Code", "Shortcut Dimension 2 Code",
                0, '', '', '', 0, '', 0);
            end;

            JournalPosting.LinesCompletePosting(Template, Batch);

            BBFRequisationLines.Reset;
            BBFRequisationLines.SetRange(No, BBFHeader."Requisation Doc No.");
            if BBFRequisationLines.Find('-') then begin
                BBFRequisationLines.Payed := true;
                BBFRequisationLines.Modify;
            end;

            Posted := true;
            "Date Posted" := Today;
            "Time Posted" := Time;
            "Posted By" := UserId;
            Modify;
            if Posted = true then Message(MsgOnCompletePosting, "No.");

            Commit;
            /*
            RESET;
            SETFILTER("No.","No.");
            REPORT.RUN(39004275,TRUE,TRUE,BBFHeader);
            RESET;
            */

        end;

    end;


    procedure GenerateClaimLines(ClaimLines: Record "BBF Claim Lines")
    var
        ErrorOnMaxEntitlement: label 'Member has exhausted the Max. No. of -%1- entitlement under this category.Category is %2.';
        KinDetails: Record "Next of KIN";
        Entitlement: Record "BBF Entitlement";
        MaxKinNo: Integer;
    begin
        with ClaimLines do begin

            KinDetails.Reset;
            KinDetails.SetRange(Name, "Next of Kin");
            if KinDetails.Find('-') then
                Relationship := KinDetails.Relationship;
            "BBF Entitlement Claimed" := KinDetails."BBF Entitlement";
            "BBF Entitlement Code" := KinDetails."BBF Entitlement Code";
            Beneficiary := KinDetails.Beneficiary;
            "ID No." := KinDetails."ID No.";
            Deceased := KinDetails.Deceased;
            Type := KinDetails.Type;
            "Date of Birth" := KinDetails."Date of Birth";
            Address := KinDetails.Address;

            if Entitlement.Get("BBF Entitlement Code") then begin

                KinDetails.Reset;
                KinDetails.SetRange(Relationship, Relationship);
                KinDetails.SetRange(Deceased, true);
                if KinDetails.Find('-') then
                    repeat
                        MaxKinNo := KinDetails.Count;
                    until KinDetails.Next = 0;
                if MaxKinNo > Entitlement."Max No." then Error(ErrorOnMaxEntitlement, MaxKinNo, Relationship);
            end;
        end
    end;


    procedure PostSinkClaims(BBFHeaderClaim: Record "BBF Requisation Header")
    var
        JournalPosting: Codeunit "Journal Posting";
        Template: Code[10];
        Batch: Code[10];
        OfficeTemp: Record "Cash Office User Template";
        ClaimLines: Record "BBF Requisation Lines";
        GeneralSetUp: Record "General Set-Up";
        LineNo: Integer;
        KinDetails: Record "Next of KIN";
        ErrorOnPayMode: label 'Pay mode must be Bank or Cheque';
        MsgOnCompletePosting: label 'Application No. -%1- successfully posted.';
        SavingsAccounts: Record "Savings Accounts";
        CreditAccounts: Record "Credit Accounts";
        AccType: Integer;
        BBFRequisationLines: Record "BBF Requisation Header";
    begin

        with BBFHeaderClaim
          do begin

            TestField(Posted, false);
            TestField(Status, Status::Approved);
            //TESTFIELD("Payment Release Date",TODAY);

            GeneralSetUp.Get();
            GeneralSetUp.TestField("Benevolent Claim Account");
            TestField("Global Dimension 1 Code");
            TestField("Global Dimension 2 Code");

            Temp.Get(UserId);

            Temp.TestField("Cashier Journal Template");
            Temp.TestField("Cashier Journal Batch");

            Template := Temp."Cashier Journal Template";
            Batch := Temp."Cashier Journal Batch";

            if Confirm(MsgOnConfirmDialog, true) = false then
                exit;

            JournalPosting.ClearJournalLines(Template, Batch);

            ClaimLines.Reset;
            ClaimLines.SetRange("Header No", No);
            ClaimLines.SetRange(Posted, false);
            ClaimLines.SetRange(Deceased, false);
            if ClaimLines.Find('-') then begin
                repeat
                    if ClaimLines."BBF Entitlement Code" <> '' then begin
                        ClaimLines.TestField(Name);
                        ClaimLines.TestField("Account No.");

                        if CreditAccounts.Get(ClaimLines."Account No.") then
                            AccType := 7
                        else
                            AccType := 6;

                        LineNo := LineNo + 1;
                        JournalPosting.PostJournal(Template, Batch, LineNo, AccType, No, PadStr(ClaimLines."Next of Kin" + ' Pay Acc No.' + ClaimLines."Account No.", 50), ClaimLines."BBF Entitlement" * -1,
                        ClaimLines."Account No.", "Payment Release Date", 0, '', '',
                        "Global Dimension 1 Code", "Global Dimension 2 Code", ClaimLines."Transaction Type", ClaimLines."Loan No.",
                        '', '', 0, '', 0);

                        ClaimLines.Posted := true;
                        ClaimLines.Deceased := true;
                        ClaimLines.Modify;

                        KinDetails.Reset;
                        KinDetails.SetRange(Name, ClaimLines."Next of Kin");
                        KinDetails.SetRange("Account No", ClaimLines."Member No");
                        if KinDetails.Find('-') then begin
                            KinDetails.ModifyAll(Deceased, true);
                        end;

                        //Debit GL
                        LineNo := LineNo + 1;
                        JournalPosting.PostJournal(Template, Batch, LineNo, 0, No, PadStr(ClaimLines.Name, 50), ClaimLines."BBF Entitlement",
                        GeneralSetUp."Benevolent Claim Account", "Payment Release Date", 0, '', '',
                        "Global Dimension 1 Code", "Global Dimension 2 Code",
                        0, '', '', '', 0, '', 0);

                    end;
                until ClaimLines.Next = 0;

            end;

            JournalPosting.LinesCompletePosting(Template, Batch);
            /*
           BBFRequisationLines.RESET;
           BBFRequisationLines.SETRANGE(No,);
           IF BBFRequisationLines.FIND('-') THEN BEGIN
             BBFRequisationLines.Payed:=TRUE;
             BBFRequisationLines.MODIFY;
             END;
             */
            Posted := true;
            //"Date Posted":=TODAY;
            //"Time Posted":=TIME;
            //"Posted By":=USERID;
            Modify;
            if Posted = true then Message(MsgOnCompletePosting, No);

            //**COMMIT;
            /*
            RESET;
            SETFILTER("No.","No.");
            REPORT.RUN(39004275,TRUE,TRUE,BBFHeader);
            RESET;
            */

        end;

    end;


    procedure Loanautorecovery(AccountNumber: Code[20])
    var
        Loans: Record Loans;
        CreditAccounts: Record "Credit Ledger Entry";
        SavingsAccounts: Record "Savings Accounts";
        RunBal: Decimal;
        Principle: Decimal;
        Interest: Decimal;
        PostAmount: Decimal;
        LineNo: Integer;
        ProductFactory: Record "Product Factory";
        TotalRecovered: Decimal;
        AcctType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        BalAccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee,Savings,Credit;
        TransType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,"Appraisal Due","Ledger Fee","Appraisal Paid","Pre-Earned Interest","Penalty Due","Penalty Paid";
        BalAccNo: Code[20];
        Dim1: Code[10];
        Dim2: Code[10];
        Txt0001: label 'Interest Recovery Auto from';
        Txt0002: label 'Principle Recovery Auto from ';
        Txt0003: label 'Bills Recoverd Auto';
        Txt0004: label 'Auto Recovery Loan No. ';
    begin
        Temp.Get(UserId);

        Jtemplate := Temp."Cashier Journal Template";
        JBatch := Temp."Cashier Journal Batch";

        JournalPosting.ClearJournalLines(Jtemplate, JBatch);
        LoanRecoveryHeader1.Reset;
        LoanRecoveryHeader1.SetRange(Posted, false);
        if LoanRecoveryHeader1.Find('-') then begin
            LoanRecoveryLines.Reset;
            LoanRecoveryLines.SetRange("Account No.", AccountNumber);
            LoanRecoveryLines.SetRange(Posted, false);
            if LoanRecoveryLines.Find('-') then begin
                //SA667925838
                repeat

                    AccountNumber := LoanRecoveryLines."Account No.";

                    SavingsAccounts.Reset;
                    SavingsAccounts.SetRange("No.", AccountNumber);
                    SavingsAccounts.SetFilter("Balance (LCY)", '>0');
                    if SavingsAccounts.Find('-') then begin

                        SavingsAccounts.CalcFields("Balance (LCY)", "Uncleared Cheques", "ATM Transactions", "Lien Placed");
                        if ProductFactory.Get(SavingsAccounts."Product Type") then
                            RunBal := LoanRecoveryLines.Amount;
                        balance1 := SavingsAccounts."Balance (LCY)" - ProductFactory."Minimum Balance" - SavingsAccounts."Uncleared Cheques" - SavingsAccounts."Lien Placed" - SavingsAccounts."ATM Transactions";
                        if RunBal > balance1 then RunBal := balance1;
                        Loans.Reset;
                        Loans.SetRange("Member No.", SavingsAccounts."Member No.");
                        Loans.SetFilter("Outstanding Balance", '>0');
                        // MESSAGE('done%1',AccountNumber);
                        // Specific loan pdts
                        //Loans.SETFILTER("Loan Product Type", '=L12|L14|L15|L16|L18');//Loss,Doubtful,Sustandard,Watch,Performing
                        Loans.SetFilter("Loans Category-SASRA", '%1|%2|%3|%4', Loans."loans category-sasra"::Watch
                        , Loans."loans category-sasra"::Loss, Loans."loans category-sasra"::Doubtful, Loans."loans category-sasra"::Substandard);
                        // Loans.SETFILTER("Loans Category-SASRA",'%1|%2',Loans."Loans Category-SASRA"::Watch,Loans."Loans Category-SASRA"::Perfoming);
                        if Loans.Find('-') then begin
                            repeat
                                // MESSAGE('done%1',AccountNumber);
                                Dim1 := Loans."Global Dimension 1 Code";
                                Dim2 := Loans."Global Dimension 2 Code";
                                PostAmount := 0;
                                TotalRecovered := 0;

                                if RunBal > 0 then begin
                                    Loans.CalcFields("Outstanding Balance", "Outstanding Bills", "Outstanding Interest");
                                    if Loans."Recovery Mode" = Loans."recovery mode"::Salary then
                                        Principle := Loans."Outstanding Bills" - Loans.Repayment else
                                        Principle := Loans."Outstanding Balance";
                                    // MESSAGE('done%1',Principle);
                                    if Principle > Loans."Outstanding Balance" then
                                        Principle := Loans."Outstanding Balance";
                                    if Loans."Recovery Mode" = Loans."recovery mode"::Salary then
                                        Interest := Loans."Outstanding Interest" - (Loans."Outstanding Balance" * (Loans.Interest / 1200)) else
                                        Interest := Loans."Outstanding Interest";

                                    //Recover Interest
                                    AcctType := Accttype::Credit;
                                    TransType := Transtype::"Interest Paid";
                                    LineNo := LineNo + 10000;

                                    if Interest > 0 then begin
                                        if RunBal > Interest then
                                            PostAmount := Interest
                                        else
                                            PostAmount := RunBal;

                                        if PostAmount > 0 then
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, 'RECSAV',
                                            Txt0001 + ' : ' + SavingsAccounts."No.", PostAmount * -1, Loans."Loan Account", Today, BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                        RunBal -= PostAmount;
                                        TotalRecovered += PostAmount;
                                        PostAmount := 0;
                                    end;

                                    //Recovery Principle

                                    AcctType := Accttype::Credit;
                                    TransType := Transtype::Repayment;
                                    LineNo := LineNo + 10000;

                                    if Principle > 0 then begin
                                        if RunBal > Principle then
                                            PostAmount := Principle
                                        else
                                            PostAmount := RunBal;

                                        if PostAmount > 0 then
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, 'RECSAV',
                                            Txt0002 + ' : ' + SavingsAccounts."No.", PostAmount * -1, Loans."Loan Account", Today, BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                        //Bills
                                        AcctType := Accttype::Credit;
                                        TransType := Transtype::Bills;
                                        LineNo := LineNo + 10000;
                                        if ProductFactory.Get(Loans."Loan Product Type") then BalAccNo := ProductFactory."Bill Account Paid";

                                        if PostAmount > 0 then
                                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, 'RECSAV',
                                            Txt0003, PostAmount * -1, Loans."Loan Account", Today, BalAccType,
                                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                                        BalAccNo := '';
                                        TotalRecovered += PostAmount;
                                        RunBal -= PostAmount;
                                    end;

                                    //Debit the Account
                                    AcctType := Accttype::Savings;
                                    TransType := Transtype::" ";
                                    LineNo := LineNo + 10000;

                                    if TotalRecovered > 0 then
                                        JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, 'RECSAV',
                                        Txt0004 + ' : ' + Loans."Loan No.", TotalRecovered, SavingsAccounts."No.", Today, BalAccType,
                                        BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, '', '', '', 0, '', 0);

                                end;
                                JournalPosting.CompletePosting(Jtemplate, JBatch);
                            until Loans.Next = 0;
                        end;
                    end;
                    LoanRecoveryLines.Posted := true;
                    LoanRecoveryLines.Modify;

                until LoanRecoveryLines.Next = 0;
            end;
            LoanRecoveryHeader1.Posted := true;
            LoanRecoveryHeader1.Modify;
        end;
        //Post
        //IF (TotalRecovered <> 0) OR (PostAmount <>0) THEN
        //JournalPosting.CompletePosting(Jtemplate,JBatch);
    end;


    procedure FulizaAutoRecovery(AccountNumber: Code[15])
    var
        Loans: Record Loans;
        CreditAccounts: Record "Credit Ledger Entry";
        SavingsAccounts: Record "Savings Accounts";
        RunBal: Decimal;
        Principle: Decimal;
        Interest: Decimal;
        PostAmount: Decimal;
        LineNo: Integer;
        ProductFactory: Record "Product Factory";
        TotalRecovered: Decimal;
        AcctType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        BalAccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee,Savings,Credit;
        TransType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,"Appraisal Due","Ledger Fee","Appraisal Paid","Pre-Earned Interest","Penalty Due","Penalty Paid";
        BalAccNo: Code[20];
        Dim1: Code[10];
        Dim2: Code[10];
        Txt0001: label 'Interest Recovery Auto from';
        Txt0002: label 'Principle Recovery Auto from ';
        Txt0003: label 'Bills Recoverd Auto';
        Txt0004: label 'Auto Recovery Loan No. ';
    begin
        Temp.Get(UserId);

        Jtemplate := Temp."Cashier Journal Template";
        JBatch := Temp."Cashier Journal Batch";

        JournalPosting.ClearJournalLines(Jtemplate, JBatch);

        SavingsAccounts.Reset;
        SavingsAccounts.SetRange("No.", AccountNumber);
        SavingsAccounts.SetFilter("Balance (LCY)", '>0');
        if SavingsAccounts.Find('-') then begin
            SavingsAccounts.CalcFields("Balance (LCY)", "Uncleared Cheques", "ATM Transactions", "Lien Placed");
            if ProductFactory.Get(SavingsAccounts."Product Type") then
                RunBal := SavingsAccounts."Balance (LCY)" - ProductFactory."Minimum Balance" - SavingsAccounts."Uncleared Cheques" - SavingsAccounts."Lien Placed" - SavingsAccounts."ATM Transactions";

            Loans.Reset;
            Loans.SetRange("Member No.", SavingsAccounts."Member No.");
            Loans.SetFilter("Outstanding Balance", '>0');
            // Specific loan pdts
            Loans.SetFilter("Loan Product Type", '=L12|L14|L15|L16|L18');
            Loans.SetFilter("Loans Category-SASRA", '%1|%2|%3', Loans."loans category-sasra"::Substandard, Loans."loans category-sasra"::Doubtful, Loans."loans category-sasra"::Loss);
            //Loans.SETFILTER("Loans Category-SASRA",'%1',Loans."Loans Category-SASRA"::Loss);
            if Loans.Find('-') then begin
                repeat
                    Dim1 := Loans."Global Dimension 1 Code";
                    Dim2 := Loans."Global Dimension 2 Code";
                    PostAmount := 0;
                    TotalRecovered := 0;

                    if RunBal > 0 then begin
                        Loans.CalcFields("Outstanding Balance", "Outstanding Bills", "Outstanding Interest");
                        if Loans."Recovery Mode" = Loans."recovery mode"::Salary then
                            Principle := Loans."Outstanding Bills" - Loans.Repayment else
                            Principle := Loans."Outstanding Bills";

                        if Principle > Loans."Outstanding Balance" then
                            Principle := Loans."Outstanding Balance";
                        if Loans."Recovery Mode" = Loans."recovery mode"::Salary then
                            Interest := Loans."Outstanding Interest" - (Loans."Outstanding Balance" * (Loans.Interest / 1200)) else
                            Interest := Loans."Outstanding Interest";

                        //Recover Interest
                        AcctType := Accttype::Credit;
                        TransType := Transtype::"Interest Paid";
                        LineNo := LineNo + 10000;

                        if Interest > 0 then begin
                            if RunBal > Interest then
                                PostAmount := Interest
                            else
                                PostAmount := RunBal;

                            if PostAmount > 0 then
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, 'AUTOREC',
                                Txt0001 + ' : ' + SavingsAccounts."No.", PostAmount * -1, Loans."Loan Account", Today, BalAccType,
                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                            RunBal -= PostAmount;
                            TotalRecovered += PostAmount;
                            PostAmount := 0;
                        end;

                        //Recovery Principle

                        AcctType := Accttype::Credit;
                        TransType := Transtype::Repayment;
                        LineNo := LineNo + 10000;

                        if Principle > 0 then begin
                            if RunBal > Principle then
                                PostAmount := Principle
                            else
                                PostAmount := RunBal;

                            if PostAmount > 0 then
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, 'AUTOREC',
                                Txt0002 + ' : ' + SavingsAccounts."No.", PostAmount * -1, Loans."Loan Account", Today, BalAccType,
                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                            //Bills
                            AcctType := Accttype::Credit;
                            TransType := Transtype::Bills;
                            LineNo := LineNo + 10000;
                            if ProductFactory.Get(Loans."Loan Product Type") then BalAccNo := ProductFactory."Bill Account Paid";

                            if PostAmount > 0 then
                                JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, 'AUTOREC',
                                Txt0003, PostAmount * -1, Loans."Loan Account", Today, BalAccType,
                                BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, Loans."Loan No.", '', '', 0, '', 0);

                            BalAccNo := '';
                            TotalRecovered += PostAmount;
                            RunBal -= PostAmount;
                        end;

                        //Debit the Account
                        AcctType := Accttype::Savings;
                        TransType := Transtype::" ";
                        LineNo := LineNo + 10000;

                        if TotalRecovered > 0 then
                            JournalPosting.PostJournal(Jtemplate, JBatch, LineNo, AcctType, 'AUTOREC',
                            Txt0004 + ' : ' + Loans."Loan No.", TotalRecovered, SavingsAccounts."No.", Today, BalAccType,
                            BalAccNo, Loans."Loan No.", Dim1, Dim2, TransType, '', '', '', 0, '', 0);

                    end;
                until Loans.Next = 0;
            end;
        end;
        //Post
        if (TotalRecovered <> 0) or (PostAmount <> 0) then
            JournalPosting.CompletePosting(Jtemplate, JBatch);
    end;
}

