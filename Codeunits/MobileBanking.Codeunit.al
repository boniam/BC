#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532025 MobileBanking
{
    // o


    trigger OnRun()
    var
        msisdn: Text[30];
        varBigInt: BigInteger;
    begin
        //MESSAGE(FORMAT(GetTransactionCharge('MSACCOWIT',4000,'TESTACC')));
        //msisdn := '254713076962'; //
        //MESSAGE(GetLoanQualifiedAmount(msisdn,'L17'));
        // msisdnt := '254713076962';
        //PostWithdrawals();
        //CallManualFunctions(4);
        //MESSAGE(WithdrawalCharge(100));
        //MESSAGE(GetDashboardData(msisdn,1));
        //MESSAGE(GetBalanceEnquiry(msisdnt,'A08'));
        //MESSAGE(GetLoanStatus(msisdn));
        //MESSAGE(GetDebitableAccounts(msisdnt));
        //MESSAGE(GetCreditableAccounts(msisdn));
        //MESSAGE(GetAllAccounts(msisdnt));
        //PostUtilityPayment();
        //MESSAGE (GetMinistatement('SA667912376','M01'));
        //MESSAGE(GetLoanStatus('254728316645'));
        //CallManualFunctions(9);
        /*PostDepositInsertToJournal(MPESATRANS1."Document No."
                      ,MPESATRANS1."Transaction Type"
                      ,MPESATRANS1.Description
                      ,MPESATRANS1."Transaction Date"
                      ,MPESATRANS1."Account No."
                      ,MPESATRANS1.Amount
                      ,MPESATRANS1."Key Word")));*/
        //PostDepositInsertToJournal('RGQ9G68DFBJK','.deposit contribution ','Payment received from JULIUS WAWERU 254704087455',TODAY ,'00002',100000,'000002');
        //InsertMsaccoOtherServices('814','SA667912376','+254713076962','Stop Cheque','0','0',CURRENTDATETIME);
        //MESSAGE(MsaccoLoanRepayment('L194834',1000,'801001480200','201701091547'));
        //MESSAGE(GetLoanStatus('254724526214') );
        //PostWithdrawals2();
        //MESSAGE(MSaccoNewRegistration());
        //PosttillPayment();
        //MESSAGE(GetAllAccounts(msisdnt));
        //MESSAGE(FORMAT(GetAccountBalance ('SA6679514')));

        //PostFundsTransfer();
        //MESSAGE(GetSmsPending(5));
        //MESSAGE (FORMAT(MsaccoWithdrawalRequest('SA667912376',220,'1','254713076962')));
        //MESSAGE(FORMAT(CallManualFunctions(2)));
        //MESSAGE(FORMAT(EVALUATE(VarBigInt, '+xxx')));
        //PostWithdrawals();
        //ATMCardLinking();
        //PostFundsTransfer();
        //ChequeBookRequests();
        //PostMobileLoanRepayments();
        //PostDeposits();
        //BlockATM();
        //MESSAGE(IPRSCheck);
        //MESSAGE(GetAccountInfo('SA667912376'));
        //VirtualRegistrations('0725622462','2309931','Felix Munene 2','Mnesh F 2',20210101D,'Miraa Farmer','Merian','M','Tigania','Meru','None','Shimo la Tewa','EE');
        //PostCoopDeposits;
        //PostFundsTransfer;
        //PostAirtimePurchase();
        //MsaccoLoanApplication('Tjuy7689','SA39111067',2000,'L17','Instant Loan',msisdn);
        //PostMLAINISHALoans();
        //MESSAGE(GetTransactionCharge('MSACCOUTL',1000,'SA667912376'));
        //MESSAGE(GetMobileLoans());
        // MESSAGE(GetLoanQualifiedAmount('254795219210','L17'));
        //Loancalculator('L17',5000,10);
        PostMobileLoanRepayments()
        //PostUtilityPayment()
        //PostDeposits()
        //MESSAGE(GetAccountName('0176'));

    end;

    var
        No: Text[30];
        saccoAccount: Record "Savings Accounts";
        BufferTable: Record "ATM Transactions";
        Loans: Record Loans;
        LoanBalance: Decimal;
        Member: Record "Savings Accounts";
        GenJournalLine: Record "Gen. Journal Line";
        GenBatches: Record "Gen. Journal Batch";
        GenLedgerSetup: Record "General Set-Up";
        LineNo: Integer;
        MPesaAccount: Code[50];
        MPesaCharges: Decimal;
        MPesaChargesAccount: Code[50];
        MPESAPaybill: Code[50];
        Charges: Record "Transaction Charges";
        TotalCharges: Decimal;
        TariffHeader: Record "Tiered Charges Lines";
        TariffDetails: Record "Tiered Charges Lines";
        TariffCharges: Decimal;
        AmountToCharge: Decimal;
        ATMTrans: Record "ATM Transactions";
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        Transtype: Text[30];
        description: Text[150];
        transdate: Date;
        account: Text[30];
        Amount: Integer;
        Accounttypes: Record "Product Factory";
        MiniBalance: Decimal;
        MpesaApplications: Record "M-SACCO Applications";
        i: Integer;
        plus: Text[30];
        smses: Record "M-SACCO SMS Messages";
        RunBal: Decimal;
        AccBalance: Decimal;
        source: Code[10];
        Lastenquiry: Integer;
        Venderdetails: Record "Savings Ledger Entry";
        minicount: Integer;
        Docno: Code[20];
        Msaccocharge: Decimal;
        Msaccoacc: Code[20];
        MsaccoTransactions: Record "M-SACCO Transactions";
        Exceciseduty: Decimal;
        exciseDutyRate: Integer;
        Interest: Decimal;
        LoanType: Record "Loan Charges";
        ATM: Codeunit "Post ATM Transactions";
        Loankeywords: Record "M-SACCO Paybill Keywords";
        TRAmount: Decimal;
        Sendsms: Codeunit SendSms;
        loanno: Code[20];
        LoanAppForm2: Record Loans;
        LoanAppForm: Record Loans;
        MPESATRANS1: Record "M-PESA Transactions";
        MPESATRANS: Record "M-PESA Transactions";
        POSTMPESATransactions: Codeunit "HR Leave Jnl Management";
        MpesaAppNo: Text;
        datelimit: Date;
        memberNumber: Text;
        ProdFac: Record "Product Factory";
        AcctNo: Code[50];
        maxLimit: Decimal;
        SharesAccount: Code[20];
        PostATMtrans: Codeunit "HR Leave Jnl.- Check Line";
        ExciseDutyGL: Text[50];
        UtilityPaymentsGL: Text[50];
        MsaccoServices: Record "M-SACCO Other Services";
        SaccoAccMemberNo: Text[30];
        LoanDed: Record Loans;
        TotSalarieies: Decimal;
        AverageSal: Decimal;
        QualifyingbeforeDed: Decimal;
        QualifyingAfterDed: Decimal;
        NoOfEntriesExisting: Integer;
        TotLoanDed: Decimal;
        TotSTOs: Decimal;
        Minimum: Decimal;
        Maximum: Decimal;
        CurrSal: array[3] of Decimal;
        PeriodStartDate: array[5] of Date;
        NoOfEntries: Integer;
        OutsInt: Decimal;
        GenSetUp: Record "General Set-Up";
        MSACCORegistrations: Record "M-SACCO Virtual Registrations";
        DepositsAccount: Code[20];
        SMSAlertsAccount: Text[30];
        MSACCOLoanApp: Record "M-SACCO Loans";
        SMSALERTS: Record "M-SACCO SMS Messages";
        POSTJOURNAL: Codeunit "Journal Posting";
        saccoAccountBOSA: Record "Savings Accounts";
        MpesaAppD: Record "M-SACCO Application Details";
        MApps: Record "M-SACCO Virtual Registrations";
        Accounts: Record "Savings Accounts";
        MsaccoGuarantors: Record "M-SACCO Guarantors";
        MsaccoLoans: Record "M-SACCO Loans";
        OptionsAccounts: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        OptionTransactionTypes: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        OptionSMS: Option "Membership Approval","Savings Approval","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Guarantors","Loan Posted","Loan defaulted","Salary Posted","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO;
        smsCharges: Decimal;
        MsaccoChargesSetup: Record "M-SACCO Account Setup";
        msisdnt: Text;
        DateExpression: Text[20];
        DashboardDataFilter: Date;
        SalBuffer: Record "Salary Lines";
        Continue: Boolean;
        DefaultedAmount: Decimal;
        monthlydeduction: Decimal;
        StandingOrders: Record "Standing Order Header";
        TotalDeductions: Decimal;
        OutstandingAmount: Decimal;
        CreditAccounts: Record "Credit Accounts";
        DocumentNo: Text[30];
        JTemplate: Text[50];
        JBatch: Text[50];
        ProdF: Record "Product Factory";
        keyworsmsa: Record "M-SACCO Paybill Keywords";
        Vendor: Record Vendor;
        DepositAccounts: Record "Savings Accounts";
        SharesAccounts: Record "Savings Accounts";
        Saccocharge: Decimal;
        Coreteccharge: Decimal;
        totalcharge12: Decimal;
        Saccogl: Code[20];
        LoanGuarantorsandSecurity: Record "Loan Guarantors and Security";
        amountg: Decimal;
        TieredChargesLines: Record "Tiered Charges Lines";
        rschedule: Record "Loan Repayment Schedule";
        branch: Code[20];
        LoansProcess: Codeunit "Loans Process";
        Amountguarnteed: Decimal;


    procedure GetBalanceEnquiry(PhoneNo: Text[30]; DocumentNo: Text[30]) Balance: Text[1000]
    var
        MsaccoChargesSetup: Record "M-SACCO Account Setup";
        i: Decimal;
        MemberNo: Text[30];
        memb: Record Members;
        savAcc: Record "Savings Accounts";
        commonAcc: Record "Savings Accounts";
    begin
        PhoneNo := '+' + PhoneNo;
        //------------------------------------------------------------------
        commonAcc.Reset;
        commonAcc.SetRange("Transactional Mobile No", PhoneNo);
        commonAcc.SetRange("Product Type", 'SAVINGS');
        if commonAcc.Find('-') then begin

            memb.Reset;
            //memb.SETRANGE(memb."MPESA Mobile No",PhoneNo);
            memb.SetRange(memb."No.", commonAcc."Member No.");
            if memb.Find('-') then begin

                // -- CHECK member STATUS --- //
                //    IF memb.Status<>memb.Status::Active THEN BEGIN
                //      Balance :='1|Inactive|'+ memb."MPESA Mobile No" +'|'+ memb."No." +'|'+memb.Name+'|~|0;';
                //      EXIT;
                //    END;
                //
                //    IF memb.Blocked<>memb.Blocked::" " THEN BEGIN
                //      Balance :='2|Blocked|'+ memb."MPESA Mobile No" +'|'+ memb."No." +'|'+memb.Name+'|~|0;';
                //      EXIT;
                //    END;

                if memb.Status <> memb.Status::Active then begin
                    Balance := '1|Inactive|Member is inactive;';
                    exit;
                end;

                if memb.Blocked <> memb.Blocked::" " then begin
                    Balance := '2|Blocked|Member is blocked;';
                    exit;
                end;
                // -- END CHECK member STATUS --- //




                // -- CHECK FOSA ORDINARY/SAVINGS ACC STATUS --- //
                savAcc.Reset;
                savAcc.SetRange("Member No.", memb."No.");
                savAcc.SetRange("Transactional Mobile No", memb."MPESA Mobile No");
                savAcc.SetRange("Product Type", 'SAVINGS');
                if savAcc.Find('-') then begin
                    if savAcc.Status <> savAcc.Status::Active then begin
                        Balance := '1|Inactive|FOSA Savings account is inactive;';
                        exit;
                    end;

                    if savAcc.Blocked <> savAcc.Blocked::" " then begin
                        Balance := '2|Blocked|FOSA Savings account is blocked;';
                        exit;
                    end;

                    // -- prevent duplicate balance requests
                    Venderdetails.Reset;
                    Venderdetails.SetRange(Venderdetails."Document No.", DocumentNo);
                    if Venderdetails.Find('-') then begin
                        Balance := '5|Duplicate Transaction|Duplicate transaction;';
                        exit;
                    end;
                    // -- end prevent duplicate balance requests




                    // ************************************************************
                    MemberNo := savAcc."Member No.";
                    AccBalance := GetAccountBalance(savAcc."No.");

                    // Get sms charges
                    smsCharges := 0;
                    Charges.Reset;
                    Charges.SetRange(Charges."Transaction Type", 'SMSALERTS');
                    if Charges.Find('-') then begin
                        smsCharges := Charges."Charge Amount";
                        ;
                    end;
                    //AccBalance:=AccBalance;

                    Docno := DocumentNo;

                    // Get Excise duty G/L
                    ExciseDutyGL := GetExciseDutyGL();

                    // Get Balance Enquiry G/L and Charge Amount
                    Charges.Reset;
                    Charges.SetRange(Charges."Transaction Type", 'MSACCOBAL');
                    if Charges.Find('-') then begin
                        Charges.TestField(Charges."G/L Account");
                        MPesaCharges := Charges."Charge Amount";
                        MPesaChargesAccount := Charges."G/L Account";
                    end;



                    // Get Coretec Vendor Account and Charge Amount
                    // Msaccocharge :=10;
                    MsaccoChargesSetup.Reset;
                    MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
                    if MsaccoChargesSetup.Find('-') then begin
                        MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                        Msaccocharge := MsaccoChargesSetup.ChargeAmount / 2;
                        Msaccoacc := MsaccoChargesSetup."Vendor No";
                    end;

                    TotalCharges := MPesaCharges + Msaccocharge;

                    if (AccBalance > (TotalCharges + smsCharges)) then begin


                        //start posting
                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                        GenJournalLine.SetRange("Journal Batch Name", 'MSBAL-OL');
                        GenJournalLine.DeleteAll;

                        // Cr Msacco Charges (Sacco G/L Account)
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::"G/L Account", Docno, 'MSacco Balance Charges', (MPesaCharges - Exceciseduty) * -1
                        , MPesaChargesAccount, Today, Optionsaccounts::"G/L Account", '', '', savAcc."Global Dimension 1 Code", savAcc."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                        // Cr Coretec Vendor with Msacco Charge
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::Vendor, Docno, 'MSacco Balance Charges', Msaccocharge * -1
                        , Msaccoacc, Today, Optionsaccounts::"G/L Account", '', savAcc."No.", savAcc."Global Dimension 1 Code", savAcc."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                        //Dr Member Total Charges
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::Savings, Docno, 'MSacco Balance Charges', TotalCharges - Exceciseduty
                        , savAcc."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO BAL', savAcc."Global Dimension 1 Code", savAcc."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                        //Dr Member Exercise Duty
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::Savings, Docno, 'Exercise Duty', Exceciseduty
                        , savAcc."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO BAL', savAcc."Global Dimension 1 Code", savAcc."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                        //Cr Exercise Duty
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::"G/L Account", Docno, 'Exercise Duty', Exceciseduty * -1
                        , ExciseDutyGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO BAL', savAcc."Global Dimension 1 Code", savAcc."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                        POSTJOURNAL.LinesCompletePosting('MSACCO', 'MSBAL-OL');
                        AccBalance := GetAccountBalance(savAcc."No.");




                        Balance := '';

                        // FOSA SAVINGS ACCOUNT BALANCE
                        saccoAccount.Reset;
                        saccoAccount.SetRange(saccoAccount."Member No.", MemberNo);
                        saccoAccount.SetRange(saccoAccount.Status, saccoAccount.Status::Active);
                        saccoAccount.SetRange(saccoAccount."Product Type", 'SAVINGS');
                        if saccoAccount.Find('-') then begin
                            Balance := Balance + saccoAccount."Product Name" + ' a/c Bal:' + Format(GetAccountBalance(saccoAccount."No.")) + ',';
                            //          Balance := '0|Success|'+ saccoAccount."Transactional Mobile No" +'|'+ saccoAccount."No."+'|'+ saccoAccount.Name
                            //                              +'|'+ saccoAccount."Product Type" +'|'+ FORMAT(GetAccountBalance(saccoAccount."No.")) +';';
                        end;

                        // OTHER ACCOUNT BALANCES
                        saccoAccount.Reset;
                        saccoAccount.SetRange(saccoAccount."Member No.", MemberNo);
                        saccoAccount.SetRange(saccoAccount.Status, saccoAccount.Status::Active);
                        saccoAccount.SetFilter(saccoAccount."Product Type", '<>%1', 'SAVINGS');
                        saccoAccount.SetFilter(saccoAccount."Product Category", '<>%1', saccoAccount."product category"::"Registration Fee");
                        if saccoAccount.Find('-') then begin
                            repeat
                                saccoAccount.CalcFields(saccoAccount."Balance (LCY)");
                                Balance := Balance + saccoAccount."Product Name" + ' a/c Bal:' + Format(saccoAccount."Balance (LCY)") + ' ';
                            //            Balance := Balance +'0|Success|'+ saccoAccount."Transactional Mobile No" +'|'+ saccoAccount."No."+'|'+ saccoAccount.Name
                            //                              +'|'+ saccoAccount."Product Type" +'|'+ FORMAT(GetAccountBalance(saccoAccount."No.")) +';';
                            until saccoAccount.Next = 0;
                        end;

                        if Balance <> '' then begin
                            Balance := '0|Success|' + Balance + ';';
                        end else begin
                            Balance := '0|Success|No balance!;';
                        end;


                        MsaccoTransactions.Reset;
                        if MsaccoTransactions.Find('+') then begin
                            i := MsaccoTransactions."Entry No";
                        end;
                        i := i + 1;
                        MsaccoTransactions.Init;
                        MsaccoTransactions."Entry No" := i;
                        MsaccoTransactions."Document No." := Docno;
                        MsaccoTransactions."Transaction Date" := Today;
                        MsaccoTransactions."Transaction Time" := Time;
                        MsaccoTransactions."Transaction Type" := MsaccoTransactions."transaction type"::Balance;
                        MsaccoTransactions.Description := 'MSacco Balance Charges';
                        MsaccoTransactions."Account No." := savAcc."No.";
                        MsaccoTransactions.Amount := Msaccocharge;
                        MsaccoTransactions.Posted := true;
                        MsaccoTransactions.Insert(true);


                    end else begin
                        Balance := '6|Insufficient funds|Insufficient funds in FOSA savings account;';
                    end;
                    // ************************************************************


                end else begin
                    Balance := '3|Savings Acc. Not Found|Savings Account Not Found;';
                    exit;
                end;
                // -- END CHECK FOSA ORDINARY/SAVINGS ACC STATUS --- //

            end else begin
                Balance := '4|Member Acc. Not Found|Member Account Not Found;';
            end;
        end else begin
            Balance := '1|Missing Acc|missing common account;';
        end;





        // -----------------------------------------------------------------
        // -----------------------------------------------------------------
        // -----------------------------------------------------------------
        /*
          //PhoneNo := '+'+ PhoneNo;
          saccoAccount.RESET;
          saccoAccount.SETRANGE(saccoAccount."Transactional Mobile No",PhoneNo);
          IF saccoAccount.FIND('-') THEN BEGIN
        
            //  MESSAGE('found'+ saccoAccount."No.");
        
            AccBalance:= GetAccountBalance(saccoAccount."No.");
            Docno:=DocumentNo;
        
            MemberNo := saccoAccount."Member No.";
        
            // Get Excise duty G/L
            ExciseDutyGL := GetExciseDutyGL();
        
            // Get Balance Enquiry G/L and Charge Amount
            Charges.RESET;
            Charges.SETRANGE(Charges."Transaction Type",'MSACCOBAL');
            IF Charges.FIND('-') THEN BEGIN
              Charges.TESTFIELD(Charges."G/L Account");
              MPesaCharges:=Charges."Charge Amount";
              MPesaChargesAccount:=Charges."G/L Account";
            END;
        
            // Get Coretec Vendor Account and Charge Amount
            // Msaccocharge :=10;
            MsaccoChargesSetup.RESET;
            MsaccoChargesSetup.SETRANGE(MsaccoChargesSetup."Account Type",'CORETEC');
            IF MsaccoChargesSetup.FIND('-') THEN BEGIN
              MsaccoChargesSetup.TESTFIELD(MsaccoChargesSetup."Vendor No");
              Msaccocharge := MsaccoChargesSetup.ChargeAmount;
              Msaccoacc:= MsaccoChargesSetup."Vendor No";
            END;
        
            TotalCharges:= MPesaCharges + Msaccocharge;
        
            IF (AccBalance > TotalCharges  ) THEN BEGIN
        
              //start posting
              GenJournalLine.RESET;
              GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
              GenJournalLine.SETRANGE("Journal Batch Name",'MSBAL-OL');
              GenJournalLine.DELETEALL;
        
              // Cr Msacco Charges (Sacco G/L Account)
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::"G/L Account",Docno,'MSacco Balance Charges', (MPesaCharges -Exceciseduty) *-1
              ,MPesaChargesAccount,TODAY,OptionsAccounts::"G/L Account",'','',saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              // Cr Coretec Vendor with Msacco Charge
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::Vendor,Docno,'MSacco Balance Charges', Msaccocharge*-1
              ,Msaccoacc,TODAY,OptionsAccounts::"G/L Account",'',saccoAccount."No.",saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
        
              //Dr Member Total Charges
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::Savings,Docno,'MSacco Balance Charges', TotalCharges - Exceciseduty
              ,saccoAccount."No.",TODAY,OptionsAccounts::"G/L Account",'','MSACCO BAL',saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              //Dr Member Exercise Duty
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::Savings,Docno,'Exercise Duty', Exceciseduty
              ,saccoAccount."No.",TODAY,OptionsAccounts::"G/L Account",'','MSACCO BAL',saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              //Cr Exercise Duty
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::"G/L Account",Docno,'Exercise Duty', Exceciseduty*-1
              ,ExciseDutyGL,TODAY,OptionsAccounts::"G/L Account",'','MSACCO BAL',saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              POSTJOURNAL.LinesCompletePosting('MSACCO','MSBAL-OL');
              AccBalance:= GetAccountBalance(saccoAccount."No.");
        
        
        
        
              Balance:='Your ';
        
        
              //saccoAccount.SETFILTER(saccoAccount."Product Category",'<>%1',saccoAccount."Product Category"::"Registration Fee");
        
              // PRIME ACCOUNT BALANCE
              saccoAccount.RESET;
              saccoAccount.SETRANGE(saccoAccount."Member No.",MemberNo);
              saccoAccount.SETRANGE(saccoAccount.Status, saccoAccount.Status::Active);
              saccoAccount.SETRANGE(saccoAccount."Product Type",'801');
              IF saccoAccount.FIND('-') THEN BEGIN
                Balance := Balance + saccoAccount."Product Name" + ' a/c Bal '+':'+ FORMAT(GetAccountBalance(saccoAccount."No.")) +',';
              END;
        
              // OTHER ACCOUNT BALANCES
        
              saccoAccount.RESET;
              saccoAccount.SETRANGE(saccoAccount."Member No.",MemberNo);
              saccoAccount.SETRANGE(saccoAccount.Status, saccoAccount.Status::Active);
              saccoAccount.SETFILTER(saccoAccount."Product Type",'<>%1','801');
              saccoAccount.SETFILTER(saccoAccount."Product Category",'<>%1',saccoAccount."Product Category"::"Registration Fee");
              IF saccoAccount.FIND('-') THEN BEGIN
                REPEAT
                  saccoAccount.CALCFIELDS(saccoAccount."Balance (LCY)");
                  Balance := Balance + saccoAccount."Product Name" + ' a/c Bal '+':'+ FORMAT(saccoAccount."Balance (LCY)")+' ';
                UNTIL saccoAccount.NEXT = 0;
              END;
        
            END;  // END OF BALANCE ENQUIRY MESSAGE
        
            MsaccoTransactions.RESET;
            IF MsaccoTransactions.FIND('+') THEN BEGIN
            i := MsaccoTransactions."Entry No";
            END;
        
            i := i+1;
            MsaccoTransactions.INIT;
            MsaccoTransactions."Entry No" := i;
            MsaccoTransactions."Document No.":= Docno;
            MsaccoTransactions.Description:='MSacco Balance Charges';
            MsaccoTransactions."Transaction Date":=TODAY;
            MsaccoTransactions."Account No." := saccoAccount."No.";
            MsaccoTransactions.Amount:=Msaccocharge;
            MsaccoTransactions.Posted:=TRUE;
            MsaccoTransactions."Transaction Type":=MsaccoTransactions."Transaction Type"::Balance;
            MsaccoTransactions."Transaction Time":=TIME;
            MsaccoTransactions.INSERT(TRUE);
        
          END;
        */

    end;


    procedure GetAccountBalanceEnquiry(PhoneNo: Text[30]; AccountNum: Text[20]; DocumentNo: Text[30]) Balance: Text[1000]
    var
        MsaccoChargesSetup: Record "M-SACCO Account Setup";
        i: Decimal;
        MemberNo: Text[30];
        memb: Record Members;
        savAcc: Record "Savings Accounts";
        commonAcc: Record "Savings Accounts";
    begin
        PhoneNo := '+' + PhoneNo;
        //------------------------------------------------------------------
        Balance := '';

        commonAcc.Reset;
        commonAcc.SetRange("Transactional Mobile No", PhoneNo);
        commonAcc.SetRange(commonAcc."No.", AccountNum);
        if commonAcc.Find('-') then begin

            // -- CHECK FOSA ACC STATUS --- //
            if commonAcc.Status <> commonAcc.Status::Active then begin
                Balance := '1|Inactive|FOSA account is inactive;';
                exit;
            end;

            if commonAcc.Blocked <> commonAcc.Blocked::" " then begin
                Balance := '2|Blocked|FOSA account is blocked;';
                exit;
            end;
            // -- CHECK FOSA ACC STATUS --- //


            memb.Reset;
            memb.SetRange(memb."No.", commonAcc."Member No.");
            if memb.Find('-') then begin

                // -- CHECK member STATUS --- //
                if memb.Status <> memb.Status::Active then begin
                    Balance := '1|Inactive|Member is inactive;';
                    exit;
                end;

                if memb.Blocked <> memb.Blocked::" " then begin
                    Balance := '2|Blocked|Member is blocked;';
                    exit;
                end;
                // -- END CHECK member STATUS --- //




                // -- CHECK FOSA ORDINARY/SAVINGS ACC STATUS --- //
                //      savAcc.RESET;
                //      savAcc.SETRANGE("Member No.",memb."No.");
                //      savAcc.SETRANGE("Transactional Mobile No",memb."MPESA Mobile No");
                //      savAcc.SETRANGE("Product Type",'SAVINGS');
                //      IF savAcc.FIND('-') THEN BEGIN

                //
                //        IF commonAcc.Status<>commonAcc.Status::Active THEN BEGIN
                //          Balance :='1|Inactive|FOSA Savings account is inactive;';
                //          EXIT;
                //        END;
                //
                //        IF commonAcc.Blocked<>commonAcc.Blocked::" " THEN BEGIN
                //          Balance :='2|Blocked|FOSA Savings account is blocked;';
                //          EXIT;
                //        END;

                // -- prevent duplicate balance requests
                Venderdetails.Reset;
                Venderdetails.SetRange(Venderdetails."Document No.", DocumentNo);
                if Venderdetails.Find('-') then begin
                    Balance := '5|Duplicate Transaction|Duplicate transaction;';
                    exit;
                end;
                // -- end prevent duplicate balance requests




                // ************************************************************
                MemberNo := commonAcc."Member No.";
                AccBalance := GetAccountBalance(AccountNum);

                // Get sms charges
                smsCharges := 0;
                Charges.Reset;
                Charges.SetRange(Charges."Transaction Type", 'SMSALERTS');
                if Charges.Find('-') then begin
                    smsCharges := Charges."Charge Amount";
                    ;
                end;
                //AccBalance:=AccBalance;

                Docno := DocumentNo;

                // Get Excise duty G/L
                ExciseDutyGL := GetExciseDutyGL();

                // Get Balance Enquiry G/L and Charge Amount
                Charges.Reset;
                Charges.SetRange(Charges."Transaction Type", 'MSACCOBAL');
                if Charges.Find('-') then begin
                    Charges.TestField(Charges."G/L Account");
                    MPesaCharges := Charges."Charge Amount";
                    MPesaChargesAccount := Charges."G/L Account";
                end;



                // Get Coretec Vendor Account and Charge Amount
                // Msaccocharge :=10;
                MsaccoChargesSetup.Reset;
                MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
                if MsaccoChargesSetup.Find('-') then begin
                    MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                    Msaccocharge := MsaccoChargesSetup.ChargeAmount / 2;
                    Msaccoacc := MsaccoChargesSetup."Vendor No";
                end;

                TotalCharges := MPesaCharges + Msaccocharge;

                if (AccBalance > (TotalCharges + smsCharges)) then begin


                    //start posting
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                    GenJournalLine.SetRange("Journal Batch Name", 'MSBAL-OL');
                    GenJournalLine.DeleteAll;

                    // Cr Msacco Charges (Sacco G/L Account)
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::"G/L Account", Docno
                    , 'MSacco Balance Charges', (MPesaCharges - Exceciseduty) * -1
                    , MPesaChargesAccount, Today, Optionsaccounts::"G/L Account", '', ''
                    , commonAcc."Global Dimension 1 Code", commonAcc."Global Dimension 2 Code", Optiontransactiontypes::" "
                    , '', '', '', 0, '', 0);

                    // Cr Coretec Vendor with Msacco Charge
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::Vendor, Docno
                    , 'MSacco Balance Charges', Msaccocharge * -1
                    , Msaccoacc, Today, Optionsaccounts::"G/L Account", '', commonAcc."No."
                    , commonAcc."Global Dimension 1 Code", commonAcc."Global Dimension 2 Code", Optiontransactiontypes::" "
                    , '', '', '', 0, '', 0);

                    //Dr Member Total Charges
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::Savings, Docno
                    , 'MSacco Balance Charges', TotalCharges - Exceciseduty
                    , commonAcc."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO BAL'
                    , commonAcc."Global Dimension 1 Code", commonAcc."Global Dimension 2 Code", Optiontransactiontypes::" "
                    , '', '', '', 0, '', 0);

                    //Dr Member Exercise Duty
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::Savings, Docno
                    , 'Exercise Duty', Exceciseduty
                    , commonAcc."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO BAL'
                    , commonAcc."Global Dimension 1 Code", commonAcc."Global Dimension 2 Code", Optiontransactiontypes::" "
                    , '', '', '', 0, '', 0);

                    //Cr Exercise Duty
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo, Optionsaccounts::"G/L Account", Docno
                    , 'Exercise Duty', Exceciseduty * -1
                    , ExciseDutyGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO BAL'
                    , commonAcc."Global Dimension 1 Code", commonAcc."Global Dimension 2 Code", Optiontransactiontypes::" "
                    , '', '', '', 0, '', 0);

                    POSTJOURNAL.LinesCompletePosting('MSACCO', 'MSBAL-OL');
                    AccBalance := GetAccountBalance(commonAcc."No.");




                    Balance := '';

                    // FOSA SAVINGS ACCOUNT BALANCE
                    saccoAccount.Reset;
                    saccoAccount.SetRange(saccoAccount."No.", commonAcc."No.");
                    saccoAccount.SetRange(saccoAccount."Member No.", MemberNo);
                    saccoAccount.SetRange(saccoAccount.Status, saccoAccount.Status::Active);
                    if saccoAccount.Find('-') then begin
                        Balance := Balance + saccoAccount."Product Name" + ' a/c Bal:' + Format(GetAccountBalance(saccoAccount."No.")) + ',';
                    end;

                    // OTHER ACCOUNT BALANCES
                    saccoAccount.Reset;
                    saccoAccount.SetRange(saccoAccount."Member No.", MemberNo);
                    saccoAccount.SetRange(saccoAccount.Status, saccoAccount.Status::Active);
                    saccoAccount.SetFilter(saccoAccount."No.", '<>%1', commonAcc."No.");
                    saccoAccount.SetFilter(saccoAccount."Product Category", '<>%1', saccoAccount."product category"::"Registration Fee");
                    if saccoAccount.Find('-') then begin
                        repeat
                            saccoAccount.CalcFields(saccoAccount."Balance (LCY)");
                            Balance := Balance + saccoAccount."Product Name" + ' a/c Bal:' + Format(saccoAccount."Balance (LCY)") + ' ';
                        until saccoAccount.Next = 0;
                    end;

                    if Balance <> '' then begin
                        Balance := '0|Success|' + Balance + ';';
                    end else begin
                        Balance := '0|Success|No balance!;';
                    end;


                    MsaccoTransactions.Reset;
                    if MsaccoTransactions.Find('+') then begin
                        i := MsaccoTransactions."Entry No";
                    end;
                    i := i + 1;
                    MsaccoTransactions.Init;
                    MsaccoTransactions."Entry No" := i;
                    MsaccoTransactions."Document No." := Docno;
                    MsaccoTransactions."Transaction Date" := Today;
                    MsaccoTransactions."Transaction Time" := Time;
                    MsaccoTransactions."Transaction Type" := MsaccoTransactions."transaction type"::Balance;
                    MsaccoTransactions.Description := 'MSACCO Bal. Enq. charges';
                    MsaccoTransactions."Account No." := commonAcc."No.";
                    MsaccoTransactions.Amount := Msaccocharge;
                    MsaccoTransactions.Posted := true;
                    MsaccoTransactions.Insert(true);


                end else begin
                    Balance := '6|Insufficient funds|Insufficient funds for task;';
                end;
                // ************************************************************


                //      END ELSE BEGIN
                //        Balance :='3|Savings Acc. Not Found|Savings Account Not Found;';
                //        EXIT;
                //      END;
                // -- END CHECK FOSA ORDINARY/SAVINGS ACC STATUS --- //

            end else begin
                Balance := '4|Member Acc. Not Found|Member Account Not Found;';
            end;
        end else begin
            Balance := '1|Missing Acc|missing common account;';
        end;





        // -----------------------------------------------------------------
        // -----------------------------------------------------------------
        // -----------------------------------------------------------------
        /*
          //PhoneNo := '+'+ PhoneNo;
          saccoAccount.RESET;
          saccoAccount.SETRANGE(saccoAccount."Transactional Mobile No",PhoneNo);
          IF saccoAccount.FIND('-') THEN BEGIN
        
            //  MESSAGE('found'+ saccoAccount."No.");
        
            AccBalance:= GetAccountBalance(saccoAccount."No.");
            Docno:=DocumentNo;
        
            MemberNo := saccoAccount."Member No.";
        
            // Get Excise duty G/L
            ExciseDutyGL := GetExciseDutyGL();
        
            // Get Balance Enquiry G/L and Charge Amount
            Charges.RESET;
            Charges.SETRANGE(Charges."Transaction Type",'MSACCOBAL');
            IF Charges.FIND('-') THEN BEGIN
              Charges.TESTFIELD(Charges."G/L Account");
              MPesaCharges:=Charges."Charge Amount";
              MPesaChargesAccount:=Charges."G/L Account";
            END;
        
            // Get Coretec Vendor Account and Charge Amount
            // Msaccocharge :=10;
            MsaccoChargesSetup.RESET;
            MsaccoChargesSetup.SETRANGE(MsaccoChargesSetup."Account Type",'CORETEC');
            IF MsaccoChargesSetup.FIND('-') THEN BEGIN
              MsaccoChargesSetup.TESTFIELD(MsaccoChargesSetup."Vendor No");
              Msaccocharge := MsaccoChargesSetup.ChargeAmount;
              Msaccoacc:= MsaccoChargesSetup."Vendor No";
            END;
        
            TotalCharges:= MPesaCharges + Msaccocharge;
        
            IF (AccBalance > TotalCharges  ) THEN BEGIN
        
              //start posting
              GenJournalLine.RESET;
              GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
              GenJournalLine.SETRANGE("Journal Batch Name",'MSBAL-OL');
              GenJournalLine.DELETEALL;
        
              // Cr Msacco Charges (Sacco G/L Account)
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::"G/L Account",Docno,'MSacco Balance Charges', (MPesaCharges -Exceciseduty) *-1
              ,MPesaChargesAccount,TODAY,OptionsAccounts::"G/L Account",'','',saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              // Cr Coretec Vendor with Msacco Charge
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::Vendor,Docno,'MSacco Balance Charges', Msaccocharge*-1
              ,Msaccoacc,TODAY,OptionsAccounts::"G/L Account",'',saccoAccount."No.",saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
        
              //Dr Member Total Charges
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::Savings,Docno,'MSacco Balance Charges', TotalCharges - Exceciseduty
              ,saccoAccount."No.",TODAY,OptionsAccounts::"G/L Account",'','MSACCO BAL',saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              //Dr Member Exercise Duty
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::Savings,Docno,'Exercise Duty', Exceciseduty
              ,saccoAccount."No.",TODAY,OptionsAccounts::"G/L Account",'','MSACCO BAL',saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              //Cr Exercise Duty
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::"G/L Account",Docno,'Exercise Duty', Exceciseduty*-1
              ,ExciseDutyGL,TODAY,OptionsAccounts::"G/L Account",'','MSACCO BAL',saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              POSTJOURNAL.LinesCompletePosting('MSACCO','MSBAL-OL');
              AccBalance:= GetAccountBalance(saccoAccount."No.");
        
        
        
        
              Balance:='Your ';
        
        
              //saccoAccount.SETFILTER(saccoAccount."Product Category",'<>%1',saccoAccount."Product Category"::"Registration Fee");
        
              // PRIME ACCOUNT BALANCE
              saccoAccount.RESET;
              saccoAccount.SETRANGE(saccoAccount."Member No.",MemberNo);
              saccoAccount.SETRANGE(saccoAccount.Status, saccoAccount.Status::Active);
              saccoAccount.SETRANGE(saccoAccount."Product Type",'801');
              IF saccoAccount.FIND('-') THEN BEGIN
                Balance := Balance + saccoAccount."Product Name" + ' a/c Bal '+':'+ FORMAT(GetAccountBalance(saccoAccount."No.")) +',';
              END;
        
              // OTHER ACCOUNT BALANCES
        
              saccoAccount.RESET;
              saccoAccount.SETRANGE(saccoAccount."Member No.",MemberNo);
              saccoAccount.SETRANGE(saccoAccount.Status, saccoAccount.Status::Active);
              saccoAccount.SETFILTER(saccoAccount."Product Type",'<>%1','801');
              saccoAccount.SETFILTER(saccoAccount."Product Category",'<>%1',saccoAccount."Product Category"::"Registration Fee");
              IF saccoAccount.FIND('-') THEN BEGIN
                REPEAT
                  saccoAccount.CALCFIELDS(saccoAccount."Balance (LCY)");
                  Balance := Balance + saccoAccount."Product Name" + ' a/c Bal '+':'+ FORMAT(saccoAccount."Balance (LCY)")+' ';
                UNTIL saccoAccount.NEXT = 0;
              END;
        
            END;  // END OF BALANCE ENQUIRY MESSAGE
        
            MsaccoTransactions.RESET;
            IF MsaccoTransactions.FIND('+') THEN BEGIN
            i := MsaccoTransactions."Entry No";
            END;
        
            i := i+1;
            MsaccoTransactions.INIT;
            MsaccoTransactions."Entry No" := i;
            MsaccoTransactions."Document No.":= Docno;
            MsaccoTransactions.Description:='MSacco Balance Charges';
            MsaccoTransactions."Transaction Date":=TODAY;
            MsaccoTransactions."Account No." := saccoAccount."No.";
            MsaccoTransactions.Amount:=Msaccocharge;
            MsaccoTransactions.Posted:=TRUE;
            MsaccoTransactions."Transaction Type":=MsaccoTransactions."Transaction Type"::Balance;
            MsaccoTransactions."Transaction Time":=TIME;
            MsaccoTransactions.INSERT(TRUE);
        
          END;
        */

    end;

    local procedure Ref_GetAccountBalanceEnquiry(PhoneNo: Text[30]; AccountNum: Text[20]; DocumentNo: Text[30]) Balance: Text
    var
        MsaccoChargesSetup: Record "M-SACCO Account Setup";
        i: Decimal;
        MemberNo: Text[30];
    begin
        /*
          PhoneNo := '+'+ PhoneNo;
        
          Balance:='';
          saccoAccount.RESET;
          saccoAccount.SETRANGE(saccoAccount."Transactional Mobile No",PhoneNo);
          saccoAccount.SETRANGE(saccoAccount."No.",AccountNum);
          IF saccoAccount.FIND('-') THEN BEGIN
        
            Docno:=DocumentNo;
        
            // -- CHECK ACCOUNT STATUS --- //
            IF saccoAccount.Status<>saccoAccount.Status::Active THEN BEGIN
              Balance := saccoAccount."No." +'|'+saccoAccount.Name+'|Ordinary|0|Inactive Account|1';
              EXIT;
            END;
        
            IF saccoAccount.Blocked<>saccoAccount.Blocked::" " THEN BEGIN
              Balance := saccoAccount."No." +'|'+saccoAccount.Name+'|Ordinary|0|Blocked Account|1';
              EXIT;
            END;
            // -- END CHECK ACCOUNT STATUS --- //
        
            // -- prevent duplicate balance requests
            Venderdetails.RESET;
            Venderdetails.SETRANGE(Venderdetails."Document No.",DocumentNo);
            IF Venderdetails.FIND('-') THEN BEGIN
              Balance := saccoAccount."No."+'|'+ saccoAccount.Name+'|Ordinary|0|Duplicate Transaction|2;';
              EXIT;
            END;
            // -- end prevent duplicate balance requests
        
        
        
        
            AccBalance:= GetAccountBalance(saccoAccount."No.");
        
        
            MemberNo := saccoAccount."Member No.";
        
            // Get Excise duty G/L
            ExciseDutyGL := GetExciseDutyGL();
        
        
            //// Get Balance Enquiry G/L and Charge Amount
            TransactionTypes.RESET;
            TransactionTypes.SETRANGE(Type, TransactionTypes.Type::"Msacco Balance Enquiry");
            //TransactionTypes.SETRANGE("Product Type",'502');
            IF TransactionTypes.FIND('-') THEN BEGIN
              Charges.RESET;
              Charges.SETRANGE(Charges."Transaction Type",TransactionTypes.Code);
              IF Charges.FIND('-') THEN BEGIN
                Charges.TESTFIELD(Charges."G/L Account");
                MPesaCharges:=Charges."Charge Amount";
                MPesaChargesAccount:=Charges."G/L Account";
              END;
            END;
            //// Get Coretec Vendor Account and Charge Amount
        
        
            //Msaccocharge :=10;
            MsaccoChargesSetup.RESET;
            MsaccoChargesSetup.SETRANGE(MsaccoChargesSetup."Account Type",'CORETEC');
            IF MsaccoChargesSetup.FIND('-') THEN BEGIN
              MsaccoChargesSetup.TESTFIELD(MsaccoChargesSetup."Vendor No");
              Msaccocharge := MsaccoChargesSetup.ChargeAmount;
              Msaccoacc:= MsaccoChargesSetup."Vendor No";
            END;
        
            TotalCharges:= MPesaCharges + Msaccocharge;
            IF (AccBalance > TotalCharges) THEN BEGIN
        
              //start posting
              GenJournalLine.RESET;
              GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
              GenJournalLine.SETRANGE("Journal Batch Name",'MSBAL-OL');
              GenJournalLine.DELETEALL;
        
              // Cr Msacco Charges (Sacco G/L Account)
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::"G/L Account",Docno
                ,'MSACCO balance charges', (MPesaCharges -Exceciseduty) *-1
                ,MPesaChargesAccount,TODAY,OptionsAccounts::"G/L Account",'',''
                ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              // Cr Coretec Vendor with Msacco Charge
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::Vendor,Docno
                ,'MSACCO balance charges', Msaccocharge*-1
                ,Msaccoacc,TODAY,OptionsAccounts::"G/L Account",'',saccoAccount."No."
                ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
        
              //Dr Member Total Charges
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::Savings,Docno
                ,'MSACCO balance charges', TotalCharges - Exceciseduty
                ,saccoAccount."No.",TODAY,OptionsAccounts::"G/L Account",'','MSACCO BAL'
                ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              //Dr Member Exercise Duty
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::Savings,Docno
                ,'MSACCO balance excise duty', Exceciseduty
                ,saccoAccount."No.",TODAY,OptionsAccounts::"G/L Account",'','MSACCO BAL'
                ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
              //Cr Exercise Duty
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSBAL-OL',LineNo,OptionsAccounts::"G/L Account",Docno
                ,'MSACCO balance excise duty', Exceciseduty*-1
                ,ExciseDutyGL,TODAY,OptionsAccounts::"G/L Account",'','MSACCO BAL'
                ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
        
        
        
              POSTJOURNAL.LinesCompletePosting('MSACCO','MSBAL-OL');
        
              AccBalance:= GetAccountBalance(saccoAccount."No.");
        
        
        
              // SELECTED ACCOUNT BALANCE
              saccoAccount.RESET;
              saccoAccount.SETRANGE(saccoAccount."Member No.",MemberNo);
              saccoAccount.SETRANGE(saccoAccount."No.",AccountNum);// selected account
              saccoAccount.SETRANGE(saccoAccount.Status, saccoAccount.Status::Active);
              //saccoAccount.SETRANGE(saccoAccount."Product Type",'502'); // selected account
              IF saccoAccount.FIND('-') THEN BEGIN
                MemberNo := saccoAccount."Member No.";
                //Balance := Balance + saccoAccount."Product Name" + ' a/c Bal '+':'+ FORMAT(GetAccountBalance(saccoAccount."No.")) +',';
                Balance := Balance
                            + saccoAccount."No."
                            +'|'+ saccoAccount."Product Name"
                            +'|'+ saccoAccount."Product Type"
                            +'|'+ FORMAT(GetAccountBalance(saccoAccount."No."))
                            +'|Success|0;';
              END;
        
              // OTHER ACCOUNT BALANCES
              saccoAccount.RESET;
              saccoAccount.SETRANGE(saccoAccount."Member No.",MemberNo);
              saccoAccount.SETRANGE(saccoAccount.Status, saccoAccount.Status::Active);
              //saccoAccount.SETFILTER(saccoAccount."Product Type",'<>%1','502');
              saccoAccount.SETFILTER(saccoAccount."No.",'<>%1',AccountNum); // exclude selected account
              saccoAccount.SETFILTER(saccoAccount."Product Category",'<>%1',saccoAccount."Product Category"::"Registration Fee");
              IF saccoAccount.FIND('-') THEN BEGIN
                REPEAT
                  saccoAccount.CALCFIELDS(saccoAccount."Balance (LCY)");
                  //Balance := Balance + saccoAccount."Product Name" + ' a/c Bal '+':'+ FORMAT(saccoAccount."Balance (LCY)")+' ';
                  Balance := Balance
                            + saccoAccount."No."
                            +'|'+ saccoAccount."Product Name"
                            +'|'+ saccoAccount."Product Type"
                            +'|'+ FORMAT(saccoAccount."Balance (LCY)")
                            +'|Success|0;';
                UNTIL saccoAccount.NEXT = 0;
              END;
        
              //Loan Balances
              CreditAccounts.RESET;
              CreditAccounts.SETRANGE(CreditAccounts."Member No.",MemberNo);
              CreditAccounts.SETRANGE(CreditAccounts.Status, CreditAccounts.Status::Active);
              CreditAccounts.SETFILTER(CreditAccounts."Product Type",'<>%1','502');
              //CreditAccounts.SETFILTER(CreditAccounts."Product Category",'<>%1',CreditAccounts."Product Category"::"Registration Fee");
              IF CreditAccounts.FIND('-') THEN BEGIN
                REPEAT
                  CreditAccounts.CALCFIELDS(CreditAccounts."Balance (LCY)");
                  Balance := Balance
                            + CreditAccounts."No."
                            +'|'+ CreditAccounts."Product Name"
                            +'|'+ CreditAccounts."Product Type"
                            +'|'+ FORMAT(CreditAccounts."Balance (LCY)")
                            +'|Success|0;';
                UNTIL saccoAccount.NEXT = 0;
              END;
        
        //EXIT;
        
              MsaccoTransactions.RESET;
              IF MsaccoTransactions.FIND('+') THEN BEGIN
                i := MsaccoTransactions."Entry No";
              END;
              i := i+1;
              MsaccoTransactions.INIT;
              MsaccoTransactions."Entry No" := i;
              MsaccoTransactions."Document No.":= Docno;
              MsaccoTransactions.Description:='MSACCO Balance Charges';
              MsaccoTransactions."Transaction Date":=TODAY;
              MsaccoTransactions."Account No." := saccoAccount."No.";
              MsaccoTransactions.Amount:=Msaccocharge;
              MsaccoTransactions.Posted:=TRUE;
              MsaccoTransactions."Transaction Type":=MsaccoTransactions."Transaction Type"::Balance;
              MsaccoTransactions."Transaction Time":=TIME;
              MsaccoTransactions.INSERT(TRUE);
        
            END ELSE BEGIN
              // balance not enough for enquiry
              Balance := saccoAccount."No." +'|~|~|0|Insufficient Balance|4';
            END;  // END OF BALANCE ENQUIRY MESSAGE
        
            //UNTIL saccoAccount.NEXT = 0;
        
          END ELSE BEGIN
            Balance := PhoneNo +'|~|~|0|Not Found|3';
          END;
        */

    end;


    procedure GetAccountBalance(Account: Text[30]) AccountBal: Decimal
    var
        minBal: Decimal;
        savAcc: Record "Savings Accounts";
        accTyp: Record "Product Factory";
    begin

        savAcc.Reset;
        savAcc.SetRange(savAcc."No.", Account);
        if savAcc.Find('-') then begin
            minBal := 0;

            accTyp.Reset;
            accTyp.SetRange(accTyp."Product ID", savAcc."Product Type");
            if accTyp.Find('-') then begin
                minBal := accTyp."Minimum Balance";
            end;

            savAcc.CalcFields(savAcc."Balance (LCY)");
            savAcc.CalcFields(savAcc."ATM Transactions");
            savAcc.CalcFields(savAcc."Uncleared Cheques");
            AccountBal := savAcc."Balance (LCY)" - (savAcc."ATM Transactions" + savAcc."Uncleared Cheques" + minBal);
        end else begin
            AccountBal := 0;
        end
        /*IF ("Transaction Type"='CWITHJD') OR ("Transaction Type"='LCW')
        THEN IF Account.GET("Account No") THEN BEGIN
          IF Product.GET(Account."Product Type") THEN BEGIN
            IF Account."Last Withdrawal Date"=0D THEN Account."Last Withdrawal Date":=20250101D; Account.MODIFY;
            IF (CALCDATE(Product."Withdrawal Interval",Account."Last Withdrawal Date")>TODAY) THEN ERROR('Withrawal can only happen after %1',Product."Withdrawal Interval")
            END;
            END;
      */

    end;


    procedure GetAccountName(Account: Text[30]) AccountName: Text[30]
    begin
        //Filter by keyword/shortcode
        Loankeywords.Reset;
        Loankeywords.SetRange(Loankeywords.Keyword, Account);
        if Loankeywords.FindFirst then begin
            Account := Loankeywords.Account;
        end;
        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."No.", Account);
        if saccoAccount.Find('-') then begin
            AccountName := saccoAccount.Name;
        end else begin
            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."Member No.", Account); // Find with Member No. is valid and not ID No
            if saccoAccount.Find('-') then begin
                AccountName := saccoAccount.Name;
            end else begin
                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."ID No.", Account); // Find with ID.
                if saccoAccount.Find('-') then begin
                    AccountName := saccoAccount.Name;
                end else begin
                    AccountName := '';
                end
            end
        end
    end;


    procedure GetMinistatement(Account: Text[50]; DocumentNo: Text[30]) statement: Text[500]
    var
        memb: Record Members;
        savAcc: Record "Savings Accounts";
    begin

        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."No.", Account);
        if saccoAccount.Find('-') then begin

            minicount := 1;
            Docno := DocumentNo;
            saccoAccount.CalcFields(saccoAccount."Balance (LCY)");

            // Get Excise duty G/L
            ExciseDutyGL := GetExciseDutyGL();

            // Get Balance Enquiry G/L and Charge Amount
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'MSACCOM');
            if Charges.Find('-') then begin
                Charges.TestField(Charges."G/L Account");
                MPesaCharges := Charges."Charge Amount";
                MPesaChargesAccount := Charges."G/L Account";
            end;

            // Get Coretec Vendor Account and Charge Amount
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                Msaccocharge := MsaccoChargesSetup.ChargeAmount / 2;
                Msaccoacc := MsaccoChargesSetup."Vendor No";
            end;

            // Get sms charges
            smsCharges := 0;
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'SMSALERTS');
            if Charges.Find('-') then begin
                smsCharges := Charges."Charge Amount";
                ;
            end;


            TotalCharges := MPesaCharges + Msaccocharge;

            if (GetAccountBalance(saccoAccount."No.") > (TotalCharges + smsCharges)) then begin

                // start posting
                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MSBAL-OL');
                GenJournalLine.DeleteAll;

                // Cr Sacco G/L with Charge
                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo
                  , Optionsaccounts::"G/L Account", Docno
                  , 'MSacco ministatement Charges', MPesaCharges * -1
                  , MPesaChargesAccount, Today, Optionsaccounts::"G/L Account", '', ''
                  , saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code"
                  , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                // Cr Coretec Vendor with Msacco Charge
                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo
                  , Optionsaccounts::Vendor, Docno
                  , 'MSacco Ministatement Charges', Msaccocharge * -1
                  , Msaccoacc, Today, Optionsaccounts::"G/L Account", '', saccoAccount."No."
                  , saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code"
                  , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                //DR Member - total Charges
                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MSBAL-OL', LineNo
                  , Optionsaccounts::Savings, Docno
                  , 'MSacco Ministatement Charges', TotalCharges
                  , saccoAccount."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO MINI'
                  , saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code"
                  , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                // complete posting
                POSTJOURNAL.LinesCompletePosting('MSACCO', 'MSBAL-OL');

                Venderdetails.SetCurrentkey(Venderdetails."Entry No.");
                Venderdetails.Ascending(false);

                Venderdetails.SetRange(Venderdetails."Customer No.", saccoAccount."No.");
                Venderdetails.SetRange(Venderdetails.Reversed, TRUE);

                if Venderdetails.Find('-') then begin
                    statement := 'Dear member, ';
                    repeat
                        statement := statement + Format(Venderdetails."Posting Date") + ':' +
                                      CopyStr(Venderdetails.Description, 1, 20) +
                                      ':KES' + Format(Venderdetails.Amount) + '; ';
                        minicount := minicount + 1;
                        if minicount > 4 then begin
                            exit
                        end;
                    until Venderdetails.Next = 0
                end;

            end;

            MsaccoTransactions.Reset;
            if MsaccoTransactions.Find('+') then begin
                i := MsaccoTransactions."Entry No";
            end;
            i := i + 1;
            MsaccoTransactions.Init;
            MsaccoTransactions."Entry No" := i;
            MsaccoTransactions."Document No." := Docno;
            MsaccoTransactions.Description := 'MSACCO ministatement Charges';
            MsaccoTransactions."Transaction Date" := Today;
            MsaccoTransactions."Account No." := saccoAccount."No.";
            MsaccoTransactions.Amount := Msaccocharge;
            MsaccoTransactions.Posted := true;
            MsaccoTransactions."Transaction Type" := MsaccoTransactions."transaction type"::Ministatement;
            MsaccoTransactions."Transaction Time" := Time;
            MsaccoTransactions.Insert;

        end else begin
            statement := 'Insufficient funds in your account to enquire for ministatement';
        end;
    end;


    procedure MsaccoWithdrawalRequest(Account: Text[30]; Amount: Decimal; Trace: Text[30]; Telephone: Text[30]) Response: Integer
    begin

        BufferTable.SetRange(BufferTable."Trace ID", Trace);
        BufferTable.SetRange(BufferTable.Posted, false);
        if BufferTable.Find('-') then begin
            Response := 1;
        end else begin
            BufferTable.Init;
            BufferTable."Trace ID" := Trace;
            BufferTable."Account No" := Account;
            BufferTable."Posting Date" := Today;
            BufferTable.Description := 'MPESA Withdrawal - ' + Telephone;
            BufferTable.Amount := Amount;
            BufferTable."Unit ID" := 'M-PESA';
            BufferTable."Transaction Type" := 'Withdrawal';
            BufferTable."Transaction Date" := Today; //TODAY;
            BufferTable.Source := BufferTable.Source::"M-PESA";
            BufferTable.Insert;
            Response := 0;
        end
    end;


    procedure MsaccoWithdrawalReversal(Trace: Text[30]) Response: Integer
    begin

        BufferTable.SetRange(BufferTable."Trace ID", Trace);
        BufferTable.SetRange(BufferTable.Posted, false);
        if BufferTable.Find('-') then begin
            BufferTable.Posted := true;
            BufferTable."Posting Date" := Today;
            BufferTable.Modify;
            Response := 0;
        end
    end;


    procedure MsaccoWithdrawalConfirm(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[150]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]; TelephoneNo: Text[20]; MpesaNames: Text[30]) Response: Integer
    begin

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        MPESATRANS.SetRange(MPESATRANS.Description, Description);
        if MPESATRANS.Find('-') then begin
            Response := 1;
        end else begin
            MPESATRANS.Init;
            MPESATRANS."Document No." := DocumentNo;
            MPESATRANS.Description := Description;
            MPESATRANS."Telephone No" := TelephoneNo;
            MPESATRANS."Account No." := Account;
            MPESATRANS.Amount := Amount;
            MPESATRANS."Transaction Type" := TransType;
            MPESATRANS."Document Date" := TranDate;
            MPESATRANS."Transaction Date" := TranDate;
            MPESATRANS."Key Word" := Otherd;
            MPESATRANS.Posted := false;
            MPESATRANS.Insert;
            MPESATRANS."Mpesa Names" := MpesaNames;
            Response := 0;
        end;
    end;


    procedure GetCreditableAccounts(Phone: Text[30]) Accounts: Text
    var
        saccAcc: Record "Savings Accounts";
    begin
        //-----------------------------------------------
        //**** member can deposit but may not withdraw from some of these accounts
        //**** use this function for depositing only.
        Phone := '+' + Phone;
        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."Transactional Mobile No", Phone);
        saccoAccount.SetRange(saccoAccount.Status, saccoAccount.Status::Active);
        saccoAccount.SetRange(saccoAccount.Blocked, saccoAccount.Blocked::" ");
        if saccoAccount.Find('-') then begin
            repeat
                saccAcc.Reset;
                saccAcc.SetRange(saccAcc."Member No.", saccoAccount."Member No.");
                saccAcc.SetRange(saccAcc.Status, saccAcc.Status::Active);
                saccAcc.SetRange(saccAcc.Blocked, saccAcc.Blocked::" ");
                saccAcc.SetFilter(saccAcc."Product Category", '<>%1', saccAcc."product category"::"Registration Fee");
                if saccAcc.Find('-') then begin
                    repeat
                        Accounts := Accounts + saccAcc."No." + '|' + saccAcc."Product Name" + '|' + saccAcc."Member No." + '~';
                    until saccAcc.Next = 0;
                end;
            until saccoAccount.Next = 0;
        end;
        //-------------------------------------------

    end;


    procedure GetDebitableAccounts(Phone: Text[30]) Accounts: Text[200]
    begin
        //**** member can withdraw money from these accounts - normally fosa accounts attached to
        //**** note that only accounts that are linked can be withdrawn from.
        Phone := '+' + Phone;
        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."Transactional Mobile No", Phone);
        saccoAccount.SetRange(saccoAccount.Status, saccoAccount.Status::Active);
        saccoAccount.SetRange(saccoAccount.Blocked, saccoAccount.Blocked::" ");
        //saccoAccount.SETRANGE("Product Type",'SAVINGS');
        if saccoAccount.Find('-') then begin
            repeat
                /*
                MPESATRANS.Messages:='Withrawal can only happen after '+FORMAT(ProdF."Withdrawal Interval");*/
                //  IF saccoAccount.GET(Account) THEN BEGIN
                // IF (saccoAccount."Product Type"='LENGO') OR (saccoAccount."Product Type"='JD') THEN BEGIN
                //
                // IF ProdF.GET(saccoAccount."Product Type") THEN BEGIN
                //      IF saccoAccount."Last Withdrawal Date"=0D THEN saccoAccount."Last Withdrawal Date":=20250101D; saccoAccount.MODIFY;
                //      IF (CALCDATE(ProdF."Withdrawal Interval",saccoAccount."Last Withdrawal Date")<TODAY) THEN

                if (saccoAccount."Product Type" = 'LENGO') or (saccoAccount."Product Type" = 'JD') then begin

                    if ProdF.Get(saccoAccount."Product Type") then begin
                        if saccoAccount."Last Withdrawal Date" = 0D then saccoAccount."Last Withdrawal Date" := 20250101D;
                        saccoAccount.Modify;
                        if (CalcDate(ProdF."Withdrawal Interval", saccoAccount."Last Withdrawal Date") < Today) then begin
                            Accounts := Accounts + saccoAccount."No." + '|' + saccoAccount."Product Name" + '|' + saccoAccount."Member No." + '~';
                        end;
                    end;
                end else
                    Accounts := Accounts + saccoAccount."No." + '|' + saccoAccount."Product Name" + '|' + saccoAccount."Member No." + '~';

            until saccoAccount.Next = 0;
        end;


    end;


    procedure MSaccoNewRegistration() Registrations: Text[500]
    begin

        MpesaApplications.Reset;
        MpesaApplications.SetRange(MpesaApplications."Sent To Server", MpesaApplications."sent to server"::No);
        MpesaApplications.SetRange(MpesaApplications.Status, MpesaApplications.Status::Approved);
        if MpesaApplications.Find('-') then begin
            repeat
                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."Transactional Mobile No", MpesaApplications."MPESA Mobile No");
                if saccoAccount.Find('-') then begin
                    Registrations := Registrations + MpesaApplications."MPESA Mobile No" + '|';
                    MpesaApplications."Sent To Server" := MpesaApplications."sent to server"::Yes;
                    MpesaApplications.Modify;
                end;
            until MpesaApplications.Next = 0;
        end;
    end;


    procedure GetLoanStatus(Phone: Text[30]) Loansbalances: Text[1000]
    var
        OutstandingLoanBalance: Decimal;
    begin

        Phone := '+' + Phone;
        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."Transactional Mobile No", Phone);
        if saccoAccount.Find('-') then begin
            repeat
                //MESSAGE('Member no '+saccoAccount."Member No.");
                Loans.Reset;
                Loans.SetRange(Loans."Member No.", saccoAccount."Member No.");
                //Loans.SETRANGE(Loans."Disbursement Account No",saccoAccount."Member No.");
                if Loans.Find('-') then begin
                    repeat
                        //MESSAGE('Loan No'+ Loans."Loan No.");
                        Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest");

                        OutstandingLoanBalance := Loans."Outstanding Balance" + Loans."Outstanding Interest";

                        if (OutstandingLoanBalance > 0) then begin
                            Loansbalances := Loansbalances + Loans."Loan No." + ';' + Loans."Loan Product Type Name" + ';' +
                                            Format(Loans."Outstanding Balance") + ';' + Format(Loans."Outstanding Interest") + ';' + Format(Loans."Loan Product Type") + '|';
                        end;
                    until Loans.Next = 0;
                end;
            until saccoAccount.Next = 0;
        end;
    end;

    local procedure GetSms() Sms: Text[1000]
    begin

        /*
          smses.RESET;
          smses.SETRANGE(smses."Sent To Server",smses."Sent To Server"::No);
          IF smses.FIND('-') THEN BEGIN
            Sms:=FORMAT(smses."Entry No") +'~'+smses."Telephone No" + '~' + smses."SMS Message";
            smses."Sent To Server":= smses."Sent To Server"::Yes;
            smses.MODIFY;
          END;
          */

    end;


    procedure GetSmsPending(RequestCount: Integer) Sms: Text[1024]
    var
        failed: Boolean;
        VarBigInt: BigInteger;
    begin

        smses.Reset;
        smses.SetRange(smses."Sent To Server", smses."sent to server"::No);
        smses.SetRange(smses.Status, smses.Status::Normal);
        smses.SetFilter(smses."Date Entered", '>=%1', Dmy2date(15, 11, 2017)); // - filter latest from 15 NOV 2017 onwards only
        smses.SetFilter(smses."Telephone No", '<>%1', ''); // - no recipientless sms
        smses.SetFilter(smses."SMS Message", '<>%1', ''); // - no blank sms

        if smses.Find('-') then begin
            i := 0;
            repeat
                if Evaluate(VarBigInt, smses."Telephone No") then begin
                    if StrLen(Sms + '0|Success|' + Format(smses."Entry No") + '|' + smses."Telephone No" + '|' + smses."SMS Message" + '|' + Format(smses.Source) + '|' + Format(smses."Date Entered") + '|' + Format(Time) + ';') > 1024 then begin
                        exit;
                    end else begin
                        Sms := Sms + '0|Success|' + Format(smses."Entry No") + '|' + smses."Telephone No" + '|' + smses."SMS Message" + '|' + Format(smses.Source) + '|' + Format(smses."Date Entered") + '|' + Format(Time) + ';';
                        smses."Sent To Server" := smses."sent to server"::Yes;
                        smses.Modify;
                    end;

                    i := i + 1;
                    if i > RequestCount then begin // 20 at a time
                        exit;
                    end;
                end else begin
                    // -- mark as failed
                    smses.Status := smses.Status::Failed;
                    smses.Modify;
                end;
            until smses.Next = 0;

            if StrLen(Sms) < 1 then begin
                Sms := '1|No pending SMS|0|~|~|~|~|~;';
            end;

        end else begin
            Sms := '1|No pending SMS|0|~|~|~|~|~;';
        end;
    end;


    procedure MsaccoLoanApplication(Reference: Text[30]; Account: Text[30]; amount: Decimal; LoanType: Code[50]; LoanCode: Code[50]; Phone: Text[20]) Response: Integer
    begin

        if amount > 0 then begin
            MSACCOLoanApp.Init;
            MSACCOLoanApp."Account No" := Account;
            MSACCOLoanApp.Date := CurrentDatetime;
            MSACCOLoanApp."Requested Amount" := amount;
            MSACCOLoanApp.Amount := amount;
            MSACCOLoanApp.Posted := false;
            MSACCOLoanApp.Status := MSACCOLoanApp.Status::Appraisal;
            MSACCOLoanApp.DocumentNo := Reference;
            MSACCOLoanApp."Loan Product Type" := MSACCOLoanApp."loan product type"::"Instant Loan";
            MSACCOLoanApp.Insert;
            Response := 0;

        end else begin
            Response := 1;
        end;
    end;


    procedure WithdrawalCharge(amount: Decimal) Response: Text[120]
    var
        tieredChg: Record "Tiered Charges Lines";
        saccoTotalCharge: Decimal;
    begin

        tieredChg.Reset;
        tieredChg.SetRange(tieredChg.Code, '08');
        tieredChg.SetFilter(tieredChg."Lower Limit", '<=%1', amount);
        tieredChg.SetFilter(tieredChg."Upper Limit", '>=%1', amount);
        if tieredChg.FindFirst then begin
            exciseDutyRate := 0;
            saccoTotalCharge := 0;
            Exceciseduty := 0;
            exciseDutyRate := GetExciseDutyRate();
            Exceciseduty := ((exciseDutyRate / 100) * tieredChg."Additional Sacco Charges");
            saccoTotalCharge := tieredChg."Additional Sacco Charges" + Exceciseduty;
            Response := '0|Success|' + Format(tieredChg."Charge Amount") + '|' + Format(saccoTotalCharge) + ';';
        end else begin
            Response := '1|Not found|0|0;';
        end;
    end;


    procedure Minicharge() charge: Decimal
    begin

        // Get MiniStatement Charge
        Charges.Reset;
        Charges.SetRange(Charges."Transaction Type", 'MSACCOMIN');
        if Charges.Find('-') then begin
            charge := Charges."Charge Amount";
        end else
            charge := 0;
    end;


    procedure Balcharge() charge: Decimal
    begin

        // Get MiniStatement Charge

        Charges.Reset;
        Charges.SetRange(Charges."Transaction Type", 'MSACCOBAL');
        if Charges.Find('-') then begin
            charge := Charges."Charge Amount";
        end
        else
            charge := 0;
    end;


    procedure Msacocharge() charge: Decimal
    begin

        // Get Coretec Charge Amount

        Charges.Reset;
        Charges.SetRange(Charges."Transaction Type", 'MSACCOC');
        if Charges.Find('-') then begin
            charge := Charges."Charge Amount";

        end
        else
            charge := 0;
    end;


    procedure Transfercharge() charge: Decimal
    begin
        // Get MiniStatement Charge

        Charges.Reset;
        Charges.SetRange(Charges."Transaction Type", 'MSACCOT');
        if Charges.Find('-') then begin
            charge := Charges."Charge Amount";
        end
        else
            charge := 0;
    end;


    procedure smsupdate(EntryNo: Integer; Status: Text[30]; Balance: Integer) Update: Boolean
    begin

        smses.Reset;
        smses.SetRange(smses."Entry No", EntryNo);
        if (smses.Find('-')) then begin
            smses."Bulk SMS Balance" := Balance;
            smses.Modify;
            Update := true;
        end else begin
            Update := false;
        end;
    end;


    procedure postmanual()
    begin
        MPESATRANS1.Reset;
        MPESATRANS1.SetRange(MPESATRANS1.Posted, false);
        MPESATRANS1.SetFilter(MPESATRANS1."Transaction Type", '<>%1', 'UtilityPayment');
        //MPESATRANS1.SETFILTER(MPESATRANS1."Transaction Date",'>=%1',DMY2DATE(1,12,2015));
        if MPESATRANS1.FindFirst then begin
            repeat
                if MPESATRANS1."Transaction Type" <> 'UtilityPayment' then begin
                    if MPESATRANS1."Transaction Type" = 'Withdrawal' then begin

                        InsertToJournalMWithdrawals(MPESATRANS1."Document No."
                              , MPESATRANS1."Transaction Type"
                              , MPESATRANS1.Description
                              , MPESATRANS1."Transaction Date"
                              , MPESATRANS1."Account No."
                              , MPESATRANS1.Amount
                              , MPESATRANS1."Key Word");

                    end else if MPESATRANS1."Transaction Type" = 'Deposit' then begin
                        InsertToJournalMDeposits(MPESATRANS1."Document No."
                              , MPESATRANS1."Transaction Type"
                              , MPESATRANS1.Description
                              , MPESATRANS1."Transaction Date"
                              , MPESATRANS1."Account No."
                              , MPESATRANS1.Amount
                              , MPESATRANS1."Key Word");
                    end;
                end;
            until MPESATRANS1.Next = 0;
        end;
    end;


    procedure PostDeposits()
    begin
        /*Loankeywords.RESET;
        Loankeywords.SETRANGE(Account,MPESATRANS1."Account No.");*/
        /* Loankeywords.RESET;
            Loankeywords.SETRANGE(Loankeywords.Keyword,account);
            IF  Loankeywords.FINDFIRST THEN BEGIN
              account := Loankeywords.Account;
            END;*/
        MPESATRANS1.Reset;
        MPESATRANS1.SetRange(MPESATRANS1.Posted, false);
        //MPESATRANS1.SETRANGE("Needs Change",FALSE);
        MPESATRANS1.SetRange(MPESATRANS1."Transaction Type", 'Deposit');
        MPESATRANS1.SetRange("Transaction Date", 20230905D, Today);
        //MPESATRANS1.SETRANGE("Document No.",'TEST15169');
        if MPESATRANS1.FindFirst then begin//new now
            repeat
                //      InsertToJournalMDeposits(MPESATRANS1."Document No."
                //              ,MPESATRANS1."Transaction Type"
                //              ,MPESATRANS1.Description
                //              ,MPESATRANS1."Transaction Date"
                //              ,MPESATRANS1."Account No."
                //              ,MPESATRANS1.Amount
                //              ,MPESATRANS1."Key Word");
                Message(Format(PostDepositInsertToJournal(MPESATRANS1."Document No."
               , MPESATRANS1."Transaction Type"
               , MPESATRANS1.Description
               , MPESATRANS1."Transaction Date"
               , MPESATRANS1."Account No."
               , MPESATRANS1.Amount
               , MPESATRANS1."Key Word")));
            until MPESATRANS1.Next = 0;
        end;

        MPESATRANS1.Reset;
        MPESATRANS1.SetRange(MPESATRANS1.Posted, false);
        //MPESATRANS1.SETRANGE("Needs Change",FALSE);
        MPESATRANS1.SetRange(MPESATRANS1."Transaction Type", 'PaybillDeposit');
        MPESATRANS1.SetRange("Transaction Date", 20230905D, Today);
        //MPESATRANS1.SETRANGE("Document No.",'TEST15169');
        if MPESATRANS1.FindFirst then begin//new now
            repeat
                //      InsertToJournalMDeposits(MPESATRANS1."Document No."
                //              ,MPESATRANS1."Transaction Type"
                //              ,MPESATRANS1.Description
                //              ,MPESATRANS1."Transaction Date"
                //              ,MPESATRANS1."Account No."
                //              ,MPESATRANS1.Amount
                //              ,MPESATRANS1."Key Word");
                Message(Format(PostDepositInsertToJournal2(MPESATRANS1."Document No."
               , MPESATRANS1."Transaction Type"
               , MPESATRANS1.Description
               , MPESATRANS1."Transaction Date"
               , MPESATRANS1."Account No."
               , MPESATRANS1.Amount
               , MPESATRANS1."Key Word")));
            until MPESATRANS1.Next = 0;
        end;

    end;


    procedure PostCoopDeposits()
    var
        COOPTRANS: Record "Coop Transactions";
    begin

        COOPTRANS.Reset;
        COOPTRANS.SetRange(COOPTRANS.Posted, false);
        //COOPTRANS.SETRANGE(COOPTRANS."Needs Change",FALSE);
        COOPTRANS.SetFilter(COOPTRANS."Transaction Type", '%1|%2', 'Deposit-COOPMPESA', 'Deposit-COOP');
        COOPTRANS.SetFilter(COOPTRANS."Transaction Date", '>%1', 20250123D);
        //COOPTRANS.SETFILTER("Document No.",'QKI17PS5SD');
        if COOPTRANS.FindFirst then begin
            repeat
                //MESSAGE(COOPTRANS."Document No.");
                Message(Format(PostCoopDepositInsertToJournal(COOPTRANS."Document No."
                      , COOPTRANS."Transaction Type"
                      , COOPTRANS.Description
                      , COOPTRANS."Transaction Date"
                      , COOPTRANS."Account No."
                      , COOPTRANS.Amount
                      , COOPTRANS."Key Word")));
            until COOPTRANS.Next = 0;

        end;
    end;

    local procedure PostDepositInsertToJournal(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[150]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]) Response: Integer
    var
        memb: Record Members;
        savAccNo: Text[20];
        OutstandingInterestAmount: Decimal;
        destAccNo: Text[20];
        destSavAccs: Record "Savings Accounts";
        GLEntry: Record "G/L Entry";
        Txt005Msg: Text;
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        // Txt004Msg: ;
        Source: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit",InternetBanking,CRM,Agency;
    begin

        JTemplate := 'MSACCO';
        JBatch := 'MPESA-OL';

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        if MPESATRANS.FindFirst then begin

            // -- account no(ID number not found)
            if MPESATRANS."Account No." = '' then begin
                MPESATRANS.Messages := 'NULL Account No.(ID number) ' + MPESATRANS."Account No." + ' not found:';
                MPESATRANS."Needs Change" := true;
                MPESATRANS.Posted := false;
                MPESATRANS.Modify;
                Response := 2;
                exit;
            end;

            SavingsLedgerEntry.Reset;
            SavingsLedgerEntry.SetRange("Document No.", MPESATRANS."Document No.");
            if SavingsLedgerEntry.FindFirst then begin
                MPESATRANS.Posted := true;
                MPESATRANS."Needs Change" := false;
                MPESATRANS.Messages := 'COMPLETED SUCCESSFULLY';
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;
                exit;
            end;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            GenBatches.Reset;
            GenBatches.SetRange(GenBatches."Journal Template Name", JTemplate);
            GenBatches.SetRange(GenBatches.Name, JBatch);
            if GenBatches.Find('-') = false then begin
                GenBatches.Init;
                GenBatches."Journal Template Name" := JTemplate;
                GenBatches.Name := JBatch;
                GenBatches.Description := 'M-PESA Transactions';
                GenBatches.Validate(GenBatches."Journal Template Name");
                GenBatches.Validate(GenBatches.Name);
                GenBatches.Insert;
            end;

            GLEntry.Reset;
            GLEntry.SetRange("Document No.", DocumentNo);
            if GLEntry.FindFirst then exit;

            MPesaCharges := 0;
            MPesaChargesAccount := '';
            Msaccocharge := 0;
            Msaccoacc := '';
            TotalCharges := 0;
            TariffCharges := 0;
            AmountToCharge := 0;

            //Get Paybill Bank Account
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'PAYBILLBANK');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Bank Account No");
                MPESAPaybill := MsaccoChargesSetup."Bank Account No";
            end;

            //Get Sacco Deposit Charges G/L
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'MSACCOD');
            if Charges.Find('-') then begin
                Charges.TestField(Charges."G/L Account");
                MPesaCharges := Charges."Charge Amount";
                MPesaChargesAccount := Charges."G/L Account";
            end;

            //Get Excise duty G/L
            ExciseDutyGL := GetExciseDutyGL();

            //Get Coretec Vendor Account and Charge Amount
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                // IF (AmountToCharge*-1)>100 THEN BEGIN
                Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                //END ELSE Msaccocharge:=0;
                Msaccoacc := MsaccoChargesSetup."Vendor No";
            end;
            //NEW NOW
            AmountToCharge := Amount * -1;
            if AmountToCharge <= 100 then begin Msaccocharge := 0; end;// ELSE Msaccocharge:=0;
            TariffDetails.Reset;
            TariffDetails.SetRange(TariffDetails.Code, '');
            if TariffDetails.Find('-') then begin
                repeat
                    if (AmountToCharge >= TariffDetails."Lower Limit") and (AmountToCharge <= TariffDetails."Upper Limit") then begin
                        TariffCharges := TariffDetails."Charge Amount";
                    end;
                until TariffDetails.Next = 0;
            end;

            //TotalCharges:=MPesaCharges+TariffCharges+Msaccocharge;
            TotalCharges := MPesaCharges + TariffCharges;//msacco charges  not on member but on sacco // +Msaccocharge;
            Loankeywords.Reset;
            Loankeywords.SetRange(Loankeywords.Keyword, Account);
            if Loankeywords.FindFirst then begin
                Account := Loankeywords.Account;
            end;
            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Account); // IF Account is valid and not ID No
            //saccoAccount.SETRANGE(saccoAccount."Product Type",'SAVINGS');
            if saccoAccount.Find('-') then begin
                //MESSAGE('passed');
            end else begin
                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."Member No.", Account); // Find with Member No. is valid and not ID No
                saccoAccount.SetRange(saccoAccount."Product Type", 'SAVINGS');
                if saccoAccount.Find('-') then begin
                    //MESSAGE('passed');
                end else begin

                    saccoAccount.Reset;
                    //saccoAccount.SETRANGE(saccoAccount."Member No.",memb."No.");
                    saccoAccount.SetRange(saccoAccount."ID No.", Account);
                    saccoAccount.SetRange(saccoAccount."Product Type", 'SAVINGS');
                    //saccoAccount.SETRANGE(saccoAccount."Product Type",'BAK');
                end;
                /* Loankeywords.RESET;
                 Loankeywords.SETRANGE(Loankeywords.Keyword,Account);
                 IF  Loankeywords.FINDFIRST THEN BEGIN
                   MPESATRANS."Account No.":= Loankeywords.Account;
                 END;*/
            end;
            if saccoAccount.Find('-') then begin
                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    MPESATRANS.Posted := true;
                    MPESATRANS."Needs Change" := false;
                    MPESATRANS.Messages := 'Account no ' + saccoAccount."No." + ' is ' + Format(saccoAccount.Status);
                    MPESATRANS."Date Posted" := Today;
                    MPESATRANS."Time Posted" := Time;
                    MPESATRANS.Modify;
                    exit;
                end;

                savAccNo := saccoAccount."No.";
                //nnnnn

                Message('Saving Acc ' + savAccNo);
                if Otherd = '' then Otherd := 'D';// ----------- check if Keyword has been specified -- //

                // -----check if keyword exists ----//

                Loankeywords.Reset;
                Loankeywords.SetRange(Loankeywords.Keyword, Otherd);
                if Loankeywords.FindFirst then begin

                    // -- Keyword found: PROCESS KEYWORD

                    TRAmount := AmountToCharge - TotalCharges;
                    RunBal := TRAmount;

                    if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Deposit Contribution")
                       or (Loankeywords."Destination Type" = Loankeywords."destination type"::"Shares Capital")
                       then begin


                        destAccNo := '';
                        destSavAccs.Reset;
                        destSavAccs.SetRange(destSavAccs."Member No.", saccoAccount."Member No.");
                        if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Deposit Contribution") then begin
                            destSavAccs.SetRange(destSavAccs."Product Type", 'NWD');
                        end else if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Shares Capital") then begin
                            destSavAccs.SetRange(destSavAccs."Product Type", 'SC');
                        end else begin
                            //--
                            destAccNo := '';
                        end;
                        /*IF destSavAccs.Blocked<>destSavAccs.Blocked::" " THEN BEGIN
                          MPESATRANS.Messages:='Account '+destSavAccs."No."+' Blocked';
                          MPESATRANS.MODIFY;
                          EXIT;
                          END;*/
                        if destSavAccs.Find('-') then destAccNo := destSavAccs."No.";

                        // -- DESTINATION IN DEP. CONTRIB, SHARE CAP., BEN. FUNDS

                        //Dr Bank
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, MPESAPaybill, -(Amount), CopyStr(Description, 1, 50)
                                  , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                  , 'MPESA-DPT'
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //Cr Bank Tarrif Charges
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, MPesaAccount, -(TariffCharges), 'MPESA Corporate Charges'
                                  , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                  , ''
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //CR Revenue
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, MPesaChargesAccount, -(MPesaCharges), 'MPESA Deposit Charges'
                                  , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                  , ''
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");



                        //DR Sacco with Coretec Deposit charges
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, '700-000-130', Msaccocharge, 'MSACCO Deposit Charges'
                                  , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                  , savAccNo
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //CR Coretec
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, Msaccoacc, -(Msaccocharge), 'MSACCO Deposit Charges'
                                  , DocumentNo, GenJournalLine."account type"::Vendor
                                  , savAccNo
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //Cr Savings
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, savAccNo, -(TRAmount), CopyStr(Description, 1, 150)
                                  , DocumentNo, GenJournalLine."account type"::Savings
                                  , 'MPESA '
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //Dr Savings and Cr UDF/SC
                        // Dr savings
                        if (destAccNo <> '') then begin
                            LineNo := LineNo + 10000;
                            AccountEntry(JTemplate, JBatch
                                      , LineNo, savAccNo, TRAmount, CopyStr(Description, 1, 150)
                                      , DocumentNo, GenJournalLine."account type"::Savings
                                      , 'MPESA'
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                            // Cr UDF/SC
                            LineNo := LineNo + 10000;
                            AccountEntry(JTemplate, JBatch
                                      , LineNo, destAccNo, -(TRAmount), CopyStr(Description, 1, 150)
                                      , DocumentNo, GenJournalLine."account type"::Savings
                                      , 'MPESA'
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                        end;
                        //

                        MPESATRANS.Posted := true;
                        MPESATRANS."Needs Change" := false;
                        MPESATRANS.Messages := '';
                        MPESATRANS."Date Posted" := Today;
                        MPESATRANS."Time Posted" := Time;
                        MPESATRANS.Modify;

                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                        GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                        if GenJournalLine.Find('-') then begin
                            repeat
                                GLPosting.Run(GenJournalLine);
                            until GenJournalLine.Next = 0;
                        end;
                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                        GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                        GenJournalLine.DeleteAll;
                        // -- END DESTINATION IN DEP. CONTRIB, SHARE CAP., BEN. FUNDS
                        //178784 sms -updated to include Sender Name.
                        Txt005Msg := 'Dear ' + saccoAccount.Name + ', ' + '  Kshs. ' + Format(Amount * -1) + ' ' + MPESATRANS.Description + ',' + ' Ref:' + MPESATRANS."Document No."
                        + ' .Get Lainisha App.Click https://bit.ly/3ooyMEO';
                        Sendsms.SendSms(Source::"Deposit Confirmation", saccoAccount."Mobile Phone No", Txt005Msg, MPESATRANS."Account No.", saccoAccount."No.", false);
                        //now
                        keyworsmsa.Reset;
                        keyworsmsa.SetRange(Account, saccoAccount."No.");
                        if keyworsmsa.Find('-') then begin
                            Sendsms.SendSms(Source::"Deposit Confirmation", keyworsmsa."Mobile Phone No.", Txt005Msg, MPESATRANS."Account No.", saccoAccount."No.", false);
                        end;
                    end else if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Loan Repayment") then begin
                        // -- loan repayments
                        loanno := '';

                        LoanAppForm2.Reset;
                        //LoanAppForm2.SETRANGE(LoanAppForm2."Loan Account",saccoAccount."No.");
                        LoanAppForm2.SetRange(LoanAppForm2."Member No.", saccoAccount."Member No.");
                        LoanAppForm2.SetRange(LoanAppForm2."Loan Product Type", Loankeywords."Loan Code");
                        if LoanAppForm2.Find('-') then begin
                            repeat
                                LoanAppForm2.CalcFields(LoanAppForm2."Outstanding Balance", LoanAppForm2."Outstanding Interest");
                                if (LoanAppForm2."Outstanding Balance" + LoanAppForm2."Outstanding Interest") > 0 then
                                    loanno := LoanAppForm2."Loan No.";
                            until LoanAppForm2.Next = 0;
                        end;



                        if loanno <> '' then begin //Check if loan number is empty

                            LoanAppForm.Reset;
                            LoanAppForm.SetRange(LoanAppForm."Loan No.", loanno);
                            if LoanAppForm.Find('+') then begin

                                LoanAppForm.CalcFields(LoanAppForm."Outstanding Balance", LoanAppForm."Outstanding Interest");

                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, MPESAPaybill, -(Amount), CopyStr(Description, 1, 150)
                                      , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                      , 'MPESA-DPT'
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, MPesaAccount, -(TariffCharges), 'MPESA Corporate Charges'
                                      , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                      , ''
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                //CR Revenue
                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, MPesaChargesAccount, -(MPesaCharges), 'MPESA Deposit Charges'
                                      , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                      , ''
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                //DR Sacco with Coretec Deposit charges
                                //now
                                //  IF RunBal>100 THEN BEGIN  //above 100 charge
                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, '700-000-130', Msaccocharge, 'MSACCO Deposit Charges'
                                      , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                      , savAccNo
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                //CR Coretec
                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, Msaccoacc, -(Msaccocharge), 'MSACCO Deposit Charges'
                                      , DocumentNo, GenJournalLine."account type"::Vendor
                                      , ''
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                                //END;//effected for 100 charge
                                if LoanAppForm."Outstanding Interest" > 0 then begin

                                    if RunBal > LoanAppForm."Outstanding Interest" then
                                        OutstandingInterestAmount := -LoanAppForm."Outstanding Interest"
                                    else
                                        OutstandingInterestAmount := -RunBal;
                                    LineNo := LineNo + 10000;
                                    AccountEntryLoanRepayment(JTemplate, JBatch
                                          , LineNo, LoanAppForm."Loan Account", OutstandingInterestAmount, 'MSACCO Interest Payment'
                                          , DocumentNo, GenJournalLine."account type"::Credit
                                          , ''
                                          , TranDate, saccoAccount."Global Dimension 1 Code", ''
                                          , GenJournalLine."transaction type"::"Interest Paid"
                                          , LoanAppForm."Loan No.");

                                    RunBal := RunBal + OutstandingInterestAmount;

                                end;

                                if RunBal > 0 then begin

                                    LineNo := LineNo + 10000;
                                    AccountEntryLoanRepayment(JTemplate, JBatch
                                          , LineNo, LoanAppForm."Loan Account", -(RunBal), 'MSACCO Loan Repayment'
                                          , DocumentNo, GenJournalLine."account type"::Credit
                                          , ''
                                          , TranDate, saccoAccount."Global Dimension 1 Code", ''
                                          , GenJournalLine."transaction type"::Repayment
                                          , LoanAppForm."Loan No.");
                                end;


                                MPESATRANS.Posted := true;
                                MPESATRANS."Needs Change" := false;
                                MPESATRANS.Messages := '';
                                MPESATRANS."Date Posted" := Today;
                                MPESATRANS."Time Posted" := Time;
                                MPESATRANS.Modify;

                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                if GenJournalLine.Find('-') then begin
                                    repeat
                                        GLPosting.Run(GenJournalLine);
                                    until GenJournalLine.Next = 0;
                                end;
                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                GenJournalLine.DeleteAll;

                                /*
                                Sendsms.SendSmsAlert('LOANREPAY',BOSAAcct."Phone No." ,'Dear '+LoanAppForm."Client Name"+
                                          ',you have deposited KSHs.'+ FORMAT(Amount*-1)+
                                                ' to Loan No '+ LoanAppForm."Loan  No."+
                                                '. New balance is '+ FORMAT((LoanAppForm."Outstanding Balance"))+ '. M-SACCO.'
                                          ,TRUE,Acct."No.",SMSMsgs."Source Type"::"Loan Repayment" );
                                 */

                            end; //

                        end else begin

                            MPESATRANS.Posted := false;
                            MPESATRANS."Needs Change" := true;
                            MPESATRANS.Messages := 'Loan type code ' + Loankeywords."Loan Code" + ', does not exist';
                            MPESATRANS.Changed := false;
                            MPESATRANS.Modify;

                        end;  //End of Checking if loan no exist

                        // -- end loan repayments

                    end else begin

                        // -- KEYWORD DESTINATION NOT IN ANY CASE SPECIFIED ABOVE
                        // -- logically impossible -- //
                        // -- END KEYWORD DESTINATION NOT IN ANY CASE SPECIFIED ABOVE

                    end;
                    // -- end Keyword found: PROCESS KEYWORD



                end else begin


                    // -- Keyword not found: POST TO FOSA
                    /*IF saccoAccount.Blocked<>saccoAccount.B[locked::" " THEN BEGIN
                        MPESATRANS.Messages:='Account '+saccoAccount."No."+' Blocked';
                        MPESATRANS.MODIFY;
                        EXIT;
                        END;*/

                    //Dr Bank
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                                , LineNo, MPESAPaybill, -(Amount), Description
                                , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                , 'MPESA-DPT'
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr Member savings acc
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , savAccNo, Amount, Description
                                , DocumentNo, GenJournalLine."account type"::Savings
                                , 'MPESA-DPT'
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr Bank Tarrif Charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , MPESAPaybill, -(TariffCharges), 'MPESA Corporate Charges'
                                , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Dr Member savings account - total Charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , savAccNo, TotalCharges, 'MPESA Deposit Charges'
                                , DocumentNo, GenJournalLine."account type"::Savings
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //CR Revenue
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , MPesaChargesAccount, -(MPesaCharges), 'MPESA Deposit Charges'
                                , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");



                    //DR Sacco with Coretec Deposit charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, '700-000-130', Msaccocharge, 'MSACCO Deposit Charges'
                              , DocumentNo, GenJournalLine."account type"::"G/L Account"
                              , savAccNo
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr CoreTEC
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , Msaccoacc, -(Msaccocharge), 'Msacco Deposit Charges'
                                , DocumentNo, GenJournalLine."account type"::Vendor
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    MPESATRANS.Posted := true;
                    MPESATRANS."Needs Change" := false;
                    MPESATRANS.Messages := '';
                    MPESATRANS."Date Posted" := Today;
                    MPESATRANS."Time Posted" := Time;
                    MPESATRANS.Modify;


                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", JTemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    if GenJournalLine.Find('-') then begin
                        repeat
                            GLPosting.Run(GenJournalLine);
                        until GenJournalLine.Next = 0;
                    end;
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", JTemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    GenJournalLine.DeleteAll;

                    Response := 0;

                    // -- end Keyword not found: POST TO FOSA
                    /* Txt005Msg:= 'Dear '+saccoAccount.Name+', '+' deposit of Kshs' + FORMAT(Amount*-1)+' has been credited to your account. Ref:'+MPESATRANS."Document No."
                     +' .Download M-Lainisha App.Click https://bit.ly/3ooyMEO';
                     Sendsms.SendSms(Source::"Deposit Confirmation",saccoAccount."Mobile Phone No",Txt005Msg,MPESATRANS."Account No.",saccoAccount."No.",FALSE);
                   END ;*/
                    Txt005Msg := 'Dear ' + saccoAccount.Name + ', ' + '  Kshs. ' + Format(Amount * -1) + ' ' + MPESATRANS.Description + ',' + ' Ref:' + MPESATRANS."Document No."
                    + ' .Get Lainisha App.Click https://bit.ly/3ooyMEO';
                    Sendsms.SendSms(Source::"Deposit Confirmation", saccoAccount."Mobile Phone No", Txt005Msg, MPESATRANS."Account No.", saccoAccount."No.", false);

                end;
                keyworsmsa.Reset;
                keyworsmsa.SetRange(Account, saccoAccount."No.");
                if keyworsmsa.Find('-') then begin
                    Sendsms.SendSms(Source::"Deposit Confirmation", keyworsmsa."Mobile Phone No.", Txt005Msg, MPESATRANS."Account No.", saccoAccount."No.", false);
                end;
                // -----end check if keyword exists ----//



            end else begin

                // -- account no(ID number not found)
                MPESATRANS.Messages := 'Account No.(ID number) ' + MPESATRANS."Account No." + ' not found:';
                MPESATRANS."Needs Change" := true;
                MPESATRANS.Posted := false;
                MPESATRANS.Modify;
                Response := 2;
                if LoanAppForm.Get(MPESATRANS."Account No.") then begin
                    saccoAccount.Reset;
                    saccoAccount.SetRange("Member No.", LoanAppForm."Member No.");
                    saccoAccount.SetRange("Loan Disbursement Account", true);
                    if saccoAccount.Find('-') then begin
                        MPESATRANS.Messages := '';
                        MPESATRANS."Needs Change" := false;
                        MPESATRANS.Posted := false;
                        MPESATRANS."Telephone No" := LoanAppForm."Loan No.";
                        MPESATRANS."Account No." := saccoAccount."No.";
                        MPESATRANS.Modify;
                    end;
                end;
                // -- end account no(ID number not found)

            end;


        end else begin

            // -- document no. not found !! should not get here
            MPESATRANS.Messages := 'Document No. ' + MPESATRANS."Document No." + ' not found:';
            MPESATRANS."Needs Change" := true;
            MPESATRANS.Posted := false;
            MPESATRANS.Modify;
            Response := 2;
            // -- end document no. not found !! should not get here

        end;





    end;

    local procedure PostCoopDepositInsertToJournal(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[100]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]) Response: Integer
    var
        memb: Record Members;
        savAccNo: Text[20];
        OutstandingInterestAmount: Decimal;
        destAccNo: Text[20];
        destSavAccs: Record "Savings Accounts";
        GLEntry: Record "G/L Entry";
        COOPTRANS: Record "Coop Transactions";
        Source: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit",InternetBanking,CRM,Agency;
        //TODO Txt004: ;
        Txt004Msg: Text;
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        Asting: Text[200];
        WorkingString: Text[200];
        string1: Text[50];
        string2: Text[50];
        FullString: Text[100];
    begin

        JTemplate := 'MSACCO';
        JBatch := 'MPESA-OL';

        COOPTRANS.Reset;
        COOPTRANS.SetRange(COOPTRANS."Document No.", DocumentNo);
        COOPTRANS.SetFilter("Transaction Date", '>%1', 20240528D);
        COOPTRANS.SetRange(Posted, false);
        if COOPTRANS.FindFirst then begin

            // -- account no(ID number not found)
            if COOPTRANS."Account No." = '' then begin
                COOPTRANS.Messages := 'NULL Account No.(ID number) ' + COOPTRANS."Account No." + ' not found:';
                COOPTRANS."Needs Change" := true;
                COOPTRANS.Posted := false;
                COOPTRANS.Modify;
                Response := 2;
                exit;
            end;

            SavingsLedgerEntry.Reset;
            SavingsLedgerEntry.SetRange("Document No.", COOPTRANS."Document No.");
            if SavingsLedgerEntry.FindFirst then begin
                COOPTRANS.Posted := true;
                COOPTRANS."Needs Change" := false;
                COOPTRANS.Messages := 'COMPLETED SUCCESSFULLY';
                COOPTRANS."Date Posted" := Today;
                COOPTRANS."Time Posted" := Time;
                COOPTRANS.Modify;
                exit;
            end;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            GenBatches.Reset;
            GenBatches.SetRange(GenBatches."Journal Template Name", JTemplate);
            GenBatches.SetRange(GenBatches.Name, JBatch);
            if GenBatches.Find('-') = false then begin
                GenBatches.Init;
                GenBatches."Journal Template Name" := JTemplate;
                GenBatches.Name := JBatch;
                GenBatches.Description := 'COOPTRANS Transactions';
                GenBatches.Validate(GenBatches."Journal Template Name");
                GenBatches.Validate(GenBatches.Name);
                GenBatches.Insert;
            end;

            GLEntry.Reset;
            GLEntry.SetRange("Document No.", DocumentNo);
            if GLEntry.FindFirst then exit;

            MPesaCharges := 0;
            MPesaChargesAccount := '';
            Msaccocharge := 0;
            Msaccoacc := '';
            TotalCharges := 0;
            TariffCharges := 0;
            AmountToCharge := 0;

            //Get Paybill Bank Account
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'COOPPAYBILL');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Bank Account No");
                MPESAPaybill := MsaccoChargesSetup."Bank Account No";
                Saccogl := MsaccoChargesSetup."GL Account";
            end;

            //Get Sacco Deposit Charges G/L
            GetSaccoDepositGLCharge(MPesaChargesAccount, MPesaCharges);
            Saccocharge := 0;
            Coreteccharge := 0;
            //Get Excise duty G/L
            ExciseDutyGL := GetExciseDutyGL();

            //Get Coretec Vendor Account and Charge Amount//now
            GetVendorChargeAccount(Msaccoacc, Msaccocharge, MsaccoChargesSetup."Vendor Charge");
            // IF (AmountToCharge*-1)>100 THEN BEGIN Msaccocharge:=Msaccocharge END ELSE Msaccocharge:=0;
            AmountToCharge := Amount * -1;
            if AmountToCharge <= 100 then begin Msaccocharge := 0; end;
            TariffDetails.Reset;
            TariffDetails.SetRange(TariffDetails.Code, 'UTILITY');
            if TariffDetails.Find('-') then begin
                repeat
                    if (AmountToCharge >= TariffDetails."Lower Limit") and (AmountToCharge <= TariffDetails."Upper Limit") then begin
                        // TariffCharges:=TariffDetails."Charge Amount";
                        //     Saccocharge:=TariffDetails."Additional Sacco Charges";
                        // Coreteccharge:=TariffDetails."Coretec Charge";
                    end;
                until TariffDetails.Next = 0;
            end;

            TotalCharges := MPesaCharges + TariffCharges + Saccocharge + Coreteccharge;//msacco charges  not on member but on sacco

            Loankeywords.Reset;
            Loankeywords.SetRange(Loankeywords.Keyword, Account);
            if Loankeywords.FindFirst then begin
                Account := Loankeywords.Account;
            end;

            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Account);
            if saccoAccount.Find('-') then begin
                //MESSAGE('passed');
                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    COOPTRANS.Posted := false;
                    COOPTRANS."Needs Change" := true;
                    COOPTRANS.Messages := 'Transaction on acc ' + saccoAccount."No." + ' is ' + Format(saccoAccount.Status);
                    COOPTRANS.Changed := false;
                    COOPTRANS.Modify;
                    exit;
                end;

            end else begin
                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."Member No.", Account); // Find with Member No. is valid and not ID No
                saccoAccount.SetRange(saccoAccount."Product Type", 'SAVINGS');
                if saccoAccount.Find('-') then begin
                    //MESSAGE('passed');
                end else begin
                    saccoAccount.Reset;
                    saccoAccount.SetRange(saccoAccount."ID No.", Account);
                    saccoAccount.SetRange(saccoAccount."Product Type", 'SAVINGS');
                end
            end;
            if saccoAccount.Find('-') then begin

                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    COOPTRANS.Posted := false;
                    COOPTRANS."Needs Change" := true;
                    COOPTRANS.Messages := 'Transaction on acc ' + saccoAccount."No." + ' is ' + Format(saccoAccount.Status);
                    COOPTRANS.Changed := false;
                    COOPTRANS.Modify;
                    exit;
                end;

                savAccNo := saccoAccount."No.";
                //MESSAGE('Saving Acc '+savAccNo);
                if Otherd = '' then Otherd := 'D';// ----------- check if Keyword has been specified -- //

                // -----check if keyword exists ----//
                Loankeywords.Reset;
                Loankeywords.SetRange(Loankeywords.Keyword, Otherd);
                if Loankeywords.FindFirst then begin

                    // -- Keyword found: PROCESS KEYWORD

                    TRAmount := AmountToCharge - TotalCharges;
                    RunBal := TRAmount;

                    if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Deposit Contribution")
                       or (Loankeywords."Destination Type" = Loankeywords."destination type"::"Shares Capital")
                       then begin


                        destAccNo := '';
                        destSavAccs.Reset;
                        destSavAccs.SetRange(destSavAccs."Member No.", saccoAccount."Member No.");
                        if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Deposit Contribution") then begin
                            destSavAccs.SetRange(destSavAccs."Product Type", 'NWD');
                        end else if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Shares Capital") then begin
                            destSavAccs.SetRange(destSavAccs."Product Type", 'SC');
                        end else begin
                            //--
                            destAccNo := '';
                        end;
                        /* IF destSavAccs.Blocked<>destSavAccs.Blocked::" " THEN BEGIN
                          COOPTRANS.Messages:='Account '+destSavAccs."No."+' Blocked';
                          COOPTRANS.MODIFY;
                          EXIT;
                          END;*/
                        if destSavAccs.Find('-') then destAccNo := destSavAccs."No.";

                        // -- DESTINATION IN DEP. CONTRIB, SHARE CAP., BEN. FUNDS

                        //Dr Bank
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, MPESAPaybill, -(Amount), CopyStr(Description, 1, 50)
                                  , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                  , 'MPESA-DPT'
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //Cr Bank Tarrif Charges
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, MPesaAccount, -(TariffCharges), 'MPESA Corporate Charges'
                                  , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                  , ''
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //CR Revenue
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, MPesaChargesAccount, -(MPesaCharges), 'MPESA Deposit Charges'
                                  , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                  , ''
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");



                        //DR Sacco with Coretec Deposit charges
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, '700-000-130', Msaccocharge, 'MSACCO Deposit Charges'
                                  , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                  , savAccNo
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //CR Coretec
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, Msaccoacc, -(Msaccocharge), 'MSACCO Deposit Charges'
                                  , DocumentNo, GenJournalLine."account type"::Vendor
                                  , savAccNo
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //Cr Savings
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, savAccNo, -(TRAmount), CopyStr(Description, 1, 50)
                                  , DocumentNo, GenJournalLine."account type"::Savings
                                  , 'MPESA '
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //Dr Savings and Cr UDF/SC
                        // Dr savings
                        if (destAccNo <> '') then begin
                            LineNo := LineNo + 10000;
                            AccountEntry(JTemplate, JBatch
                                      , LineNo, savAccNo, TRAmount, CopyStr(Description, 1, 50)
                                      , DocumentNo, GenJournalLine."account type"::Savings
                                      , 'MPESA'
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                            // Cr UDF/SC
                            LineNo := LineNo + 10000;
                            AccountEntry(JTemplate, JBatch
                                      , LineNo, destAccNo, -(TRAmount), CopyStr(Description, 1, 50)
                                      , DocumentNo, GenJournalLine."account type"::Savings
                                      , 'MPESA'
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                        end;
                        //

                        COOPTRANS.Posted := true;
                        COOPTRANS."Needs Change" := false;
                        COOPTRANS.Messages := 'COMPLETED SUCCESSFULLY';
                        COOPTRANS."Date Posted" := Today;
                        COOPTRANS."Time Posted" := Time;
                        COOPTRANS.Modify;

                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                        GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                        if GenJournalLine.Find('-') then begin
                            repeat
                                GLPosting.Run(GenJournalLine);
                            until GenJournalLine.Next = 0;
                        end;
                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                        GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                        GenJournalLine.DeleteAll;
                        // -- END DESTINATION IN DEP. CONTRIB, SHARE CAP., BEN. FUNDS
                        Asting := '';
                        WorkingString := '';
                        string1 := '';
                        string2 := '';
                        FullString := '';
                        Asting := COOPTRANS.Description;
                        WorkingString := ConvertStr(Asting, ' ', ',');
                        string1 := SelectStr(1, WorkingString);
                        string2 := SelectStr(2, WorkingString);
                        FullString := string1 + ' ' + string2;

                        Txt004Msg := 'Dear ' + saccoAccount.Name + ', ' + FullString + ' has deposited KSHs.' + Format(Amount * -1) + ' to your account. Ref:' + COOPTRANS."Document No."
                        + ' Download M-Lainisha App.Click https://bit.ly/3ooyMEO';
                        Sendsms.SendSms(Source::"Deposit Confirmation", saccoAccount."Mobile Phone No", Txt004Msg, COOPTRANS."Account No.", saccoAccount."No.", false);
                        keyworsmsa.Reset;
                        keyworsmsa.SetRange(Account, saccoAccount."No.");
                        if keyworsmsa.Find('-') then begin
                            Sendsms.SendSms(Source::"Deposit Confirmation", keyworsmsa."Mobile Phone No.", Txt004Msg, COOPTRANS."Account No.", saccoAccount."No.", false);
                        end;
                    end else if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Loan Repayment") then begin
                        // -- loan repayments
                        loanno := '';

                        LoanAppForm2.Reset;
                        //LoanAppForm2.SETRANGE(LoanAppForm2."Loan Account",saccoAccount."No.");
                        LoanAppForm2.SetRange(LoanAppForm2."Member No.", saccoAccount."Member No.");
                        LoanAppForm2.SetRange(LoanAppForm2."Loan Product Type", Loankeywords."Loan Code");
                        if LoanAppForm2.Find('-') then begin
                            repeat
                                LoanAppForm2.CalcFields(LoanAppForm2."Outstanding Balance", LoanAppForm2."Outstanding Interest");
                                if (LoanAppForm2."Outstanding Balance" + LoanAppForm2."Outstanding Interest") > 0 then
                                    loanno := LoanAppForm2."Loan No.";
                            until LoanAppForm2.Next = 0;
                        end;



                        if loanno <> '' then begin //Check if loan number is empty

                            LoanAppForm.Reset;
                            LoanAppForm.SetRange(LoanAppForm."Loan No.", loanno);
                            if LoanAppForm.Find('+') then begin

                                LoanAppForm.CalcFields(LoanAppForm."Outstanding Balance", LoanAppForm."Outstanding Interest");

                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, MPESAPaybill, -(Amount), CopyStr(Description, 1, 50)
                                      , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                      , 'MPESA-DPT'
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, MPesaAccount, -(TariffCharges), 'MPESA Corporate Charges'
                                      , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                      , ''
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                //CR Revenue
                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, MPesaChargesAccount, -(MPesaCharges), 'MPESA Deposit Charges'
                                      , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                      , ''
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                //DR Sacco with Coretec Deposit charges
                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, '700-000-130', Msaccocharge, 'MSACCO Deposit Charges'
                                      , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                      , savAccNo
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                //CR Coretec
                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, Msaccoacc, -(Msaccocharge), 'MSACCO Deposit Charges'
                                      , DocumentNo, GenJournalLine."account type"::Vendor
                                      , ''
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                if LoanAppForm."Outstanding Interest" > 0 then begin

                                    if RunBal > LoanAppForm."Outstanding Interest" then
                                        OutstandingInterestAmount := -LoanAppForm."Outstanding Interest"
                                    else
                                        OutstandingInterestAmount := -RunBal;
                                    LineNo := LineNo + 10000;
                                    AccountEntryLoanRepayment(JTemplate, JBatch
                                          , LineNo, LoanAppForm."Loan Account", OutstandingInterestAmount, 'MSACCO Interest Payment'
                                          , DocumentNo, GenJournalLine."account type"::Credit
                                          , ''
                                          , TranDate, saccoAccount."Global Dimension 1 Code", ''
                                          , GenJournalLine."transaction type"::"Interest Paid"
                                          , LoanAppForm."Loan No.");

                                    RunBal := RunBal + OutstandingInterestAmount;

                                end;

                                if RunBal > 0 then begin

                                    LineNo := LineNo + 10000;
                                    AccountEntryLoanRepayment(JTemplate, JBatch
                                          , LineNo, LoanAppForm."Loan Account", -(RunBal), 'MSACCO Loan Repayment'
                                          , DocumentNo, GenJournalLine."account type"::Credit
                                          , ''
                                          , TranDate, saccoAccount."Global Dimension 1 Code", ''
                                          , GenJournalLine."transaction type"::Repayment
                                          , LoanAppForm."Loan No.");
                                end;


                                COOPTRANS.Posted := true;
                                COOPTRANS."Needs Change" := false;
                                COOPTRANS.Messages := '';
                                COOPTRANS."Date Posted" := Today;
                                COOPTRANS."Time Posted" := Time;
                                COOPTRANS.Modify;

                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                if GenJournalLine.Find('-') then begin
                                    repeat
                                        GLPosting.Run(GenJournalLine);
                                    until GenJournalLine.Next = 0;
                                end;
                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                GenJournalLine.DeleteAll;

                                /*
                                Sendsms.SendSmsAlert('LOANREPAY',BOSAAcct."Phone No." ,'Dear '+LoanAppForm."Client Name"+
                                          ',you have deposited KSHs.'+ FORMAT(Amount*-1)+
                                                ' to Loan No '+ LoanAppForm."Loan  No."+
                                                '. New balance is '+ FORMAT((LoanAppForm."Outstanding Balance"))+ '. M-SACCO.'
                                          ,TRUE,Acct."No.",SMSMsgs."Source Type"::"Loan Repayment" );
                                 */

                            end; //

                        end else begin

                            COOPTRANS.Posted := false;
                            COOPTRANS."Needs Change" := true;
                            COOPTRANS.Messages := 'Loan type code ' + Loankeywords."Loan Code" + ', does not exist';
                            COOPTRANS.Changed := false;
                            COOPTRANS.Modify;

                        end;  //End of Checking if loan no exist

                        // -- end loan repayments

                    end else begin

                        // -- KEYWORD DESTINATION NOT IN ANY CASE SPECIFIED ABOVE
                        // -- logically impossible -- //
                        // -- END KEYWORD DESTINATION NOT IN ANY CASE SPECIFIED ABOVE

                    end;
                    // -- end Keyword found: PROCESS KEYWORD



                end else begin


                    // -- Keyword not found: POST TO FOSA
                    /*IF saccoAccount.Blocked<>saccoAccount.Blocked::" " THEN BEGIN
                        COOPTRANS.Messages:='Account '+saccoAccount."No."+' Blocked';
                        COOPTRANS.MODIFY;
                        EXIT;
                        END;*/
                    if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                        COOPTRANS.Posted := false;
                        COOPTRANS."Needs Change" := true;
                        COOPTRANS.Messages := 'Transaction on acc ' + saccoAccount."No." + ' is ' + Format(saccoAccount.Status);
                        COOPTRANS.Changed := false;
                        COOPTRANS.Modify;
                    end;

                    //Dr Bank
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                                , LineNo, MPESAPaybill, -(Amount), Description
                                , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                , 'MPESA-DPT'
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr Member savings acc
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , savAccNo, Amount, Description
                                , DocumentNo, GenJournalLine."account type"::Savings
                                , 'MPESA-DPT'
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr Bank Tarrif Charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , MPESAPaybill, -(TariffCharges), 'MPESA Corporate Charges'
                                , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                    //SACCO CHARGE

                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , Saccogl, -(Saccocharge), 'MPESA Corporate Charges'
                                , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                    //CORETEC

                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , MPESAPaybill, -(Coreteccharge), 'MPESA Corporate Charges'
                                , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                    //Dr Member savings account - total Charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , savAccNo, TotalCharges, 'MPESA Deposit Charges'
                                , DocumentNo, GenJournalLine."account type"::Savings
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //CR Revenue
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , MPesaChargesAccount, -(MPesaCharges), 'MPESA Deposit Charges'
                                , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");



                    //DR Sacco with Coretec Deposit charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, '700-000-130', Msaccocharge, 'MSACCO Deposit Charges'
                              , DocumentNo, GenJournalLine."account type"::"G/L Account"
                              , savAccNo
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr CoreTEC
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , Msaccoacc, -(Msaccocharge), 'Msacco Deposit Charges'
                                , DocumentNo, GenJournalLine."account type"::Vendor
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    COOPTRANS.Posted := true;
                    COOPTRANS."Needs Change" := false;
                    COOPTRANS.Messages := 'Completed Successfully';
                    COOPTRANS."Date Posted" := Today;
                    COOPTRANS."Time Posted" := Time;
                    COOPTRANS.Modify;


                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", JTemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    if GenJournalLine.Find('-') then begin
                        repeat
                            GLPosting.Run(GenJournalLine);
                        until GenJournalLine.Next = 0;
                    end;
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", JTemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    GenJournalLine.DeleteAll;

                    Response := 0;
                    Asting := '';
                    WorkingString := '';
                    string1 := '';
                    string2 := '';
                    FullString := '';
                    Asting := COOPTRANS.Description;
                    WorkingString := ConvertStr(Asting, ' ', ',');
                    //string1:= SELECTSTR(1,WorkingString);
                    //string2:= SELECTSTR(5,WorkingString);
                    FullString := string1 + ' ' + string2;
                    // -- end Keyword not found: POST TO FOSA
                    Txt004Msg := 'Dear ' + saccoAccount.Name + ', ' + Format(Amount) + ' has been deposited KSHs.' + Format(Amount * -1) + ' to your account. Ref:' + COOPTRANS."Document No."
                      + ' Download M-Lainisha App.Click https://bit.ly/3ooyMEO';
                    Sendsms.SendSms(Source::"Deposit Confirmation", saccoAccount."Mobile Phone No", Txt004Msg, COOPTRANS."Account No.", saccoAccount."No.", false);
                end;
                keyworsmsa.Reset;
                keyworsmsa.SetRange(Account, saccoAccount."No.");
                if keyworsmsa.Find('-') then begin
                    Sendsms.SendSms(Source::"Deposit Confirmation", keyworsmsa."Mobile Phone No.", Txt004Msg, COOPTRANS."Account No.", saccoAccount."No.", false);
                end;
                // -----end check if keyword exists ----//



            end else begin

                // -- account no(ID number not found)
                COOPTRANS.Messages := 'Account No.(ID number) ' + COOPTRANS."Account No." + ' not found:';
                COOPTRANS."Needs Change" := true;
                COOPTRANS.Posted := false;
                COOPTRANS.Modify;
                Response := 2;
                // -- end account no(ID number not found)

            end;


        end else begin

            // -- document no. not found !! should not get here
            COOPTRANS.Messages := 'Document No. ' + COOPTRANS."Document No." + ' not found:';
            COOPTRANS."Needs Change" := true;
            COOPTRANS.Posted := false;
            COOPTRANS.Modify;
            Response := 2;
            // -- end document no. not found !! should not get here

        end;





    end;

    local procedure InsertToJournalMDeposits(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[100]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]) Response: Integer
    var
        memb: Record Members;
        savAccNo: Text[20];
    begin
        // deprecated: use PostDepositInsertToJournal
        exit;

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        if MPESATRANS.FindFirst then begin
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
            GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
            GenJournalLine.DeleteAll;

            GenBatches.Reset;
            GenBatches.SetRange(GenBatches."Journal Template Name", 'MSACCO');
            GenBatches.SetRange(GenBatches.Name, 'MPESA-OL');
            if GenBatches.Find('-') = false then begin
                GenBatches.Init;
                GenBatches."Journal Template Name" := 'MSACCO';
                GenBatches.Name := 'MPESA-OL';
                GenBatches.Description := 'M-PESA Transactions';
                GenBatches.Validate(GenBatches."Journal Template Name");
                GenBatches.Validate(GenBatches.Name);
                GenBatches.Insert;
            end;

            MPesaCharges := 0;
            MPesaChargesAccount := '';
            Msaccocharge := 0;
            Msaccoacc := '';
            TotalCharges := 0;
            TariffCharges := 0;
            AmountToCharge := 0;

            //Get Paybill Bank Account
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'PAYBILLBANK');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Bank Account No");
                MPESAPaybill := MsaccoChargesSetup."Bank Account No";
            end;

            //Get Sacco Deposit Charges G/L
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'MSACCOD');
            if Charges.Find('-') then begin
                Charges.TestField(Charges."G/L Account");
                MPesaCharges := Charges."Charge Amount";
                MPesaChargesAccount := Charges."G/L Account";
            end;

            //Get Excise duty G/L
            ExciseDutyGL := GetExciseDutyGL();

            //Get Coretec Vendor Account and Charge Amount
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                //IF (Amount*-1)>100 THEN BEGIN//to incoperate 100 //now
                Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                //   END ELSE Msaccocharge:=0;
                Msaccoacc := MsaccoChargesSetup."Vendor No";
            end;

            //memb.RESET;
            //memb.SETRANGE("ID No.",account);
            //IF memb.FIND ('-') THEN BEGIN

            saccoAccount.Reset;
            //saccoAccount.SETRANGE(saccoAccount."Member No.",memb."No.");
            saccoAccount.SetRange(saccoAccount."ID No.", Account);
            saccoAccount.SetRange(saccoAccount."Product Type", 'SAVINGS');
            if saccoAccount.Find('-') then begin

                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    MPESATRANS.Messages := 'Account No. ' + MPESATRANS."Account No." + Format(saccoAccount.Status);
                    MPESATRANS."Needs Change" := true;
                    MPESATRANS.Posted := false;
                    MPESATRANS.Modify;
                    Response := 2;
                    exit;
                end;
                savAccNo := saccoAccount."No.";
                AmountToCharge := Amount * -1;
                if AmountToCharge < 100 then begin Msaccocharge := 0; end;
                TariffDetails.Reset;
                TariffDetails.SetRange(TariffDetails.Code, '');
                if TariffDetails.Find('-') then begin
                    repeat
                        if (AmountToCharge >= TariffDetails."Lower Limit") and (AmountToCharge <= TariffDetails."Upper Limit") then begin
                            TariffCharges := TariffDetails."Charge Amount";
                        end;
                    until TariffDetails.Next = 0;
                end;

                TotalCharges := MPesaCharges + TariffCharges + Msaccocharge;

                //Dr Bank
                LineNo := LineNo + 10000;
                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := 'MSACCO';
                GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                GenJournalLine."External Document No." := 'MPESA-DPT';
                GenJournalLine."Account No." := MPESAPaybill;
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Document No." := DocumentNo;
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := Description;
                GenJournalLine.Amount := Amount * -1;
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

                //Cr Member savings acc
                LineNo := LineNo + 10000;
                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := 'MSACCO';
                GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                GenJournalLine."Account No." := savAccNo;
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Document No." := DocumentNo;
                GenJournalLine."External Document No." := 'MPESA-DPT';
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := Description;
                GenJournalLine.Amount := Amount;
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

                //Cr Bank Tarrif Charges
                LineNo := LineNo + 10000;
                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := 'MSACCO';
                GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                GenJournalLine."Account No." := MPESAPaybill;
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Document No." := DocumentNo;
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'MPESA Corporate Charges';
                GenJournalLine.Amount := TariffCharges * -1;
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

                //Dr Member savings account - total Charges
                LineNo := LineNo + 10000;
                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := 'MSACCO';
                GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                GenJournalLine."Account No." := savAccNo;
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Document No." := DocumentNo;
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'MPESA Deposit Charges';
                GenJournalLine.Amount := TotalCharges;
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

                //CR Revenue
                LineNo := LineNo + 10000;
                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := 'MSACCO';
                GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                GenJournalLine."Account No." := MPesaChargesAccount;
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Document No." := DocumentNo;
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'MPESA Deposit Charges';
                GenJournalLine.Amount := MPesaCharges * -1;
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

                //Cr CoreTEC
                LineNo := LineNo + 10000;
                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := 'MSACCO';
                GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                GenJournalLine."Account No." := Msaccoacc;
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Document No." := DocumentNo;
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'MSacco Deposit Charges';
                GenJournalLine.Amount := Msaccocharge * -1;
                GenJournalLine.Validate(GenJournalLine.Amount);
                GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;


                MPESATRANS.Posted := true;
                MPESATRANS."Needs Change" := false;
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;


                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                if GenJournalLine.Find('-') then begin
                    repeat
                        GLPosting.Run(GenJournalLine);
                    until GenJournalLine.Next = 0;
                end;
                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                GenJournalLine.DeleteAll;

                Response := 0

            end else begin

                // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Deposits/Shares/Loan POSTING ~~~~~~~~~~~~~~~~~~~~~~~~
                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    MPESATRANS.Messages := 'Account No. ' + MPESATRANS."Account No." + Format(saccoAccount.Status);
                    MPESATRANS."Needs Change" := true;
                    MPESATRANS.Posted := false;
                    MPESATRANS.Modify;
                    Response := 2;
                    exit;
                end;

                if Otherd = '' then Otherd := 'D';

                if Account <> '' then begin

                    if Otherd <> '' then begin

                        Loankeywords.Reset;
                        Loankeywords.SetRange(Loankeywords.Keyword, Otherd);
                        if Loankeywords.FindFirst then begin


                            saccoAccount.Reset;
                            saccoAccount.SetRange(saccoAccount."No.", Account);
                            if saccoAccount.Find('-') then begin

                                MPesaCharges := 0;
                                MPesaChargesAccount := '';
                                Msaccocharge := 0;
                                Msaccoacc := '';
                                TotalCharges := 0;
                                TariffCharges := 0;
                                AmountToCharge := 0;

                                //Get Mpesa Paybill Bank Account
                                MsaccoChargesSetup.Reset;
                                MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'PAYBILLBANK');
                                if MsaccoChargesSetup.Find('-') then begin
                                    MsaccoChargesSetup.TestField(MsaccoChargesSetup."Bank Account No");
                                    MPESAPaybill := MsaccoChargesSetup."Bank Account No";
                                end;

                                //Get Sacco Deposits Charges G/L
                                Charges.Reset;
                                Charges.SetRange(Charges."Transaction Type", 'MSACCODEP');
                                if Charges.Find('-') then begin
                                    Charges.TestField(Charges."G/L Account");
                                    MPesaCharges := Charges."Charge Amount";
                                    MPesaChargesAccount := Charges."G/L Account";
                                end;

                                //Get Excise duty G/L
                                ExciseDutyGL := GetExciseDutyGL();

                                //Get Coretec Vendor Account and Charge Amount
                                MsaccoChargesSetup.Reset;
                                MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
                                if MsaccoChargesSetup.Find('-') then begin
                                    MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                                    //IF (Amount*-1)>100 THEN BEGIN//now
                                    Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                                    // END ELSE Msaccocharge:=0;
                                    Msaccoacc := MsaccoChargesSetup."Vendor No";
                                end;

                                AmountToCharge := Amount * -1;

                                TariffDetails.Reset;
                                TariffDetails.SetRange(TariffDetails.Code, '');
                                if TariffDetails.Find('-') then begin
                                    repeat
                                        if (AmountToCharge >= TariffDetails."Lower Limit") and (AmountToCharge <= TariffDetails."Upper Limit") then begin
                                            TariffCharges := TariffDetails."Charge Amount";
                                        end;
                                    until TariffDetails.Next = 0;
                                end;

                                TotalCharges := MPesaCharges + TariffCharges + Msaccocharge;


                                TRAmount := AmountToCharge - TotalCharges;
                                RunBal := TRAmount;
                                if RunBal < 100 then begin Msaccocharge := 0; end;
                                if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Deposit Contribution") or
                                   (Loankeywords."Destination Type" = Loankeywords."destination type"::"Shares Capital") or
                                   (Loankeywords."Destination Type" = Loankeywords."destination type"::"Benevolent Funds")
                                    then begin

                                    //Dr Bank
                                    LineNo := LineNo + 10000;
                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := 'MSACCO';
                                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                                    GenJournalLine."Account No." := MPESAPaybill;
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Document No." := DocumentNo;
                                    GenJournalLine."External Document No." := 'MPESA-DPT';
                                    GenJournalLine."Posting Date" := TranDate;
                                    GenJournalLine.Description := CopyStr(Description, 1, 50);
                                    GenJournalLine.Amount := Amount * -1;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    //Cr Bank Tarrif Charges
                                    LineNo := LineNo + 10000;
                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := 'MSACCO';
                                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                                    GenJournalLine."Account No." := MPesaAccount;
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Document No." := DocumentNo;
                                    GenJournalLine."Posting Date" := TranDate;
                                    GenJournalLine.Description := 'MPESA Corporate Charges';
                                    GenJournalLine.Amount := TariffCharges * -1;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    //CR Revenue
                                    LineNo := LineNo + 10000;
                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := 'MSACCO';
                                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                                    GenJournalLine."Account No." := MPesaChargesAccount;
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Document No." := DocumentNo;
                                    GenJournalLine."Posting Date" := TranDate;
                                    GenJournalLine.Description := 'MPESA Deposit Charges';
                                    GenJournalLine.Amount := MPesaCharges * -1;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                                    //  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    //Cr Coretec
                                    LineNo := LineNo + 10000;
                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := 'MSACCO';
                                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                    GenJournalLine."Account No." := Msaccoacc;
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Document No." := DocumentNo;
                                    GenJournalLine."Posting Date" := TranDate;
                                    GenJournalLine.Description := 'M-SACCO Deposit Charges';
                                    GenJournalLine.Amount := Msaccocharge * -1;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    //Cr Savings
                                    LineNo := LineNo + 10000;
                                    GenJournalLine.Init;
                                    GenJournalLine."Journal Template Name" := 'MSACCO';
                                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                    GenJournalLine."Line No." := LineNo;
                                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                    GenJournalLine."Account No." := saccoAccount."No.";
                                    GenJournalLine.Validate(GenJournalLine."Account No.");
                                    GenJournalLine."Document No." := DocumentNo;
                                    GenJournalLine."External Document No." := 'MPESA';
                                    GenJournalLine."Posting Date" := TranDate;
                                    GenJournalLine.Description := CopyStr(Description, 1, 50);
                                    GenJournalLine.Amount := TRAmount * -1;
                                    GenJournalLine.Validate(GenJournalLine.Amount);
                                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                    if GenJournalLine.Amount <> 0 then
                                        GenJournalLine.Insert;

                                    MPESATRANS.Posted := true;
                                    MPESATRANS."Needs Change" := false;
                                    MPESATRANS."Date Posted" := Today;
                                    MPESATRANS."Time Posted" := Time;
                                    MPESATRANS.Modify;

                                    GenJournalLine.Reset;
                                    GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                    GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                    if GenJournalLine.Find('-') then begin
                                        repeat
                                            GLPosting.Run(GenJournalLine);
                                        until GenJournalLine.Next = 0;
                                    end;
                                    GenJournalLine.Reset;
                                    GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                    GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                    GenJournalLine.DeleteAll;

                                end;


                                if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Loan Repayment") then begin

                                    loanno := '';

                                    LoanAppForm2.Reset;
                                    LoanAppForm2.SetRange(LoanAppForm2."Loan Account", saccoAccount."No.");
                                    LoanAppForm2.SetRange(LoanAppForm2."Loan Product Type", Loankeywords."Loan Code");
                                    if LoanAppForm2.Find('-') then begin
                                        repeat
                                            LoanAppForm2.CalcFields(LoanAppForm2."Outstanding Balance", LoanAppForm2."Outstanding Interest");
                                            if (LoanAppForm2."Outstanding Balance" + LoanAppForm2."Outstanding Interest") > 0 then
                                                loanno := LoanAppForm2."Loan No.";
                                        until LoanAppForm2.Next = 0;
                                    end;

                                    // ERROR(loanno);

                                    if loanno <> '' then begin //Check if loan number is empty

                                        LoanAppForm.Reset;
                                        LoanAppForm.SetRange(LoanAppForm."Loan No.", loanno);
                                        if LoanAppForm.Find('+') then begin

                                            LoanAppForm.CalcFields(LoanAppForm."Outstanding Balance", LoanAppForm."Outstanding Interest");

                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := 'MSACCO';
                                            GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                                            GenJournalLine."Account No." := MPESAPaybill;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := DocumentNo;
                                            GenJournalLine."External Document No." := 'MPESA-DPT';
                                            GenJournalLine."Posting Date" := TranDate;
                                            GenJournalLine.Description := CopyStr(Description, 1, 50);
                                            GenJournalLine.Amount := Amount * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                                            // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                            // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := 'MSACCO';
                                            GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                                            GenJournalLine."Account No." := MPesaAccount;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := DocumentNo;
                                            GenJournalLine."Posting Date" := TranDate;
                                            GenJournalLine.Description := 'MPESA Corporate Charges';
                                            GenJournalLine.Amount := TariffCharges * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                                            // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                            // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            //CR Revenue
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := 'MSACCO';
                                            GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                                            GenJournalLine."Account No." := MPesaChargesAccount;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := DocumentNo;
                                            GenJournalLine."Posting Date" := TranDate;
                                            GenJournalLine.Description := 'MPESA Deposit Charges';
                                            GenJournalLine.Amount := MPesaCharges * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                                            //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                            // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            //CR Coretec
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := 'MSACCO';
                                            GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                                            GenJournalLine."Account No." := Msaccoacc;
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Document No." := DocumentNo;
                                            GenJournalLine."Posting Date" := TranDate;
                                            GenJournalLine.Description := 'M-SACCO Deposit Charges';
                                            GenJournalLine.Amount := Msaccocharge * -1;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                            GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                                            // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                            // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;

                                            if LoanAppForm."Outstanding Interest" > 0 then begin

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := 'MSACCO';
                                                GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := LoanAppForm."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := DocumentNo;
                                                GenJournalLine."External Document No." := '';
                                                GenJournalLine."Posting Date" := TranDate;
                                                GenJournalLine.Description := 'M-SACCO Interest Payment';
                                                if RunBal > LoanAppForm."Outstanding Interest" then
                                                    GenJournalLine.Amount := -LoanAppForm."Outstanding Interest"
                                                else
                                                    GenJournalLine.Amount := -RunBal;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                                if GenJournalLine."Shortcut Dimension 1 Code" = '' then begin
                                                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                                end;
                                                GenJournalLine."Loan No" := LoanAppForm."Loan No.";
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;

                                                RunBal := RunBal + GenJournalLine.Amount;
                                            end;

                                            if RunBal > 0 then begin

                                                LineNo := LineNo + 10000;
                                                GenJournalLine.Init;
                                                GenJournalLine."Journal Template Name" := 'MSACCO';
                                                GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                                                GenJournalLine."Line No." := LineNo;
                                                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                                GenJournalLine."Account No." := LoanAppForm."Loan Account";
                                                GenJournalLine.Validate(GenJournalLine."Account No.");
                                                GenJournalLine."Document No." := DocumentNo;
                                                GenJournalLine."External Document No." := '';
                                                GenJournalLine."Posting Date" := TranDate;
                                                GenJournalLine.Description := 'M-SACCO Loan Repayment';
                                                GenJournalLine.Amount := -RunBal;
                                                GenJournalLine.Validate(GenJournalLine.Amount);
                                                GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                                GenJournalLine."Loan No" := LoanAppForm."Loan No.";
                                                if GenJournalLine."Shortcut Dimension 1 Code" = '' then begin
                                                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                                                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                                                end;
                                                if GenJournalLine.Amount <> 0 then
                                                    GenJournalLine.Insert;

                                            end;

                                            //MPESATRANS."Transaction Time":=TIME;
                                            MPESATRANS.Posted := true;
                                            MPESATRANS."Needs Change" := false;
                                            MPESATRANS."Date Posted" := Today;
                                            MPESATRANS."Time Posted" := Time;
                                            MPESATRANS.Modify;

                                            GenJournalLine.Reset;
                                            GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                            GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                            if GenJournalLine.Find('-') then begin
                                                repeat
                                                    GLPosting.Run(GenJournalLine);
                                                until GenJournalLine.Next = 0;
                                            end;
                                            GenJournalLine.Reset;
                                            GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                            GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                            GenJournalLine.DeleteAll;

                                            /*
                                            Sendsms.SendSmsAlert('LOANREPAY',BOSAAcct."Phone No."
                                                      ,'Dear '+LoanAppForm."Client Name"+
                                                      ',you have deposited KSHs.'+
                                                            FORMAT(Amount*-1)+
                                                            ' to Loan No '+ LoanAppForm."Loan  No."+
                                                            '. New balance is '+
                                                            FORMAT((LoanAppForm."Outstanding Balance"))+
                                                            ' Thank you for Patronizing Mombasa Port Sacco.'
                                                      ,TRUE,Acct."No.",SMSMsgs."Source Type"::"Loan Repayment" );
                                             */

                                        end; //

                                    end else begin

                                        MPESATRANS.Posted := false;
                                        MPESATRANS."Needs Change" := true;
                                        MPESATRANS.Messages := 'Bosa Acc ' + saccoAccount."No." + ', loan type code ' + Loankeywords."Loan Code" + ', does not exist';
                                        MPESATRANS.Changed := false;
                                        MPESATRANS.Modify;

                                    end;  //End of Checking if loan no exist

                                end; //End checking if loan repayment



                            end else begin
                                //MPESATRANS."Transaction Time":=TIME;
                                MPESATRANS.Messages := 'Account No. ' + MPESATRANS."Account No." + ' not found:';
                                MPESATRANS."Needs Change" := true;
                                MPESATRANS.Posted := false;
                                MPESATRANS.Modify;
                                Response := 2;

                            end;

                        end else begin
                            //MPESATRANS."Transaction Time":=TIME;
                            MPESATRANS.Messages := 'Account No. ' + MPESATRANS."Account No." + ' not found';
                            MPESATRANS."Needs Change" := true;
                            MPESATRANS.Posted := false;
                            MPESATRANS.Modify;
                            Response := 2;
                        end;

                    end else begin
                        ;

                        if Otherd = '' then begin
                            MPESATRANS.Messages := 'Key word empty.';
                            MPESATRANS."Needs Change" := true;
                            MPESATRANS.Posted := false;
                            MPESATRANS.Modify;
                            Response := 2;
                        end;

                    end;

                end;

            end;

        end;
        //END ELSE BEGIN

        //END;

    end;


    procedure PostWithdrawals()
    begin
        MPESATRANS1.Reset;
        MPESATRANS1.SetRange(MPESATRANS1.Posted, false);
        MPESATRANS1.SetFilter(MPESATRANS1."Transaction Type", '%1', 'Withdrawal');//,'Airtime');
                                                                                  // MPESATRANS1.SETRANGE(MPESATRANS1."Transaction Type",'Withdrawal');
                                                                                  // MPESATRANS1.SETRANGE(MPESATRANS1."Document No.",'TAT9Y1JDIT9987HT');
        if MPESATRANS1.FindFirst then begin
            repeat
                InsertToJournalMWithdrawals2(MPESATRANS1."Document No."
                            , MPESATRANS1."Transaction Type"
                            , MPESATRANS1.Description
                            , MPESATRANS1."Transaction Date"
                            , MPESATRANS1."Account No."
                            , MPESATRANS1.Amount
                            , MPESATRANS1."Key Word");
            until MPESATRANS1.Next = 0;
        end;
        /*
        MPESATRANS1.RESET;
        MPESATRANS1.SETRANGE(MPESATRANS1.Posted,FALSE);
        MPESATRANS1.SETFILTER(MPESATRANS1."Transaction Type",'%1','Withdrawal');
        //MPESATRANS1.SETRANGE(MPESATRANS1."Document No.",'LKH28QIWQW');
        IF  MPESATRANS1.FINDFIRST THEN BEGIN
          REPEAT
            InsertToJournalMWithdrawals(MPESATRANS1."Document No."
                        ,MPESATRANS1."Transaction Type"
                        ,MPESATRANS1.Description
                        ,MPESATRANS1."Transaction Date"
                        ,MPESATRANS1."Account No."
                        ,MPESATRANS1.Amount
                        ,MPESATRANS1."Key Word");
          UNTIL MPESATRANS1.NEXT =0;
        END;
          MPESATRANS1.RESET;
        MPESATRANS1.SETRANGE(MPESATRANS1.Posted,FALSE);
        MPESATRANS1.SETFILTER(MPESATRANS1."Transaction Type",'%1','Airtime');
        //MPESATRANS1.SETRANGE(MPESATRANS1."Document No.",'LKH28QIWQW');
        IF  MPESATRANS1.FINDFIRST THEN BEGIN
          REPEAT
            Inserttojournalairtime(MPESATRANS1."Document No."
                        ,MPESATRANS1."Transaction Type"
                        ,MPESATRANS1.Description
                        ,MPESATRANS1."Transaction Date"
                        ,MPESATRANS1."Account No."
                        ,MPESATRANS1.Amount
                        ,MPESATRANS1."Key Word");
          UNTIL MPESATRANS1.NEXT =0;
        END;
        */

    end;

    local procedure InsertToJournalMWithdrawals(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[100]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]) Response: Integer
    var
        tieredCharges: Record "Tiered Charges Lines";
    begin

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        MPESATRANS.SetRange(MPESATRANS.Description, Description);

        if MPESATRANS.FindFirst then begin
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
            GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
            GenJournalLine.DeleteAll;

            GenBatches.Reset;
            GenBatches.SetRange(GenBatches."Journal Template Name", 'MSACCO');
            GenBatches.SetRange(GenBatches.Name, 'MPESA-OL');
            if GenBatches.Find('-') = false then begin
                GenBatches.Init;
                GenBatches."Journal Template Name" := 'MSACCO';
                GenBatches.Name := 'MPESA-OL';
                GenBatches.Description := 'M-PESA Transactions';
                GenBatches.Validate(GenBatches."Journal Template Name");
                GenBatches.Validate(GenBatches.Name);
                GenBatches.Insert;
            end;

            MPesaCharges := 0;
            MPesaChargesAccount := '';
            Msaccocharge := 0;
            Msaccoacc := '';
            TotalCharges := 0;
            MPesaAccount := '';

            //Get Utility Bank Account
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'UTILITYBANK');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Bank Account No");
                MPesaAccount := MsaccoChargesSetup."Bank Account No";
            end;


            //Get Sacco Withdrawal Charges G/L
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'MSACCOW');
            if Charges.Find('-') then begin
                Charges.TestField(Charges."G/L Account");
                MPesaCharges := Charges."Charge Amount"; // this will be replaced below with values from tiered charges
                MPesaChargesAccount := Charges."G/L Account";
            end;

            tieredCharges.Reset;
            tieredCharges.SetRange(tieredCharges.Code, '08');
            tieredCharges.SetFilter(tieredCharges."Lower Limit", '<=%1', Amount);
            tieredCharges.SetFilter(tieredCharges."Upper Limit", '>=%1', Amount);
            if tieredCharges.FindFirst then begin
                MPesaCharges := tieredCharges."Additional Sacco Charges";
                //BankCharges:=tieredCharges."Bank charge";
            end;

            //Get Coretec Vendor Account and Charge Amount
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                Msaccoacc := MsaccoChargesSetup."Vendor No";
            end;

            TotalCharges := MPesaCharges + Msaccocharge;

            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Account);
            if saccoAccount.Find('-') then begin

                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    MPESATRANS.Messages := 'Account No. ' + MPESATRANS."Account No." + Format(saccoAccount.Status);
                    MPESATRANS."Needs Change" := true;
                    MPESATRANS.Posted := false;
                    MPESATRANS.Modify;
                    Response := 2;
                    exit;
                end;

                if Description <> 'Business Payment Charge' then begin

                    //Dr Savings Account
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."External Document No." := 'MPESA W/D';
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := Amount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Cr Bank
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                    GenJournalLine."Account No." := MPesaAccount;
                    GenJournalLine."External Document No." := 'MPESA W/D';
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := Amount * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                end;


                if Description = 'Business Payment Charge' then begin

                    TotalCharges := 0;
                    TotalCharges := MPesaCharges + MPESATRANS.Amount + Msaccocharge;

                    //Dr Bank
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                    GenJournalLine."Account No." := MPesaAccount;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA Corporate Charges';
                    GenJournalLine.Amount := Amount * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Dr Member - total Charges
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA W/D Charges';
                    GenJournalLine.Amount := TotalCharges;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Cr Revenue
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := MPesaChargesAccount;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'MPESA W/D Charges';
                    GenJournalLine.Amount := (MPesaCharges) * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Cr CoreTEC
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := Msaccoacc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'MSACCO W/D Charges';
                    GenJournalLine.Amount := Msaccocharge * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                end;

                MPESATRANS.Posted := true;
                MPESATRANS."Needs Change" := false;
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;

                //MARK BUFFER AS POSTED
                ATMTrans.Reset;
                ATMTrans.SetRange(ATMTrans.Posted, false);
                ATMTrans.SetRange(ATMTrans."Unit ID", 'M-PESA');
                ATMTrans.SetRange(ATMTrans."Account No", Account);
                ATMTrans.SetRange(ATMTrans.Amount, Amount);
                if ATMTrans.Find('-') then begin
                    repeat
                        ATMTrans.Posted := true;
                        ATMTrans."Posting Date" := Today;
                        ATMTrans.Modify;
                    until ATMTrans.Next = 0
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                if GenJournalLine.Find('-') then begin
                    repeat
                        GLPosting.Run(GenJournalLine);
                    until GenJournalLine.Next = 0;
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                GenJournalLine.DeleteAll;

                Response := 0
            end;
        end;
    end;


    procedure PostWithdrawals2()
    begin

        MPESATRANS1.Reset;
        MPESATRANS1.SetRange(MPESATRANS1.Posted, false);
        MPESATRANS1.SetFilter(MPESATRANS1."Transaction Type", '%1', 'Airtime');
        // MPESATRANS1.SETRANGE(MPESATRANS1."Transaction Type",'Withdrawal');
        //MPESATRANS1.SETRANGE(MPESATRANS1."Document No.",'LKH28QIWQW');
        if MPESATRANS1.FindFirst then begin
            repeat
                InsertToJournalairtime2(MPESATRANS1."Document No."
                            , MPESATRANS1."Transaction Type"
                            , MPESATRANS1.Description
                            , MPESATRANS1."Transaction Date"
                            , MPESATRANS1."Account No."
                            , MPESATRANS1.Amount
                            , MPESATRANS1."Key Word");
            until MPESATRANS1.Next = 0;
        end;

    end;

    local procedure InsertToJournalMWithdrawals2(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[100]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]) Response: Integer
    var
        tieredCharges: Record "Tiered Charges Lines";
        exciseDutyGL: Text[30];
    begin

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        MPESATRANS.SetRange(MPESATRANS.Description, Description);

        if MPESATRANS.FindFirst then begin
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
            GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
            GenJournalLine.DeleteAll;

            GenBatches.Reset;
            GenBatches.SetRange(GenBatches."Journal Template Name", 'MSACCO');
            GenBatches.SetRange(GenBatches.Name, 'MPESA-OL');
            if GenBatches.Find('-') = false then begin
                GenBatches.Init;
                GenBatches."Journal Template Name" := 'MSACCO';
                GenBatches.Name := 'MPESA-OL';
                GenBatches.Description := 'M-PESA Transactions';
                GenBatches.Validate(GenBatches."Journal Template Name");
                GenBatches.Validate(GenBatches.Name);
                GenBatches.Insert;
            end;

            MPesaCharges := 0;
            MPesaChargesAccount := '';
            Msaccocharge := 0;
            Msaccoacc := '';
            TotalCharges := 0;
            MPesaAccount := '';
            exciseDutyGL := '';
            exciseDutyRate := 0;

            //Get Utility Bank Account
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'UTILITYBANK');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Bank Account No");
                MPesaAccount := MsaccoChargesSetup."Bank Account No";
            end;


            //Get Sacco Withdrawal Charges G/L
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'MSACCOW');
            if Charges.Find('-') then begin
                Charges.TestField(Charges."G/L Account");
                MPesaCharges := Charges."Charge Amount"; // this will be replaced below with values from tiered charges
                MPesaChargesAccount := Charges."G/L Account";
            end;


            //Get Coretec Vendor Account and Charge Amount
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                Msaccoacc := MsaccoChargesSetup."Vendor No";

            end;

            GenLedgerSetup.Get;
            GenLedgerSetup.TestField(GenLedgerSetup."Excise Duty G/L");

            exciseDutyGL := GenLedgerSetup."Excise Duty G/L";
            exciseDutyRate := GetExciseDutyRate1();
            TotalCharges := MPesaCharges + Msaccocharge;

            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Account);
            if saccoAccount.Find('-') then begin
                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    MPESATRANS.Messages := 'Account No. ' + MPESATRANS."Account No." + Format(saccoAccount.Status);
                    MPESATRANS."Needs Change" := true;
                    MPESATRANS.Posted := false;
                    MPESATRANS.Modify;
                    Response := 2;
                    exit;
                end;
                /*IF ("Transaction Type"='CWITHJD') OR ("Transaction Type"='LCW')
           THEN IF Account.GET("Account No") THEN BEGIN
             IF Product.GET(Account."Product Type") THEN BEGIN
               IF Account."Last Withdrawal Date"=0D THEN Account."Last Withdrawal Date":=20250101D; Account.MODIFY;
               IF (CALCDATE(Product."Withdrawal Interval",Account."Last Withdrawal Date")>TODAY) THEN ERROR('Withrawal can only happen after %1',Product."Withdrawal Interval")
               END;
               END;
         */
                if saccoAccount.Get(Account) then begin
                    if (saccoAccount."Product Type" = 'LENGO') or (saccoAccount."Product Type" = 'JD') then begin

                        if ProdF.Get(saccoAccount."Product Type") then begin
                            if saccoAccount."Last Withdrawal Date" = 0D then saccoAccount."Last Withdrawal Date" := 20250101D;
                            saccoAccount.Modify;
                            if (CalcDate(ProdF."Withdrawal Interval", saccoAccount."Last Withdrawal Date") > Today) then
                                MPESATRANS.Messages := 'Withrawal can only happen after ' + Format(ProdF."Withdrawal Interval");//'Account No. ' + MPESATRANS."Account No." +' FORMAT(saccoAccount.Status);
                            MPESATRANS."Needs Change" := true;
                            MPESATRANS.Posted := false;
                            MPESATRANS.Modify;
                            Response := 2;
                            exit;
                            // ERROR('Withrawal can only happen after %1',ProdF."Withdrawal Interval")
                        end;
                    end;
                end;


                if Description <> 'Business Payment Charge' then begin

                    tieredCharges.Reset;
                    tieredCharges.SetRange(tieredCharges.Code, '08');
                    tieredCharges.SetFilter(tieredCharges."Lower Limit", '<=%1', Amount);
                    tieredCharges.SetFilter(tieredCharges."Upper Limit", '>=%1', Amount);
                    if tieredCharges.FindFirst then begin
                        MPesaCharges := tieredCharges."Additional Sacco Charges";
                        //BankCharges:=tieredCharges."Bank charge";
                        //%BELOW 100
                        if Amount <= 100 then MPesaCharges := tieredCharges.Percentage * 0.01 * Amount;
                    end;

                    //Dr Savings Account
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."External Document No." := 'MPESA W/D';
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := Amount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    /// GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Cr Bank
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                    GenJournalLine."Account No." := MPesaAccount;
                    GenJournalLine."External Document No." := 'MPESA W/D';
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := Amount * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;


                    //Dr Savings Acc - Sacco Comm + (SaccoComm*0.1) Ex.Duty
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."External Document No." := 'MPESA w/d';
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA W/D SACCO commission';
                    GenJournalLine.Amount := MPesaCharges + (MPesaCharges * (exciseDutyRate / 100));//MPesaCharges+(MPesaCharges*0.1);
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;
                    //End Dr Savings Acc - Sacco Comm + (SaccoComm*0.1) Ex.Duty


                    //Cr Sacco Commission aka Revenue
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := MPesaChargesAccount;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'MPESA W/D SACCO commission';
                    GenJournalLine.Amount := (MPesaCharges) * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;
                    //End Dr Sacco Commission


                    //Cr Sacco Comm Excise Duty
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;//"G/L Account";
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := GenSetUp."excise duty vendor No 15%";//'VEND0107';//exciseDutyGL;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'Excise duty on MPESA W/D SACCO commission 15%';
                    GenJournalLine.Amount := (MPesaCharges * (exciseDutyRate / 100)) * -1;//(MPesaCharges*0.1) *-1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;
                    //End Cr Sacco Comm Excise Duty


                end;


                if Description = 'Business Payment Charge' then begin

                    TotalCharges := 0;
                    //TotalCharges:= MPesaCharges + MPESATRANS.Amount + Msaccocharge;
                    TotalCharges := MPESATRANS.Amount + Msaccocharge;

                    //Dr Bank
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"Bank Account";
                    GenJournalLine."Account No." := MPesaAccount;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA Corporate Charges';
                    GenJournalLine.Amount := Amount * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Dr Member - total Charges
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA W/D Charges';
                    GenJournalLine.Amount := TotalCharges;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //        //Cr Revenue
                    //        LineNo:=LineNo+10000;
                    //        GenJournalLine.INIT;
                    //        GenJournalLine."Journal Template Name":='MSACCO';
                    //        GenJournalLine."Journal Batch Name":='MPESA-OL';
                    //        GenJournalLine."Line No.":=LineNo;
                    //        GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                    //        GenJournalLine."Document No.":=DocumentNo;
                    //        GenJournalLine."Posting Date":=TODAY;
                    //        GenJournalLine."Account No.":=MPesaChargesAccount;
                    //        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                    //        GenJournalLine.Description:='MPESA W/D Charges';
                    //        GenJournalLine.Amount:=(MPesaCharges) *-1;
                    //        GenJournalLine.VALIDATE(GenJournalLine.Amount);
                    //        GenJournalLine."Shortcut Dimension 1 Code":=saccoAccount."Global Dimension 1 Code";
                    //        GenJournalLine."Shortcut Dimension 2 Code":=saccoAccount."Global Dimension 2 Code";
                    //        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    //        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    //        IF GenJournalLine.Amount<>0 THEN
                    //        GenJournalLine.INSERT;

                    //Cr CoreTEC
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := Msaccoacc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'MSACCO W/D Charges';
                    GenJournalLine.Amount := Msaccocharge * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                end;
                saccoAccount."Last Withdrawal Date" := Today;
                saccoAccount.Modify;
                MPESATRANS.Posted := true;
                MPESATRANS."Needs Change" := false;
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;

                //MARK BUFFER AS POSTED
                ATMTrans.Reset;
                ATMTrans.SetRange(ATMTrans.Posted, false);
                ATMTrans.SetRange(ATMTrans."Unit ID", 'M-PESA');
                ATMTrans.SetRange(ATMTrans."Account No", Account);
                ATMTrans.SetRange(ATMTrans.Amount, Amount);
                if ATMTrans.Find('-') then begin
                    repeat
                        ATMTrans.Posted := true;
                        ATMTrans."Posting Date" := Today;
                        ATMTrans.Modify;
                    until ATMTrans.Next = 0
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                if GenJournalLine.Find('-') then begin
                    repeat
                        GLPosting.Run(GenJournalLine);
                    until GenJournalLine.Next = 0;
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                GenJournalLine.DeleteAll;

                Response := 0
            end;
        end;

    end;


    procedure MsaccoUtilityPaymentConfirm(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[100]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[30]) Response: Integer
    begin



        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        if MPESATRANS.Find('-') then begin
            Response := 1
        end else begin

            MPESATRANS.Init;
            MPESATRANS."Document No." := DocumentNo;
            MPESATRANS.Description := Description;
            MPESATRANS."Account No." := Account;
            MPESATRANS.Amount := Amount;
            MPESATRANS."Transaction Type" := TransType;
            MPESATRANS."Document Date" := TranDate;
            MPESATRANS."Transaction Date" := TranDate;
            MPESATRANS."Key Word" := Otherd;
            MPESATRANS.Posted := false;
            MPESATRANS.Insert;
            /*
            GenJournalLine.RESET;
            GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
            GenJournalLine.SETRANGE("Journal Batch Name",'MPESA-OL');
            GenJournalLine.DELETEALL;

            GenBatches.RESET;
            GenBatches.SETRANGE(GenBatches."Journal Template Name",'MSACCO');
            GenBatches.SETRANGE(GenBatches.Name,'MPESA-OL');
            IF GenBatches.FIND('-') = FALSE THEN BEGIN
              GenBatches.INIT;
              GenBatches."Journal Template Name":='MSACCO';
              GenBatches.Name:='MPESA-OL';
              GenBatches.Description:='M-PESA Transactions';
              GenBatches.VALIDATE(GenBatches."Journal Template Name");
              GenBatches.VALIDATE(GenBatches.Name);
              GenBatches.INSERT;
            END;

            //~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ FOSA ACCOUNT ~~~~~~~~~~~~~~~

            saccoAccount.RESET;
            saccoAccount.SETRANGE(saccoAccount."No.",Account);
            IF saccoAccount.FIND('-') THEN BEGIN//IF vendor.GET(Account) THEN BEGIN

              IF (saccoAccount.Status = saccoAccount.Status::Closed) OR (saccoAccount.Status = saccoAccount.Status::Deceased) THEN BEGIN
                  MPESATRANS.Messages:='Account No. ' + MPESATRANS."Account No." + FORMAT(saccoAccount.Status);
                  MPESATRANS."Needs Change":=TRUE;
                  MPESATRANS.Posted:=FALSE;
                  MPESATRANS.MODIFY;
                  Response :=2;
                  EXIT;
                END;

              IF TransType<>'Withdrawal' THEN BEGIN

                MPesaCharges:=0;
                MPesaChargesAccount:='';
                UtilityPaymentsGL:='';


                // Get Msacco Utility Payment G/L
                Charges.RESET;
                Charges.SETRANGE(Charges."Transaction Type",'MSACCOU');
                IF Charges.FIND('-') THEN BEGIN
                  Charges.TESTFIELD(Charges."G/L Account");
                  UtilityPaymentsGL:=Charges."G/L Account";
                END;


                   //Dr Member
                 LineNo:=LineNo+10000;
                 GenJournalLine.INIT;
                 GenJournalLine."Journal Template Name":='MSACCO';
                 GenJournalLine."Journal Batch Name":='MPESA-OL';
                 GenJournalLine."Line No.":=LineNo;
                 GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                 GenJournalLine."Account No.":=Account;
                 GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                 GenJournalLine."Document No.":=DocumentNo;
                 GenJournalLine."External Document No.":='MSACCO W/D';
                 GenJournalLine."Posting Date":=TODAY;
                 GenJournalLine.Description:=Description;
                 GenJournalLine.Amount:=Amount;
                 GenJournalLine.VALIDATE(GenJournalLine.Amount);
                 GenJournalLine."Shortcut Dimension 1 Code":=saccoAccount."Global Dimension 1 Code";
                 GenJournalLine."Shortcut Dimension 2 Code":=saccoAccount."Global Dimension 2 Code";
                 //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                 IF GenJournalLine.Amount<>0 THEN
                 GenJournalLine.INSERT;


                  //Cr GL

                  LineNo:=LineNo+10000;
                  GenJournalLine.INIT;
                  GenJournalLine."Journal Template Name":='MSACCO';
                  GenJournalLine."Journal Batch Name":='MPESA-OL';
                  GenJournalLine."Line No.":=LineNo;
                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                  GenJournalLine."Document No.":=DocumentNo;
                  GenJournalLine."Posting Date":=TODAY;
                  GenJournalLine."Account No.":=UtilityPaymentsGL;// UtilityPaymentsGL;//GenJournalLine."Account No.":=GLAccount;
                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                  GenJournalLine.Description:=Description;
                  GenJournalLine.Amount:=Amount *-1;
                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                  GenJournalLine."Shortcut Dimension 1 Code":=saccoAccount."Global Dimension 1 Code";
                  GenJournalLine."Shortcut Dimension 2 Code":=saccoAccount."Global Dimension 2 Code";
                  //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                 // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                  IF GenJournalLine.Amount<>0 THEN
                  GenJournalLine.INSERT;

                  MPESATRANS.Posted:=TRUE;
                  MPESATRANS."Needs Change":=FALSE;
                  MPESATRANS."Date Posted":=TODAY;
                  MPESATRANS."Time Posted":=TIME;
                  MPESATRANS.MODIFY;

                  ATMTrans.RESET;
                  ATMTrans.SETRANGE(ATMTrans.Posted,FALSE);
                  ATMTrans.SETRANGE(ATMTrans."Unit ID",'M-PESA');
                  ATMTrans.SETRANGE(ATMTrans."Account No",Account);
                  ATMTrans.SETRANGE(ATMTrans.Amount,Amount);
                  IF ATMTrans.FIND('-') THEN BEGIN
                    REPEAT
                    ATMTrans.Posted:=TRUE;
                    ATMTrans."Posting Date":=TODAY;
                    ATMTrans.MODIFY;
                    UNTIL ATMTrans.NEXT=0
                  END;

                  GenJournalLine.RESET;
                  GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
                  GenJournalLine.SETRANGE("Journal Batch Name",'MPESA-OL');
                  IF GenJournalLine.FIND('-') THEN BEGIN
                    REPEAT
                      GLPosting.RUN(GenJournalLine);
                    UNTIL GenJournalLine.NEXT = 0;
                  END;

                  GenJournalLine.RESET;
                  GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
                  GenJournalLine.SETRANGE("Journal Batch Name",'MPESA-OL');
                  GenJournalLine.DELETEALL;

                   Response :=0
                END;
              END;*/
        end;

    end;


    procedure PostUtilityPayment()
    begin

        MPESATRANS.Reset;
        MPESATRANS.SetFilter(MPESATRANS."Transaction Type", '%1|%2', 'BusinessBuyGoods', 'BusinessPayBill');
        MPESATRANS.SetRange(MPESATRANS.Posted, false);
        // MPESATRANS.SETRANGE("Document No.",'TA79A999DKT912A99');
        if MPESATRANS.Find('-') then begin
            account := MPESATRANS."Account No.";
            //~~~~~~~~~~~ FOSA ACCOUNT ~~~~~~~~~~~~~~~//
            AmountToCharge := MPESATRANS.Amount;
            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", account);
            if saccoAccount.Find('-') then begin
                Transtype := MPESATRANS."Transaction Type";
                if (Transtype = 'BusinessBuyGoods') or (Transtype = 'BusinessPayBill') then begin//BusinessPayBill

                    MPesaCharges := 0;
                    MPesaChargesAccount := '';
                    UtilityPaymentsGL := '';


                    // Get Msacco Utility Payment G/L
                    Charges.Reset;
                    Charges.SetRange(Charges."Transaction Type", 'MSACCOU');
                    if Charges.Find('-') then begin
                        Charges.TestField(Charges."G/L Account");
                        UtilityPaymentsGL := Charges."Bank Account";
                        Saccogl := Charges."Sacco G/L";
                    end;
                    //new now 20251
                    // Dr Member
                    Coreteccharge := 0;
                    Saccocharge := 0;
                    totalcharge12 := 0;
                    TariffDetails.Reset;
                    TariffDetails.SetRange(TariffDetails.Code, 'UTILITY');
                    if TariffDetails.Find('-') then begin
                        repeat
                            if (AmountToCharge >= TariffDetails."Lower Limit") and (AmountToCharge <= TariffDetails."Upper Limit") then begin
                                TariffCharges := TariffDetails."Charge Amount";
                                Saccocharge := TariffDetails."Additional Sacco Charges";
                                Coreteccharge := TariffDetails."Coretec Charge";
                                //CHARGE BELOW 100
                                if AmountToCharge <= 100 then Saccocharge := TariffDetails.Percentage * 0.01 * AmountToCharge;
                            end;
                        until TariffDetails.Next = 0;
                    end;
                    //excise duty
                    if GenSetUp.Get then begin
                        Exceciseduty := GenSetUp."Excise Duty (%) on mobile";
                        ExciseDutyGL := GenSetUp."excise duty vendor No 15%";
                    end;
                    // ExciseDutyGL duty
                    totalcharge12 := TariffCharges + Saccocharge + Coreteccharge;
                    //Cr Bank Tarrif Charges
                    //        LineNo:=LineNo+10000;
                    //        AccountEntry(JTemplate,JBatch,LineNo
                    //                    ,MPESAPaybill,-(TariffCharges),'MPESA Corporate Charges'
                    //                    ,DocumentNo,GenJournalLine."Account Type"::"Bank Account"
                    //                    ,''
                    //                    ,TranDate,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code" );
                    Docno := MPESATRANS."Document No.";//'UTILITY PAYMENT';
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::Savings, Docno, 'MSacco Utility Payment', MPESATRANS.Amount
                    , saccoAccount."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);


                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::Savings, Docno, 'Transaction Charge', totalcharge12
                    , saccoAccount."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    // Utility G/L Account
                    //excise duty
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::Savings, Docno, 'Excise Duty', Exceciseduty * Saccocharge * 0.01
                    , saccoAccount."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::Vendor, Docno, 'Excise Duty', (Exceciseduty * Saccocharge * 0.01) * -1
                    , ExciseDutyGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);
                    //excise duty
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"Bank Account", Docno, 'MSacco Utility Payment', MPESATRANS.Amount * -1
                    , UtilityPaymentsGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);
                    //tarif charge
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"Bank Account", Docno, 'Tariff Charge', TariffCharges * -1
                    , UtilityPaymentsGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);
                    //sacco charge
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"G/L Account", Docno, 'Sacco Charge', Saccocharge * -1
                    , Saccogl, Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);
                    // MESSAGE('aac%1 sacc%2 gl%3',saccoAccount."No.",Saccogl,UtilityPaymentsGL);
                    //coretec charge
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"Bank Account", Docno, 'Coretec Charge', Coreteccharge * -1
                    , UtilityPaymentsGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);
                    MPESATRANS.Posted := true;
                    MPESATRANS."Needs Change" := false;
                    MPESATRANS."Date Posted" := Today;
                    MPESATRANS."Time Posted" := Time;
                    MPESATRANS.Modify;

                    ATMTrans.Reset;
                    ATMTrans.SetRange(ATMTrans.Posted, false);
                    ATMTrans.SetRange(ATMTrans."Unit ID", 'M-PESA');
                    ATMTrans.SetRange(ATMTrans."Account No", MPESATRANS."Account No.");//account);
                    ATMTrans.SetRange(ATMTrans.Amount, MPESATRANS.Amount);//Amount);
                    if ATMTrans.Find('-') then begin
                        repeat
                            ATMTrans.Posted := true;
                            ATMTrans."Posting Date" := Today;
                            ATMTrans.Modify;
                        until ATMTrans.Next = 0
                    end;

                    // Complete Posting
                    POSTJOURNAL.LinesCompletePosting('MSACCO', 'MPESA-OL');
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                    GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                    GenJournalLine.DeleteAll;


                end;
            end;
        end;
    end;


    procedure InsertMsaccoOtherServices(TraceID: Code[100]; AccountNo: Code[100]; TelephoneNo: Text[30]; TransactionType: Code[50]; ChequeLeafFrom: Code[50]; ChequeLeafTo: Code[50]; TransactionDate: DateTime) Response: Integer
    begin

        //MESSAGE(TransactionType);

        MsaccoServices.Reset;
        MsaccoServices.SetRange(MsaccoServices."Account No", AccountNo);
        MsaccoServices.SetRange(MsaccoServices."Trace ID", TraceID);
        //MsaccoServices.SETRANGE(MsaccoServices.Posted,FALSE);
        if MsaccoServices.Find('-') then begin
            Response := 1;
        end else begin
            MsaccoServices.Init;
            MsaccoServices."Trace ID" := TraceID;
            MsaccoServices."Account No" := AccountNo;
            MsaccoServices."Telephone No" := TelephoneNo;
            if TransactionType = 'STOP ATM' then begin
                MsaccoServices."Transaction Type" := MsaccoServices."transaction type"::"Stop ATM"
            end else if TransactionType = 'ATM REQUEST' then begin
                MsaccoServices."Transaction Type" := MsaccoServices."transaction type"::"ATM Request"
            end else if TransactionType = 'CHEQUE REQUEST' then begin
                MsaccoServices."Transaction Type" := MsaccoServices."transaction type"::"Cheque Request"
            end else if TransactionType = 'STOP CHEQUE' then begin
                MsaccoServices."Transaction Type" := MsaccoServices."transaction type"::"Stop Cheque"
            end;
            MsaccoServices."Cheque Leaf From" := Format(ChequeLeafFrom);
            MsaccoServices."Cheque Leaf To" := ChequeLeafTo;
            MsaccoServices."Transaction Date" := TransactionDate;
            MsaccoServices.Posted := false;
            MsaccoServices.Insert;

            Response := 0;
        end;
    end;


    procedure GetLoanQualifiedAmount(Phone: Text[30]; LoanProductType: Text) QualifiedAmount: Text
    var
        DefaultedAmount: Integer;
        MLAISHAMEMBER: Record "Savings Accounts";
        MEMBERNO12: Code[20];
    begin


        Phone := '+' + Phone;

        SaccoAccMemberNo := '';
        QualifiedAmount := '0';

        saccoAccount.Reset;
        saccoAccount.SetRange("Product Type", 'SAVINGS');
        saccoAccount.SetRange(saccoAccount."Transactional Mobile No", Phone);
        if saccoAccount.Find('-') then begin
            //NEW NOW
            //// Amount[1]:=0;
            //AccountNo[1]:='';
            DepositAccounts.Reset;
            DepositAccounts.SetFilter("Product Type", 'NWD');
            DepositAccounts.SetRange("Member No.", saccoAccount."Member No.");
            //DepositAccounts.SETFILTER("Balance (LCY)",'>%1',0);
            if DepositAccounts.Find('-') then begin
                DepositAccounts.CalcFields("Balance (LCY)", Balance);
                if DepositAccounts."Balance (LCY)" < 5000 then begin
                    // Amount[1]:= DepositAccounts."Balance (LCY)";
                    //AccountNo[1]:= DepositAccounts."No.";

                    QualifiedAmount := '0|0|0|Your deposit are below minimum(5000)';
                    Continue := false;
                end else
                    Continue := true;
                QualifyingAfterDed := (DepositAccounts."Balance (LCY)" - amountg) * 0.8;
                amountg := 0;
                Amountguarnteed := 0;
                LoanGuarantorsandSecurity.Reset;
                LoanGuarantorsandSecurity.SetRange(LoanGuarantorsandSecurity."Member No", saccoAccount."Member No.");
                LoanGuarantorsandSecurity.SetFilter("Outstanding Balance", '>%1', 0);

                if LoanGuarantorsandSecurity.Find('-') then begin
                    repeat
                        amountg += LoanGuarantorsandSecurity."Guaranteed Balance";
                    until LoanGuarantorsandSecurity.Next = 0;
                end;
                //        IF amountg>DepositAccounts."Balance (LCY)" THEN  BEGIN
                //           Continue := FALSE;
                //               QualifiedAmount := '-1|0|0|0';END  ELSE
                //
                Amountguarnteed := ((DepositAccounts."Balance (LCY)" * 3) - amountg);
                QualifiedAmount := '1|' + Format(Amountguarnteed * 0.8) + '|0|0'
            end;
            //Amount[2]:=0;
            //AccountNo[2]:='';
            //Found:=FALSE;
            // SharesAccounts.RESET;
            // SharesAccounts.SETFILTER("Product Type",'SC');
            // SharesAccounts.SETRANGE("Member No.",saccoAccount."No.");
            // IF SharesAccounts.FIND('-') THEN BEGIN
            //  SharesAccounts.CALCFIELDS("Balance (LCY)");
            //  IF SharesAccounts."Balance (LCY)" >0 THEN
            //  Amount[2]:= SharesAccounts."Balance (LCY)";
            //  AccountNo[2]:= SharesAccounts."No.";
            //  Found:=TRUE;
            //  END;
            //  LOAN //
            if ProdFac.Get('L17') then begin

                SaccoAccMemberNo := saccoAccount."No.";


                //          PeriodStartDate[4]:=CALCDATE('CM',TODAY);
                //          PeriodStartDate[4]:=CALCDATE('-1M',TODAY);
                //          FOR i := 3 DOWNTO 1 DO BEGIN
                //            PeriodStartDate[i] := CALCDATE('<-1M>',PeriodStartDate[i+1]);
                //          END;
                //
                //          FOR i := 3 DOWNTO 1 DO BEGIN
                //            SalBuffer.SETCURRENTKEY(SalBuffer."Member No.",SalBuffer.Date);
                //            SalBuffer.SETRANGE(SalBuffer."Member No.",SaccoAccMemberNo);
                //            SalBuffer.SETRANGE(SalBuffer.Processed,TRUE);
                //            SalBuffer.SETRANGE(SalBuffer.Date,PeriodStartDate[i],PeriodStartDate[i + 1] - 1);
                //            SalBuffer.CALCSUMS(SalBuffer.Amount);
                //            CurrSal[i]:=SalBuffer.Amount;
                //            TotSalarieies:=TotSalarieies+CurrSal[i];
                //
                //            IF i=3 THEN
                //              Minimum:=SalBuffer.Amount;
                //
                //            IF SalBuffer.Amount<Minimum THEN
                //              Minimum:=SalBuffer.Amount;
                //
                //          END;

                //         QualifyingbeforeDed:=Minimum;
                //
                //         IF QualifyingbeforeDed < 100 THEN BEGIN
                //
                //           // salary not processed
                //
                //           Continue := FALSE;
                //           QualifiedAmount := '-1|0|0|0';
                //
                //         END;

                if Continue = true then begin
                    if MLAISHAMEMBER.Get(SaccoAccMemberNo) then begin
                        MEMBERNO12 := MLAISHAMEMBER."Member No.";
                        branch := MLAISHAMEMBER."Global Dimension 1 Code";
                    end else
                        MEMBERNO12 := SaccoAccMemberNo;

                    // check if member has existing E-Loan
                    Loans.Reset;
                    Loans.SetRange(Loans.Status, Loans.Status::Approved);
                    Loans.SetRange(Loans."Member No.", MEMBERNO12);
                    Loans.SetRange(Loans."Loan Product Type", 'L17');
                    if Loans.Find('-') then begin
                        repeat

                            Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest");

                            OutstandingAmount := Loans."Outstanding Balance" + Loans."Outstanding Interest";

                        until Loans.Next = 0
                    end;

                    if OutstandingAmount > 0 then begin
                        // OutstandingMLAINISHA Loan

                        //               Continue := FALSE;
                        //               QualifiedAmount := '0|0|0|You have an existing E-Loan of '+FORMAT(OutstandingAmount);
                    end;
                end;


                if Continue = true then begin

                    // Check if defaulter //

                    DefaultedAmount := 0;

                    Loans.Reset;
                    Loans.SetRange(Loans.Status, Loans.Status::Approved);
                    Loans.SetFilter("Loans Category-SASRA", '<>%1', Loans."loans category-sasra"::Perfoming);
                    Loans.SetRange(Loans."Member No.", MEMBERNO12);
                    if Loans.Find('-') then begin
                        repeat
                            Loans.CalcFields(Loans."Outstanding Bills");

                            DefaultedAmount := DefaultedAmount + Loans."Outstanding Bills";

                        until Loans.Next = 0;
                    end;

                    if DefaultedAmount > 0 then begin

                        // Defaulter
                        Continue := false;
                        QualifiedAmount := '0|0|0|You have defaulted ' + Format(DefaultedAmount);

                    end;

                end;

                if Continue = true then begin

                    //******* remove deductions ******//

                    monthlydeduction := 0;
                    Loans.Reset;
                    Loans.SetRange(Loans.Status, Loans.Status::Approved);
                    Loans.SetRange(Loans."Member No.", SaccoAccMemberNo);
                    if Loans.Find('-') then begin
                        repeat
                        // Loans.CALCFIELDS(Loans.Repayment);

                        // monthlydeduction := monthlydeduction + Loans.Repayment;

                        until Loans.Next = 0
                    end;

                    //             TotSTOs := 0;
                    //             StandingOrders.RESET;
                    //             StandingOrders.SETRANGE(StandingOrders."Source Account No.",SaccoAccMemberNo);
                    //             StandingOrders.SETRANGE(StandingOrders.Status , StandingOrders.Status::Approved);
                    //             IF StandingOrders.FIND('-') THEN BEGIN
                    //               REPEAT
                    //                StandingOrders.CALCFIELDS(StandingOrders.Amount);
                    //
                    //                TotSTOs := TotSTOs + StandingOrders.Amount;
                    //
                    //               UNTIL StandingOrders.NEXT = 0;
                    //             END;

                    //            TotalDeductions := TotSTOs + monthlydeduction;
                    //            QualifyingAfterDed := QualifyingbeforeDed -TotalDeductions;
                    //
                    //            IF (QualifyingAfterDed < 100) THEN
                    //            BEGIN
                    //
                    //              // Deductions wont allow for loan qualification
                    //              Continue := FALSE;
                    //              QualifiedAmount := '-1|0|0|0';
                    //
                    //            END;
                end;

                if Continue = true then begin
                    //        IF ProdFac.GET('L17') THEN BEGIN
                    //          QualifiedAmount := '1|'+FORMAT(ProdFac."Maximum Loan Amount")+'|0|0'
                    //          END ELSE
                    //        QualifiedAmount := '1|'+FORMAT(QualifyingAfterDed)+'|0|0';

                    if ProdFac.Get('L17') then begin
                        if Amountguarnteed > ProdFac."Maximum Loan Amount" then begin
                            QualifiedAmount := '1|' + Format(ProdFac."Maximum Loan Amount" - OutstandingAmount) + '|' + Format(ProdFac."Minimum Loan Amount") + '|0'
                        end else
                            QualifiedAmount := '1|' + Format(Amountguarnteed) + '|' + Format(ProdFac."Minimum Loan Amount") + '|0';
                    end;
                end;

            end;
        end;
    end;


    procedure VirtualRegistrations(TelephoneNo: Text[50]; IdNo: Code[30]; MpesaNames: Text[100]; IPRSNames: Text[100]; DateOfBirth: Date; Occupation: Text[100]; Citizenship: Text[50]; Gender: Text[3]; PlaceOfBirth: Text[100]; RegOffice: Text[150]; MemberType: Text[100]; PostalAddress: Text[250]; Image: Text) Response: Integer
    var
        ImageOutStream: OutStream;
        MemberApplication: Record "Member Application";
    begin

        MSACCORegistrations.Reset;
        MSACCORegistrations.SetRange(MSACCORegistrations."Id No", IdNo);
        if MSACCORegistrations.Find('-') then begin
            Response := 1;
        end else begin

            MSACCORegistrations.Init;
            MSACCORegistrations."Telephone No" := TelephoneNo;
            MSACCORegistrations."Id No" := IdNo;
            MSACCORegistrations."Mpesa Names" := MpesaNames;
            MSACCORegistrations."IPRS Names" := IPRSNames;
            MSACCORegistrations."Date of Birth" := DateOfBirth;
            MSACCORegistrations.Occupation := Occupation;
            MSACCORegistrations.Citizenship := Citizenship;
            MSACCORegistrations.Gender := Gender;
            MSACCORegistrations."Place Birth" := PlaceOfBirth;
            MSACCORegistrations."Reg Office" := RegOffice;
            MSACCORegistrations.Posted := false;//TRUE;
            MSACCORegistrations.IDisValid := true;
            MSACCORegistrations."Postal Address" := PostalAddress;

            MSACCORegistrations.MyImage.CreateOutstream(ImageOutStream);
            //TODO WriteBase64StringToImageStream(Image, ImageOutStream); //ERROR(Image);

            MSACCORegistrations.Insert;

            MemberApplication.Reset;
            MemberApplication.SetRange(MemberApplication."ID No.", IdNo);
            MemberApplication.SetRange(MemberApplication.Status, MemberApplication.Status::Open);
            //MemberApplication.SETRANGE(MemberApplication."Processed Status",MemberApplication."Processed Status"::Processed);
            MemberApplication.SetRange(MemberApplication."IPRS Status", MemberApplication."iprs status"::Pending);
            if MemberApplication.Find('-') then begin
                MemberApplication."IPRS Status" := MemberApplication."iprs status"::Approved;
                MemberApplication."Processed Status" := MemberApplication."processed status"::Processed;
                MemberApplication.Modify;
            end;

            Response := 0;
        end;
    end;


    procedure PostSMSAlertCharges()
    begin

        // do not charge sms
        exit;

        //

        SMSALERTS.Reset;
        SMSALERTS.SetRange(SMSALERTS.Posted, false);
        //SMSALERTS.SETRANGE(SMSALERTS.IsChargeable,TRUE);
        SMSALERTS.SetRange(SMSALERTS."Sent To Server", SMSALERTS."sent to server"::Yes);
        SMSALERTS.SetRange(SMSALERTS.Status, SMSALERTS.Status::Normal);
        SMSALERTS.SetFilter(SMSALERTS."Date Entered", '>=%1', Dmy2date(15, 11, 2017)); // - filter latest from 15 NOV 2017 onwards only
        SMSALERTS.SetFilter(SMSALERTS."Account No", '<>%1', '');
        SMSALERTS.SetFilter(SMSALERTS."Telephone No", '<>%1', '');

        if SMSALERTS.Find('-') then begin
            repeat

                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."No.", SMSALERTS."Account No");
                saccoAccount.SetRange(Status, saccoAccount.Status::Active);
                saccoAccount.SetRange(Blocked, saccoAccount.Blocked::" ");
                if saccoAccount.Find('-') then begin
                    Docno := Format(SMSALERTS."Entry No");
                    saccoAccount.CalcFields(saccoAccount.Balance);

                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                    GenJournalLine.SetRange("Journal Batch Name", 'BULKSMS');
                    GenJournalLine.DeleteAll;

                    // Get SMS G/L and Charge Amount
                    Charges.Reset;
                    Charges.SetRange(Charges."Transaction Type", 'SMSALERTS');
                    if Charges.Find('-') then begin
                        Charges.TestField(Charges."G/L Account");
                        TotalCharges := Charges."Charge Amount";
                        SMSAlertsAccount := Charges."G/L Account";
                    end;


                    //================================================================

                    GenBatches.Reset;
                    GenBatches.SetRange(GenBatches."Journal Template Name", 'MSACCO');
                    GenBatches.SetRange(GenBatches.Name, 'BULKSMS');
                    if GenBatches.Find('-') = false then begin
                        GenBatches.Init;
                        GenBatches."Journal Template Name" := 'MSACCO';
                        GenBatches.Name := 'BULKSMS';
                        GenBatches.Description := 'SMS alert charges';
                        GenBatches.Validate(GenBatches."Journal Template Name");
                        GenBatches.Validate(GenBatches.Name);
                        GenBatches.Insert;
                    end;

                    //CR SMS Alert G/L - total Charges
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'BULKSMS';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Account No." := SMSAlertsAccount;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := Docno;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'SMS alert charges';
                    GenJournalLine.Amount := TotalCharges * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //DR Member - total Charges
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'BULKSMS';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := saccoAccount."No.";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."External Document No." := 'SMS CHARGES';
                    GenJournalLine."Document No." := Docno;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'SMS alert charges';
                    GenJournalLine.Amount := TotalCharges;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    SMSALERTS.Posted := true;
                    SMSALERTS.Modify;

                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                    GenJournalLine.SetRange("Journal Batch Name", 'BULKSMS');
                    if GenJournalLine.Find('-') then begin
                        repeat
                            GLPosting.Run(GenJournalLine);
                        until GenJournalLine.Next = 0;
                    end;
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                    GenJournalLine.SetRange("Journal Batch Name", 'BULKSMS');
                    GenJournalLine.DeleteAll;
                    //================================================================

                end;

            until SMSALERTS.Next = 0;
        end;
    end;


    procedure MSaccoApplications(TelephoneNo: Text[50]; AccountNo: Code[50]; TraceId: Code[50]; Names: Text[250]; IdNo: Text[10]) Response: Integer
    begin

        TelephoneNo := TelephoneNo;

        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."No.", AccountNo);
        saccoAccount.SetRange(saccoAccount."ID No.", IdNo);
        if saccoAccount.Find('-') then begin

            MpesaApplications.Reset;
            MpesaApplications.SetRange(MpesaApplications."MPESA Mobile No", TelephoneNo);

            if MpesaApplications.Find('-') then begin
                Response := 1;
            end
            else begin
                MpesaAppD.Reset;
                MpesaAppD.SetRange(MpesaAppD."Application No", AccountNo);
                if MpesaAppD.Find('-') then begin
                    Response := 1;
                end else begin
                    MpesaApplications.Init;
                    MpesaApplications."Date Entered" := Today;
                    MpesaApplications."Time Entered" := Time;
                    MpesaApplications."Entered By" := UserId;
                    MpesaApplications."Document Serial No" := saccoAccount."ID No.";
                    MpesaApplications."Document Date" := Today;
                    MpesaApplications."Customer ID No" := saccoAccount."ID No.";
                    MpesaApplications."Customer Name" := saccoAccount.Name;
                    MpesaApplications."MPESA Mobile No" := TelephoneNo;
                    MpesaApplications."MPESA Corporate No" := '651474';
                    MpesaApplications."App Status" := MpesaApplications."app status"::Approved;
                    MpesaApplications."Approved By" := UserId;
                    MpesaApplications."Sent To Server" := MpesaApplications."sent to server"::No;
                    MpesaApplications."1st Approval By" := UserId;
                    MpesaApplications.Status := MpesaApplications.Status::Pending;
                    MpesaApplications."Application Type" := MpesaApplications."application type"::Initial;
                    MpesaApplications."Virtual Registration" := true;
                    MpesaApplications.Insert(true);

                    MpesaAppD.Init;
                    MpesaAppD."Application No" := MpesaApplications.No;
                    MpesaAppD."Account Type" := MpesaAppD."account type"::Creditor;
                    MpesaAppD."Account No." := saccoAccount."No.";
                    MpesaAppD.Description := saccoAccount.Name;
                    MpesaAppD.Insert;

                    Response := 0;
                end;
            end;

        end else begin
            Response := 1;
        end;
    end;


    procedure CreateAccounts() Account: Text[200]
    var
        Dimension: Record "Dimension Value";
        AccountNo: Code[30];
        Cust: Record "Savings Accounts";
        Msacco: Record "M-SACCO Applications";
        Msaccodet: Record "M-SACCO Application Details";
    begin

        MApps.Reset;
        MApps.SetRange(MApps.Posted, false);
        if MApps.FindFirst then begin //ch1
            repeat

                Cust.Reset;
                Cust.SetRange(Cust."ID No.", MApps."Id No");
                if Cust.FindFirst then begin
                    Sendsms.SendSms(Optionsms::MSACCO, MApps."Telephone No", 'Dear ' + MApps."IPRS Names" + ', similar id already exist, Please contact Lainisha SACCO.', '', Cust."No.", false);
                    MApps.Posted := true;
                    MApps.Modify;
                    exit;
                end;

                if MApps."IPRS Names" <> '' then begin
                    GenSetUp.Get;


                    //Create a member account
                    Cust.Reset;
                    Cust.Init;
                    Cust."No." := '';
                    Cust.Name := UpperCase(MApps."IPRS Names");//UPPERCASE(Name);
                    Cust.City := MApps."Place Birth";//City;
                    Cust.County := MApps."Place Birth";//City;
                    Cust."Phone No." := MApps."Telephone No";//"Phone No.";
                    Cust."Registration Date" := Today;
                    Cust.Status := Cust.Status::New;
                    Cust."Date of Birth" := MApps."Date of Birth";//"Date of Birth";
                    Cust."ID No." := MApps."Id No";//"ID No.";
                    Cust."Mobile Phone No" := MApps."Telephone No";//"Mobile Phone No";
                    Cust."Global Dimension 1 Code" := 'BOSA';
                    Cust."Global Dimension 2 Code" := 'MOMBASA';
                    if MApps.Gender = 'M' then
                        Cust.Gender := Cust.Gender::Male
                    else
                        Cust.Gender := Cust.Gender::Female;

                    Cust."Virtual Member" := true;
                    Cust.Insert(true);

                    //create bosa DEPOSIT CONTRIBUTION account
                    if ProdFac.Get('S02') then begin

                        AcctNo := ProdFac."Account No. Prefix" + Cust."No.";//"Member No.";

                        Accounts.Init;
                        Accounts."No." := AcctNo;
                        Accounts."Date of Birth" := MApps."Date of Birth";//"Date of Birth";
                        Accounts.Name := UpperCase(MApps."IPRS Names");//UPPERCASE(MApp."IPRS Names");//"First Name"+' '+"Second Name"+' '+"Last Name";
                        Accounts.Validate(Accounts.Name);
                        Accounts."ID No." := MApps."Id No";//"ID No.";
                        Accounts."Mobile Phone No" := MApps."Telephone No";//"Mobile Phone No";
                        Accounts."Member No." := Cust."No.";//"Member No.";
                        Accounts.Status := Accounts.Status::" ";
                        Accounts."Account Category" := Accounts."account category"::Member;
                        Accounts."Phone No." := MApps."Telephone No";//"Phone No.";
                        Accounts."Registration Date" := Today;
                        Accounts.Status := Accounts.Status::New;
                        Accounts."Customer Posting Group" := ProdFac."Product Posting Group";
                        Accounts."Can Guarantee Loan" := ProdFac."Can Guarantee Loan";
                        Accounts."Product Type" := ProdFac."Product ID";
                        Accounts."Product Category" := ProdFac."Product Category";
                        Accounts."Loan Security Inclination" := ProdFac."Loan Security Inclination";
                        Accounts."Product Name" := ProdFac."Product Description";
                        Accounts."Loan Disbursement Account" := ProdFac."Loan Disbursement Account";
                        Accounts."Can Guarantee Loan" := ProdFac."Can Guarantee Loan";
                        Accounts.Insert(true);
                    end;


                    //create Bosa SHARES account
                    if ProdFac.Get('S01') then begin
                        AcctNo := ProdFac."Account No. Prefix" + Cust."No.";//"Member No.";

                        Accounts.Init;
                        Accounts."No." := AcctNo;
                        Accounts."Date of Birth" := MApps."Date of Birth";
                        Accounts.Name := UpperCase(MApps."IPRS Names");//"First Name"+' '+"Second Name"+' '+"Last Name";
                        Accounts.Validate(Accounts.Name);
                        Accounts."ID No." := MApps."Id No";//"ID No.";
                        Accounts."Mobile Phone No" := MApps."Telephone No";//"Mobile Phone No";
                        Accounts."Member No." := Cust."No.";//"Member No.";
                        Accounts.Status := Accounts.Status::New;
                        Accounts."Account Category" := Accounts."account category"::Member;
                        Accounts."Phone No." := MApps."Telephone No";//"Phone No.";
                        Accounts."Registration Date" := Today;
                        Accounts.Status := Accounts.Status::New;
                        Accounts."Customer Posting Group" := ProdFac."Product Posting Group";
                        Accounts."Can Guarantee Loan" := ProdFac."Can Guarantee Loan";
                        Accounts."Product Type" := ProdFac."Product ID";
                        Accounts."Product Category" := ProdFac."Product Category";
                        Accounts."Loan Security Inclination" := ProdFac."Loan Security Inclination";
                        Accounts."Product Name" := ProdFac."Product Description";
                        Accounts."Loan Disbursement Account" := ProdFac."Loan Disbursement Account";
                        Accounts."Can Guarantee Loan" := ProdFac."Can Guarantee Loan";
                        Accounts.Insert(true);
                    end;

                    //end create bosa shares account

                    // Create MSACCO Application - Link Savings Account to MSACCO

                    Msacco.Init;
                    Msacco."Date Entered" := Today;
                    Msacco."Time Entered" := Time;
                    Msacco."Entered By" := UserId;
                    Msacco."Document Serial No" := MApps."Telephone No"; // FORMAT(MApps."Entry No");
                    Msacco."Document Date" := Today;
                    Msacco."Customer ID No" := MApps."Id No";
                    Msacco."Customer Name" := MApps."IPRS Names";
                    Msacco."MPESA Mobile No" := MApps."Telephone No";
                    Msacco."MPESA Corporate No" := '651474';
                    Msacco."Date Approved" := Today;
                    Msacco."Time Approved" := Time;
                    Msacco."App Status" := Msacco."app status"::Approved;
                    Msacco."Approved By" := UserId;
                    Msacco."Sent To Server" := Msacco."sent to server"::No;
                    Msacco."1st Approval By" := UserId;
                    Msacco."Date 1st Approval" := Today;
                    Msacco."Time First Approval" := Time;
                    Msacco.Status := Msacco.Status::Approved;
                    Msacco."Application Type" := Msacco."application type"::Initial;
                    Msacco."I agree information is true" := true;
                    Msacco."Virtual Registration" := true;
                    Msacco.Insert(true);

                    Msaccodet.Init;
                    Msaccodet."Application No" := Msacco.No;
                    Msaccodet."Account Type" := Msaccodet."account type"::Creditor;
                    Msaccodet."Account No." := Accounts."No.";
                    Msaccodet.Description := MApps."IPRS Names";
                    Msaccodet.Insert;

                    MApps.Posted := true;
                    MApps.Modify;

                    Sendsms.SendSms(Optionsms::MSACCO, MApps."Telephone No", 'Dear ' + MApps."IPRS Names" + ', Welcome to Lainisha SACCO your Member Number is ' + Cust."No.", '', '', false);

                end;

            until MApps.Next = 0;
        end;
    end;


    procedure GetGuarantorsInformation(PhoneNo: Text) GuarantorsInfo: Text[100]
    begin

        PhoneNo := '+' + PhoneNo;
        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."Transactional Mobile No", PhoneNo);
        if saccoAccount.Find('-') then begin
            MsaccoGuarantors.Reset;
            MsaccoGuarantors.SetRange("Guarontor Telephone No", PhoneNo);
            if MsaccoGuarantors.Count < 5 then
                GuarantorsInfo := saccoAccount."No." + '|' + saccoAccount.Name + '|' + saccoAccount."Transactional Mobile No"
        end;
    end;


    procedure LoanGuarantorsEnquiry(Phone: Text[30]; LoanNumber: Text[30]; Reference: Text[30]) Guarantors: Text[500]
    begin
        /*
        vendor.SETRANGE(vendor."MPESA Mobile No",Phone);
        
        IF vendor.FIND('-') THEN BEGIN
          Accounttypes.RESET;
          Accounttypes.SETRANGE(Accounttypes.Code,vendor."Account Type");
        
          IF Accounttypes.FIND('-') THEN BEGIN
            MiniBalance:=Accounttypes."Minimum Balance";
          END;
        
          vendor.CALCFIELDS(vendor."Balance (LCY)");
          vendor.CALCFIELDS(vendor."ATM Transactions");
          vendor.CALCFIELDS(vendor."Uncleared Cheques");
          vendor.CALCFIELDS(vendor."EFT Transactions");
          vendor.CALCFIELDS(vendor."ATM Awaiting");
        
          AccBalance:=vendor."Balance (LCY)"
                      -(vendor."Uncleared Cheques"+vendor."ATM Transactions"+vendor."EFT Transactions"+vendor."ATM Awaiting");
        
          GenJournalLine.RESET;
          GenJournalLine.SETRANGE("Journal Template Name",'GENERAL');
          GenJournalLine.SETRANGE("Journal Batch Name",'MSBAL-OL');
          GenJournalLine.DELETEALL;
        
          Docno:=Reference;
        
          GenLedgerSetup.RESET;
          GenLedgerSetup.GET;
        
          GenLedgerSetup.TESTFIELD(GenLedgerSetup."Msacco Loan Guarantors fee");
          GenLedgerSetup.TESTFIELD(GenLedgerSetup."Msacco Charge");
          GenLedgerSetup.TESTFIELD(GenLedgerSetup."MSacco Account");
        
          Charges.RESET;
          Charges.SETRANGE(Charges.Code,GenLedgerSetup."Msacco Loan Guarantors fee");
        
          IF Charges.FIND('-') THEN BEGIN
            Charges.TESTFIELD(Charges."GL Account");
            MPesaCharges:=Charges."Charge Amount";
            MPesaChargesAccount:=Charges."GL Account";
          END;
        
          Msaccocharge:= GenLedgerSetup."Msacco Charge";
        
          Exceciseduty:= 0;
          TotalCharges:= MPesaCharges +GenLedgerSetup."Msacco Charge";
          Msaccoacc:= '70100009';// GenLedgerSetup."MSacco Account";
        
          IF (AccBalance >TotalCharges  ) THEN BEGIN
        
            GenBatches.RESET;
            GenBatches.SETRANGE(GenBatches."Journal Template Name",'GENERAL');
            GenBatches.SETRANGE(GenBatches.Name,'MSBAL-OL');
        
            IF GenBatches.FIND('-') = FALSE THEN BEGIN
              GenBatches.INIT;
              GenBatches."Journal Template Name":='GENERAL';
              GenBatches.Name:='MSBAL-OL';
              GenBatches.Description:='Msacco Loan Guarantors Transaction';
              GenBatches.VALIDATE(GenBatches."Journal Template Name");
              GenBatches.VALIDATE(GenBatches.Name);
              GenBatches.INSERT;
            END;
        
            // Cr Msacco charges
            LineNo:=LineNo+10000;
            JournalEntry(LineNo,MPesaChargesAccount,(MPesaCharges -Exceciseduty) *-1
                    ,Docno,'MSacco Loan Guarantors Charges','',GenJournalLine."Account Type"::"G/L Account"
                    ,'GENERAL','MSBAL-OL',vendor."Global Dimension 1 Code",vendor."Global Dimension 2 Code");
        
            // Msacco charges
            LineNo:=LineNo+10000;
            JournalEntry(LineNo,Msaccoacc,Msaccocharge*-1
                    ,Docno,'MSacco Loan Guarantors Charges',vendor."No.",GenJournalLine."Account Type"::"G/L Account"
                    ,'GENERAL','MSBAL-OL',vendor."Global Dimension 1 Code",vendor."Global Dimension 2 Code");
        
            //Dr Member - total Charges
            LineNo:=LineNo+10000;
            JournalEntry(LineNo,vendor."No.",TotalCharges-Exceciseduty
                    ,Docno,'MSacco Loan Guarantors Charges','MSACCO LOAN GUARANTORS',GenJournalLine."Account Type"::Vendor
                    ,'GENERAL','MSBAL-OL',vendor."Global Dimension 1 Code",vendor."Global Dimension 2 Code");
        
            GenJournalLine.RESET;
            GenJournalLine.SETRANGE("Journal Template Name",'GENERAL');
            GenJournalLine.SETRANGE("Journal Batch Name",'MSBAL-OL');
            IF GenJournalLine.FIND('-') THEN BEGIN
                REPEAT
                 GLPosting.RUN(GenJournalLine);
                UNTIL GenJournalLine.NEXT = 0;
            END;
        
            GenJournalLine.RESET;
            GenJournalLine.SETRANGE("Journal Template Name",'GENERAL');
            GenJournalLine.SETRANGE("Journal Batch Name",'MSBAL-OL');
            GenJournalLine.DELETEALL;
        
            vendor.CALCFIELDS(vendor."Balance (LCY)");
            vendor.CALCFIELDS(vendor."ATM Transactions");
            vendor.CALCFIELDS(vendor."Uncleared Cheques");
            vendor.CALCFIELDS(vendor."EFT Transactions");
            vendor.CALCFIELDS(vendor."ATM Awaiting");
        
            AccBalance:=vendor."Balance (LCY)"-(vendor."ATM Transactions"+vendor."Uncleared Cheques"+vendor."EFT Transactions"+vendor."ATM Awaiting");
        
            LoanGuarantors.RESET;
            LoanGuarantors.SETRANGE( LoanGuarantors."Loan No",LoanNumber);
            IF LoanGuarantors.FIND('-') THEN BEGIN
              REPEAT
                Guarantors:= Guarantors + LoanGuarantors.Name+' M/No:'+LoanGuarantors."Member No" +', ';
              UNTIL LoanGuarantors.NEXT=0;
            END ELSE BEGIN
              Guarantors:= 'No guarantors found';
            END;
        
            Guarantors:= 'Loan '+ LoanNumber+ ':- '+Guarantors;
          END;
        
          MsaccoTransactions.INIT;
          MsaccoTransactions."Entry No":=0;
          MsaccoTransactions."Document No.":=Reference;
          MsaccoTransactions.Description:='MSACCO Loan Guarantors Charges';
          MsaccoTransactions."Transaction Date":=TODAY;
          MsaccoTransactions."Account No." :=vendor."No.";
          MsaccoTransactions.Amount:=Msaccocharge;
          MsaccoTransactions.Posted:=TRUE;
          MsaccoTransactions."Transaction Type":=MsaccoTransactions."Transaction Type"::Guarantors;
          MsaccoTransactions."Transaction Time":=TIME;
          MsaccoTransactions.INSERT;
        
        END;
        */

    end;


    procedure LoansGuaranteedEnquiry(Phone: Text[30]; Reference: Text[30]) LoansGuaranteed: Text[500]
    begin
        /*
        vendor.SETRANGE(vendor."MPESA Mobile No",Phone);
        
        IF vendor.FIND('-') THEN BEGIN
          Accounttypes.RESET;
          Accounttypes.SETRANGE(Accounttypes.Code,vendor."Account Type");
        
          IF Accounttypes.FIND('-') THEN BEGIN
            MiniBalance:=Accounttypes."Minimum Balance";
          END;
        
          vendor.CALCFIELDS(vendor."Balance (LCY)");
          vendor.CALCFIELDS(vendor."ATM Transactions");
          vendor.CALCFIELDS(vendor."Uncleared Cheques");
          vendor.CALCFIELDS(vendor."EFT Transactions");
          vendor.CALCFIELDS(vendor."ATM Awaiting");
        
          AccBalance:=vendor."Balance (LCY)"
                      -(vendor."Uncleared Cheques"+vendor."ATM Transactions"+vendor."EFT Transactions"+vendor."ATM Awaiting");
        
          GenJournalLine.RESET;
          GenJournalLine.SETRANGE("Journal Template Name",'GENERAL');
          GenJournalLine.SETRANGE("Journal Batch Name",'MSBAL-OL');
          GenJournalLine.DELETEALL;
        
          Docno:=Reference;
        
          GenLedgerSetup.RESET;
          GenLedgerSetup.GET;
        
          GenLedgerSetup.TESTFIELD(GenLedgerSetup."Msacco Loans Guaranteed fee");
          GenLedgerSetup.TESTFIELD(GenLedgerSetup."Msacco Charge");
          GenLedgerSetup.TESTFIELD(GenLedgerSetup."MSacco Account");
        
          Charges.RESET;
          Charges.SETRANGE(Charges.Code,GenLedgerSetup."Msacco Loans Guaranteed fee");
        
          IF Charges.FIND('-') THEN BEGIN
            Charges.TESTFIELD(Charges."GL Account");
            MPesaCharges:=Charges."Charge Amount";
            MPesaChargesAccount:=Charges."GL Account";
          END;
        
          Msaccocharge:= GenLedgerSetup."Msacco Charge";
        
          Exceciseduty:= 0;
          TotalCharges:= MPesaCharges +GenLedgerSetup."Msacco Charge";
          Msaccoacc:= '70100009';// GenLedgerSetup."MSacco Account";
        
          IF (AccBalance >TotalCharges  ) THEN BEGIN
        
            GenBatches.RESET;
            GenBatches.SETRANGE(GenBatches."Journal Template Name",'GENERAL');
            GenBatches.SETRANGE(GenBatches.Name,'MSBAL-OL');
        
            IF GenBatches.FIND('-') = FALSE THEN BEGIN
              GenBatches.INIT;
              GenBatches."Journal Template Name":='GENERAL';
              GenBatches.Name:='MSBAL-OL';
              GenBatches.Description:='Msacco Loans Guaranteed Transaction';
              GenBatches.VALIDATE(GenBatches."Journal Template Name");
              GenBatches.VALIDATE(GenBatches.Name);
              GenBatches.INSERT;
            END;
        
            // Cr Msacco charges
            LineNo:=LineNo+10000;
            JournalEntry(LineNo,MPesaChargesAccount,(MPesaCharges -Exceciseduty) *-1
                    ,Docno,'MSacco Loans Guaranteed Charges','',GenJournalLine."Account Type"::"G/L Account"
                    ,'GENERAL','MSBAL-OL',vendor."Global Dimension 1 Code",vendor."Global Dimension 2 Code");
        
            // Msacco charges
            LineNo:=LineNo+10000;
            JournalEntry(LineNo,Msaccoacc,Msaccocharge*-1
                    ,Docno,'MSacco Loans Guaranteed Charges',vendor."No.",GenJournalLine."Account Type"::"G/L Account"
                    ,'GENERAL','MSBAL-OL',vendor."Global Dimension 1 Code",vendor."Global Dimension 2 Code");
        
            //Dr Member - total Charges
            LineNo:=LineNo+10000;
            JournalEntry(LineNo,vendor."No.",TotalCharges-Exceciseduty
                    ,Docno,'MSacco Loans Guaranteed Charges','MSACCO LOANS GUARANTEED',GenJournalLine."Account Type"::Vendor
                    ,'GENERAL','MSBAL-OL',vendor."Global Dimension 1 Code",vendor."Global Dimension 2 Code");
        
            GenJournalLine.RESET;
            GenJournalLine.SETRANGE("Journal Template Name",'GENERAL');
            GenJournalLine.SETRANGE("Journal Batch Name",'MSBAL-OL');
            IF GenJournalLine.FIND('-') THEN BEGIN
                REPEAT
                 GLPosting.RUN(GenJournalLine);
                UNTIL GenJournalLine.NEXT = 0;
            END;
        
            GenJournalLine.RESET;
            GenJournalLine.SETRANGE("Journal Template Name",'GENERAL');
            GenJournalLine.SETRANGE("Journal Batch Name",'MSBAL-OL');
            GenJournalLine.DELETEALL;
        
            vendor.CALCFIELDS(vendor."Balance (LCY)");
            vendor.CALCFIELDS(vendor."ATM Transactions");
            vendor.CALCFIELDS(vendor."Uncleared Cheques");
            vendor.CALCFIELDS(vendor."EFT Transactions");
            vendor.CALCFIELDS(vendor."ATM Awaiting");
        
        
            AccBalance:=vendor."Balance (LCY)"-(vendor."ATM Transactions"+vendor."Uncleared Cheques"+vendor."EFT Transactions"+vendor."ATM Awaiting");
        
            LoanGuarantors.RESET;
            LoanGuarantors.SETRANGE(LoanGuarantors."Member No",vendor."BOSA Account No");
            IF LoanGuarantors.FIND('-') THEN BEGIN
              REPEAT
                LoanGuarantors.CALCFIELDS(LoanGuarantors."Outstanding Balance");
                LoanGuarantors.CALCFIELDS(LoanGuarantors."Loan Product");
                IF LoanGuarantors."Outstanding Balance">0 THEN BEGIN
                  LoaneeMemberNumber:='';
                  Loans.RESET;
                  Loans.SETRANGE(Loans."Loan  No.",LoanGuarantors."Loan No");
                  IF Loans.FIND('-') THEN
                     LoaneeMemberNumber:=Loans."Client Code";
                  LoansGuaranteed:= LoansGuaranteed + ' Mem/No:'+ LoaneeMemberNumber +
                                  ' '+LoanGuarantors."Loan Product" +
                                  //' '     + LoanGuarantors."Loan No" +
                                  ' O/Bal:KES '+ FORMAT(LoanGuarantors."Outstanding Balance") +
                                  ';';
                END;
              UNTIL LoanGuarantors.NEXT=0;
            END ELSE BEGIN
              LoansGuaranteed:= 'No guaranteed loans';
            END;
        
            LoansGuaranteed:= 'Loans Guaranteed- '+LoansGuaranteed;
        
          END;
        
          MsaccoTransactions.INIT;
          MsaccoTransactions."Entry No":=0;
          MsaccoTransactions."Document No.":=Reference;
          MsaccoTransactions.Description:='MSACCO Loans Guaranteed Charges';
          MsaccoTransactions."Transaction Date":=TODAY;
          MsaccoTransactions."Account No." :=vendor."No.";
          MsaccoTransactions.Amount:=Msaccocharge;
          MsaccoTransactions.Posted:=TRUE;
          MsaccoTransactions."Transaction Type":=MsaccoTransactions."Transaction Type"::Guaranteed;
          MsaccoTransactions."Transaction Time":=TIME;
          MsaccoTransactions.INSERT;
        
        END;
        
        */

    end;


    procedure MsaccoDeposit(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[150]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]; Phone: Text[50]) Response: Integer
    begin

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        if MPESATRANS.Find('-') then begin
            Response := 0
        end else begin

            MPESATRANS.Init;
            MPESATRANS."Document No." := DocumentNo;
            MPESATRANS.Description := Description;
            MPESATRANS."Account No." := Account;
            MPESATRANS.Amount := Amount;
            MPESATRANS."Transaction Type" := TransType;
            MPESATRANS."Document Date" := TranDate;
            MPESATRANS."Transaction Date" := TranDate;
            MPESATRANS."Key Word" := Otherd;
            MPESATRANS.Posted := false;
            MPESATRANS."Telephone No" := Phone;
            MPESATRANS.Insert;
            Response := 1
        end;
    end;


    procedure MsaccoCreateGuarantors(TraceID: Code[100]; GuarontorTelephoneNo: Code[100]; ApplicantTelephoneNo: Code[20]) Response: Integer
    begin

        MsaccoGuarantors.Reset;
        MsaccoGuarantors.SetRange(MsaccoGuarantors."Msacco Loans Entry No", TraceID);
        MsaccoGuarantors.SetRange(MsaccoGuarantors."Guarontor Telephone No", GuarontorTelephoneNo);
        if MsaccoGuarantors.Find('-') then begin
            Response := 1;
        end else begin

            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."Transactional Mobile No", GuarontorTelephoneNo);
            if saccoAccount.Find('-') then begin

                MsaccoLoans.Reset;
                MsaccoLoans.SetRange(MsaccoLoans.DocumentNo, TraceID);
                if MsaccoLoans.Find('-') then begin
                    MsaccoGuarantors.Init;
                    MsaccoGuarantors."Msacco Loans Entry No" := Format(MsaccoLoans."Entry no");
                    MsaccoGuarantors."Guarontor Telephone No" := GuarontorTelephoneNo;
                    MsaccoGuarantors."Applicant Telephone No" := ApplicantTelephoneNo;
                    MsaccoGuarantors."Guarontor Account No" := saccoAccount."No.";
                    MsaccoGuarantors."Guarontor Name" := saccoAccount.Name;
                    MsaccoGuarantors.Posted := false;
                    MsaccoGuarantors.Insert;

                    Response := 0;
                end;
            end;
        end;
    end;


    procedure CallManualFunctions(typeId: Integer) Results: Text[30]
    begin
        if (typeId = 1) then begin
            PostWithdrawals();
        end else if (typeId = 2) then begin
            PostDeposits();
        end else if (typeId = 3) then begin
            PostUtilityPayment();
        end else if (typeId = 4) then begin
            PostMobileLoanRepayments();
        end else if (typeId = 5) then begin
            PostFundsTransfer();
        end else if (typeId = 6) then begin
            // do not charge sms
            //PostSMSAlertCharges();
            PostCoopDeposits();
            PostUtilityPayment();
        end else if (typeId = 7) then begin
            ATM.ProcessTransactions();
        end else if (typeId = 8) then begin
            PostAirtimePurchase();
        end else if (typeId = 9) then begin
            PostMLAINISHALoans()
        end else begin
            //BlockATM();
            //ATMCardLinking();
            ChequeBookRequests();
        end;

        //PostSMSAlertCharges();
        //CreateAccounts(); // create virtual members
    end;


    procedure GetMobileLoans() Loans: Text
    begin

        ProdFac.Reset;
        ProdFac.SetRange(ProdFac."Product Class Type", ProdFac."product class type"::Loan);
        ProdFac.SetRange(ProdFac."Mobile Loan", true);
        if ProdFac.Find('-') then begin
            repeat
                Loans := Loans + ProdFac."Product ID" + ';' + ProdFac."Product Description" + '|';
            until ProdFac.Next = 0;
        end;
    end;


    procedure GetExciseDutyGL() account: Text[20]
    begin

        GenLedgerSetup.Reset;
        GenLedgerSetup.Get;
        GenLedgerSetup.TestField(GenLedgerSetup."Excise Duty G/L");
        account := GenLedgerSetup."Excise Duty G/L";
    end;


    procedure BlockATM()
    var
        Result: Text[30];
    begin

        MsaccoServices.Reset;
        MsaccoServices.SetRange(MsaccoServices."Transaction Type", MsaccoServices."transaction type"::"Stop ATM");
        MsaccoServices.SetRange(MsaccoServices.Posted, false);
        if MsaccoServices.Find('-') then begin
            Result := 'Pending';
            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", MsaccoServices."Account No");
            if saccoAccount.Find('-') then begin
                saccoAccount."ATM No." := '';
                saccoAccount.Modify;
                Result := '0';
                Sendsms.SendSms(Optionsms::MSACCO, saccoAccount."Transactional Mobile No", 'Dear ' + saccoAccount.Name + ', you have succesfully blocked your ATM.', '', '', false);
            end;
            if Result = '0' then begin
                MsaccoServices.Posted := true;
                MsaccoServices.Modify;
            end;
        end;
    end;


    procedure PostManualMPESAPayments()
    begin

        MPESATRANS1.Reset;
        MPESATRANS1.SetRange(MPESATRANS1.Posted, false);
        MPESATRANS1.SetRange(MPESATRANS1."Transaction Type", 'MpesaPayBill');
        if MPESATRANS1.FindFirst then begin
            repeat
                PostMpesaPaymentInsertToJournal(MPESATRANS1."Document No.", MPESATRANS1."Transaction Type", MPESATRANS1.Description, MPESATRANS1."Transaction Date", MPESATRANS1."Account No.", MPESATRANS1.Amount, MPESATRANS1."Key Word");
            until MPESATRANS1.Next = 0;
        end;
    end;

    local procedure PostMpesaPaymentInsertToJournal(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[100]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]) Response: Text[120]
    var
        memb: Record Members;
        savAccNo: Text[20];
    begin

        JTemplate := 'MSACCO';
        JBatch := 'MPESA-OL';

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        MPESATRANS.SetRange(MPESATRANS.Description, Description);
        if MPESATRANS.FindFirst then begin
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            GenBatches.Reset;
            GenBatches.SetRange(GenBatches."Journal Template Name", JTemplate);
            GenBatches.SetRange(GenBatches.Name, JBatch);
            if GenBatches.Find('-') = false then begin
                GenBatches.Init;
                GenBatches."Journal Template Name" := JTemplate;
                GenBatches.Name := JBatch;
                GenBatches.Description := 'M-PESA Transactions';
                GenBatches.Validate(GenBatches."Journal Template Name");
                GenBatches.Validate(GenBatches.Name);
                GenBatches.Insert;
            end;

            //Get Utility Bank Account
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'MPESAB2B');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Bank Account No");
                MPesaAccount := MsaccoChargesSetup."Bank Account No";
            end;

            //Get Sacco Withdrawal Charges G/L
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'MSACCOB2B');
            if Charges.Find('-') then begin
                Charges.TestField(Charges."G/L Account");
                MPesaCharges := Charges."Charge Amount";
                MPesaChargesAccount := Charges."G/L Account";
            end;

            //Get Coretec Vendor Account and Charge Amount
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                Msaccoacc := MsaccoChargesSetup."Vendor No";
            end;

            //Get Excise duty G/L
            ExciseDutyGL := GetExciseDutyGL();


            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Account);
            if saccoAccount.Find('-') then begin

                TotalCharges := MPesaCharges + Msaccocharge;
                //Msaccoacc:= GenLedgerSetup."MSacco Account";
                Exceciseduty := (10 / 100) * MPesaCharges;

                if Description <> 'Business Payment Charge' then begin

                    //Dr Member
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, Account, Amount, Description
                              , DocumentNo, GenJournalLine."account type"::Savings
                              , 'MPESA W/D'
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr Bank
                    AccountEntry(JTemplate, JBatch
                              , LineNo, MPesaAccount, -(Amount), Description
                              , DocumentNo, GenJournalLine."account type"::"Bank Account"
                              , 'MPESA W/D'
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                end;


                if Description = 'Business Payment Charge' then begin

                    TotalCharges := 0;
                    TotalCharges := MPesaCharges + MPESATRANS.Amount + Msaccocharge;

                    //Dr Bank
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, MPesaAccount, -(Amount), 'MPESA Corporate Charges'
                              , DocumentNo, GenJournalLine."account type"::"Bank Account"
                              , ''
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Dr Member - total Charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, Account, TotalCharges, 'MPESA W/D Charges'
                              , DocumentNo, GenJournalLine."account type"::Savings
                              , ''
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Dr member excise duty
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, Account, Exceciseduty, 'Excise duty on MPESA W/D'
                              , DocumentNo, GenJournalLine."account type"::Savings
                              , ''
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr Excise Duty
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, ExciseDutyGL, -(Exceciseduty), 'Excise duty on MPESA W/D'
                              , DocumentNo, GenJournalLine."account type"::"G/L Account"
                              , ''
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //CR Revenue
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, MPesaChargesAccount, -(MPesaCharges), 'Excise duty on MPESA W/D'
                              , DocumentNo, GenJournalLine."account type"::"G/L Account"
                              , ''
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr CoreTEC
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, Msaccoacc, -(Msaccocharge), 'MSACCO W/D Charges'
                              , DocumentNo, GenJournalLine."account type"::Vendor
                              , ''
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                end;

                MPESATRANS.Posted := true;
                MPESATRANS."Needs Change" := false;
                MPESATRANS.Messages := '';
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;

                //MARK BUFFER AS POSTED
                ATMTrans.Reset;
                ATMTrans.SetRange(ATMTrans.Posted, false);
                ATMTrans.SetRange(ATMTrans."Unit ID", 'M-PESA');
                ATMTrans.SetRange(ATMTrans."Account No", Account);
                ATMTrans.SetRange(ATMTrans.Amount, Amount);
                if ATMTrans.Find('-') then begin
                    repeat
                        ATMTrans.Posted := true;
                        ATMTrans."Posting Date" := Today;
                        ATMTrans.Modify;
                    until ATMTrans.Next = 0
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", JTemplate);
                GenJournalLine.SetRange("Journal Batch Name", JBatch);
                if GenJournalLine.Find('-') then begin
                    repeat
                        GLPosting.Run(GenJournalLine);
                    until GenJournalLine.Next = 0;
                end;
                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", JTemplate);
                GenJournalLine.SetRange("Journal Batch Name", JBatch);
                GenJournalLine.DeleteAll;

                Response := '0';
            end else begin
                Response := '2';

                MPESATRANS.Posted := false;
                MPESATRANS."Needs Change" := true;
                MPESATRANS.Messages := 'Account No. ' + Account + ' not found';
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;
            end;

        end;
    end;


    procedure InserttojournalMpesaPayments()
    begin
        //use  PostMpesaPaymentInsertToJournal

        /*
            MPESATRANS.RESET;
            MPESATRANS.SETRANGE(MPESATRANS."Document No.",DocumentNo);
            MPESATRANS.SETRANGE(MPESATRANS.Description,Description);
            IF MPESATRANS.FINDFIRST THEN   BEGIN
        
            GenJournalLine.RESET;
            GenJournalLine.SETRANGE("Journal Template Name",'Msacco');
            GenJournalLine.SETRANGE("Journal Batch Name",'MPESA-OL');
            GenJournalLine.DELETEALL;
        
            GenBatches.RESET;
            GenBatches.SETRANGE(GenBatches."Journal Template Name",'Msacco');
            GenBatches.SETRANGE(GenBatches.Name,'MPESA-OL');
            IF GenBatches.FIND('-') = FALSE THEN BEGIN
              GenBatches.INIT;
              GenBatches."Journal Template Name":='Msacco';
              GenBatches.Name:='MPESA-OL';
              GenBatches.Description:='M-PESA Transactions';
              GenBatches.VALIDATE(GenBatches."Journal Template Name");
              GenBatches.VALIDATE(GenBatches.Name);
              GenBatches.INSERT;
            END;
        
            GenLedgerSetup.RESET;
            GenLedgerSetup.GET;
            GenLedgerSetup.TESTFIELD(GenLedgerSetup."Mpesa B2B Account");
        
            MPesaAccount:=GenLedgerSetup."Mpesa B2B Account";
        
            IF vendor.GET(Account) THEN BEGIN
        
              MPesaCharges:=0;
              MPesaChargesAccount:='';
        
        
              IF TransType = 'MpesaPayBill' THEN BEGIN
        
                GenLedgerSetup.RESET;
                GenLedgerSetup.GET;
                GenLedgerSetup.TESTFIELD(GenLedgerSetup."MPESA B2B Charge");
                GenLedgerSetup.TESTFIELD( GenLedgerSetup."Msacco Charge" );
                GenLedgerSetup.TESTFIELD(GenLedgerSetup."MSacco Account");
        
                Charges.RESET;
                Charges.SETRANGE(Charges.Code,GenLedgerSetup."MPESA B2B Charge");
                IF Charges.FIND('-') THEN BEGIN
                  Charges.TESTFIELD(Charges."GL Account");
                  MPesaCharges:=Charges."Charge Amount";
                  MPesaChargesAccount:=Charges."GL Account";
                END;
        
                Msaccocharge:= GenLedgerSetup."Msacco Charge";
                TotalCharges:= MPesaCharges +GenLedgerSetup."Msacco Charge";
                Msaccoacc:= GenLedgerSetup."MSacco Account";
                Exceciseduty:= (10/100) * MPesaCharges;
        
              END;
        
              IF TransType='MpesaPayBill' THEN BEGIN
        
              IF Description<>'Business Payment Charge' THEN BEGIN
        
                  //Dr Member
                 LineNo:=LineNo+10000;
                 GenJournalLine.INIT;
                 GenJournalLine."Journal Template Name":='Msacco';
                 GenJournalLine."Journal Batch Name":='MPESA-OL';
                 GenJournalLine."Line No.":=LineNo;
                 GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                 GenJournalLine."Account No.":=Account;
                 GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                 GenJournalLine."Document No.":=DocumentNo;
                 GenJournalLine."External Document No.":='MPESA W/D';
                 GenJournalLine."Posting Date":=TODAY;
                 GenJournalLine.Description:=Description;
                 GenJournalLine.Amount:=Amount;
                 GenJournalLine.VALIDATE(GenJournalLine.Amount);
                 GenJournalLine."Shortcut Dimension 1 Code":=vendor."Global Dimension 1 Code";
                 GenJournalLine."Shortcut Dimension 2 Code":=vendor."Global Dimension 2 Code";
                 GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                 GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                 IF GenJournalLine.Amount<>0 THEN
                  GenJournalLine.INSERT;
        
                  //Cr Bank
                 LineNo:=LineNo+10000;
                 GenJournalLine.INIT;
                 GenJournalLine."Journal Template Name":='Msacco';
                 GenJournalLine."Journal Batch Name":='MPESA-OL';
                 GenJournalLine."Line No.":=LineNo;
                 GenJournalLine."Account Type":=GenJournalLine."Account Type"::"Bank Account";
                 GenJournalLine."Account No.":=MPesaAccount;
                 GenJournalLine."External Document No.":='MPESA W/D';
                 GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                 GenJournalLine."Document No.":=DocumentNo;
                 GenJournalLine."Posting Date":=TODAY;
                 GenJournalLine.Description:=Description;
                 GenJournalLine.Amount:=Amount *-1;
                 GenJournalLine.VALIDATE(GenJournalLine.Amount);
                 GenJournalLine."Shortcut Dimension 1 Code":=vendor."Global Dimension 1 Code";
                 GenJournalLine."Shortcut Dimension 2 Code":=vendor."Global Dimension 2 Code";
                 GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                 GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                 IF GenJournalLine.Amount<>0 THEN
                   GenJournalLine.INSERT;
        
              END;
        
        
               IF Description='Business Payment Charge' THEN BEGIN
        
                  TotalCharges:=0;
                  TotalCharges:=MPesaCharges+MPESATRANS.Amount + Msaccocharge;
        
                  //Dr Bank
                  LineNo:=LineNo+10000;
                  GenJournalLine.INIT;
                  GenJournalLine."Journal Template Name":='Msacco';
                  GenJournalLine."Journal Batch Name":='MPESA-OL';
                  GenJournalLine."Line No.":=LineNo;
                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::"Bank Account";
                  GenJournalLine."Account No.":=MPesaAccount;
                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                  GenJournalLine."Document No.":=DocumentNo;
                  GenJournalLine."Posting Date":=TODAY;
                  GenJournalLine.Description:='MPESA Corporate Charges';
                  GenJournalLine.Amount:=Amount*-1;
                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                  GenJournalLine."Shortcut Dimension 1 Code":=vendor."Global Dimension 1 Code";
                  GenJournalLine."Shortcut Dimension 2 Code":=vendor."Global Dimension 2 Code";
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                  IF GenJournalLine.Amount<>0 THEN
                  GenJournalLine.INSERT;
        
                   //Dr Member - total Charges
                  LineNo:=LineNo+10000;
                  GenJournalLine.INIT;
                  GenJournalLine."Journal Template Name":='Msacco';
                  GenJournalLine."Journal Batch Name":='MPESA-OL';
                  GenJournalLine."Line No.":=LineNo;
                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                  GenJournalLine."Account No.":=Account;
                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                  GenJournalLine."Document No.":=DocumentNo;
                  GenJournalLine."Posting Date":=TODAY;
                  GenJournalLine.Description:='MPESA W/D Charges';
                  GenJournalLine.Amount:=TotalCharges ;
                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                  GenJournalLine."Shortcut Dimension 1 Code":=vendor."Global Dimension 1 Code";
                  GenJournalLine."Shortcut Dimension 2 Code":=vendor."Global Dimension 2 Code";
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                  IF GenJournalLine.Amount<>0 THEN
                  GenJournalLine.INSERT;
        
                  //Dr member excise duty
                  LineNo:=LineNo+10000;
                  GenJournalLine.INIT;
                  GenJournalLine."Journal Template Name":='Msacco';
                  GenJournalLine."Journal Batch Name":='MPESA-OL';
                  GenJournalLine."Line No.":=LineNo;
                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                  GenJournalLine."Account No.":=Account;
                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                  GenJournalLine."Document No.":=DocumentNo;
                  GenJournalLine."Posting Date":=TODAY;
                  GenJournalLine.Description:='Excise duty on MPESA W/D';
                  GenJournalLine.Amount:=Exceciseduty;
                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                  GenJournalLine."Shortcut Dimension 1 Code":=vendor."Global Dimension 1 Code";
                  GenJournalLine."Shortcut Dimension 2 Code":=vendor."Global Dimension 2 Code";
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                  IF GenJournalLine.Amount<>0 THEN
                  GenJournalLine.INSERT;
        
                  //Cr Exercise Duty
                  LineNo:=LineNo+10000;
                  GenJournalLine.INIT;
                  GenJournalLine."Journal Template Name":='Msacco';
                  GenJournalLine."Journal Batch Name":='MPESA-OL';
                  GenJournalLine."Line No.":=LineNo;
                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                  GenJournalLine."Account No.":='4-11-000003';
                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                  GenJournalLine."Document No.":=DocumentNo;
                  GenJournalLine."Posting Date":=TODAY;
                  GenJournalLine.Description:='Excise duty on MPESA W/D';
                  GenJournalLine.Amount:=Exceciseduty*-1;
                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                  GenJournalLine."Shortcut Dimension 1 Code":=vendor."Global Dimension 1 Code";
                  GenJournalLine."Shortcut Dimension 2 Code":=vendor."Global Dimension 2 Code";
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                  IF GenJournalLine.Amount<>0 THEN
                  GenJournalLine.INSERT;
        
                  //CR Revenue
                  LineNo:=LineNo+10000;
                  GenJournalLine.INIT;
                  GenJournalLine."Journal Template Name":='Msacco';
                  GenJournalLine."Journal Batch Name":='MPESA-OL';
                  GenJournalLine."Line No.":=LineNo;
                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                  GenJournalLine."Document No.":=DocumentNo;
                  GenJournalLine."Posting Date":=TODAY;
                  GenJournalLine."Account No.":=MPesaChargesAccount;
                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                  GenJournalLine.Description:='MPESA W/D Charges';
                  GenJournalLine.Amount:=(MPesaCharges) *-1;
                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                  GenJournalLine."Shortcut Dimension 1 Code":=vendor."Global Dimension 1 Code";
                  GenJournalLine."Shortcut Dimension 2 Code":=vendor."Global Dimension 2 Code";
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                  IF GenJournalLine.Amount<>0 THEN
                  GenJournalLine.INSERT;
        
                  //Cr CoreTEC
                  LineNo:=LineNo+10000;
                  GenJournalLine.INIT;
                  GenJournalLine."Journal Template Name":='Msacco';
                  GenJournalLine."Journal Batch Name":='MPESA-OL';
                  GenJournalLine."Line No.":=LineNo;
                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                  GenJournalLine."Document No.":=DocumentNo;
                  GenJournalLine."Posting Date":=TODAY;
                  GenJournalLine."Account No.":=Msaccoacc;
                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                  GenJournalLine.Description:='MSACCO W/D Charges';
                  GenJournalLine.Amount:=Msaccocharge*-1;
                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                  GenJournalLine."Shortcut Dimension 1 Code":=vendor."Global Dimension 1 Code";
                  GenJournalLine."Shortcut Dimension 2 Code":=vendor."Global Dimension 2 Code";
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                  GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                  IF GenJournalLine.Amount<>0 THEN
                  GenJournalLine.INSERT;
        
                END;
              END;
        
              MPESATRANS.Posted:=TRUE;
              MPESATRANS."Needs Change":=FALSE;
              MPESATRANS."Date Posted":=TODAY;
              MPESATRANS."Time Posted":=TIME;
              MPESATRANS.MODIFY;
        
              //MARK BUFFER AS POSTED
              ATMTrans.RESET;
              ATMTrans.SETRANGE(ATMTrans.Posted,FALSE);
              ATMTrans.SETRANGE(ATMTrans."Unit ID",'M-PESA');
              ATMTrans.SETRANGE(ATMTrans."Account No",Account);
              ATMTrans.SETRANGE(ATMTrans.Amount,Amount);
              IF ATMTrans.FIND('-') THEN BEGIN
                REPEAT
                ATMTrans.Posted:=TRUE;
                ATMTrans."Posting Date":=TODAY;
                ATMTrans.MODIFY;
                UNTIL ATMTrans.NEXT=0
              END;
        
              GenJournalLine.RESET;
              GenJournalLine.SETRANGE("Journal Template Name",'Msacco');
              GenJournalLine.SETRANGE("Journal Batch Name",'MPESA-OL');
              IF GenJournalLine.FIND('-') THEN BEGIN
                REPEAT
                  GLPosting.RUN(GenJournalLine);
                UNTIL GenJournalLine.NEXT = 0;
              END;
              GenJournalLine.RESET;
              GenJournalLine.SETRANGE("Journal Template Name",'Msacco');
              GenJournalLine.SETRANGE("Journal Batch Name",'MPESA-OL');
              GenJournalLine.DELETEALL;
        
              Response :=0
         END;
        END;
        
        */

    end;


    procedure GetmemberInfo("Phone No": Text[50]) memberInfo: Text[500]
    begin


        "Phone No" := '+' + "Phone No";
        Member.Reset;
        Member.SetRange(Member."Transactional Mobile No", "Phone No");
        if Member.Find('-') then begin
            memberInfo := 'Member No :::' + Member."No." + '#' + 'Name :::' + Member.Name + '#' + 'ID No :::' + Format(Member."ID No.") + '#' + 'Gender :::' + Format(Member.Gender) + '#' +
            'DoB :::' + Format(Member."Date of Birth") + '#' + 'Email :::' + Member."E-Mail" + '#' + 'Reg. Date :::' + Format(Member."Registration Date");

        end;
    end;


    procedure GetDashboardData("Phone No": Text[30]; "Last Entry": Integer) dashboardData: Text[1024]
    begin

        "Phone No" := '+' + "Phone No";
        minicount := 0;
        DateExpression := '<CD-9M>'; // Current date less 6 months
        DashboardDataFilter := CalcDate(DateExpression, Today);

        Member.Reset;
        Member.SetRange(Member."Transactional Mobile No", "Phone No");
        dashboardData := '';

        if Member.FindSet then
            repeat
                Venderdetails.SetCurrentkey(Venderdetails."Entry No.");
                Venderdetails.Ascending(false);
                Venderdetails.SetRange(Venderdetails."Customer No.", Member."No.");
                Venderdetails.SetRange(Venderdetails.Reversed, TRUE);

                if Venderdetails.FindSet then
                    repeat

                        dashboardData := dashboardData + '#' +
                        Format(Venderdetails."Entry No.") + ':::' +
                        Member."Product Name" + ':::' +
                        Format(Venderdetails."Posting Date") + ':::' +
                        Format((Venderdetails."Posting Date"), 0, '<Month Text>') + ':::' +
                        Format(Date2dmy((Venderdetails."Posting Date"), 3)) + ':::' +
                        Format((Venderdetails."Credit Amount"), 0, '<Precision,2:2><Integer><Decimals>') + ':::' +
                        Format((Venderdetails."Debit Amount"), 0, '<Precision,2:2><Integer><Decimals>') + ':::' +
                        Format((Venderdetails.Amount), 0, '<Precision,2:2><Integer><Decimals>') + ':::' +
                        Format(Venderdetails."Journal Batch Name") + ':::' +
                        'FOSA' + ':::' +
                        Format(Venderdetails.Description);


                        minicount := minicount + 1;
                        if minicount > 7 then
                            exit

until Venderdetails.Next = 0;
            until Member.Next = 0;
    end;


    procedure GetAllAccounts(Phone: Text[30]) Accounts: Text
    var
        MemberNo: Text[30];
        saccAcc: Record "Savings Accounts";
    begin

        Phone := '+' + Phone;
        Message('phone ' + Phone);
        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."Transactional Mobile No", Phone);
        saccoAccount.SetRange(saccoAccount.Status, saccoAccount.Status::Active);
        saccoAccount.SetRange(saccoAccount.Blocked, saccoAccount.Blocked::" ");
        if saccoAccount.Find('-') then begin
            repeat
                MemberNo := saccoAccount."Member No.";
                Message(MemberNo);
                saccAcc.Reset;
                saccAcc.SetRange(saccAcc."Member No.", MemberNo);
                saccAcc.SetRange(saccAcc.Status, saccAcc.Status::Active);
                saccAcc.SetRange(saccAcc.Blocked, saccAcc.Blocked::" ");
                //saccoAccount.SETFILTER(saccoAccount."Product Category",'<>%1',saccoAccount."Product Category"::"Registration Fee");
                saccAcc.SetFilter(saccAcc."Product Category", '<>%1', saccAcc."product category"::"Deposit Contribution");
                if saccAcc.Find('-') then begin
                    repeat
                        if saccAcc."Product Category" <> saccAcc."product category"::"Registration Fee" then begin
                            Accounts := Accounts + saccAcc."No." + '|' + saccAcc."Product Name" + '|' + saccAcc."Member No." + ';';
                        end;
                    until saccAcc.Next = 0;
                end;
            until saccoAccount.Next = 0;
        end
    end;


    procedure ATMCardApplication(idNo: Text; BosaNo: Text; "Account No": Text; CardType: Text; Narration: Text) ReturnedText: Text
    var
        ReturnDecimal: Decimal;
        ATMApplications: Record "ATM Applications";
        BankingNoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin

        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."No.", "Account No");
        if saccoAccount.Find('-') then begin


            ATMApplications.Reset;
            ATMApplications.SetRange(ATMApplications."Account No", "Account No");
            ATMApplications.SetRange(ATMApplications.Status, ATMApplications.Status::Open);
            if (ATMApplications.Find('-')) then begin

                ReturnedText := 'Pending';

            end else begin

                //check balance to cover the charges
                ReturnDecimal := GetAccountBalance(saccoAccount."No.");

                ATMApplications.Init;
                ATMApplications."No." := '';

                //set up no series
                BankingNoSetup.Get();
                BankingNoSetup.TestField(BankingNoSetup."ATM Application Nos");
                NoSeriesMgt.InitSeries(BankingNoSetup."ATM Application Nos", 'ATM', 0D, ATMApplications."No.", ATMApplications."No. Series");

                ATMApplications."Application Date" := Today;
                ATMApplications."Form No" := ATMApplications."No.";
                ATMApplications."Request Type" := ATMApplications."request type"::New;
                ATMApplications."Card Type" := CardType;
                ATMApplications."Account Type" := ATMApplications."account type"::Savings;
                ATMApplications."Account No" := saccoAccount."No.";
                ATMApplications.Validate("Account No");
                ATMApplications."Responsibility Center" := saccoAccount."Responsibility Center";
                ATMApplications."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                ATMApplications."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                ATMApplications.Status := ATMApplications.Status::Open;
                ATMApplications."Terms Read and Understood" := true;
                ATMApplications.Insert;

                Sendsms.SendSms(Optionsms::MSACCO, saccoAccount."Transactional Mobile No", 'Dear Member, Your ATM application is been processed. You will receive confirmation text when complete', Docno, saccoAccount."No.", false);

                ReturnedText := 'success';


            end;



        end;
    end;


    procedure ChequeBookApplication(idNo: Text; BosaNo: Text; "Account No": Text; ChequeType: Text) Result: Text
    var
        MemberCard: Record Members;
        SavingsAccounts: Record "Savings Accounts";
        ChequeBookCard: Record "Cheque Book Application";
        BankingNoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
    begin

        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", BosaNo);
        if MemberCard.Find('-') then begin


            ChequeBookCard.Reset;
            ChequeBookCard.SetRange(ChequeBookCard."Account No.", "Account No");
            ChequeBookCard.SetRange(ChequeBookCard.Status, ChequeBookCard.Status::Open);
            if ChequeBookCard.Find('-') then begin

                Result := 'Pending';

            end else begin

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."No.", "Account No");
                SavingsAccounts.SetRange("Member No.", MemberCard."No.");

                if SavingsAccounts.Find('-') then begin
                    ChequeBookCard.Init;

                    BankingNoSetup.Get();
                    BankingNoSetup.TestField(BankingNoSetup."Cheque Application Nos");
                    NoSeriesMgt.InitSeries(BankingNoSetup."Cheque Application Nos", ChequeBookCard."No. Series", 0D, ChequeBookCard."No.", ChequeBookCard."No. Series");

                    // get cheque type

                    ChequeBookCard."Application Date" := Today;
                    ChequeBookCard."Transaction Type" := 'FAMILYBNKCHQ'; //ChequeType;
                    ChequeBookCard.Validate(ChequeBookCard."Transaction Type");
                    ChequeBookCard.Validate(ChequeBookCard."Account No.", SavingsAccounts."No.");
                    ChequeBookCard.Validate(ChequeBookCard."Member No.", SavingsAccounts."Member No.");
                    ChequeBookCard.Validate(ChequeBookCard."Cheque Book Type", ChequeType);
                    ChequeBookCard.Status := ChequeBookCard.Status::Open;
                    ChequeBookCard.Insert;

                    Sendsms.SendSms(Optionsms::MSACCO, saccoAccount."Transactional Mobile No", 'Cheque application is been processed. You will receive confirmation text when complete', Docno, saccoAccount."No.", false);

                    Result := 'success';

                end;




            end;
        end;
    end;


    procedure ATMCardLinking()
    var
        result: Text[50];
    begin

        MsaccoServices.Reset;
        MsaccoServices.SetRange(MsaccoServices."Transaction Type", MsaccoServices."transaction type"::"ATM Request");
        MsaccoServices.SetRange(MsaccoServices.Posted, false);
        if MsaccoServices.Find('-') then begin
            repeat

                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."No.", MsaccoServices."Account No");
                if saccoAccount.Find('-') then begin

                    result := ATMCardApplication(saccoAccount."ID No.", saccoAccount."Member No.", saccoAccount."No.", 'SACCOLINK', '');

                    if result = 'success' then begin
                        MsaccoServices.Posted := true;
                        MsaccoServices.Modify;
                    end else begin


                        MsaccoServices.Posted := true;
                        MsaccoServices.Comment := 'Pending Request';
                        MsaccoServices.Modify;
                        Sendsms.SendSms(Optionsms::MSACCO, saccoAccount."Transactional Mobile No", 'Dear Member, Your ATM application has failed. Please contact Lainisha SACCO.', Docno, saccoAccount."No.", false);
                    end
                end;

            until MsaccoServices.Next = 0;
        end;
    end;


    procedure ChequeBookRequests()
    var
        result: Text[30];
    begin

        MsaccoServices.Reset;
        MsaccoServices.SetRange(MsaccoServices."Transaction Type", MsaccoServices."transaction type"::"Cheque Request");
        MsaccoServices.SetRange(MsaccoServices.Posted, false);
        if MsaccoServices.Find('-') then begin
            repeat

                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."No.", MsaccoServices."Account No");
                if saccoAccount.Find('-') then begin

                    result := ChequeBookApplication(saccoAccount."ID No.", saccoAccount."Member No.", saccoAccount."No.", 'FAMILY');

                    if result = 'success' then begin
                        MsaccoServices.Posted := true;
                        MsaccoServices.Modify;
                    end else begin
                        MsaccoServices.Posted := true;
                        MsaccoServices.Comment := 'Pending Request';
                        MsaccoServices.Modify;

                        Sendsms.SendSms(Optionsms::MSACCO, saccoAccount."Transactional Mobile No", 'Dear Member, Your Cheque application has failed. Please contact Lainisha SACCO.', Docno, saccoAccount."No.", false);

                    end;

                end;

            until MsaccoServices.Next = 0;
        end;
    end;


    procedure PostMobileLoanRepayments()
    var
        Result: Text[30];
    begin


        MPESATRANS1.Reset;
        MPESATRANS1.SetRange(MPESATRANS1.Posted, false);
        MPESATRANS1.SetRange(MPESATRANS1."Transaction Type", 'Loan Repayment');
        // MPESATRANS1.SETRANGE(MPESATRANS1."Document No.",'5016864045718');
        if MPESATRANS1.FindFirst then begin
            repeat

                // prevent double posting

                Venderdetails.Reset;
                Venderdetails.SetRange(Venderdetails."Document No.", MPESATRANS1."Document No.");
                Venderdetails.SetFilter(Venderdetails.Reversed, '=%1', false);
                if Venderdetails.Find('-') then begin

                    MPESATRANS1."Needs Change" := true;
                    MPESATRANS1."Date Posted" := Today;
                    MPESATRANS1."Time Posted" := Time;
                    MPESATRANS1.Posted := true;
                    MPESATRANS1.Messages := 'Double Posting';
                    MPESATRANS1.Modify;

                    exit;
                end else begin
                    Result := PostLoanRepayments(MPESATRANS1."Telephone No", MPESATRANS1.Amount, MPESATRANS1."Account No.", MPESATRANS1."Document No.", MPESATRANS1."Transaction Date");
                    if Result = '0' then begin
                        MPESATRANS1."Date Posted" := Today;
                        MPESATRANS1."Time Posted" := Time;
                        MPESATRANS1.Posted := true;
                        MPESATRANS1.Messages := 'Successful';
                        MPESATRANS1.Modify;
                    end else if Result = '1' then begin
                        MPESATRANS1."Date Posted" := Today;
                        MPESATRANS1."Time Posted" := Time;
                        MPESATRANS1.Posted := true;
                        MPESATRANS1.Messages := 'Failed, loan number not found';
                        MPESATRANS1.Modify
                    end else if Result = '4' then begin
                        // MPESATRANS1."Date Posted":=TODAY;
                        // MPESATRANS1."Time Posted":=TIME;
                        //  MPESATRANS1.Posted := FALSE;
                        // MPESATRANS1.Messages := 'Failed, insuffient balance';
                        //  MPESATRANS1.MODIFY;
                    end;
                end;

            until MPESATRANS1.Next = 0;
        end;
    end;


    procedure PostLoanRepayments(Loanno: Text[30]; Amount: Decimal; AccountNo: Text[30]; Documentno: Text[30]; transDate: Date) PayLoans: Text[200]
    var
        InterestRepaymentAmount: Decimal;
        LoanBal: Decimal;
        ExcessPrincipal: Decimal;
        NwdAcc: Record "Savings Accounts";
    begin


        //  // Get Coretec Vendor Account and Charge Amount
        //  Charges.RESET;
        //  Charges.SETRANGE(Charges."Transaction Type",'MSACCOC');
        //  IF Charges.FIND('-') THEN BEGIN
        //    Charges.TESTFIELD(Charges."G/L Account");
        //    Msaccocharge:=Charges."Charge Amount";
        //    Msaccoacc:=Charges."G/L Account";
        //  END;

        //Get Coretec Vendor Account and Charge Amount
        MsaccoChargesSetup.Reset;
        MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
        if MsaccoChargesSetup.Find('-') then begin
            MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
            Msaccocharge := MsaccoChargesSetup.ChargeAmount;
            Msaccoacc := MsaccoChargesSetup."Vendor No";
        end;


        RunBal := 0;
        RunBal := Amount;
        AccBalance := 0;
        MiniBalance := 0;
        //MESSAGE('ACC '+AccountNo);
        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."No.", AccountNo);
        if saccoAccount.Find('-') then begin
            AccBalance := GetAccountBalance(saccoAccount."No.");
        end;
        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."No.", AccountNo);
        if not saccoAccount.Find('-') then begin
            ///
            if LoanAppForm.Get(AccountNo) then begin
                saccoAccount.Reset;
                saccoAccount.SetRange("Member No.", LoanAppForm."Member No.");
                saccoAccount.SetRange("Loan Disbursement Account", true);
                if saccoAccount.Find('-') then begin
                    MPESATRANS.Reset;
                    MPESATRANS.SetRange(MPESATRANS."Document No.", Documentno);
                    if MPESATRANS.Find('-') then begin



                        MPESATRANS.Init;
                        MPESATRANS."Document No." := Documentno;
                        MPESATRANS.Description := 'M-SACCO Loan Repayment -' + Format(Loanno);
                        MPESATRANS."Account No." := saccoAccount."No.";
                        // MPESATRANS.Amount:=Amount;
                        MPESATRANS."Transaction Type" := 'Deposit';
                        MPESATRANS."Document Date" := Today;
                        MPESATRANS."Transaction Date" := Today;
                        MPESATRANS."Key Word" := '';
                        MPESATRANS.Posted := false;
                        MPESATRANS."Telephone No" := Loanno;
                        // MPESATRANS.MODIFY;

                        MsaccoDeposit(Documentno + 'L', 'Deposit', 'Deposit to loan', Today, saccoAccount."No.", -Amount, 'dep to loan', Loanno);
                        MsaccoLoanRepayment(Loanno, Amount, saccoAccount."No.", Documentno + '-1');
                    end;

                end;
            end;
        end;
        // start posting

        POSTJOURNAL.ClearJournalLines('MSACCO', 'MSACCOLN');


        if (AccBalance) >= (Amount + Msaccocharge) then begin
            Loans.Reset;
            Loans.SetRange(Loans."Loan No.", Loanno);
            if Loans.Find('-') then begin
                Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest", "Outstanding Bills");
                Interest := Loans."Outstanding Interest";
                LoanBal := Loans."Outstanding Balance";
                ProdF.Get(Loans."Loan Product Type");

                NwdAcc.Reset;
                NwdAcc.SetRange(NwdAcc."Member No.", Loans."Member No.");
                NwdAcc.SetRange(NwdAcc."Product Type", 'NWD');
                if NwdAcc.Find('-') then
                    //MESSAGE('ACC 1 '+AccountNo+' NwdA '+NwdAcc."No.");
                    if Interest > 0 then begin

                        InterestRepaymentAmount := 0;
                        if RunBal > Interest then begin
                            InterestRepaymentAmount := -Interest
                        end else begin
                            InterestRepaymentAmount := -RunBal;
                        end;

                        // Dr Member Loan Account - Interest Repayment
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::Savings, Documentno, 'MSacco Interest Repayment', -1 * InterestRepaymentAmount
                                , AccountNo, transDate, Optionsaccounts::"G/L Account", '', ''
                                , Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code"
                                , Optiontransactiontypes::" ", Loanno, '', '', 0, '', 0);
                        //MESSAGE('ACC 2 '+AccountNo+' NwdA '+NwdAcc."No.");
                        //-Cr Loan account
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::Credit, Documentno, 'MSacco Interest Repayment', InterestRepaymentAmount
                                , Loans."Loan Account", transDate, Optionsaccounts::"G/L Account", '', ''
                                , Loans."Global Dimension 1 Code"/*FORMAT(Loans.Source)*/, Loans."Global Dimension 2 Code"
                                , Optiontransactiontypes::"Interest Paid", Loanno, '', '', 0, '', 0);
                        if Loans."Outstanding Bills" > 0 then begin
                            LineNo := LineNo + 10000;
                            POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::Credit, Documentno, 'MSacco Bill Repayment', InterestRepaymentAmount
                                    , Loans."Loan Account", transDate, Optionsaccounts::"G/L Account", ProdF."Bill Account Paid", ''
                                    , Loans."Global Dimension 1 Code"/*FORMAT(Loans.Source)*/, Loans."Global Dimension 2 Code"
                                    , Optiontransactiontypes::Bills, Loanno, '', '', 0, '', 0);
                        end;

                        RunBal := RunBal + InterestRepaymentAmount/*GenJournalLine.Amount*/;

                    end;

                if RunBal > 0 then begin
                    ExcessPrincipal := 0;

                    if RunBal > LoanBal then begin
                        ExcessPrincipal := RunBal - LoanBal;
                        RunBal := LoanBal;
                    end;
                    // Cr Member Loan Account - Principal Loan Repayment
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::Credit, Documentno, 'MSacco Loan Repayment', -RunBal
                        , Loans."Loan Account", transDate, Optionsaccounts::"G/L Account", '', 'MSACCO LOANS'
                        , Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code"
                        , Optiontransactiontypes::Repayment, Loanno, '', '', 0, '', 0);


                    // Dr Member Loan Repayment Amount
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::Savings, Documentno, 'MSacco Loan Repayment', RunBal
                        , AccountNo, transDate, Optionsaccounts::"G/L Account", '', 'MSACCO LOANS'
                        , Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code"
                        , Optiontransactiontypes::Repayment, '', '', '', 0, '', 0);

                    // Dr Member Loanrepayment SMS charge
                    /*LineNo:=LineNo+10000;
                      POSTJOURNAL.PostJournal('MSACCO','MSACCOLN',LineNo,OptionsAccounts::"G/L Account",Documentno,'Loan Repayment Charge', Msaccocharge
                        ,'700-000-130',transDate,OptionsAccounts::"G/L Account",Documentno,'MSACCO LOANS'
                        ,Loans."Global Dimension 1 Code",Loans."Global Dimension 2 Code"
                        ,OptionTransactionTypes::" ",'','','',0,'',0);
                        LineNo:=LineNo+10000;
                  POSTJOURNAL.PostJournal('MSACCO','MSACCOLN',LineNo
                    ,OptionsAccounts::"G/L Account",Docno
                    ,'MSacco loans', Msaccocharge
                    ,'700-000-130',TODAY,OptionsAccounts::"G/L Account",Documentno,'msacco loan repayment charge'
                    ,Loans."Global Dimension 1 Code",Loans."Global Dimension 2 Code"
                    ,OptionTransactionTypes::" ",'','','',0,'',0);*/
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::"G/L Account", Documentno, 'MSacco Loan Repayment Charges', Msaccocharge
                        , '700-000-130', transDate, Optionsaccounts::"G/L Account", '', saccoAccount."No."
                        , Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code"
                        , Optiontransactiontypes::" ", '', '', '', 0, '', 0);
                    // Cr Coretec
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::Vendor, Documentno, 'MSacco Loan Repayment Charges', Msaccocharge * -1
                        , Msaccoacc, transDate, Optionsaccounts::"G/L Account", '', saccoAccount."No."
                        , Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code"
                        , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    if Loans."Outstanding Bills" > 0 then begin
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::Credit, Documentno, 'MSacco Bill Repayment.', -RunBal
                              , Loans."Loan Account", transDate, Optionsaccounts::"G/L Account", ProdF."Bill Account Paid", ''
                              , Loans."Global Dimension 1 Code"/*FORMAT(Loans.Source)*/, Loans."Global Dimension 2 Code"
                              , Optiontransactiontypes::Bills, Loanno, '', '', 0, '', 0);
                    end;

                    //Excess Deposits
                    if ExcessPrincipal > 0 then begin
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::Savings, Documentno, 'Excess MSacco Loan Repayment', ExcessPrincipal
                          , AccountNo, transDate, Optionsaccounts::"G/L Account", '', 'MSACCO LOANS'
                          , Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code"
                          , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('MSACCO', 'MSACCOLN', LineNo, Optionsaccounts::Savings, Documentno, 'Excess MSacco Loan Repayment', ExcessPrincipal * -1
                          , NwdAcc."No.", transDate, Optionsaccounts::"G/L Account", '', saccoAccount."No."
                          , Loans."Global Dimension 1 Code", Loans."Global Dimension 2 Code"
                          , Optiontransactiontypes::" ", '', '', '', 0, '', 0);
                    end;

                end
            end else begin
                // -loan not found
                PayLoans := '1';
                exit;
            end;

            // Complete Journal Posting
            POSTJOURNAL.LinesCompletePosting('MSACCO', 'MSACCOLN');


            Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest");

            Sendsms.SendSms(Optionsms::MSACCO
                      , saccoAccount."Transactional Mobile No"
                      , 'Your Loan Repayment was successful. Your new ' + Loans."Loan Product Type Name" + ' bal is ' + Format(Loans."Outstanding Balance" + Loans."Outstanding Interest")
                      , Documentno, saccoAccount."No.", false);


            PayLoans := '0';


            MsaccoTransactions.Reset;
            if MsaccoTransactions.Find('+') then begin
                MsaccoTransactions.Init;
                MsaccoTransactions."Entry No" := MsaccoTransactions."Entry No" + 1;
            end;

            MsaccoTransactions."Document No." := Loanno;
            MsaccoTransactions.Description := 'MSacco loan repayment sms Charges';
            MsaccoTransactions."Transaction Date" := Today;
            MsaccoTransactions."Account No." := AccountNo;
            MsaccoTransactions.Amount := 10;
            MsaccoTransactions.Posted := true;
            MsaccoTransactions."Transaction Type" := MsaccoTransactions."transaction type"::"Loan Repayment";
            MsaccoTransactions."Transaction Time" := Time;
            MsaccoTransactions."Loan Amount" := Amount;
            MsaccoTransactions.Insert;

        end else begin
            // insufficient funds
            PayLoans := '4';
        end;

    end;


    procedure MsaccoLoanRepayment(Loanno: Text[30]; Amount: Decimal; AccountNo: Text[30]; Documentno: Text[30]) PayLoans: Text[200]
    var
        InterestRepaymentAmount: Decimal;
    begin

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", Documentno);
        if MPESATRANS.Find('-') then begin

            PayLoans := '4';

        end else begin

            MPESATRANS.Init;
            MPESATRANS."Document No." := Documentno;
            MPESATRANS.Description := 'M-SACCO Loan Repayment -' + Format(Loanno);
            MPESATRANS."Account No." := AccountNo;
            MPESATRANS.Amount := Amount;
            MPESATRANS."Transaction Type" := 'Loan Repayment';
            MPESATRANS."Document Date" := Today;
            MPESATRANS."Transaction Date" := Today;
            MPESATRANS."Key Word" := '';
            MPESATRANS.Posted := false;
            MPESATRANS."Telephone No" := Loanno;
            MPESATRANS.Insert;

            PayLoans := '0';


        end;
    end;


    procedure PostMsaccoFundsTransfer(Debitacc: Code[20]; Creditacc: Code[20]; Amount: Decimal; Reference: Text[30]; Transfertype: Integer) transfered: Text[30]
    var
        memberNo: Text[30];
        memb: Record Members;
        ExtenalTransfer: Boolean;
        TariffDetails: Record "Tiered Charges Lines";
    begin
        transfered := '1';
        ExtenalTransfer := false;
        if Creditacc = 'D' then begin
            //GET MEMBER NUMBER
            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Debitacc);
            if saccoAccount.Find('-') then begin
                memberNo := saccoAccount."Member No.";
                // GET SHARE DEPOSIT ACCOUNT NUMBER
                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."Member No.", memberNo);
                saccoAccount.SetRange("Product Type", 'NWD');
                if saccoAccount.Find('-') then begin
                    Creditacc := saccoAccount."No.";
                end;
            end;

        end else if Creditacc = 'S' then begin
            //GET MEMBER NUMBER
            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Debitacc);
            if saccoAccount.Find('-') then begin
                memberNo := saccoAccount."Member No.";
                // GET SHARE DEPOSIT ACCOUNT NUMBER
                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."Member No.", memberNo);
                saccoAccount.SetRange("Product Type", 'SC');
                if saccoAccount.Find('-') then begin
                    Creditacc := saccoAccount."No.";
                end;
            end;
        end else begin
            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."Member No.", Creditacc);
            saccoAccount.SetRange("Product Type", 'SAVINGS');
            if saccoAccount.Find('-') then begin
                Creditacc := saccoAccount."No.";
                ExtenalTransfer := true;
            end; //FOR ACC NO
                 // IF Creditacc='' THEN BEGIN
            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Creditacc);
            // saccoAccount.SETRANGE("Product Type",'SAVINGS');
            if saccoAccount.Find('-') then begin
                Creditacc := saccoAccount."No.";
                ExtenalTransfer := true;
                // END;
            end else
                exit;
        end;


        // Get Excise duty G/L
        ExciseDutyGL := GetExciseDutyGL();

        // Get Funds Transfer Charges G/L and Charge Amount
        Charges.Reset;
        Charges.SetRange(Charges."Transaction Type", 'MSACCOT');
        if Charges.Find('-') then begin
            Charges.TestField(Charges."G/L Account");
            MPesaCharges := Charges."Charge Amount";
            MPesaChargesAccount := Charges."G/L Account";
        end;

        if ExtenalTransfer then begin
            MPesaCharges := 0;

            TariffDetails.Reset;
            TariffDetails.SetRange(TariffDetails.Code, '12');
            if TariffDetails.Find('-') then begin
                repeat
                    if (Amount >= TariffDetails."Lower Limit") and (Amount <= TariffDetails."Upper Limit") then begin
                        if TariffDetails."Use Percentage" = true then begin
                            MPesaCharges := Amount * TariffDetails.Percentage * 0.01;
                        end else begin
                            MPesaCharges := TariffDetails."Charge Amount";
                        end;
                    end;
                until TariffDetails.Next = 0;
            end;
        end;
        //  // Get Coretec Vendor Account and Charge Amount
        //  Charges.RESET;
        //  Charges.SETRANGE(Charges."Transaction Type",'MSACCOC');
        //  IF Charges.FIND('-') THEN BEGIN
        //    Charges.TESTFIELD(Charges."G/L Account");
        //    Msaccocharge:=Charges."Charge Amount";
        //    Msaccoacc:=Charges."G/L Account";
        //  END;

        //Get Coretec Vendor Account and Charge Amount
        MsaccoChargesSetup.Reset;
        MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
        if MsaccoChargesSetup.Find('-') then begin
            MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
            Msaccocharge := MsaccoChargesSetup.ChargeAmount;
            Msaccoacc := MsaccoChargesSetup."Vendor No";
        end;

        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."No.", Debitacc);
        if saccoAccount.Find('-') then begin
            saccoAccount.CalcFields(saccoAccount."Balance (LCY)");
            AccBalance := GetAccountBalance(saccoAccount."No.");

            if (AccBalance > (Amount + MPesaCharges + Msaccocharge)) then begin

                //start posting

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MSACCOTR');
                GenJournalLine.DeleteAll;

                Docno := Reference;

                // Dr Account From

                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MSACCOTR', LineNo, Optionsaccounts::Savings, Docno, 'MSacco Funds Transfer', Amount
                , Debitacc, Today, Optionsaccounts::"G/L Account", '', 'MSACCO TRANSFER', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code"
                , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                // Dr Account From with Transfer Charges

                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MSACCOTR', LineNo, Optionsaccounts::Savings, Docno, 'MSacco Transfer Charges', (MPesaCharges - Exceciseduty) + Msaccocharge
                , Debitacc, Today, Optionsaccounts::"G/L Account", '', 'MSACCO TRANSFER', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code"
                , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                // Dr Member Excise Duty

                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MSACCOTR', LineNo, Optionsaccounts::Savings, Docno, 'Excise duty on Msacco Transfer', Exceciseduty
                , Debitacc, Today, Optionsaccounts::"G/L Account", '', 'MSACCO TRANSFER', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code"
                , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                // Cr Excise Duty G/L

                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MSACCOTR', LineNo, Optionsaccounts::"G/L Account", Docno, 'Excise duty on Msacco Transfer', Exceciseduty * -1
                , ExciseDutyGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO TRANSFER', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code"
                , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                // Cr Commision G/L

                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MSACCOTR', LineNo, Optionsaccounts::"G/L Account", Docno, 'Msacco Transfer charges', (MPesaCharges - Exceciseduty) * -1
                , MPesaChargesAccount, Today, Optionsaccounts::"G/L Account", '', 'MSACCO TRANSFER', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code"
                , Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                // Cr Coretec Transfer charge

                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MSACCOTR', LineNo, Optionsaccounts::Vendor, Docno, 'MSacco Transfer Charges', Msaccocharge * -1
                , Msaccoacc, Today, Optionsaccounts::"G/L Account", '', saccoAccount."No.", saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code"
                , Optiontransactiontypes::" ", '', '', '', 0, '', 0);



                //credit sec a/c
                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."No.", Creditacc);
                if saccoAccount.Find('-') then begin
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MSACCOTR';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Creditacc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := Docno;
                    GenJournalLine."External Document No." := Creditacc;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'Msacco Transfer from ' + Debitacc;
                    GenJournalLine.Amount := -Amount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;
                end;


                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MSACCOTR');
                if GenJournalLine.Find('-') then begin
                    repeat
                        GLPosting.Run(GenJournalLine);
                    until GenJournalLine.Next = 0;
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MSACCOTR');
                GenJournalLine.DeleteAll;

                //------------send sms alert ------------//

                memb.Reset;
                memb.SetRange("No.", saccoAccount."Member No.");
                if memb.Find('-') then begin
                    Sendsms.SendSms(Optionsms::MSACCO, memb."Mobile Phone No"
                     , 'Funds Transfer RefNo. ' + Docno + ' has been processed. Your new ' + Creditacc + ' a/c bal is ' + Format(GetAccountBalance(Creditacc))
                     , Docno, Creditacc, false);
                end;
                //---------end send sms alert------------//


            end;

            MsaccoTransactions.Reset;
            if MsaccoTransactions.Find('+') then begin
                i := MsaccoTransactions."Entry No";
            end;

            i := i + 1;
            MsaccoTransactions.Init;
            MsaccoTransactions."Entry No" := i;
            MsaccoTransactions."Document No." := Reference;
            MsaccoTransactions.Description := 'MSacco Transfer Charges';
            MsaccoTransactions."Transaction Date" := Today;
            MsaccoTransactions."Account No." := Debitacc;
            MsaccoTransactions.Amount := Msaccocharge;
            MsaccoTransactions.Posted := true;
            MsaccoTransactions."Transaction Type" := MsaccoTransactions."transaction type"::Transfer;
            MsaccoTransactions."Transaction Time" := Time;
            MsaccoTransactions.Insert;

            transfered := '0';

        end;

        /*
          // Get Excise duty G/L
          ExciseDutyGL := GetExciseDutyGL();
        
          // Get Funds Transfer Charges G/L  and Charge Amount
          Charges.RESET;
          Charges.SETRANGE(Charges."Transaction Type",'MSACCOT');
          IF Charges.FIND('-') THEN BEGIN
            Charges.TESTFIELD(Charges."G/L Account");
            MPesaCharges:=Charges."Charge Amount";
            MPesaChargesAccount:=Charges."G/L Account";
          END;
        
          // Get Coretec Vendor Account and Charge Amount
          Charges.RESET;
          Charges.SETRANGE(Charges."Transaction Type",'MSACCOC');
          IF Charges.FIND('-') THEN BEGIN
            Charges.TESTFIELD(Charges."G/L Account");
            Msaccocharge:=Charges."Charge Amount";
            Msaccoacc:=Charges."G/L Account";
          END;
          //----
        
        
        
          // get destination accounts
          membNo :='';
          saccoAccount.RESET;
          saccoAccount.SETRANGE(saccoAccount."No.",Creditacc);
          IF saccoAccount.FIND ('-') THEN BEGIN
            membNo :=saccoAccount."Member No.";
          END ELSE BEGIN
            transfered :='1'; // failed
            EXIT ;
          END;
        
        
          saccoAccount.RESET;
          saccoAccount.SETRANGE(saccoAccount."Member No.",membNo);
          IF Debitacc ='D' THEN BEGIN
            // non withdrawalbe depositss
            saccoAccount.SETRANGE(saccoAccount."Product Type",'UDF');
          END ELSE IF Debitacc ='S' THEN BEGIN
            // share capital -- has categories (check)
            saccoAccount.SETRANGE(saccoAccount."Product Type",'SC');
          END ELSE BEGIN
            saccoAccount.SETRANGE(saccoAccount."No.",Debitacc);
          END ;
          // end get destination accounts
        
        
          IF saccoAccount.FIND('-') THEN BEGIN
            Debitacc :=saccoAccount."No.";
        
            saccoAccount.CALCFIELDS(saccoAccount."Balance (LCY)");
            AccBalance:=GetAccountBalance(saccoAccount."No.");
        
            IF (AccBalance > (Amount + MPesaCharges + Msaccocharge))THEN BEGIN
        
              //start posting
              GenJournalLine.RESET;
              GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
              GenJournalLine.SETRANGE("Journal Batch Name",'MSACCOTR');
              GenJournalLine.DELETEALL;
        
              Docno:=Reference;
        
              // Dr Account From
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSACCOTR',LineNo,OptionsAccounts::Savings,Docno,'MSacco Funds Transfer'
                ,Amount,Debitacc,TODAY,OptionsAccounts::"G/L Account",'','MSACCO TRANSFER'
                ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code"
                ,OptionTransactionTypes::" ",'','','',0,'',0);
        
              // Dr Account From with Transfer Charges
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSACCOTR',LineNo,OptionsAccounts::Savings,Docno,'MSacco Transfer Charges'
                , (MPesaCharges-Exceciseduty) + Msaccocharge ,Debitacc,TODAY,OptionsAccounts::"G/L Account",'','MSACCO TRANSFER'
                ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code"
                ,OptionTransactionTypes::" ",'','','',0,'',0);
        
              // Dr Member Excise Duty
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSACCOTR',LineNo,OptionsAccounts::Savings,Docno,'Excise duty on Msacco Transfer'
              , Exceciseduty ,Debitacc,TODAY,OptionsAccounts::"G/L Account",'','MSACCO TRANSFER'
              ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code"
              ,OptionTransactionTypes::" ",'','','',0,'',0);
        
              // Cr Excise Duty G/L
        
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSACCOTR',LineNo,OptionsAccounts::"G/L Account",Docno,'Excise duty on Msacco Transfer'
              , Exceciseduty*-1 ,ExciseDutyGL,TODAY,OptionsAccounts::"G/L Account",'','MSACCO TRANSFER'
              ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code"
              ,OptionTransactionTypes::" ",'','','',0,'',0);
        
              // Cr Commision G/L
        
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSACCOTR',LineNo,OptionsAccounts::"G/L Account",Docno,'Msacco Transfer charges'
              , (MPesaCharges-Exceciseduty)*-1  ,MPesaChargesAccount,TODAY,OptionsAccounts::"G/L Account",'','MSACCO TRANSFER'
              ,saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code"
              ,OptionTransactionTypes::" ",'','','',0,'',0);
        
              // Cr Coretec Transfer charge
              LineNo:=LineNo+10000;
              POSTJOURNAL.PostJournal('MSACCO','MSACCOTR',LineNo,OptionsAccounts::Vendor,Docno,'MSacco Transfer Charges'
              , Msaccocharge*-1  ,Msaccoacc,TODAY,OptionsAccounts::"G/L Account",''
              ,saccoAccount."No.",saccoAccount."Global Dimension 1 Code",saccoAccount."Global Dimension 2 Code"
              ,OptionTransactionTypes::" ",'','','',0,'',0);
        
        
              //credit sec a/c
              saccoAccount.RESET;
              saccoAccount.SETRANGE(saccoAccount."No.",Creditacc);
              IF saccoAccount.FIND('-') THEN BEGIN
                LineNo:=LineNo+10000;
                GenJournalLine.INIT;
                GenJournalLine."Journal Template Name":='MSACCO';
                GenJournalLine."Journal Batch Name":='MSACCOTR';
                GenJournalLine."Line No.":=LineNo;
                GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                GenJournalLine."Account No.":=Creditacc;
                GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                GenJournalLine."Document No.":=Docno;
                GenJournalLine."External Document No.":=Creditacc;
                GenJournalLine."Posting Date":=TODAY;
                GenJournalLine.Description:='Msacco Transfer from ' + Debitacc ;
                GenJournalLine.Amount:=-Amount;
                GenJournalLine.VALIDATE(GenJournalLine.Amount);
                IF GenJournalLine.Amount<>0 THEN
                GenJournalLine.INSERT;
              END;
        
        
              GenJournalLine.RESET;
              GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
              GenJournalLine.SETRANGE("Journal Batch Name",'MSACCOTR');
        
              IF GenJournalLine.FIND('-') THEN BEGIN
                REPEAT
                  GLPosting.RUN(GenJournalLine);
                UNTIL GenJournalLine.NEXT = 0;
              END;
        
              GenJournalLine.RESET;
              GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
              GenJournalLine.SETRANGE("Journal Batch Name",'MSACCOTR');
              GenJournalLine.DELETEALL;
        
        
        
          //------------send sms alert ------------//
              // TO FOSA ACC
              Sendsms.SendSms(OptionSMS::MSACCO
                ,saccoAccount."Transactional Mobile No"
                ,'Your transfer was sucessful. Your new '+Debitacc
                    + ' a/c bal is ' +FORMAT(GetAccountBalance( Debitacc))
                ,Docno, Debitacc,FALSE );
        
          //---------end send sms alert------------//
        
            END;
        
        
            MsaccoTransactions.RESET;
            IF MsaccoTransactions.FIND('+')   THEN BEGIN
              i := MsaccoTransactions."Entry No";
            END;
        
            i := i+1;
            MsaccoTransactions.INIT;
            MsaccoTransactions."Entry No" := i;
            MsaccoTransactions."Document No.":=Reference;
            MsaccoTransactions.Description:='MSacco Transfer Charges';
            MsaccoTransactions."Transaction Date":=TODAY;
            MsaccoTransactions."Account No." :=Debitacc;
            MsaccoTransactions.Amount:=Msaccocharge;
            MsaccoTransactions.Posted:=TRUE;
            MsaccoTransactions."Transaction Type":=MsaccoTransactions."Transaction Type"::Transfer;
            MsaccoTransactions."Transaction Time":=TIME;
            MsaccoTransactions.INSERT;
        
            transfered:='0';
          END ELSE BEGIN
            transfered :='1'; // failed
          END;
          */

    end;


    procedure MsaccoFundsTransfer(Debitacc: Code[20]; Creditacc: Code[20]; Amount: Decimal; Reference: Text[30]; Transfertype: Integer) transfered: Text[30]
    begin

        /**** NOTE **** 23 May 2018 - thomas

          To avoid reference number clash while posting, all funds transfers referencees will be appended with 'FT-' e.g FT-1234

        *** END NOTE ****/
        Reference := 'FT-' + Reference;

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", Reference);
        if MPESATRANS.Find('-') then begin
            transfered := '2';
        end else begin

            MPESATRANS.Init;
            MPESATRANS."Document No." := Reference;
            MPESATRANS.Description := 'M-SACCO Funds Transfer - ' + Reference;
            MPESATRANS."Account No." := Creditacc;
            MPESATRANS.Amount := Amount;
            MPESATRANS."Transaction Type" := 'Funds Transfer';
            MPESATRANS."Document Date" := Today;
            MPESATRANS."Transaction Date" := Today;
            MPESATRANS."Key Word" := '';
            MPESATRANS.Posted := false;
            MPESATRANS."Telephone No" := Debitacc;
            MPESATRANS.Insert;

            transfered := '0';

        end;

    end;


    procedure PostFundsTransfer()
    var
        Result: Text[30];
    begin

        /**** NOTE **** 23 May 2018 - thomas

          to avoid reference number clash while posting, all funds transfers referencees will be appended with 'FT-' e.g FT-1234

        *** END NOTE ****/

        MPESATRANS1.Reset;
        MPESATRANS1.SetRange(MPESATRANS1.Posted, false);
        MPESATRANS1.SetRange(MPESATRANS1."Transaction Type", 'Funds Transfer');
        //MPESATRANS1.SETRANGE(MPESATRANS1."Document No.",'FT-37745');
        if MPESATRANS1.FindFirst then begin
            repeat

                // prevent double posting

                Venderdetails.Reset;
                Venderdetails.SetRange(Venderdetails."Document No.", MPESATRANS1."Document No.");
                Venderdetails.SetFilter(Venderdetails.Reversed, '=%1', false);
                if Venderdetails.Find('-') then begin

                    MPESATRANS1."Needs Change" := true;
                    MPESATRANS1."Date Posted" := Today;
                    MPESATRANS1."Time Posted" := Time;
                    MPESATRANS1.Posted := true;
                    MPESATRANS1.Messages := 'Double Posting';
                    MPESATRANS1.Modify;

                    exit;
                end else begin

                    Result := PostMsaccoFundsTransfer(MPESATRANS1."Telephone No", MPESATRANS1."Account No.", MPESATRANS1.Amount, MPESATRANS1."Document No.", 1);

                    if Result = '0' then begin

                        MPESATRANS1."Date Posted" := Today;
                        MPESATRANS1."Time Posted" := Time;
                        MPESATRANS1.Posted := true;
                        MPESATRANS1.Messages := 'Successful';
                        MPESATRANS1.Modify;
                    end else begin

                        MPESATRANS1."Date Posted" := Today;
                        MPESATRANS1."Time Posted" := Time;
                        MPESATRANS1.Posted := true;
                        MPESATRANS1.Messages := 'Failed';
                        MPESATRANS1.Modify;
                    end;
                end;

            until MPESATRANS1.Next = 0;
        end;

    end;


    procedure PostMLAINISHALoans()
    var
        MEMBERNO12: Code[20];
        MLAISHAMEMBER: Record "Savings Accounts";
    begin

        MsaccoLoans.Reset;
        MsaccoLoans.SetRange(MsaccoLoans.Status, MsaccoLoans.Status::Pending);
        MsaccoLoans.SetRange(MsaccoLoans."Loan Product Type", MsaccoLoans."loan product type"::"Instant Loan");
        MsaccoLoans.SetRange(MsaccoLoans.Posted, false);
        if MsaccoLoans.Find('-') then begin
            saccoAccount.Reset;
            saccoAccount.SetRange("Product Type", 'SAVINGS');
            saccoAccount.SetRange(saccoAccount."No.", MsaccoLoans."Account No");
            if not saccoAccount.Find('-') then begin
                MsaccoLoans.Status := MsaccoLoans.Status::Failed;
                MsaccoLoans.Remarks := 'No savings account found';
                MsaccoLoans.Modify;
                exit;
            end;
            saccoAccount.Reset;
            saccoAccount.SetRange("Product Type", 'SAVINGS');
            saccoAccount.SetRange(saccoAccount."No.", MsaccoLoans."Account No");
            if saccoAccount.Find('-') then begin
                //- LOAN //
                if ProdFac.Get('L17') then begin

                    SaccoAccMemberNo := MsaccoLoans."Account No";


                    //          PeriodStartDate[4]:=CALCDATE('CM',TODAY);
                    //          PeriodStartDate[4]:=CALCDATE('-1M',TODAY);
                    //          FOR i := 3 DOWNTO 1 DO BEGIN
                    //            PeriodStartDate[i] := CALCDATE('<-1M>',PeriodStartDate[i+1]);
                    //          END;
                    //
                    //          FOR i := 3 DOWNTO 1 DO BEGIN
                    //            SalBuffer.SETCURRENTKEY(SalBuffer."Member No.",SalBuffer.Date);
                    //            SalBuffer.SETRANGE(SalBuffer."Member No.",SaccoAccMemberNo);
                    //            SalBuffer.SETRANGE(SalBuffer.Processed,TRUE);
                    //            SalBuffer.SETRANGE(SalBuffer.Date,PeriodStartDate[i],PeriodStartDate[i + 1] - 1);
                    //            SalBuffer.CALCSUMS(SalBuffer.Amount);
                    //            CurrSal[i]:=SalBuffer.Amount;
                    //            TotSalarieies:=TotSalarieies+CurrSal[i];
                    //
                    //            IF i=3 THEN
                    //              Minimum:=SalBuffer.Amount;
                    //
                    //            IF SalBuffer.Amount<Minimum THEN
                    //              Minimum:=SalBuffer.Amount;
                    //
                    //          END;
                    //NEW NOW
                    DepositAccounts.Reset;
                    DepositAccounts.SetFilter("Product Type", 'NWD');
                    DepositAccounts.SetRange("Member No.", saccoAccount."Member No.");
                    //DepositAccounts.SETFILTER("Balance (LCY)",'>%1',0);
                    if DepositAccounts.Find('-') then begin
                        DepositAccounts.CalcFields("Balance (LCY)", Balance);
                        // IF DepositAccounts."Balance (LCY)">5000 THEN BEGIN
                        QualifyingbeforeDed := ((DepositAccounts.Balance * 3) - amountg) * 0.08;
                        Continue := true;
                        if ProdFac.Get('L17') then begin
                            if QualifyingbeforeDed > ProdFac."Maximum Loan Amount" then begin
                                QualifyingbeforeDed := ProdFac."Maximum Loan Amount";
                                Continue := true;
                                // END;
                            end;//ELSE QualifyingbeforeDed:=(DepositAccounts."Balance (LCY)"-amountg)*0.08;
                        end;
                    end;
                    //QualifyingbeforeDed:=((DepositAccounts."Balance (LCY)"*3)-amountg)*0.08;
                    // MESSAGE('done %1',QualifyingbeforeDed);
                    if ProdFac.Get('L17') then begin
                        QualifyingbeforeDed := ProdFac."Maximum Loan Amount";
                    end;
                    if QualifyingbeforeDed < Abs(MsaccoLoans.Amount) then begin

                        // salary not processed

                        MsaccoLoans.Posted := true;
                        MsaccoLoans.Status := MsaccoLoans.Status::Failed;
                        MsaccoLoans.Remarks := 'Applied amount greater than qualified amount';
                        MsaccoLoans."Date Posted" := CurrentDatetime;
                        MsaccoLoans.Modify;
                        Continue := false;

                    end;

                    if Continue = true then begin
                        if MLAISHAMEMBER.Get(SaccoAccMemberNo) then begin
                            MEMBERNO12 := MLAISHAMEMBER."Member No.";
                            branch := MLAISHAMEMBER."Global Dimension 1 Code";
                        end else
                            MEMBERNO12 := SaccoAccMemberNo;
                        // check if member has existing M-LAINISHA Loan
                        Loans.Reset;
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetRange(Loans."Member No.", MEMBERNO12);
                        Loans.SetRange(Loans."Loan Product Type", 'L17');
                        if Loans.Find('-') then begin
                            repeat

                                Loans.CalcFields(Loans."Outstanding Balance", Loans."Outstanding Interest");

                                OutstandingAmount := Loans."Outstanding Balance" + Loans."Outstanding Interest";

                            until Loans.Next = 0
                        end;

                        if OutstandingAmount > 0 then begin
                            // Outstanding- Loan

                            MsaccoLoans.Posted := true;
                            MsaccoLoans.Status := MsaccoLoans.Status::Failed;
                            MsaccoLoans.Remarks := 'Outstanding-MLAINISHA Loan';
                            MsaccoLoans."Date Posted" := CurrentDatetime;
                            MsaccoLoans.Modify;
                            //               Continue:=FALSE;

                        end;
                    end;


                    if Continue = true then begin

                        // Check if defaulter //

                        DefaultedAmount := 0;

                        Loans.Reset;
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetFilter("Loans Category-SASRA", '<>%1', Loans."loans category-sasra"::Perfoming);
                        Loans.SetRange(Loans."Member No.", MEMBERNO12);
                        if Loans.Find('-') then begin
                            repeat
                                Loans.CalcFields(Loans."Outstanding Bills", "Outstanding Balance");

                                DefaultedAmount := DefaultedAmount + Loans."Outstanding Balance";

                            until Loans.Next = 0;
                        end;

                        if DefaultedAmount > 0 then begin

                            //**** Defaulter *******//

                            MsaccoLoans.Posted := true;
                            MsaccoLoans.Status := MsaccoLoans.Status::Failed;
                            MsaccoLoans.Remarks := 'Member is a defaulter';
                            MsaccoLoans."Date Posted" := CurrentDatetime;
                            MsaccoLoans.Modify;
                            Continue := false;

                        end;

                    end;

                    if Continue = true then begin

                        //******* remove deductions ******//

                        monthlydeduction := 0;
                        Loans.Reset;
                        Loans.SetRange(Loans.Status, Loans.Status::Approved);
                        Loans.SetRange(Loans."Member No.", SaccoAccMemberNo);
                        if Loans.Find('-') then begin
                            repeat
                                // Loans.CALCFIELDS(Loans.Repayment);

                                monthlydeduction := monthlydeduction + Loans.Repayment;

                            until Loans.Next = 0
                        end;

                        TotSTOs := 0;
                        StandingOrders.Reset;
                        StandingOrders.SetRange(StandingOrders."Source Account No.", SaccoAccMemberNo);
                        StandingOrders.SetRange(StandingOrders.Status, StandingOrders.Status::Approved);
                        if StandingOrders.Find('-') then begin
                            repeat
                                StandingOrders.CalcFields(StandingOrders.Amount);

                                TotSTOs := TotSTOs + StandingOrders.Amount;

                            until StandingOrders.Next = 0;
                        end;

                        // TotalDeductions := TotSTOs + monthlydeduction;
                        //          //  QualifyingAfterDed := QualifyingbeforeDed -TotalDeductions;
                        //             QualifyingbeforeDed:=(DepositAccounts."Balance (LCY)"-amountg)*0.08;
                        //            IF (MsaccoLoans.Amount >  QualifyingAfterDed) THEN
                        //            BEGIN
                        //
                        //              // Deductions wont allow for loan qualification
                        //
                        //                MsaccoLoans.Posted:=TRUE;
                        //                MsaccoLoans.Status:=MsaccoLoans.Status::Failed;
                        //                MsaccoLoans.Remarks:='Amount applied greater than qualified amount';
                        //                MsaccoLoans."Date Posted":=CURRENTDATETIME;
                        //                MsaccoLoans.MODIFY;
                        //                Continue:=FALSE;
                        //
                        //            END;
                    end;

                    if Continue = true then begin

                        ////---- POST LOAN ---////

                        if ProdFac.Get('L17') then begin

                            Loans.Reset;
                            Loans.SetRange(Loans."Loan No.", 'L17_' + Format(MsaccoLoans."Entry no"));

                            if Loans.Find('-') then begin
                                MsaccoLoans.Posted := true;
                                MsaccoLoans.Status := MsaccoLoans.Status::Failed;
                                MsaccoLoans.Remarks := 'Loan already applied';
                                MsaccoLoans."Date Posted" := CurrentDatetime;
                                MsaccoLoans.Modify;
                                Continue := false;
                            end
                            else begin
                                if MLAISHAMEMBER.Get(SaccoAccMemberNo) then begin
                                    MEMBERNO12 := MLAISHAMEMBER."Member No.";
                                    branch := MLAISHAMEMBER."Global Dimension 1 Code";
                                end else
                                    MEMBERNO12 := SaccoAccMemberNo;
                                // create LOAN //
                                //
                                //                     IF ProdFac.GET('L17') THEN BEGIN
                                //                     AcctNo:=ProdFac."Account No. Prefix"+MEMBERNO12+ProdFac."Account No. Suffix";
                                //                       END;
                                // //IF ProdType='L17' THEN BEGIN
                                // MSACCOLoans.RESET;
                                // MSACCOLoans.SETFILTER("Entry no",'>%1',0);
                                // IF MSACCOLoans.FIND('+') THEN BEGIN
                                //  AcctNo:=AcctNo+FORMAT(MSACCOLoans."Entry no");
                                //  END;

                                //END;
                                AcctNo := LoansProcess."CreateLoan Account2"(MEMBERNO12, 'L17', MsaccoLoans."Entry no");//ProdFac."Account No. Prefix"+Loans."Loan No.";
                                                                                                                        //  MESSAGE('ACC NO %1 MEMBER NO %2',AcctNo,MEMBERNO12);
                                Loans.Init;
                                Loans."Loan No." := 'L17_' + Format(MsaccoLoans."Entry no");
                                Loans."Application Date" := Today;
                                Loans."Loan Product Type" := 'L17';
                                Loans."Member No." := MEMBERNO12;//(SaccoAccMemberNo);
                                Loans."Member Name" := saccoAccount.Name;
                                Loans."Loan Product Type Name" := ProdFac."Product Description";
                                Loans."Requested Amount" := MsaccoLoans."Requested Amount";
                                Loans."Approved Amount" := MsaccoLoans."Requested Amount";
                                Loans.Status := Loans.Status::Approved;
                                Loans.Source := Loans.Source::CREDIT;
                                Loans.Interest := ProdFac."Interest Rate (Max.)";
                                Loans."Mode of Disbursement" := Loans."mode of disbursement"::"Full Disbursement";
                                Loans."Global Dimension 1 Code" := '';
                                Loans."Loan Account" := AcctNo;
                                Loans."Global Dimension 1 Code" := branch;
                                Loans.Repayment := MsaccoLoans."Requested Amount";
                                Loans.Interest := ProdFac."Interest Rate (Max.)";
                                Loans."Loan Principle Repayment" := MsaccoLoans."Requested Amount";
                                ;
                                Loans."Recovery Mode" := Loans."recovery mode"::Salary;
                                Loans."Loan Interest Repayment" := ROUND((MsaccoLoans."Requested Amount" * (ProdFac."Interest Rate (Max.)" / 100)), 1);
                                Loans."Disbursement Date" := Today;
                                Loans."Amount To Disburse" := MsaccoLoans."Requested Amount";
                                //  Loans."Installment Period":=30D;
                                Loans.Installments := 1;
                                Loans."Repayment Frequency" := ProdFac."Repayment Frequency";
                                Loans."Repayment Start Date" := Today;//CALCDATE('1M', TODAY);
                                Loans."Expected Date of Completion" := CalcDate('1M', Today);
                                Loans.Posted := true;
                                Loans.Insert();
                            end;


                            // create loan account //

                            //  AcctNo:=ProdFac."Account No. Prefix"+Loans."Loan No.";

                            /*   IF NOT CreditAccounts.GET(AcctNo) THEN BEGIN

            //                     END
            //                     ELSE
            //                     IF saccoAccount.GET(saccoAccount."No.") THEN BEGIN

                                    CreditAccounts.INIT;
                                    CreditAccounts."No.":= AcctNo;
                                    CreditAccounts."Date of Birth":= saccoAccount."Date of Birth";
                                    CreditAccounts.Name:= saccoAccount.Name;
                                    CreditAccounts."ID No.":= saccoAccount."ID No.";
                                    CreditAccounts."Mobile Phone No":= saccoAccount."Mobile Phone No";
                                    CreditAccounts."Member No.":= MEMBERNO12;//SaccoAccMemberNo;
                                    CreditAccounts."Passport No.":= saccoAccount."Passport No.";
                                    CreditAccounts."Employer Code":=saccoAccount."Employer Code";
                                    CreditAccounts.Status:=Accounts.Status::New;
                                    CreditAccounts."Account Category":=saccoAccount."Account Category";
                                    CreditAccounts."Current Address":= saccoAccount."Current Address";
                                    CreditAccounts.City:= saccoAccount.City;
                                    CreditAccounts."Phone No.":= saccoAccount."Phone No.";
                                    CreditAccounts."Post Code":= saccoAccount."Post Code";
                                    CreditAccounts.County:= saccoAccount.County;
                                    CreditAccounts."E-Mail":= saccoAccount."E-Mail";
                                    CreditAccounts."Product Type":=ProdFac."Product ID";
                                    CreditAccounts."Product Name":=ProdFac."Product Description";
                                    CreditAccounts."Customer Posting Group":=ProdFac."Product Posting Group";
                                    CreditAccounts.INSERT(TRUE);

                                    END;*/

                        end;

                        //start posting

                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'GENERAL');
                        GenJournalLine.SetRange("Journal Batch Name", 'DEFAULT');
                        GenJournalLine.DeleteAll;

                        DocumentNo := MsaccoLoans.DocumentNo;

                        // Dr LOAN Account

                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := 'GENERAL';
                        GenJournalLine."Journal Batch Name" := 'DEFAULT';
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                        GenJournalLine."Account No." := AcctNo;
                        GenJournalLine."Loan No" := 'L17_' + Format(MsaccoLoans."Entry no");
                        GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Loan;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Document No." := DocumentNo;
                        GenJournalLine."External Document No." := 'MLAINISHA LN';
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'M-LAINISHA LOAN ' + Loans."Loan No.";//description;
                        GenJournalLine.Amount := Loans."Approved Amount";
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                        // GetLoanQualifiedAmount
                        // Cr Member PRIME Account - less Interest

                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := 'GENERAL';
                        GenJournalLine."Journal Batch Name" := 'DEFAULT';
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No." := saccoAccount."No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Document No." := DocumentNo;
                        GenJournalLine."External Document No." := 'MLAINISHA LN';
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'M-LAINISHA LOAN ' + Loans."Loan No.";//description;
                        GenJournalLine.Amount := (Loans."Approved Amount") * -1;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                        //int
                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := 'GENERAL';
                        GenJournalLine."Journal Batch Name" := 'DEFAULT';
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No." := saccoAccount."No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Document No." := DocumentNo;
                        GenJournalLine."External Document No." := 'MLAINISHA LN';
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'M-LAINISHA LOAN Interest ' + Loans."Loan No.";//description;
                        GenJournalLine.Amount := (Loans."Loan Interest Repayment") * 1;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                        // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                        // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        // Cr Interest Revenue G/L
                        if ProdFac.Get('L17') then begin
                            MPesaChargesAccount := ProdFac."Loan Interest Account [G/L]";
                        end;
                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := 'GENERAL';
                        GenJournalLine."Journal Batch Name" := 'DEFAULT';
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                        GenJournalLine."Account No." := MPesaChargesAccount;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Document No." := DocumentNo;
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'M-LAINISHA LOAN ' + Loans."Loan No." + ' INTEREST';
                        GenJournalLine.Amount := Loans."Loan Interest Repayment" * -1;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                        // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                        // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                        //NEW NOW
                        //new loan
                        // complete posting
                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'GENERAL');
                        GenJournalLine.SetRange("Journal Batch Name", 'DEFAULT');
                        if GenJournalLine.Find('-') then begin
                            repeat
                                GLPosting.Run(GenJournalLine);
                            until GenJournalLine.Next = 0;
                        end;
                        // POSTJOURNAL.LinesCompletePosting('GENERAL','DEFAULT');

                        //                 Loans.Posted:=TRUE;
                        //                 Loans.MODIFY;

                        Sendsms.SendSms(Optionsms::MSACCO, saccoAccount."Transactional Mobile No", 'Dear ' + saccoAccount.Name + ', your M-LAINISHA Loan of Ksh. ' + Format(MsaccoLoans."Requested Amount")
                        + ' has been credited to your savings account.Your Loan is due on ' + Format(CalcDate('1M', Today)), '', saccoAccount."No.", false);

                        MsaccoLoans.Posted := true;
                        MsaccoLoans.Status := MsaccoLoans.Status::Successful;
                        MsaccoLoans."Date Posted" := CurrentDatetime;
                        MsaccoLoans."Approved Amount" := Loans."Approved Amount";
                        MsaccoLoans.Remarks := 'Successful';
                        MsaccoLoans.Modify;

                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'GENERAL');
                        GenJournalLine.SetRange("Journal Batch Name", 'DEFAULT');
                        GenJournalLine.DeleteAll;
                    end;
                end;
            end;
        end;

    end;

    local procedure AccountEntry(ATMJTemplateName: Text[50]; ATMJBatchName: Text[50]; LineNumber: Integer; AccountNumber: Text[50]; Amount: Decimal; TransDescription: Text[200]; DocumentNumber: Text[50]; AccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit; ExternalDocNo: Text[200]; PostingDate: Date; Dimension1: Code[50]; Dimension2: Code[50])
    begin

        GenJournalLine.Init;
        GenJournalLine."Journal Template Name" := ATMJTemplateName;//GeneralLedgerSetup."ATM Journal Template Name";
        GenJournalLine."Journal Batch Name" := ATMJBatchName;//GeneralLedgerSetup."ATM Journal Batch Name";
        GenJournalLine."Line No." := LineNumber;
        GenJournalLine."Account Type" := AccType;
        GenJournalLine."Account No." := AccountNumber;
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Document No." := DocumentNumber;
        GenJournalLine."Posting Date" := PostingDate;
        GenJournalLine."External Document No." := ExternalDocNo;
        GenJournalLine.Description := TransDescription;
        GenJournalLine.Amount := Amount;
        GenJournalLine.Validate(GenJournalLine.Amount);

        if Dimension1 <> '' then begin
            GenJournalLine."Shortcut Dimension 1 Code" := Dimension1;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        end;

        if Dimension2 <> '' then begin
            GenJournalLine."Shortcut Dimension 2 Code" := Dimension2;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        end;

        if GenJournalLine.Amount <> 0 then
            GenJournalLine.Insert;
    end;

    local procedure AccountEntryLoanRepayment(ATMJTemplateName: Text[50]; ATMJBatchName: Text[50]; LineNumber: Integer; AccountNumber: Text[50]; Amount: Decimal; TransDescription: Text[200]; DocumentNumber: Text[50]; AccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit; ExternalDocNo: Text[200]; PostingDate: Date; Dimension1: Code[50]; Dimension2: Code[50]; TransType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,Appraisal; LoanNum: Text)
    begin

        GenJournalLine.Init;
        GenJournalLine."Journal Template Name" := ATMJTemplateName;//GeneralLedgerSetup."ATM Journal Template Name";
        GenJournalLine."Journal Batch Name" := ATMJBatchName;//GeneralLedgerSetup."ATM Journal Batch Name";
        GenJournalLine."Line No." := LineNumber;
        GenJournalLine."Account Type" := AccType;
        GenJournalLine."Account No." := AccountNumber;
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Document No." := DocumentNumber;
        GenJournalLine."Posting Date" := PostingDate;
        GenJournalLine."External Document No." := ExternalDocNo;
        GenJournalLine.Description := TransDescription;
        GenJournalLine.Amount := Amount;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Transaction Type" := TransType;
        GenJournalLine."Loan No" := LoanNum;

        if Dimension1 <> '' then begin
            GenJournalLine."Shortcut Dimension 1 Code" := Dimension1;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        end;

        if Dimension2 <> '' then begin
            GenJournalLine."Shortcut Dimension 2 Code" := Dimension2;
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        end;

        if GenJournalLine.Amount <> 0 then
            GenJournalLine.Insert;
    end;

    local procedure GetExciseDutyRate() rate: Decimal
    begin
        rate := 0;
        GenSetUp.Get;
        rate := GenSetUp."Excise Duty (%)";
    end;


    procedure RevenueCollection(Date: Date; Type: Option " ","M-Sacco","Instant Loan",Agency) Amount: Decimal
    var
        GLEntry: Record "G/L Entry";
        DetailedVendorLedgEntry: Record "Detailed Vendor Ledg. Entry";
        RevenueCollection: Record "Revenue Collection";
    begin
        RevenueCollection.Reset;
        RevenueCollection.SetRange(Type, Type);
        if not RevenueCollection.FindFirst then Error('Revenue Collection Setup Not Done');

        case RevenueCollection."Account Type" of

            RevenueCollection."account type"::"G/L Account":
                begin
                    //Get G\L ===========================
                    RevenueCollection.TestField("Account No");
                    GLEntry.Reset;
                    GLEntry.SetRange("Posting Date", Date);
                    GLEntry.SetRange("G/L Account No.", RevenueCollection."Account No");
                    if GLEntry.Find('-') then begin
                        GLEntry.CalcSums("Credit Amount");
                        Amount := GLEntry."Credit Amount";
                    end;
                end;

            RevenueCollection."account type"::Vendor:
                begin
                    //Vendor ==========================
                    RevenueCollection.TestField("Account No");
                    DetailedVendorLedgEntry.Reset;
                    DetailedVendorLedgEntry.SetRange("Vendor No.", RevenueCollection."Account No");
                    DetailedVendorLedgEntry.SetRange("Posting Date", Date);
                    if DetailedVendorLedgEntry.Find('-') then begin
                        DetailedVendorLedgEntry.CalcSums("Credit Amount");
                        Amount := DetailedVendorLedgEntry."Credit Amount";
                    end;
                end;

        end;
    end;


    procedure IPRSCheck(): Text
    var
        MemberApplication: Record "Member Application";
        IDno: Text;
    begin

        MemberApplication.Reset;
        MemberApplication.SetRange(MemberApplication."IPRS Status", MemberApplication."iprs status"::Pending);
        MemberApplication.SetRange(MemberApplication.Status, MemberApplication.Status::Open);
        MemberApplication.SetRange(MemberApplication."Processed Status", MemberApplication."processed status"::"Pending Process");
        if MemberApplication.Find('-') then begin
            repeat
                IDno := IDno + '|' + MemberApplication."ID No.";
            until MemberApplication.Next = 0;

            exit(IDno);

        end;
    end;

    // local procedure WriteBase64StringToImageStream(Base64String: Text; ImageStream: OutStream)
    // var
    //     Bytes: Array[3] of Byte;;
    //     Convert: dotnet Convert;
    //     MemoryStream: JsonArray;
    // begin
    //     Bytes := Convert.FromBase64String(Base64String);
    //     MemoryStream := MemoryStream.MemoryStream(Bytes);
    //     MemoryStream.WriteTo(ImageStream);
    // end;

    // local procedure ConvertThisInstreamToBase64String(ImageStream: InStream): Text
    // var
    //     Bytes: Array[3] of Byte;;
    //     Convert: dotnet Convert;
    //     MemoryStream: JsonArray;
    // begin
    //     MemoryStream := MemoryStream.MemoryStream();
    //     CopyStream(MemoryStream, ImageStream);
    //     Bytes := MemoryStream.GetBuffer();
    //     exit(Convert.ToBase64String(Bytes));
    // end;


    procedure GetAccountInfo(Account: Text) AccountInfo: Text
    begin
        saccoAccount.Reset;
        saccoAccount.SetRange(saccoAccount."No.", Account);
        saccoAccount.SetRange(saccoAccount.Status, saccoAccount.Status::Active);
        saccoAccount.SetRange(saccoAccount.Blocked, saccoAccount.Blocked::" ");
        //saccoAccount.SETRANGE("Product Type",'SAVINGS');
        if saccoAccount.Find('-') then begin
            repeat
                AccountInfo := AccountInfo + saccoAccount."No." + '|' + saccoAccount.Name + '|' + saccoAccount."Member No." + '~';
            until saccoAccount.Next = 0;
        end;
    end;


    procedure B2BPaymentAdvice(documentNo: Text; transType: Text; discription: Text; transDate: Date; account: Text; amount: Decimal; otherD: Text; phoneNo: Text) result: Integer
    var
        CoopTrans: Record "Coop Transactions";
    begin
        CoopTrans.Reset;
        CoopTrans.SetRange(CoopTrans."Document No.", documentNo);
        if CoopTrans.Find('-') then begin
            result := 1
        end else begin

            CoopTrans.Init;
            CoopTrans."Document No." := documentNo;
            CoopTrans.Description := discription;
            CoopTrans."Account No." := account;
            CoopTrans.Amount := -amount;
            CoopTrans."Transaction Type" := transType;
            CoopTrans."Document Date" := transDate;
            CoopTrans."Transaction Date" := transDate;
            CoopTrans."Key Word" := otherD;
            CoopTrans.Posted := false;
            CoopTrans."Telephone No" := phoneNo;
            CoopTrans.Insert;

        end;
    end;

    local procedure GetVendorChargeAccount(VendorAcc: Code[20]; VendorCharge: Decimal; Process: Boolean)
    begin
        if Process then begin
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                Msaccoacc := MsaccoChargesSetup."Vendor No";
            end;
        end;
    end;

    local procedure GetSaccoDepositGLCharge(MChargesAccount: Code[50]; MCharges: Decimal)
    begin
        Charges.Reset;
        Charges.SetRange(Charges."Transaction Type", 'MSACCOD');
        if Charges.Find('-') then begin
            Charges.TestField(Charges."G/L Account");
            MPesaCharges := Charges."Charge Amount";
            MPesaChargesAccount := Charges."G/L Account";
        end;
    end;

    local procedure GetExciseDutyRate1() rate: Decimal
    begin
        rate := 0;
        GenSetUp.Get;
        rate := GenSetUp."Excise Duty (%) on mobile";
    end;

    local procedure Inserttojournalairtime(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[100]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]) Response: Integer
    var
        tieredCharges: Record "Tiered Charges Lines";
    begin

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        MPESATRANS.SetRange(MPESATRANS.Description, Description);

        if MPESATRANS.FindFirst then begin
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
            GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
            GenJournalLine.DeleteAll;

            GenBatches.Reset;
            GenBatches.SetRange(GenBatches."Journal Template Name", 'MSACCO');
            GenBatches.SetRange(GenBatches.Name, 'MPESA-OL');
            if GenBatches.Find('-') = false then begin
                GenBatches.Init;
                GenBatches."Journal Template Name" := 'MSACCO';
                GenBatches.Name := 'MPESA-OL';
                GenBatches.Description := 'M-PESA Transactions';
                GenBatches.Validate(GenBatches."Journal Template Name");
                GenBatches.Validate(GenBatches.Name);
                GenBatches.Insert;
            end;

            MPesaCharges := 0;
            MPesaChargesAccount := '';
            Msaccocharge := 0;
            Msaccoacc := '';
            TotalCharges := 0;
            MPesaAccount := '';

            //Get Utility Bank Account
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'AIRTIME');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."GL Account");
                MPesaAccount := MsaccoChargesSetup."GL Account";
            end;


            //Get Sacco Withdrawal Charges G/L
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'MSACCOW');
            if Charges.Find('-') then begin
                Charges.TestField(Charges."G/L Account");
                // MPesaCharges:=Charges."Charge Amount"; // this will be replaced below with values from tiered charges
                MPesaChargesAccount := Charges."G/L Account";
            end;

            tieredCharges.Reset;
            tieredCharges.SetRange(tieredCharges.Code, '08');
            tieredCharges.SetFilter(tieredCharges."Lower Limit", '<=%1', Amount);
            tieredCharges.SetFilter(tieredCharges."Upper Limit", '>=%1', Amount);
            if tieredCharges.FindFirst then begin
                // MPesaCharges:=tieredCharges."Additional Sacco Charges";
                //BankCharges:=tieredCharges."Bank charge";
            end;

            //Get Coretec Vendor Account and Charge Amount
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                //Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                Msaccoacc := MsaccoChargesSetup."Vendor No";
            end;

            TotalCharges := MPesaCharges + Msaccocharge;

            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Account);
            if saccoAccount.Find('-') then begin

                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    MPESATRANS.Messages := 'Account No. ' + MPESATRANS."Account No." + Format(saccoAccount.Status);
                    MPESATRANS."Needs Change" := true;
                    MPESATRANS.Posted := false;
                    MPESATRANS.Modify;
                    Response := 2;
                    exit;
                end;

                if Description <> 'Business Payment Charge' then begin

                    //Dr Savings Account
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."External Document No." := 'MPESA W/D';
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := Amount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Cr Bank
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Account No." := MPesaAccount;
                    GenJournalLine."External Document No." := 'MPESA W/D';
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := Amount * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                end;


                if Description = 'Business Payment Charge' then begin

                    TotalCharges := 0;
                    // TotalCharges:= MPesaCharges + MPESATRANS.Amount + Msaccocharge;

                    //Dr Bank
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Account No." := MPesaAccount;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA Corporate Charges';
                    GenJournalLine.Amount := Amount * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Dr Member - total Charges
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA W/D Charges';
                    GenJournalLine.Amount := TotalCharges;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Cr Revenue
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := MPesaChargesAccount;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'MPESA W/D Charges';
                    GenJournalLine.Amount := (MPesaCharges) * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Cr CoreTEC
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := Msaccoacc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'MSACCO W/D Charges';
                    GenJournalLine.Amount := Msaccocharge * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                end;

                MPESATRANS.Posted := true;
                MPESATRANS."Needs Change" := false;
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;

                //MARK BUFFER AS POSTED
                ATMTrans.Reset;
                ATMTrans.SetRange(ATMTrans.Posted, false);
                ATMTrans.SetRange(ATMTrans."Unit ID", 'M-PESA');
                ATMTrans.SetRange(ATMTrans."Account No", Account);
                ATMTrans.SetRange(ATMTrans.Amount, Amount);
                if ATMTrans.Find('-') then begin
                    repeat
                        ATMTrans.Posted := true;
                        ATMTrans."Posting Date" := Today;
                        ATMTrans.Modify;
                    until ATMTrans.Next = 0
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                if GenJournalLine.Find('-') then begin
                    repeat
                        GLPosting.Run(GenJournalLine);
                    until GenJournalLine.Next = 0;
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                GenJournalLine.DeleteAll;

                Response := 0
            end;
        end;
    end;

    local procedure InsertToJournalairtime2(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[100]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]) Response: Integer
    var
        tieredCharges: Record "Tiered Charges Lines";
        exciseDutyGL: Text[30];
    begin

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        MPESATRANS.SetRange(MPESATRANS.Description, Description);

        if MPESATRANS.FindFirst then begin
            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
            GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
            GenJournalLine.DeleteAll;

            GenBatches.Reset;
            GenBatches.SetRange(GenBatches."Journal Template Name", 'MSACCO');
            GenBatches.SetRange(GenBatches.Name, 'MPESA-OL');
            if GenBatches.Find('-') = false then begin
                GenBatches.Init;
                GenBatches."Journal Template Name" := 'MSACCO';
                GenBatches.Name := 'MPESA-OL';
                GenBatches.Description := 'M-PESA Transactions';
                GenBatches.Validate(GenBatches."Journal Template Name");
                GenBatches.Validate(GenBatches.Name);
                GenBatches.Insert;
            end;

            MPesaCharges := 0;
            MPesaChargesAccount := '';
            Msaccocharge := 0;
            Msaccoacc := '';
            TotalCharges := 0;
            MPesaAccount := '';
            exciseDutyGL := '';
            exciseDutyRate := 0;

            //Get Utility Bank Account
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'PAYBILLBANK2');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."GL Account");
                MPesaAccount := MsaccoChargesSetup."Bank Account No";
            end;


            //Get Sacco Withdrawal Charges G/L
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'MSACCOW');
            if Charges.Find('-') then begin
                Charges.TestField(Charges."G/L Account");
                // MPesaCharges:=Charges."Charge Amount"; // this will be replaced below with values from tiered charges
                MPesaChargesAccount := Charges."G/L Account";
            end;


            //Get Coretec Vendor Account and Charge Amount
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                //Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                Msaccoacc := MsaccoChargesSetup."Vendor No";

            end;

            GenLedgerSetup.Get;
            GenLedgerSetup.TestField(GenLedgerSetup."Excise Duty G/L");

            exciseDutyGL := GenLedgerSetup."Excise Duty G/L";
            exciseDutyRate := GetExciseDutyRate1();
            //TotalCharges:= MPesaCharges + Msaccocharge;

            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Account);
            if saccoAccount.Find('-') then begin
                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    MPESATRANS.Messages := 'Account No. ' + MPESATRANS."Account No." + Format(saccoAccount.Status);
                    MPESATRANS."Needs Change" := true;
                    MPESATRANS.Posted := false;
                    MPESATRANS.Modify;
                    Response := 2;
                    exit;
                end;

                if Description <> 'Business Payment Charge' then begin

                    tieredCharges.Reset;
                    tieredCharges.SetRange(tieredCharges.Code, '08');
                    tieredCharges.SetFilter(tieredCharges."Lower Limit", '<=%1', Amount);
                    tieredCharges.SetFilter(tieredCharges."Upper Limit", '>=%1', Amount);
                    if tieredCharges.FindFirst then begin
                        // MPesaCharges:=tieredCharges."Additional Sacco Charges";
                        //BankCharges:=tieredCharges."Bank charge";
                    end;

                    //Dr Savings Account
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."External Document No." := 'MPESA W/D';
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := Amount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    /// GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Cr Bank
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Account No." := MPesaAccount;
                    GenJournalLine."External Document No." := 'MPESA W/D';
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := Description;
                    GenJournalLine.Amount := Amount * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;


                    //Dr Savings Acc - Sacco Comm + (SaccoComm*0.1) Ex.Duty
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."External Document No." := 'MPESA w/d';
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA W/D SACCO commission';
                    GenJournalLine.Amount := MPesaCharges + (MPesaCharges * (exciseDutyRate / 100));//MPesaCharges+(MPesaCharges*0.1);
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;
                    //End Dr Savings Acc - Sacco Comm + (SaccoComm*0.1) Ex.Duty


                    //Cr Sacco Commission aka Revenue
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := MPesaChargesAccount;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'MPESA W/D SACCO commission';
                    GenJournalLine.Amount := (MPesaCharges) * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;
                    //End Dr Sacco Commission


                    //Cr Sacco Comm Excise Duty
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;//"G/L Account";
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := GenSetUp."excise duty vendor No 15%";//'VEND0107';//exciseDutyGL;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'Excise duty on MPESA W/D SACCO commission 15%';
                    GenJournalLine.Amount := (MPesaCharges * (exciseDutyRate / 100)) * -1;//(MPesaCharges*0.1) *-1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;
                    //End Cr Sacco Comm Excise Duty


                end;


                if Description = 'Business Payment Charge' then begin

                    TotalCharges := 0;
                    //TotalCharges:= MPesaCharges + MPESATRANS.Amount + Msaccocharge;
                    TotalCharges := MPESATRANS.Amount + Msaccocharge;

                    //Dr Bank
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Account No." := MPesaAccount;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA Corporate Charges';
                    GenJournalLine.Amount := Amount * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //Dr Member - total Charges
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := Account;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := 'MPESA W/D Charges';
                    GenJournalLine.Amount := TotalCharges;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    //        //Cr Revenue
                    //        LineNo:=LineNo+10000;
                    //        GenJournalLine.INIT;
                    //        GenJournalLine."Journal Template Name":='MSACCO';
                    //        GenJournalLine."Journal Batch Name":='MPESA-OL';
                    //        GenJournalLine."Line No.":=LineNo;
                    //        GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                    //        GenJournalLine."Document No.":=DocumentNo;
                    //        GenJournalLine."Posting Date":=TODAY;
                    //        GenJournalLine."Account No.":=MPesaChargesAccount;
                    //        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                    //        GenJournalLine.Description:='MPESA W/D Charges';
                    //        GenJournalLine.Amount:=(MPesaCharges) *-1;
                    //        GenJournalLine.VALIDATE(GenJournalLine.Amount);
                    //        GenJournalLine."Shortcut Dimension 1 Code":=saccoAccount."Global Dimension 1 Code";
                    //        GenJournalLine."Shortcut Dimension 2 Code":=saccoAccount."Global Dimension 2 Code";
                    //        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    //        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    //        IF GenJournalLine.Amount<>0 THEN
                    //        GenJournalLine.INSERT;

                    //Cr CoreTEC
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := 'MSACCO';
                    GenJournalLine."Journal Batch Name" := 'MPESA-OL';
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                    GenJournalLine."Document No." := DocumentNo;
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine."Account No." := Msaccoacc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine.Description := 'MSACCO W/D Charges';
                    GenJournalLine.Amount := Msaccocharge * -1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code" := saccoAccount."Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := saccoAccount."Global Dimension 2 Code";
                    // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                    //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                end;

                MPESATRANS.Posted := true;
                MPESATRANS."Needs Change" := false;
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;

                //MARK BUFFER AS POSTED
                ATMTrans.Reset;
                ATMTrans.SetRange(ATMTrans.Posted, false);
                ATMTrans.SetRange(ATMTrans."Unit ID", 'M-PESA');
                ATMTrans.SetRange(ATMTrans."Account No", Account);
                ATMTrans.SetRange(ATMTrans.Amount, Amount);
                if ATMTrans.Find('-') then begin
                    repeat
                        ATMTrans.Posted := true;
                        ATMTrans."Posting Date" := Today;
                        ATMTrans.Modify;
                    until ATMTrans.Next = 0
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                if GenJournalLine.Find('-') then begin
                    repeat
                        GLPosting.Run(GenJournalLine);
                    until GenJournalLine.Next = 0;
                end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                GenJournalLine.DeleteAll;

                Response := 0
            end;
        end;
    end;

    local procedure Gettransactiontypecharge(Transtype: Code[20]): Text
    begin
        //IF Process THEN BEGIN
        MsaccoChargesSetup.Reset;
        MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
        if MsaccoChargesSetup.Find('-') then begin
            MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
            Msaccocharge := MsaccoChargesSetup.ChargeAmount;
            Msaccoacc := MsaccoChargesSetup."Vendor No";
        end;
        //END;
    end;

    local procedure PostAirtimePurchase()
    begin
        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Transaction Type", 'Airtime');
        MPESATRANS.SetRange(MPESATRANS.Posted, false);
        if MPESATRANS.Find('-') then begin

            //~~~~~~~~~~~ FOSA ACCOUNT ~~~~~~~~~~~~~~~//

            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", MPESATRANS."Account No.");
            if saccoAccount.Find('-') then begin

                MPesaCharges := 0;
                MPesaChargesAccount := '';
                UtilityPaymentsGL := '';


                // Get Msacco Utility Payment G/L
                Charges.Reset;
                Charges.SetRange(Charges."Transaction Type", 'MSACCOU');
                if Charges.Find('-') then begin
                    Charges.TestField(Charges."G/L Account");
                    UtilityPaymentsGL := '500-100-704';//Charges."G/L Account";
                end;

                Docno := MPESATRANS."Document No.";
                // Dr Member

                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::Savings, Docno, 'MSacco Airtime Charge', MPESATRANS.Amount
                , saccoAccount."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO AIRTIME', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                // Utility G/L Account

                LineNo := LineNo + 10000;
                POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"G/L Account", Docno, 'MSacco Airtime Charge', MPESATRANS.Amount * -1
                , UtilityPaymentsGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO AIRTIME', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                MPESATRANS.Posted := true;
                MPESATRANS."Needs Change" := false;
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;

                ATMTrans.Reset;
                ATMTrans.SetRange(ATMTrans.Posted, false);
                ATMTrans.SetRange(ATMTrans."Unit ID", 'M-PESA');
                ATMTrans.SetRange(ATMTrans."Account No", MPESATRANS."Account No.");
                ATMTrans.SetRange(ATMTrans.Amount, MPESATRANS.Amount);
                if ATMTrans.Find('-') then begin
                    repeat
                        ATMTrans.Posted := true;
                        ATMTrans."Posting Date" := Today;
                        ATMTrans.Modify;
                    until ATMTrans.Next = 0
                end;

                // Complete Posting
                POSTJOURNAL.LinesCompletePosting('MSACCO', 'MPESA-OL');
                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                GenJournalLine.DeleteAll;

            end;
        end;
    end;


    procedure MsaccotillConfirm(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[100]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[30]) Response: Integer
    begin



        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        if MPESATRANS.Find('-') then begin
            Response := 1
        end else begin

            MPESATRANS.Init;
            MPESATRANS."Document No." := DocumentNo;
            MPESATRANS.Description := Description;
            MPESATRANS."Account No." := Account;
            MPESATRANS.Amount := Amount;
            MPESATRANS."Transaction Type" := TransType;
            MPESATRANS."Document Date" := TranDate;
            MPESATRANS."Transaction Date" := TranDate;
            MPESATRANS."Key Word" := Otherd;
            MPESATRANS.Posted := false;
            MPESATRANS.Insert;
            /*
            GenJournalLine.RESET;
            GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
            GenJournalLine.SETRANGE("Journal Batch Name",'MPESA-OL');
            GenJournalLine.DELETEALL;

            GenBatches.RESET;
            GenBatches.SETRANGE(GenBatches."Journal Template Name",'MSACCO');
            GenBatches.SETRANGE(GenBatches.Name,'MPESA-OL');
            IF GenBatches.FIND('-') = FALSE THEN BEGIN
              GenBatches.INIT;
              GenBatches."Journal Template Name":='MSACCO';
              GenBatches.Name:='MPESA-OL';
              GenBatches.Description:='M-PESA Transactions';
              GenBatches.VALIDATE(GenBatches."Journal Template Name");
              GenBatches.VALIDATE(GenBatches.Name);
              GenBatches.INSERT;
            END;

            //~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ FOSA ACCOUNT ~~~~~~~~~~~~~~~

            saccoAccount.RESET;
            saccoAccount.SETRANGE(saccoAccount."No.",Account);
            IF saccoAccount.FIND('-') THEN BEGIN//IF vendor.GET(Account) THEN BEGIN

              IF (saccoAccount.Status = saccoAccount.Status::Closed) OR (saccoAccount.Status = saccoAccount.Status::Deceased) THEN BEGIN
                  MPESATRANS.Messages:='Account No. ' + MPESATRANS."Account No." + FORMAT(saccoAccount.Status);
                  MPESATRANS."Needs Change":=TRUE;
                  MPESATRANS.Posted:=FALSE;
                  MPESATRANS.MODIFY;
                  Response :=2;
                  EXIT;
                END;

              IF TransType<>'Withdrawal' THEN BEGIN

                MPesaCharges:=0;
                MPesaChargesAccount:='';
                UtilityPaymentsGL:='';


                // Get Msacco Utility Payment G/L
                Charges.RESET;
                Charges.SETRANGE(Charges."Transaction Type",'MSACCOU');
                IF Charges.FIND('-') THEN BEGIN
                  Charges.TESTFIELD(Charges."G/L Account");
                  UtilityPaymentsGL:=Charges."G/L Account";
                END;


                   //Dr Member
                 LineNo:=LineNo+10000;
                 GenJournalLine.INIT;
                 GenJournalLine."Journal Template Name":='MSACCO';
                 GenJournalLine."Journal Batch Name":='MPESA-OL';
                 GenJournalLine."Line No.":=LineNo;
                 GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                 GenJournalLine."Account No.":=Account;
                 GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                 GenJournalLine."Document No.":=DocumentNo;
                 GenJournalLine."External Document No.":='MSACCO W/D';
                 GenJournalLine."Posting Date":=TODAY;
                 GenJournalLine.Description:=Description;
                 GenJournalLine.Amount:=Amount;
                 GenJournalLine.VALIDATE(GenJournalLine.Amount);
                 GenJournalLine."Shortcut Dimension 1 Code":=saccoAccount."Global Dimension 1 Code";
                 GenJournalLine."Shortcut Dimension 2 Code":=saccoAccount."Global Dimension 2 Code";
                 //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                 IF GenJournalLine.Amount<>0 THEN
                 GenJournalLine.INSERT;


                  //Cr GL

                  LineNo:=LineNo+10000;
                  GenJournalLine.INIT;
                  GenJournalLine."Journal Template Name":='MSACCO';
                  GenJournalLine."Journal Batch Name":='MPESA-OL';
                  GenJournalLine."Line No.":=LineNo;
                  GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                  GenJournalLine."Document No.":=DocumentNo;
                  GenJournalLine."Posting Date":=TODAY;
                  GenJournalLine."Account No.":=UtilityPaymentsGL;// UtilityPaymentsGL;//GenJournalLine."Account No.":=GLAccount;
                  GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                  GenJournalLine.Description:=Description;
                  GenJournalLine.Amount:=Amount *-1;
                  GenJournalLine.VALIDATE(GenJournalLine.Amount);
                  GenJournalLine."Shortcut Dimension 1 Code":=saccoAccount."Global Dimension 1 Code";
                  GenJournalLine."Shortcut Dimension 2 Code":=saccoAccount."Global Dimension 2 Code";
                  //GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                 // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                  IF GenJournalLine.Amount<>0 THEN
                  GenJournalLine.INSERT;

                  MPESATRANS.Posted:=TRUE;
                  MPESATRANS."Needs Change":=FALSE;
                  MPESATRANS."Date Posted":=TODAY;
                  MPESATRANS."Time Posted":=TIME;
                  MPESATRANS.MODIFY;

                  ATMTrans.RESET;
                  ATMTrans.SETRANGE(ATMTrans.Posted,FALSE);
                  ATMTrans.SETRANGE(ATMTrans."Unit ID",'M-PESA');
                  ATMTrans.SETRANGE(ATMTrans."Account No",Account);
                  ATMTrans.SETRANGE(ATMTrans.Amount,Amount);
                  IF ATMTrans.FIND('-') THEN BEGIN
                    REPEAT
                    ATMTrans.Posted:=TRUE;
                    ATMTrans."Posting Date":=TODAY;
                    ATMTrans.MODIFY;
                    UNTIL ATMTrans.NEXT=0
                  END;

                  GenJournalLine.RESET;
                  GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
                  GenJournalLine.SETRANGE("Journal Batch Name",'MPESA-OL');
                  IF GenJournalLine.FIND('-') THEN BEGIN
                    REPEAT
                      GLPosting.RUN(GenJournalLine);
                    UNTIL GenJournalLine.NEXT = 0;
                  END;

                  GenJournalLine.RESET;
                  GenJournalLine.SETRANGE("Journal Template Name",'MSACCO');
                  GenJournalLine.SETRANGE("Journal Batch Name",'MPESA-OL');
                  GenJournalLine.DELETEALL;

                   Response :=0
                END;
              END;*/
        end;

    end;


    procedure PosttillPayment()
    begin

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Transaction Type", 'tillPayment');
        MPESATRANS.SetRange(MPESATRANS.Posted, false);
        if MPESATRANS.Find('-') then begin

            //~~~~~~~~~~~ FOSA ACCOUNT ~~~~~~~~~~~~~~~//

            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", MPESATRANS."Account No.");
            if saccoAccount.Find('-') then begin
                if MPESATRANS."Transaction Type" = 'tillPayment' then begin

                    MPesaCharges := 0;
                    MPesaChargesAccount := '';
                    UtilityPaymentsGL := '';


                    // Get Msacco Utility Payment G/L
                    Charges.Reset;
                    Charges.SetRange(Charges."Transaction Type", 'MSACCOUTILL');
                    if Charges.Find('-') then begin
                        Charges.TestField(Charges."G/L Account");
                        UtilityPaymentsGL := Charges."G/L Account";
                    end;
                    Docno := 'Tillpayment ' + saccoAccount."Member No.";
                    // Dr Member
                    // MESSAGE('charger');
                    AmountToCharge := 0;
                    AmountToCharge := MPESATRANS.Amount;
                    Coreteccharge := 0;
                    Saccocharge := 0;
                    totalcharge12 := 0;
                    TariffDetails.Reset;
                    TariffDetails.SetRange(TariffDetails.Code, 'UTITLITY');
                    if TariffDetails.Find('-') then begin
                        repeat
                            if (AmountToCharge >= TariffDetails."Lower Limit") and (AmountToCharge <= TariffDetails."Upper Limit") then begin
                                TariffCharges := TariffDetails."Charge Amount";
                                Saccocharge := TariffDetails."Additional Sacco Charges";
                                Coreteccharge := TariffDetails."Coretec Charge";
                            end;
                        until TariffDetails.Next = 0;
                    end;
                    if GenSetUp.Get then begin
                        Exceciseduty := GenSetUp."Excise Duty (%) on mobile";
                        ExciseDutyGL := GenSetUp."excise duty vendor No 15%";
                    end;
                    totalcharge12 := TariffCharges + Saccocharge + Coreteccharge;
                    //excise duty VEND0109
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"G/L Account", Docno, 'excise duty', /*MPESATRANS.Amount*/ Exceciseduty * Saccocharge * 0.01
                    , ExciseDutyGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::Savings, Docno, 'excise duty', /*MPESATRANS.Amount*/-Exceciseduty * Saccocharge * 0.01
                    , saccoAccount."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    //excise duty
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::Savings, Docno, 'MSacco till payment', MPESATRANS.Amount
                    , saccoAccount."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);
                    //dr savings total charge
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::Savings, Docno, 'MSacco till payment charges', -totalcharge12 /*MPESATRANS.Amount*/
                    , saccoAccount."No.", Today, Optionsaccounts::"G/L Account", '', 'MSACCO UTILITY', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);
                    //cr coret/sacco/bank
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"G/L Account", Docno, 'MSacco till payment', TariffCharges/* MPESATRANS.Amount *-1*/
                    , UtilityPaymentsGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO till', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"G/L Account", Docno, 'MSacco till payment', Saccocharge/* MPESATRANS.Amount *-1*/
                    , UtilityPaymentsGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO till', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"G/L Account", Docno, 'MSacco till payment', Coreteccharge/* MPESATRANS.Amount *-1*/
                    , UtilityPaymentsGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO till', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);


                    // Utility G/L Account

                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('MSACCO', 'MPESA-OL', LineNo, Optionsaccounts::"G/L Account", Docno, 'MSacco till payment', MPESATRANS.Amount * -1
                    , UtilityPaymentsGL, Today, Optionsaccounts::"G/L Account", '', 'MSACCO till', saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    MPESATRANS.Posted := true;
                    MPESATRANS."Needs Change" := false;
                    MPESATRANS."Date Posted" := Today;
                    MPESATRANS."Time Posted" := Time;
                    MPESATRANS.Modify;

                    ATMTrans.Reset;
                    ATMTrans.SetRange(ATMTrans.Posted, false);
                    ATMTrans.SetRange(ATMTrans."Unit ID", 'M-PESA');
                    ATMTrans.SetRange(ATMTrans."Account No", account);
                    ATMTrans.SetRange(ATMTrans.Amount, Amount);
                    if ATMTrans.Find('-') then begin
                        repeat
                            ATMTrans.Posted := true;
                            ATMTrans."Posting Date" := Today;
                            ATMTrans.Modify;
                        until ATMTrans.Next = 0
                    end;

                    // Complete Posting
                    POSTJOURNAL.LinesCompletePosting('MSACCO', 'MPESA-OL');
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                    GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                    GenJournalLine.DeleteAll;


                end;
            end;
        end;

    end;


    procedure Msaccoloanrequest(Account: Text[30]; Amount: Decimal; Trace: Text[30]; Telephone: Text[30]) Response: Integer
    begin

        BufferTable.SetRange(BufferTable."Trace ID", Trace);
        BufferTable.SetRange(BufferTable.Posted, false);
        if BufferTable.Find('-') then begin
            Response := 1;
        end else begin
            BufferTable.Init;
            BufferTable."Trace ID" := Trace;
            BufferTable."Account No" := Account;
            BufferTable."Posting Date" := Today;
            BufferTable.Description := 'MPESA loan Withdrawal - ' + Telephone;
            BufferTable.Amount := Amount;
            BufferTable."Unit ID" := 'M-PESA';
            BufferTable."Transaction Type" := 'Loan Withdrawal';
            BufferTable."Transaction Date" := Today; //TODAY;
            BufferTable.Source := BufferTable.Source::"M-PESA";
            BufferTable.Insert;
            Response := 0;
        end
    end;


    procedure GetTransactionCharge(Transtype: Code[20]; Amount: Decimal; Account: Code[20]): Text
    begin
        //IF Process THEN BEGIN
        //IF Transtype='MSACCOWIT' THEN Transtype:='ACW';
        MPesaCharges := 0;
        MsaccoChargesSetup.Reset;
        MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
        if MsaccoChargesSetup.Find('-') then begin
            MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
            Msaccocharge := MsaccoChargesSetup.ChargeAmount;
            Msaccoacc := MsaccoChargesSetup."Vendor No";
        end;
        //new now
        //END;mess

        // Get Balance Enquiry G/L and Charge Amount
        Charges.Reset;
        Charges.SetRange(Charges."Transaction Type", Transtype);//'MSACCOM');
        if Charges.Find('-') then begin
            if Charges."Charge Type" = Charges."charge type"::Staggered then begin

                TieredChargesLines.Reset;
                // TieredChargesLines.SETFILTER("Lower Limit",'>%1',Amount);
                // TieredChargesLines.SETFILTER("Upper Limit",'<%1',Amount);
                TieredChargesLines.SetRange(Code, Charges."Staggered Charge Code");
                if TieredChargesLines.Find('-') then begin
                    repeat
                        //MESSAGE('c lo%1 hi%2am%3',TieredChargesLines."Lower Limit",TieredChargesLines."Upper Limit",Amount);
                        if (TieredChargesLines."Lower Limit" < Amount) and (TieredChargesLines."Upper Limit" < Amount) or
                           (TieredChargesLines."Upper Limit" = Amount) or (TieredChargesLines."Lower Limit" = Amount) then begin
                            MPesaCharges := TieredChargesLines."Charge Amount";

                            if Transtype = 'MSACCOUTL' then begin
                                Msaccocharge := 0;

                                //  MPesaCharges:=TieredChargesLines."Charge Amount"{+TieredChargesLines."Safaricom charge"+TieredChargesLines."Additional Sacco Charges"}+TieredChargesLines."Coretec Charge";
                                Msaccocharge := TieredChargesLines."Coretec Charge";//MESSAGE('charge %1',Msaccocharge);
                            end;
                        end;
                    until TieredChargesLines.Next = 0;
                end else begin
                    MPesaCharges := Charges."Charge Amount";
                end;
                if Amount < 100 then MPesaCharges := Amount * 0.05;
                // IF (Charges."Minimum Amount">Amount) AND (Charges."Maximum Amount"<Amount) THEN BEGIN
                // Charges.TESTFIELD(Charges."G/L Account");
                // MPesaCharges:=Charges."Charge Amount";
                //Msaccocharge:=Charges.
                MPesaChargesAccount := Charges."G/L Account";
            end;
        end;
        exit(Format(Msaccocharge + MPesaCharges + (MPesaCharges * 0.15)));
    end;


    procedure Loancalculator(LOANPRODUCTCODE: Code[20]; LoanAmount: Decimal; RepayPeriod: Integer) RESPONSE: Text
    var
        InterestRate: Decimal;
        PRFACCALC: Record "Product Factory";
        InstalNo: Integer;
        TotalMRepay: Decimal;
        LInterest: Decimal;
        LPrincipal: Decimal;
        GrPrinciple: Decimal;
        RepayCode: Code[20];
        RunDate: Date;
        TOTREPAYMENT: Decimal;
        MONTHLYINST: Decimal;
    begin
        rschedule.Reset;

        rschedule.SetRange(rschedule."Loan No.", 'RSCH00001');//"Loan No.");
        rschedule.DeleteAll;
        TOTREPAYMENT := 0;
        MONTHLYINST := 0;
        // QCounter:=0;
        // QCounter:=3;
        // FactoredInstallments:= 0;
        //
        // LoansR:=0;RESET;
        // LoansR.SETRANGE(LoansR."Loan No.","Loan No.");
        // IF LoansR.FIND('-') THEN BEGIN

        // TESTFIELD("Disbursement Date");
        // TESTFIELD("Repayment Start Date");
        RunDate := Today;

        //LoanAmount:=LoansR."Approved Amount";
        if PRFACCALC.Get(LOANPRODUCTCODE) then
            InterestRate := PRFACCALC."Interest Rate (Max.)";//LoansR.Interest;
        Interest := InterestRate;
        // RepayPeriod:=LoansR.Installments;
        // InitialInstal:=LoansR.Installments;
        // LBalance:=LoansR."Approved Amount";
        // RunDate:="Repayment Start Date";

        // CASE LoansR.GetRepaymentFrequency(LoansR."Loan No.") OF
        //  'Daily': FactoredInstallments:=ROUND(LoansR.Installments*30,1,'>');
        //
        //  'Weekly': FactoredInstallments:=ROUND(LoansR.Installments*4,1,'>');
        //
        //  'Quarterly': FactoredInstallments:=ROUND(LoansR.Installments/4,1,'>');
        //
        //  'Bi-Annual': FactoredInstallments:=ROUND(LoansR.Installments/6,1,'>');
        //
        //  'Yearly': BEGIN
        //      FactoredInstallments:=ROUND(LoansR.Installments/12,1,'>');
        RunDate := CalcDate('1Y', RunDate);
        //    END;
        // END;
        //
        // RepayPeriod:= FactoredInstallments;
        // InitialInstal:= FactoredInstallments;

        // InstalNo:=0;

        //Repayment Frequency
        repeat
            InstalNo := InstalNo + 1;

            //kma
            // IF "Interest Calculation Method"="Interest Calculation Method"::Amortised THEN BEGIN
            //TESTFIELD(Interest);
            //TESTFIELD(Installments);
            if Interest <> 0 then
                // //  BEGIN
                // //  TotalMRepay:=ROUND((InterestRate/12/100) / (1 - POWER((1 +(InterestRate/12/100)),- (RepayPeriod))) * (LoanAmount),0.0001,'>');
                // //  LInterest:=ROUND(LoanAmount / 100 / 12 * InterestRate,0.0001,'>');
                // //  LPrincipal:=TotalMRepay-LInterest;
                // // END ELSE
                // BEGIN
                //  TotalMRepay:=LoanAmount/RepayPeriod;//ROUND((InterestRate/12/100) / (1 - POWER((1 +(InterestRate/12/100)),- (RepayPeriod))) * (LoanAmount),0.0001,'>');
                //  LInterest:=0;//ROUND(LBalance / 100 / 12 * InterestRate,0.0001,'>');
                //  LPrincipal:=TotalMRepay-LInterest;
                //  END;
                //END;

                //IF "Interest Calculation Method"="Interest Calculation Method"::"Straight Line" THEN BEGIN
                //TESTFIELD(Interest);
                //TESTFIELD(Installments);
                LPrincipal := LoanAmount / RepayPeriod;
            if Interest <> 0 then
                LInterest := (InterestRate / 12 / 100) * LoanAmount;
            //Grace Period Interest
            //LInterest:=(LInterest*InitialInstal)/(InitialInstal-InitialGraceInt);
            //END;

            //IF ("Interest Calculation Method"="Interest Calculation Method"::"Reducing Balance") OR
            //("Interest Calculation Method"="Interest Calculation Method"::"Reducing Flat")THEN BEGIN
            //TESTFIELD(Interest);
            //TESTFIELD(Installments);
            // LPrincipal:=LoanAmount/RepayPeriod;
            // IF Interest<>0 THEN
            // LInterest:=ROUND((InterestRate/12/100)*LoanAmount,1.0,'>');
            //END;
            /*
            IF "Interest Calculation Method"="Interest Calculation Method"::"Straight Line" THEN BEGIN
            TESTFIELD(Repayment);
            IF LBalance < Repayment THEN
            LPrincipal:=LBalance
            ELSE
            LPrincipal:=Repayment;
            LInterest:=Interest;
            END;
            */
            //kma



            //Grace Period
            // IF GrPrinciple > 0 THEN BEGIN
            // LPrincipal:=0
            // END ELSE BEGIN
            // //IF "Instalment Period" <> InPeriod THEN
            // LoanAmount:=LoanAmount-LPrincipal;
            //
            // END;

            // IF GrInterest/

            GrPrinciple := GrPrinciple - 1;
            //GrInterest:=GrInterest-1;

            Evaluate(RepayCode, Format(InstalNo));

            rschedule.Init;
            rschedule."Repayment Code" := RepayCode;
            rschedule."Loan No." := 'RSCH00001';//"Loan No.";
            rschedule."Loan Amount" := LoanAmount;
            rschedule."Instalment No" := InstalNo;
            rschedule."Repayment Date" := RunDate;
            rschedule."Member No." := 'TEST12';//"Member No.";
            rschedule."Loan Category" := LOANPRODUCTCODE;//"Loan Product Type";
            rschedule."Monthly Repayment" := LInterest + LPrincipal;
            rschedule."Monthly Interest" := LInterest;
            rschedule."Principal Repayment" := LPrincipal;
            if InstalNo <= RepayPeriod then begin
                rschedule.Insert;
            end;

            //
            // //Repayment Frequency
            // IF "Repayment Frequency"="Repayment Frequency"::Daily THEN
            // RunDate:=CALCDATE('1D',RunDate)
            // ELSE IF "Repayment Frequency"="Repayment Frequency"::Weekly THEN
            // RunDate:=CALCDATE('1W',RunDate)
            // ELSE IF "Repayment Frequency"="Repayment Frequency"::Monthly THEN
            RunDate := CalcDate('1M', RunDate)
        // ELSE IF "Repayment Frequency"="Repayment Frequency"::Quarterly THEN
        // RunDate:=CALCDATE('1Q',RunDate)
        // ELSE IF "Repayment Frequency"="Repayment Frequency"::"Bi-Annual" THEN
        // RunDate:=CALCDATE('6M',RunDate)
        // ELSE IF "Repayment Frequency"="Repayment Frequency"::Yearly THEN
        // RunDate:=CALCDATE('1Y',RunDate);

        until InstalNo >= RepayPeriod/*(LoanAmount < 1) AND (InstalNo>RepayPeriod)*/;

        //END;
        rschedule.Reset;
        rschedule.SetRange("Loan No.", 'RSCH00001');
        if rschedule.Find('-') then begin
            repeat
                TOTREPAYMENT += rschedule."Monthly Repayment";
                MONTHLYINST := rschedule."Monthly Repayment" + rschedule."Monthly Interest";
            until rschedule.Next = 0;
        end;
        RESPONSE := Format(TOTREPAYMENT) + '|' + Format(MONTHLYINST);
        Message('Response %1', RESPONSE);
        Commit;

    end;


    procedure VirtualRegistrations21(TelephoneNo: Text[50]; IdNo: Code[30]; MpesaNames: Text[200]; IPRSNames: Text[200]; DateOfBirth: Text; Occupation: Text[200]; Citizenship: Text[50]; Gender: Text[3]; PlaceOfBirth: Text[100]; RegOffice: Text[150]; MemberType: Text[100]; PostalAddress: Text[250]; Image: Text) Response: Integer
    var
        ImageOutStream: OutStream;
        MemberApplication: Record "Member Application";
    begin

        MSACCORegistrations.Reset;
        MSACCORegistrations.SetRange(MSACCORegistrations."Id No", IdNo);
        if MSACCORegistrations.Find('-') then begin
            Response := 1;
        end else begin

            MSACCORegistrations.Init;
            MSACCORegistrations."Telephone No" := TelephoneNo;
            MSACCORegistrations."Id No" := IdNo;
            MSACCORegistrations."Mpesa Names" := MpesaNames;
            MSACCORegistrations."IPRS Names" := IPRSNames;
            MSACCORegistrations."Date of Birth2" := DateOfBirth;
            MSACCORegistrations.Occupation := Occupation;
            MSACCORegistrations.Citizenship := Citizenship;
            MSACCORegistrations.Gender := Gender;
            MSACCORegistrations."Place Birth" := PlaceOfBirth;
            MSACCORegistrations."Reg Office" := RegOffice;
            MSACCORegistrations.Posted := false;//TRUE;
            MSACCORegistrations.IDisValid := true;
            MSACCORegistrations."Postal Address" := PostalAddress;

            //    MSACCORegistrations.MyImage.CREATEOUTSTREAM(ImageOutStream);
            //    WriteBase64StringToImageStream(Image,ImageOutStream); //ERROR(Image);

            MSACCORegistrations.Insert;

            MemberApplication.Reset;
            MemberApplication.SetRange(MemberApplication."ID No.", IdNo);
            MemberApplication.SetRange(MemberApplication.Status, MemberApplication.Status::Open);
            //MemberApplication.SETRANGE(MemberApplication."Processed Status",MemberApplication."Processed Status"::Processed);
            MemberApplication.SetRange(MemberApplication."IPRS Status", MemberApplication."iprs status"::Pending);
            if MemberApplication.Find('-') then begin
                MemberApplication."IPRS Status" := MemberApplication."iprs status"::Approved;
                MemberApplication."Processed Status" := MemberApplication."processed status"::Processed;
                MemberApplication.Modify;
            end;

            Response := 0;
        end;
    end;

    local procedure PostDepositInsertToJournal2(DocumentNo: Text[30]; TransType: Text[30]; Description: Text[150]; TranDate: Date; Account: Text[30]; Amount: Decimal; Otherd: Text[100]) Response: Integer
    var
        memb: Record Members;
        savAccNo: Text[20];
        OutstandingInterestAmount: Decimal;
        destAccNo: Text[20];
        destSavAccs: Record "Savings Accounts";
        GLEntry: Record "G/L Entry";
        Txt005Msg: Text;
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        Txt004Msg: TEXT;
        Source: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit",InternetBanking,CRM,Agency;
    begin

        JTemplate := 'MSACCO';
        JBatch := 'MPESA-OL';

        MPESATRANS.Reset;
        MPESATRANS.SetRange(MPESATRANS."Document No.", DocumentNo);
        if MPESATRANS.FindFirst then begin

            // -- account no(ID number not found)
            if MPESATRANS."Account No." = '' then begin
                MPESATRANS.Messages := 'NULL Account No.(ID number) ' + MPESATRANS."Account No." + ' not found:';
                MPESATRANS."Needs Change" := true;
                MPESATRANS.Posted := false;
                MPESATRANS.Modify;
                Response := 2;
                exit;
            end;

            SavingsLedgerEntry.Reset;
            SavingsLedgerEntry.SetRange("Document No.", MPESATRANS."Document No.");
            if SavingsLedgerEntry.FindFirst then begin
                MPESATRANS.Posted := true;
                MPESATRANS."Needs Change" := false;
                MPESATRANS.Messages := 'COMPLETED SUCCESSFULLY';
                MPESATRANS."Date Posted" := Today;
                MPESATRANS."Time Posted" := Time;
                MPESATRANS.Modify;
                exit;
            end;

            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            GenJournalLine.DeleteAll;

            GenBatches.Reset;
            GenBatches.SetRange(GenBatches."Journal Template Name", JTemplate);
            GenBatches.SetRange(GenBatches.Name, JBatch);
            if GenBatches.Find('-') = false then begin
                GenBatches.Init;
                GenBatches."Journal Template Name" := JTemplate;
                GenBatches.Name := JBatch;
                GenBatches.Description := 'M-PESA Transactions';
                GenBatches.Validate(GenBatches."Journal Template Name");
                GenBatches.Validate(GenBatches.Name);
                GenBatches.Insert;
            end;

            GLEntry.Reset;
            GLEntry.SetRange("Document No.", DocumentNo);
            if GLEntry.FindFirst then exit;

            MPesaCharges := 0;
            MPesaChargesAccount := '';
            Msaccocharge := 0;
            Msaccoacc := '';
            TotalCharges := 0;
            TariffCharges := 0;
            AmountToCharge := 0;

            //Get Paybill Bank Account
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'PAYBILLBANK2');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Bank Account No");
                MPESAPaybill := MsaccoChargesSetup."Bank Account No";
            end;

            //Get Sacco Deposit Charges G/L
            Charges.Reset;
            Charges.SetRange(Charges."Transaction Type", 'MSACCOD');
            if Charges.Find('-') then begin
                Charges.TestField(Charges."G/L Account");
                MPesaCharges := Charges."Charge Amount";
                MPesaChargesAccount := Charges."G/L Account";
            end;

            //Get Excise duty G/L
            ExciseDutyGL := GetExciseDutyGL();

            //Get Coretec Vendor Account and Charge Amount
            MsaccoChargesSetup.Reset;
            MsaccoChargesSetup.SetRange(MsaccoChargesSetup."Account Type", 'CORETEC');
            if MsaccoChargesSetup.Find('-') then begin
                MsaccoChargesSetup.TestField(MsaccoChargesSetup."Vendor No");
                // IF (AmountToCharge*-1)>100 THEN BEGIN
                Msaccocharge := MsaccoChargesSetup.ChargeAmount;
                //END ELSE Msaccocharge:=0;
                Msaccoacc := MsaccoChargesSetup."Vendor No";
            end;
            //NEW NOW
            AmountToCharge := Amount * -1;
            if AmountToCharge <= 100 then begin Msaccocharge := 0; end;// ELSE Msaccocharge:=0;
            TariffDetails.Reset;
            TariffDetails.SetRange(TariffDetails.Code, 'UTILITY');
            if TariffDetails.Find('-') then begin
                repeat
                    if (AmountToCharge >= TariffDetails."Lower Limit") and (AmountToCharge <= TariffDetails."Upper Limit") then begin
                        TariffCharges := TariffDetails."Charge Amount2";
                    end;
                until TariffDetails.Next = 0;
            end;
            //charge
            //TotalCharges:=MPesaCharges+TariffCharges+Msaccocharge;
            TotalCharges := MPesaCharges + TariffCharges;//msacco charges  not on member but on sacco // +Msaccocharge;
            Loankeywords.Reset;
            Loankeywords.SetRange(Loankeywords.Keyword, Account);
            if Loankeywords.FindFirst then begin
                Account := Loankeywords.Account;
            end;
            saccoAccount.Reset;
            saccoAccount.SetRange(saccoAccount."No.", Account); // IF Account is valid and not ID No
            //saccoAccount.SETRANGE(saccoAccount."Product Type",'SAVINGS');
            if saccoAccount.Find('-') then begin
                //MESSAGE('passed');
            end else begin
                saccoAccount.Reset;
                saccoAccount.SetRange(saccoAccount."Member No.", Account); // Find with Member No. is valid and not ID No
                saccoAccount.SetRange(saccoAccount."Product Type", 'SAVINGS');
                if saccoAccount.Find('-') then begin
                    //MESSAGE('passed');
                end else begin

                    saccoAccount.Reset;
                    //saccoAccount.SETRANGE(saccoAccount."Member No.",memb."No.");
                    saccoAccount.SetRange(saccoAccount."ID No.", Account);
                    saccoAccount.SetRange(saccoAccount."Product Type", 'SAVINGS');
                    //saccoAccount.SETRANGE(saccoAccount."Product Type",'BAK');
                end;
                /* Loankeywords.RESET;
                 Loankeywords.SETRANGE(Loankeywords.Keyword,Account);
                 IF  Loankeywords.FINDFIRST THEN BEGIN
                   MPESATRANS."Account No.":= Loankeywords.Account;
                 END;*/
            end;
            if saccoAccount.Find('-') then begin
                if (saccoAccount.Status = saccoAccount.Status::Closed) or (saccoAccount.Status = saccoAccount.Status::Deceased) then begin
                    MPESATRANS.Posted := true;
                    MPESATRANS."Needs Change" := false;
                    MPESATRANS.Messages := 'Account no ' + saccoAccount."No." + ' is ' + Format(saccoAccount.Status);
                    MPESATRANS."Date Posted" := Today;
                    MPESATRANS."Time Posted" := Time;
                    MPESATRANS.Modify;
                    exit;
                end;

                savAccNo := saccoAccount."No.";
                //nnnnn

                Message('Saving Acc ' + savAccNo);
                if Otherd = '' then Otherd := 'D';// ----------- check if Keyword has been specified -- //

                // -----check if keyword exists ----//

                Loankeywords.Reset;
                Loankeywords.SetRange(Loankeywords.Keyword, Otherd);
                if Loankeywords.FindFirst then begin

                    // -- Keyword found: PROCESS KEYWORD

                    TRAmount := AmountToCharge - TotalCharges;
                    RunBal := TRAmount;

                    if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Deposit Contribution")
                       or (Loankeywords."Destination Type" = Loankeywords."destination type"::"Shares Capital")
                       then begin


                        destAccNo := '';
                        destSavAccs.Reset;
                        destSavAccs.SetRange(destSavAccs."Member No.", saccoAccount."Member No.");
                        if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Deposit Contribution") then begin
                            destSavAccs.SetRange(destSavAccs."Product Type", 'NWD');
                        end else if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Shares Capital") then begin
                            destSavAccs.SetRange(destSavAccs."Product Type", 'SC');
                        end else begin
                            //--
                            destAccNo := '';
                        end;
                        /*IF destSavAccs.Blocked<>destSavAccs.Blocked::" " THEN BEGIN
                          MPESATRANS.Messages:='Account '+destSavAccs."No."+' Blocked';
                          MPESATRANS.MODIFY;
                          EXIT;
                          END;*/
                        if destSavAccs.Find('-') then destAccNo := destSavAccs."No.";

                        // -- DESTINATION IN DEP. CONTRIB, SHARE CAP., BEN. FUNDS

                        //Dr Bank
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, MPESAPaybill, -(Amount), CopyStr(Description, 1, 50)
                                  , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                  , 'MPESA-DPT'
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //Cr Bank Tarrif Charges
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, MPesaAccount, -(TariffCharges), 'MPESA Corporate Charges'
                                  , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                  , ''
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //CR Revenue
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, MPesaChargesAccount, -(MPesaCharges), 'MPESA Deposit Charges'
                                  , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                  , ''
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");



                        //DR Sacco with Coretec Deposit charges
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, '700-000-130', Msaccocharge, 'MSACCO Deposit Charges'
                                  , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                  , savAccNo
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //CR Coretec
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, Msaccoacc, -(Msaccocharge), 'MSACCO Deposit Charges'
                                  , DocumentNo, GenJournalLine."account type"::Vendor
                                  , savAccNo
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //Cr Savings
                        LineNo := LineNo + 10000;
                        AccountEntry(JTemplate, JBatch
                                  , LineNo, savAccNo, -(TRAmount), CopyStr(Description, 1, 150)
                                  , DocumentNo, GenJournalLine."account type"::Savings
                                  , 'MPESA '
                                  , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                        //Dr Savings and Cr UDF/SC
                        // Dr savings
                        if (destAccNo <> '') then begin
                            LineNo := LineNo + 10000;
                            AccountEntry(JTemplate, JBatch
                                      , LineNo, '700-000-130', TRAmount, CopyStr(Description, 1, 150)
                                      , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                      , 'MPESA'
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                            // Cr UDF/SC
                            LineNo := LineNo + 10000;
                            AccountEntry(JTemplate, JBatch
                                      , LineNo, destAccNo, -(TRAmount), CopyStr(Description, 1, 150)
                                      , DocumentNo, GenJournalLine."account type"::Savings
                                      , 'MPESA'
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                        end;
                        //

                        MPESATRANS.Posted := true;
                        MPESATRANS."Needs Change" := false;
                        MPESATRANS.Messages := '';
                        MPESATRANS."Date Posted" := Today;
                        MPESATRANS."Time Posted" := Time;
                        MPESATRANS.Modify;

                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                        GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                        if GenJournalLine.Find('-') then begin
                            repeat
                                GLPosting.Run(GenJournalLine);
                            until GenJournalLine.Next = 0;
                        end;
                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                        GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                        GenJournalLine.DeleteAll;
                        // -- END DESTINATION IN DEP. CONTRIB, SHARE CAP., BEN. FUNDS
                        //178784 sms -updated to include Sender Name.
                        Txt005Msg := 'Dear ' + saccoAccount.Name + ', ' + '  Kshs. ' + Format(Amount * -1) + ' ' + MPESATRANS.Description + ',' + ' Ref:' + MPESATRANS."Document No."
                        + ' .Get Lainisha App.Click https://bit.ly/3ooyMEO';
                        Sendsms.SendSms(Source::"Deposit Confirmation", saccoAccount."Mobile Phone No", Txt005Msg, MPESATRANS."Account No.", saccoAccount."No.", false);
                        //now
                        keyworsmsa.Reset;
                        keyworsmsa.SetRange(Account, saccoAccount."No.");
                        if keyworsmsa.Find('-') then begin
                            Sendsms.SendSms(Source::"Deposit Confirmation", keyworsmsa."Mobile Phone No.", Txt005Msg, MPESATRANS."Account No.", saccoAccount."No.", false);
                        end;
                    end else if (Loankeywords."Destination Type" = Loankeywords."destination type"::"Loan Repayment") then begin
                        // -- loan repayments
                        loanno := '';

                        LoanAppForm2.Reset;
                        //LoanAppForm2.SETRANGE(LoanAppForm2."Loan Account",saccoAccount."No.");
                        LoanAppForm2.SetRange(LoanAppForm2."Member No.", saccoAccount."Member No.");
                        LoanAppForm2.SetRange(LoanAppForm2."Loan Product Type", Loankeywords."Loan Code");
                        if LoanAppForm2.Find('-') then begin
                            repeat
                                LoanAppForm2.CalcFields(LoanAppForm2."Outstanding Balance", LoanAppForm2."Outstanding Interest");
                                if (LoanAppForm2."Outstanding Balance" + LoanAppForm2."Outstanding Interest") > 0 then
                                    loanno := LoanAppForm2."Loan No.";
                            until LoanAppForm2.Next = 0;
                        end;



                        if loanno <> '' then begin //Check if loan number is empty

                            LoanAppForm.Reset;
                            LoanAppForm.SetRange(LoanAppForm."Loan No.", loanno);
                            if LoanAppForm.Find('+') then begin

                                LoanAppForm.CalcFields(LoanAppForm."Outstanding Balance", LoanAppForm."Outstanding Interest");

                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, MPESAPaybill, -(Amount), CopyStr(Description, 1, 150)
                                      , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                      , 'MPESA-DPT'
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, MPesaAccount, -(TariffCharges), 'MPESA Corporate Charges'
                                      , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                      , ''
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                //CR Revenue
                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, MPesaChargesAccount, -(MPesaCharges), 'MPESA Deposit Charges'
                                      , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                      , ''
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                //DR Sacco with Coretec Deposit charges
                                //now
                                //  IF RunBal>100 THEN BEGIN  //above 100 charge
                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, '700-000-130', Msaccocharge, 'MSACCO Deposit Charges'
                                      , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                      , savAccNo
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                                //CR Coretec
                                LineNo := LineNo + 10000;
                                AccountEntry(JTemplate, JBatch
                                      , LineNo, Msaccoacc, -(Msaccocharge), 'MSACCO Deposit Charges'
                                      , DocumentNo, GenJournalLine."account type"::Vendor
                                      , ''
                                      , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");
                                //END;//effected for 100 charge
                                if LoanAppForm."Outstanding Interest" > 0 then begin

                                    if RunBal > LoanAppForm."Outstanding Interest" then
                                        OutstandingInterestAmount := -LoanAppForm."Outstanding Interest"
                                    else
                                        OutstandingInterestAmount := -RunBal;
                                    LineNo := LineNo + 10000;
                                    AccountEntryLoanRepayment(JTemplate, JBatch
                                          , LineNo, LoanAppForm."Loan Account", OutstandingInterestAmount, 'MSACCO Interest Payment'
                                          , DocumentNo, GenJournalLine."account type"::Credit
                                          , ''
                                          , TranDate, saccoAccount."Global Dimension 1 Code", ''
                                          , GenJournalLine."transaction type"::"Interest Paid"
                                          , LoanAppForm."Loan No.");

                                    RunBal := RunBal + OutstandingInterestAmount;

                                end;

                                if RunBal > 0 then begin

                                    LineNo := LineNo + 10000;
                                    AccountEntryLoanRepayment(JTemplate, JBatch
                                          , LineNo, LoanAppForm."Loan Account", -(RunBal), 'MSACCO Loan Repayment'
                                          , DocumentNo, GenJournalLine."account type"::Credit
                                          , ''
                                          , TranDate, saccoAccount."Global Dimension 1 Code", ''
                                          , GenJournalLine."transaction type"::Repayment
                                          , LoanAppForm."Loan No.");
                                end;


                                MPESATRANS.Posted := true;
                                MPESATRANS."Needs Change" := false;
                                MPESATRANS.Messages := '';
                                MPESATRANS."Date Posted" := Today;
                                MPESATRANS."Time Posted" := Time;
                                MPESATRANS.Modify;

                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                if GenJournalLine.Find('-') then begin
                                    repeat
                                        GLPosting.Run(GenJournalLine);
                                    until GenJournalLine.Next = 0;
                                end;
                                GenJournalLine.Reset;
                                GenJournalLine.SetRange("Journal Template Name", 'MSACCO');
                                GenJournalLine.SetRange("Journal Batch Name", 'MPESA-OL');
                                GenJournalLine.DeleteAll;

                                /*
                                Sendsms.SendSmsAlert('LOANREPAY',BOSAAcct."Phone No." ,'Dear '+LoanAppForm."Client Name"+
                                          ',you have deposited KSHs.'+ FORMAT(Amount*-1)+
                                                ' to Loan No '+ LoanAppForm."Loan  No."+
                                                '. New balance is '+ FORMAT((LoanAppForm."Outstanding Balance"))+ '. M-SACCO.'
                                          ,TRUE,Acct."No.",SMSMsgs."Source Type"::"Loan Repayment" );
                                 */

                            end; //

                        end else begin

                            MPESATRANS.Posted := false;
                            MPESATRANS."Needs Change" := true;
                            MPESATRANS.Messages := 'Loan type code ' + Loankeywords."Loan Code" + ', does not exist';
                            MPESATRANS.Changed := false;
                            MPESATRANS.Modify;

                        end;  //End of Checking if loan no exist

                        // -- end loan repayments

                    end else begin

                        // -- KEYWORD DESTINATION NOT IN ANY CASE SPECIFIED ABOVE
                        // -- logically impossible -- //
                        // -- END KEYWORD DESTINATION NOT IN ANY CASE SPECIFIED ABOVE

                    end;
                    // -- end Keyword found: PROCESS KEYWORD



                end else begin


                    // -- Keyword not found: POST TO FOSA
                    /*IF saccoAccount.Blocked<>saccoAccount.B[locked::" " THEN BEGIN
                        MPESATRANS.Messages:='Account '+saccoAccount."No."+' Blocked';
                        MPESATRANS.MODIFY;
                        EXIT;
                        END;*/

                    //Dr Bank
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                                , LineNo, MPESAPaybill, -(Amount), Description
                                , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                , 'MPESA-DPT'
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr Member savings acc
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , savAccNo, Amount, Description
                                , DocumentNo, GenJournalLine."account type"::Savings
                                , 'MPESA-DPT'
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr Bank Tarrif Charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , MPESAPaybill, -(TariffCharges), 'MPESA Corporate Charges'
                                , DocumentNo, GenJournalLine."account type"::"Bank Account"
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Dr Member savings account - total Charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , '700-000-140', TotalCharges, 'MPESA Deposit Charges'
                                , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //CR Revenue
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , MPesaChargesAccount, -(MPesaCharges), 'MPESA Deposit Charges'
                                , DocumentNo, GenJournalLine."account type"::"G/L Account"
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");



                    //DR Sacco with Coretec Deposit charges
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch
                              , LineNo, '700-000-130', Msaccocharge, 'MSACCO Deposit Charges'
                              , DocumentNo, GenJournalLine."account type"::"G/L Account"
                              , savAccNo
                              , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    //Cr CoreTEC
                    LineNo := LineNo + 10000;
                    AccountEntry(JTemplate, JBatch, LineNo
                                , Msaccoacc, -(Msaccocharge), 'Msacco Deposit Charges'
                                , DocumentNo, GenJournalLine."account type"::Vendor
                                , ''
                                , TranDate, saccoAccount."Global Dimension 1 Code", saccoAccount."Global Dimension 2 Code");

                    MPESATRANS.Posted := true;
                    MPESATRANS."Needs Change" := false;
                    MPESATRANS.Messages := '';
                    MPESATRANS."Date Posted" := Today;
                    MPESATRANS."Time Posted" := Time;
                    MPESATRANS.Modify;


                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", JTemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    if GenJournalLine.Find('-') then begin
                        repeat
                            GLPosting.Run(GenJournalLine);
                        until GenJournalLine.Next = 0;
                    end;
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", JTemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    GenJournalLine.DeleteAll;

                    Response := 0;

                    // -- end Keyword not found: POST TO FOSA
                    /* Txt005Msg:= 'Dear '+saccoAccount.Name+', '+' deposit of Kshs' + FORMAT(Amount*-1)+' has been credited to your account. Ref:'+MPESATRANS."Document No."
                     +' .Download M-Lainisha App.Click https://bit.ly/3ooyMEO';
                     Sendsms.SendSms(Source::"Deposit Confirmation",saccoAccount."Mobile Phone No",Txt005Msg,MPESATRANS."Account No.",saccoAccount."No.",FALSE);
                   END ;*/
                    Txt005Msg := 'Dear ' + saccoAccount.Name + ', ' + '  Kshs. ' + Format(Amount * -1) + ' ' + MPESATRANS.Description + ',' + ' Ref:' + MPESATRANS."Document No."
                    + ' .Get Lainisha App.Click https://bit.ly/3ooyMEO';
                    Sendsms.SendSms(Source::"Deposit Confirmation", saccoAccount."Mobile Phone No", Txt005Msg, MPESATRANS."Account No.", saccoAccount."No.", false);

                end;
                keyworsmsa.Reset;
                keyworsmsa.SetRange(Account, saccoAccount."No.");
                if keyworsmsa.Find('-') then begin
                    Sendsms.SendSms(Source::"Deposit Confirmation", keyworsmsa."Mobile Phone No.", Txt005Msg, MPESATRANS."Account No.", saccoAccount."No.", false);
                end;
                // -----end check if keyword exists ----//



            end else begin

                // -- account no(ID number not found)
                MPESATRANS.Messages := 'Account No.(ID number) ' + MPESATRANS."Account No." + ' not found:';
                MPESATRANS."Needs Change" := true;
                MPESATRANS.Posted := false;
                MPESATRANS.Modify;
                Response := 2;
                if LoanAppForm.Get(MPESATRANS."Account No.") then begin
                    saccoAccount.Reset;
                    saccoAccount.SetRange("Member No.", LoanAppForm."Member No.");
                    saccoAccount.SetRange("Loan Disbursement Account", true);
                    if saccoAccount.Find('-') then begin
                        MPESATRANS.Messages := '';
                        MPESATRANS."Needs Change" := false;
                        MPESATRANS.Posted := false;
                        MPESATRANS."Telephone No" := LoanAppForm."Loan No.";
                        MPESATRANS."Account No." := saccoAccount."No.";
                        MPESATRANS.Modify;
                    end;
                end;

                MPESATRANS.Modify;
                // -- end account no(ID number not found)

            end;


        end else begin

            // -- document no. not found !! should not get here
            MPESATRANS.Messages := 'Document No. ' + MPESATRANS."Document No." + ' not found:';
            MPESATRANS."Needs Change" := true;
            MPESATRANS.Posted := false;
            MPESATRANS.Modify;
            Response := 2;
            // -- end document no. not found !! should not get here

        end;





    end;


    procedure VirtualRegistrations2(TelephoneNo: Text[50]; IdNo: Code[30]; MpesaNames: Text[200]; IPRSNames: Text[200]; DateOfBirth: Text; Occupation: Text[200]; Citizenship: Text[50]; Gender: Text[3]; PlaceOfBirth: Text[100]; RegOffice: Text[150]; MemberType: Text[100]; PostalAddress: Text[250]; Image: Text) Response: Integer
    var
        ImageOutStream: OutStream;
        MemberApplication: Record "Member Application";
    begin

        MSACCORegistrations.Reset;
        MSACCORegistrations.SetRange(MSACCORegistrations."Id No", IdNo);
        if MSACCORegistrations.Find('-') then begin
            Response := 1;
        end else begin

            MSACCORegistrations.Init;
            MSACCORegistrations."Telephone No" := TelephoneNo;
            MSACCORegistrations."Id No" := IdNo;
            MSACCORegistrations."Mpesa Names" := MpesaNames;
            MSACCORegistrations."IPRS Names" := IPRSNames;
            Evaluate(MSACCORegistrations."Date of Birth", DateOfBirth);
            MSACCORegistrations.Occupation := Occupation;
            MSACCORegistrations.Citizenship := Citizenship;
            MSACCORegistrations.Gender := Gender;
            MSACCORegistrations."Place Birth" := PlaceOfBirth;
            MSACCORegistrations."Reg Office" := RegOffice;
            MSACCORegistrations.Posted := false;//TRUE;
            MSACCORegistrations.IDisValid := true;
            MSACCORegistrations."Postal Address" := PostalAddress;
            //IF

            //    IF STRLEN(Image) >1000 THEN BEGIN
            //   IF Image <> '' THEN BEGIN
            //          BytesFifteen:=Convert.FromBase64String(Image);
            //       MemoryStreamFifteen:= MemoryStreamFifteen.MemoryStream(BytesFifteen);
            //       virtualRegs.Photo1.CREATEOUTSTREAM(MpesaImageOutstream);
            //       MemoryStreamFifteen.WriteTo(MpesaImageOutstream);
            //    END;
            //     END;
            if StrLen(Image) > 1000 then begin
                MSACCORegistrations.MyImage.CreateOutstream(ImageOutStream);
                //TODO WriteBase64StringToImageStream(Image, ImageOutStream); //ERROR(Image);
            end;
            MSACCORegistrations.Insert;

            MemberApplication.Reset;
            MemberApplication.SetRange(MemberApplication."ID No.", IdNo);
            MemberApplication.SetRange(MemberApplication.Status, MemberApplication.Status::Open);
            //MemberApplication.SETRANGE(MemberApplication."Processed Status",MemberApplication."Processed Status"::Processed);
            MemberApplication.SetRange(MemberApplication."IPRS Status", MemberApplication."iprs status"::Pending);
            if MemberApplication.Find('-') then begin
                if StrLen(Image) > 1000 then begin
                    MSACCORegistrations.MyImage.CreateOutstream(ImageOutStream);
                    //TODO WriteBase64StringToImageStream(Image, ImageOutStream); //ERROR(Image);
                end;
                MemberApplication."IPRS Status" := MemberApplication."iprs status"::Approved;
                Evaluate(MSACCORegistrations."Date of Birth", DateOfBirth);
                MemberApplication."Processed Status" := MemberApplication."processed status"::Processed;
                MemberApplication.Modify;
            end;

            Response := 0;
        end;
    end;
}

