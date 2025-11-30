#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532033 "Post Agent Transaction"
{

    trigger OnRun()
    var
        ATrans: Record "Agent Transactions Two";
    begin
        
        InitAgencyPosting('POS7662556');
        /*ATrans.RESET;
        ATrans.SETFILTER("Document No.",'APOS1384449|APOS1387254');
        IF ATrans.FINDFIRST THEN
          REPEAT
              ATrans.Posted :=TRUE;
              ATrans.MODIFY;
            UNTIL ATrans.NEXT = 0;*/

    end;

    var
        JTemplate: Code[20];
        JBatch: Code[20];
        Agentcomm: Decimal;
        SaccoComm: Decimal;
        Vendorcomm: Decimal;
        Totalcomm: Decimal;
        SaccoCommAcc: Code[20];
        VendorCommAcc: Code[20];
        Err_FailedTransaction: label 'Transaction Failed. Try Again.';
        Err_UserNotFound: label 'User Setup not found!';
        Err_InvalidUserType: label 'This User is not authorised for that transaction.';
        Err_MissingParameters: label 'Kindly set the parameter value : %1';
        Err_InvalidParameter: label 'Invalid Parameter : %1';
        Err_TransactionLimits: label 'Sorry this amount is above the %1 limit.';
        Err_WithdrawalLimit: label 'Sorry the member has exhausted their daily withdrawal limit.';
        Err_DefaultBank: label 'User Default Bank Not Found';
        Err_NoAccountsFound: label 'System Could not find any %1 Account. Contact System Administrator.';
        Err_InactiveUser: label 'This User is not Active.';
        Err_TransactionNotFound: label 'System Could not find any transaction. Check parameters and try Again.';
        Err_RecordNotFound: label 'System Could not find any records. Check parameters and try Again.';
        Err_IncompleteSetup: label 'Kindy set the %1 in the DesktopPOS  User Setup';
        Err_InsufficientFunds: label 'Source account has insufficient funds.';
        Err_AccountExists: label 'This Member already has this account.';
        Err_TransactionExists: label 'This Transaction %1 Already Exists';
        Err_AccountBlocked: label 'This Account is Blocked.';
        Err_AccountBlockedDebit: label 'This Account is Blocked For Withdrawals';
        Err_AccountBlockedCredit: label 'This Account is Blocked For Deposits';
        Err_AccountDormant: label 'This Account is Dormant';
        Err_missing: label ' Cannot be N/A';
        Err_PaymentType: label 'Invalid Payment Type';
        Err_LoanOverpayment: label 'This Will result in overpayment of the Loan.';
        Info_RequestSent: label 'Your request was sent to ';
        Info_RequestRejected: label 'Transaction marked as Rejected.';
        Info_PostedSuccessfully: label 'Transaction Posted Successfully.';
        GlobalDim1: Text;
        GlobalDim2: Text;
        LoanNumber: Code[20];
        AgentAccount: Code[30];
        AgentCode: Code[10];
        GeneralSetUp: Record "General Set-Up";
        ThePostingOptionAccount: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee,Savings,Credit;
        AgentCommAcc: Code[30];
        AgentTransactionDescription: Text;
        ExciseDutyAcc: Code[20];
        ExciseDutyPercentage: Decimal;
        ChargeExciseDuty: Boolean;
        LineNo: Integer;
        CommissionPostedFromAgentControlAccount: Boolean;
        JournalPosting: Codeunit "Journal Posting";
        OptionsAccounts: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Employee,Savings,Credit;
        LoanTransactionType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        ChargeFromExternalAmount: Boolean;
        ProductFactory: Record "Product Factory";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        GSetUp: Record "General Set-Up";
        SendSms: Codeunit SendSms;
        SmsSource: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit",InternetBanking,CRM,AGENCY,Loans;
        AgentComAcc: Code[20];
        SavingsAccounts: Record "Savings Accounts";


    procedure InitAgencyPosting(TheDocumentNo: Text): Boolean
    var
        AgentTransactions: Record "Agent Transactions Two";
        GenBatches: Record "Gen. Journal Batch";
        GenJournalLine: Record "Gen. Journal Line";
        GenSetup: Record "General Set-Up";
        AgentApp: Record "Agent Applications Two";
        TariffHeader: Record "Tariff Header";
        TariffDetails: Record "Tariff Details Two";
        txt_AgentTransactions: label 'Agent Transactions';
        ProductFactory: Record "Product Factory";
        SavingsAccounts: Record "Savings Accounts";
        BalAmnt: Decimal;
    begin
        Sleep(1000);
        GenSetup.Get;
        GenSetup.TestField(GenSetup."Agency Posting Batch");
        GenSetup.TestField(GenSetup."Agency Posting Template");

        JTemplate:=GenSetup."Agency Posting Template";
        JBatch:=GenSetup."Agency Posting Batch";

        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name",JTemplate);
        GenJournalLine.SetRange("Journal Batch Name",JBatch);
        GenJournalLine.DeleteAll;

        GenBatches.Reset;
        GenBatches.SetRange(GenBatches."Journal Template Name",JTemplate);
        GenBatches.SetRange(GenBatches.Name,JBatch);
        if not GenBatches.Find('-') then begin
            GenBatches.Init;
            GenBatches."Journal Template Name":=JTemplate;
            GenBatches.Name:=JBatch;
            GenBatches.Description:=txt_AgentTransactions;
            GenBatches.Validate(GenBatches."Journal Template Name");
            GenBatches.Validate(GenBatches.Name);
            GenBatches.Insert;
        end;

        GeneralSetUp.Get;
        AgentTransactions.Reset;
        AgentTransactions.SetRange("Document No.",TheDocumentNo);
        AgentTransactions.SetRange(AgentTransactions.Posted,false);
        AgentTransactions.SetCurrentkey("Document No.");
        AgentTransactions.SetAscending("Document No.",false);
        if AgentTransactions.Find('-') then  begin
            LoanNumber:=AgentTransactions."Loan No";

            //Get Transaction Charges
            Agentcomm :=0; SaccoComm := 0; Vendorcomm := 0; Totalcomm := 0;
            AgentAccount:=''; SaccoCommAcc:=''; VendorCommAcc:='';

                    AgentApp.Reset;
                    AgentApp.SetRange("Agent Code",AgentTransactions."Agent Code");
                    AgentApp.SetRange("Internal Agent",false);
                    if AgentApp.FindFirst then begin
                        GeneralSetUp.Get;
                        AgentAccount:=AgentApp.Account;
                        AgentComAcc:=AgentApp."Comm Account";
                            TariffHeader.Reset;
                            TariffHeader.SetRange(TariffHeader."Trans Type Agents",AgentTransactions."Transaction Type");
                            if TariffHeader.FindFirst then begin
                              ChargeExciseDuty:=TariffHeader."Charge Excise Duty";
                                VendorCommAcc:=GeneralSetUp."Vendor Commission Account";
                                SaccoCommAcc:=GeneralSetUp."Sacco Comm G/L";
                                    TariffDetails.Reset;
                                    TariffDetails.SetRange(TariffDetails.Code,TariffHeader.Code,TariffHeader.Code);
                                    TariffDetails.SetFilter(TariffDetails."Lower Limit",'<=%1',AgentTransactions.Amount);
                                    TariffDetails.SetFilter(TariffDetails."Upper Limit",'>=%1',AgentTransactions.Amount);
                                    if TariffDetails.FindFirst then begin
                                        if TariffDetails."Use Percent"=true then
                                          Agentcomm:=(TariffDetails.Percentage/100)*AgentTransactions.Amount
                                        else
                                        Agentcomm := TariffDetails."Agent Comm";
                                        SaccoComm := TariffDetails."Sacco Comm";
                                        Vendorcomm := TariffDetails."Vendor Comm";
                                        Totalcomm := TariffDetails."Charge Amount";
                                        Totalcomm:=SaccoComm+Vendorcomm+Agentcomm;
                                       // MESSAGE('%1 the total comm',Totalcomm);
                                    end;
                            end;
                    end;


            case AgentTransactions."Transaction Type" of

                //Deposit Transaction.
                AgentTransactions."transaction type"::Deposit : exit(PostCashDeposit(AgentTransactions));

                //Withdrawal Transaction.
                AgentTransactions."transaction type"::Withdrawal :
                begin
                  if SavingsAccounts.Get(AgentTransactions."Account No.") then begin
                    SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                    if ProductFactory.Get(SavingsAccounts."Product Type") then begin
                      BalAmnt:=SavingsAccounts."Balance (LCY)"-ProductFactory."Minimum Balance";
                      if (AgentTransactions.Amount > BalAmnt) or (SavingsAccounts.Blocked=SavingsAccounts.Blocked::Debit) then begin
                        Message('kataaa');
                        exit(false);
                      end else begin
                        AgentApp.Reset;
                        AgentApp.SetRange("Agent Code",AgentTransactions."Agent Code");
                        if AgentApp.FindFirst then begin
                            if (AgentApp."Internal Agent"=true) then begin
                                AgencyTarrifs(AgentTransactions);
                              Sleep(1000);
                                exit(PostCashWithdrawal(AgentTransactions,AgentApp));
                            end else begin
                                AgencyTarrifs(AgentTransactions);
                                exit(PostCashWithdrawal(AgentTransactions,AgentApp));
                            end;
                        end;
                      end;
                    end;
                  end;
                end;

                //Register New Member.
                AgentTransactions."transaction type"::MemberRegistration : exit(PostMemberRegistration(AgentTransactions));

                //Loan Repayment..
                AgentTransactions."transaction type"::LoanRepayment : exit(PostCreditReceipt(AgentTransactions));

                // Micro Schedule
                AgentTransactions."transaction type"::"Micro-Group" : exit(PostMicroGroup(AgentTransactions));

               // Bio Registration
                AgentTransactions."transaction type"::BioRegistration : exit(PostBioRegistration(AgentTransactions));

              // Loan Application
                AgentTransactions."transaction type"::LoanApplication : exit(PostLoanApplication(AgentTransactions));

                // Account Opening
                AgentTransactions."transaction type"::"Account-Opening" : exit(PostAccountOpening(AgentTransactions));

                // Account Transfer
                AgentTransactions."transaction type"::Transfer : exit(PostAccountTransfer(AgentTransactions));

                //Ministatement
                AgentTransactions."transaction type"::MiniStatement,
                AgentTransactions."transaction type"::MemberActivation,
                AgentTransactions."transaction type"::Balance :
                begin
                        AgentApp.Reset;
                        AgentApp.SetRange("Agent Code",AgentTransactions."Agent Code");
                        if AgentApp.FindFirst then begin
                            if (AgentApp."Internal Agent"=true) then begin
                                GeneralSetUp.Get;
                                AgentAccount:=AgentApp.Account;
                                TariffHeader.Reset;
                                TariffHeader.SetRange(TariffHeader."Trans Type Agents",AgentTransactions."Transaction Type");
                                if TariffHeader.FindFirst then begin
                                  //ChargeExciseDuty:=TariffHeader."Charge Excise Duty";
                                    VendorCommAcc:=GeneralSetUp."Vendor Commission Account";
                                    SaccoCommAcc:=GeneralSetUp."Sacco Comm G/L";
                                        TariffDetails.Reset;
                                        TariffDetails.SetRange(TariffDetails.Code,TariffHeader.Code,TariffHeader.Code);
                                        TariffDetails.SetFilter(TariffDetails."Lower Limit",'<=%1',AgentTransactions.Amount);
                                        TariffDetails.SetFilter(TariffDetails."Upper Limit",'>=%1',AgentTransactions.Amount);
                                        if TariffDetails.FindFirst then begin
                                            Agentcomm := TariffDetails."Agent Comm";
                                            SaccoComm := TariffDetails."Sacco Comm";
                                            Vendorcomm := TariffDetails."Vendor Comm";
                                            Totalcomm := TariffDetails."Charge Amount";
                                           // MESSAGE('%1 the total comm',Totalcomm);
                                        end;
                                end;
                                    exit(PostMinistatementtwo(AgentTransactions));

                            end else if(AgentApp."Internal Agent"=false) then begin
                                GeneralSetUp.Get;
                                AgentAccount:=AgentApp.Account;
                                TariffHeader.Reset;
                                TariffHeader.SetRange(TariffHeader."Trans Type Agents",AgentTransactions."Transaction Type");
                                if TariffHeader.FindFirst then begin
                                  //ChargeExciseDuty:=TariffHeader."Charge Excise Duty";
                                    VendorCommAcc:=GeneralSetUp."Vendor Commission Account";
                                    SaccoCommAcc:=GeneralSetUp."Sacco Comm G/L";
                                        TariffDetails.Reset;
                                        TariffDetails.SetRange(TariffDetails.Code,TariffHeader.Code,TariffHeader.Code);
                                        TariffDetails.SetFilter(TariffDetails."Lower Limit",'<=%1',AgentTransactions.Amount);
                                        TariffDetails.SetFilter(TariffDetails."Upper Limit",'>=%1',AgentTransactions.Amount);
                                        if TariffDetails.FindFirst then begin
                                            Agentcomm := TariffDetails."Agent Comm";
                                            SaccoComm := TariffDetails."Sacco Comm";
                                            Vendorcomm := TariffDetails."Vendor Comm";
                                            Totalcomm := TariffDetails."Charge Amount";
                                           // MESSAGE('%1 the total comm',Totalcomm);
                                        end;
                                end;
                                    exit(PostMinistatement(AgentTransactions));
                            end;
                        end;
                  end else exit(false);
            end;
        end;
    end;

    local procedure PostCreditReceipt(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        CreditAccounts: Record "Credit Accounts";
        BankingSetup: Record "Banking User Template";
        BankAccount: Record "Bank Account";
        Loans: Record Loans;
        GenJournalLine: Record "Gen. Journal Line";
        BalRemaining: Decimal;
        InterestAmount: Decimal;
        SendSms: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit",InternetBanking,CRM,Agency;
        Members: Record Members;
        TextSms: label 'Dear %1, Your have successfully paid Ksh. %2. Loan No : %3.';
    begin
        //Get Loan.
        Loans.Reset;
        Loans.SetRange(Loans."Loan No.",AgentTransactions."Loan No");
        if Loans.FindFirst then Loans.CalcFields("Outstanding Interest","Outstanding Balance");

        //Payable Interest.
        InterestAmount:=Loans."Outstanding Interest";
        if InterestAmount>AgentTransactions.Amount then InterestAmount:=AgentTransactions.Amount;

        //Payable Balance.
        BalRemaining:=AgentTransactions.Amount - InterestAmount;
        if BalRemaining>Loans."Outstanding Balance" then BalRemaining:=Loans."Outstanding Balance";

        //Generate Journal Lines.
        if InterestAmount>0 then GenerateLoansJournal(AgentTransactions,1,InterestAmount,102,JTemplate,JBatch,Loans."Loan Account",Loans."Disbursement Account No");
        if BalRemaining>0 then GenerateLoansJournal(AgentTransactions,0,BalRemaining,101,JTemplate,JBatch,Loans."Loan Account",Loans."Disbursement Account No");


        //Post Journal Lines.
        if PostJournal(JTemplate,JBatch) then begin

          Members.Get(Loans."Member No.");
          SendSms.SendSms(Sourcetype::Agency,Members."Mobile Phone No",StrSubstNo(TextSms,Members.Name,AgentTransactions.Amount,Loans."Loan No."),
                      Loans."Loan No.",Loans."Disbursement Account No",false);
          CommitAgentTransaction(AgentTransactions);
          exit(true);

        end else exit(false);
    end;

    local procedure GenerateLoansJournal(AgentTransactions: Record "Agent Transactions Two";TheTransType: Option Repayment,Interest;LoanAmount: Decimal;LineNo: Integer;UserTemplate: Text;UserBatch: Text;LoanAccount: Text;FosaACCNo: Text): Boolean
    var
        JournalLine: Record "Gen. Journal Line";
        GeneralSetUp: Record "General Set-Up";
        AgentApplications: Record "Agent Applications Two";
        AgentApplicationsTwo: Record "Agent Applications Two";
        TheTransType1: Option Repayment,Interest,Bills;
        objTempproductFactory: Record "Product Factory";
        objTempLoans: Record Loans;
    begin
        objTempLoans.Reset;
        objTempLoans.SetRange(objTempLoans."Loan No.",AgentTransactions."Loan No");
        if objTempLoans.FindFirst then
        
        LineNo:=LineNo+10000;
        
        JournalLine.Init;
        JournalLine."Line No.":=LineNo;
        JournalLine."Journal Batch Name":=UserBatch;
        JournalLine."Journal Template Name":=UserTemplate;
        JournalLine."Document No.":=AgentTransactions."Document No.";
        JournalLine."External Document No.":=AgentTransactions."Agent Code";
        JournalLine."Posting Date":=AgentTransactions."Document Date";
        JournalLine.Description:=Format(TheTransType);
        JournalLine."Account Type":=JournalLine."account type"::Credit;
        JournalLine."Account No.":=LoanAccount;
        JournalLine.Validate(JournalLine."Account No.");
        JournalLine."Bal. Account Type":=JournalLine."bal. account type"::"G/L Account";
        // JournalLine."Bal. Account No.":=AgentTransactions."Account No.";
        
        case TheTransType of
        Thetranstype::Interest: JournalLine."Transaction Type":=JournalLine."transaction type"::"Interest Paid";
        Thetranstype::Repayment : JournalLine."Transaction Type":=JournalLine."transaction type"::Repayment;
        end;
        
        JournalLine.Validate(JournalLine."Bal. Account No.");
        JournalLine."Loan No":=AgentTransactions."Loan No";
        JournalLine.Validate(JournalLine."Loan No");
        JournalLine.Amount:=-LoanAmount;
        JournalLine.Validate(JournalLine.Amount);
        JournalLine."Shortcut Dimension 1 Code":=objTempLoans."Global Dimension 1 Code";
        JournalLine."Shortcut Dimension 2 Code":=objTempLoans."Global Dimension 2 Code";
        JournalLine.Validate(JournalLine."Shortcut Dimension 1 Code");
        JournalLine.Validate(JournalLine."Shortcut Dimension 2 Code");
        if JournalLine.Amount<>0 then JournalLine.Insert;
        
        
        //debit
        LineNo:=LineNo+10000;
        
        JournalLine.Init;
        JournalLine."Line No.":=LineNo;
        JournalLine."Journal Batch Name":=UserBatch;
        JournalLine."Journal Template Name":=UserTemplate;
        JournalLine."Document No.":=AgentTransactions."Document No.";
        JournalLine."External Document No.":=AgentTransactions."Agent Code";
        JournalLine."Posting Date":=AgentTransactions."Document Date";
        /*JournalLine."Account Type":=JournalLine."Account Type"::Savings;
        JournalLine."Account No.":=AgentTransactions."Account No 2";
        JournalLine.VALIDATE(JournalLine."Account No.");*/
        AgentApplications.Reset;
        AgentApplications.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplications.SetRange("Internal Agent",true);
        if AgentApplications.FindFirst then begin
        JournalLine."Account Type":=JournalLine."account type"::"Bank Account";
        JournalLine."Account No.":=AgentApplications."Internal Float Account";
        JournalLine.Validate(JournalLine."Account No.");
        //MESSAGE('AM HERE 1');
        end else begin
        JournalLine."Account Type":=JournalLine."account type"::Savings;
        JournalLine."Account No.":=AgentTransactions."Account No 2";
        JournalLine.Validate(JournalLine."Account No.");
        //MESSAGE('AM HERE 2');
        end;
        JournalLine."Bal. Account Type":=JournalLine."bal. account type"::"G/L Account";
        //JournalLine."Bal. Account No.":=AgentTransactions."Account No 2";
        JournalLine.Description:=Format(TheTransType)+': '+AgentTransactions."Loan No";
        //JournalLine.VALIDATE(JournalLine."Bal. Account No.");
        JournalLine."Loan No":=AgentTransactions."Loan No";
        //JournalLine.VALIDATE(JournalLine."Loan No");
        JournalLine.Amount:=LoanAmount;
        JournalLine.Validate(JournalLine.Amount);
        JournalLine."Shortcut Dimension 1 Code":=objTempLoans."Global Dimension 1 Code";
        JournalLine."Shortcut Dimension 2 Code":=objTempLoans."Global Dimension 2 Code";
        JournalLine.Validate(JournalLine."Shortcut Dimension 1 Code");
        JournalLine.Validate(JournalLine."Shortcut Dimension 2 Code");
        if JournalLine.Amount<>0 then JournalLine.Insert;
        
        if LoanAmount <> 0 then begin //bills
        
          objTempLoans.Reset;
          objTempLoans.SetRange("Loan No.",AgentTransactions."Loan No");
          if objTempLoans.FindFirst then
            if objTempproductFactory.Get(objTempLoans."Loan Product Type") then
        
          LineNo:=LineNo+10000;
        
          JournalLine.Init;
          JournalLine."Line No.":=LineNo;
          JournalLine."Journal Batch Name":=UserBatch;
          JournalLine."Journal Template Name":=UserTemplate;
          JournalLine."Document No.":=AgentTransactions."Document No.";
          JournalLine."External Document No.":=AgentTransactions."Agent Code";
          JournalLine."Posting Date":=AgentTransactions."Document Date";
          JournalLine.Description:=Format(TheTransType);
          JournalLine."Account Type":=JournalLine."account type"::Credit;
          JournalLine."Account No.":=LoanAccount;
          JournalLine.Validate(JournalLine."Account No.");
          JournalLine."Bal. Account Type":=JournalLine."bal. account type"::"G/L Account";
        
          JournalLine."Transaction Type":=JournalLine."transaction type"::Bills;
        
          JournalLine.Validate(JournalLine."Bal. Account No.",objTempproductFactory."Bill Account Paid");
        
          JournalLine."Loan No":=AgentTransactions."Loan No";
          JournalLine.Validate(JournalLine."Loan No");
          JournalLine.Amount:=-LoanAmount;
          JournalLine.Validate(JournalLine.Amount);
          JournalLine."Shortcut Dimension 1 Code":=objTempLoans."Global Dimension 1 Code";
          JournalLine."Shortcut Dimension 2 Code":=objTempLoans."Global Dimension 2 Code";
          JournalLine.Validate(JournalLine."Shortcut Dimension 1 Code");
          JournalLine.Validate(JournalLine."Shortcut Dimension 2 Code");
          if JournalLine.Amount<>0 then JournalLine.Insert;
        
        end;
        
        
        //Charge.
        LineNo+=10000;
        JournalLine.Init;
        JournalLine."Line No.":=LineNo;
        JournalLine."Journal Template Name":=JTemplate;
        JournalLine."Journal Batch Name":=JBatch;
        JournalLine."Document No.":=AgentTransactions."Document No.";
        JournalLine."External Document No.":=AgentTransactions."Document No.";
        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
        JournalLine."Account Type":=JournalLine."account type"::Savings;
        JournalLine."Account No.":=FosaACCNo;//AgentTransactions."Account No.";
        JournalLine.Validate(JournalLine."Account No.");
        JournalLine."Posting Date":=AgentTransactions."Transaction Date";
        JournalLine.Description:=PadStr(AgentTransactions.Description + ' Fee ' ,50);
        JournalLine.Validate(JournalLine."Currency Code");
        JournalLine.Amount:=Totalcomm;
        JournalLine.Validate(JournalLine.Amount);
        JournalLine."Shortcut Dimension 1 Code":=objTempLoans."Global Dimension 1 Code";;
        JournalLine.Validate(JournalLine."Shortcut Dimension 1 Code");
        JournalLine."Shortcut Dimension 2 Code":=objTempLoans."Global Dimension 2 Code";
        JournalLine.Validate(JournalLine."Shortcut Dimension 2 Code");
        JournalLine."Bal. Account Type":=JournalLine."bal. account type"::"G/L Account";
        JournalLine."Bal. Account No.":='';
        JournalLine.Validate(JournalLine."Bal. Account No.");
        if JournalLine.Amount<>0 then JournalLine.Insert;
        
        //Excise Duty.
        LineNo+=10000;
        JournalLine.Init;
        JournalLine."Line No.":=LineNo;
        JournalLine."Journal Template Name":=JTemplate;
        JournalLine."Journal Batch Name":=JBatch;
        JournalLine."Document No.":=AgentTransactions."Document No.";
        JournalLine."External Document No.":=AgentTransactions."Document No.";
        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
        JournalLine."Account Type":=JournalLine."account type"::Savings;
        JournalLine."Account No.":=FosaACCNo;//AgentTransactions."Account No.";
        JournalLine.Validate(JournalLine."Account No.");
        JournalLine."Posting Date":=AgentTransactions."Transaction Date";
        JournalLine.Description:=PadStr('Excise Duty',50);
        JournalLine.Validate(JournalLine."Currency Code");
        JournalLine.Amount:=Totalcomm*(GeneralSetUp."Excise Duty (%)"/100);
        JournalLine.Validate(JournalLine.Amount);
        JournalLine."Shortcut Dimension 1 Code":=objTempLoans."Global Dimension 1 Code";
        JournalLine.Validate(JournalLine."Shortcut Dimension 1 Code");
        JournalLine."Shortcut Dimension 2 Code":=objTempLoans."Global Dimension 2 Code";
        JournalLine.Validate(JournalLine."Shortcut Dimension 2 Code");
        JournalLine."Bal. Account Type":=JournalLine."bal. account type"::"G/L Account";
        JournalLine."Bal. Account No.":=GeneralSetUp."Excise Duty G/L";
        JournalLine.Validate(JournalLine."Bal. Account No.");
        if JournalLine.Amount<>0 then JournalLine.Insert;
        
        
        //Agent Comm
        AgentApplicationsTwo.Reset;
        AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplicationsTwo.SetRange("Internal Agent",false);
        if AgentApplicationsTwo.FindFirst then begin
          LineNo+=10000;
          JournalLine.Init;
          JournalLine."Line No.":=LineNo;
          JournalLine."Journal Template Name":=JTemplate;
          JournalLine."Journal Batch Name":=JBatch;
          JournalLine."Document No.":=AgentTransactions."Document No.";
          JournalLine."External Document No.":=AgentTransactions."Document No.";
          JournalLine."Account Type":=JournalLine."account type"::Vendor;
          //JournalLine."Account Type":=JournalLine."Account Type"::Savings;
          JournalLine."Account No.":=AgentApplicationsTwo."Comm Account";//AgentTransactions."Account No 2"
          JournalLine.Validate(JournalLine."Account No.");
          JournalLine."Posting Date":=AgentTransactions."Transaction Date";
          JournalLine.Description:=PadStr('Agent Commission '+AgentTransactions.Description + ' by ' + FosaACCNo/*AgentTransactions."Account No." */,50);
          JournalLine.Validate(JournalLine."Currency Code");
          JournalLine.Amount:=Agentcomm*-1;
          JournalLine.Validate(JournalLine.Amount);
          JournalLine."Shortcut Dimension 1 Code":=objTempLoans."Global Dimension 1 Code";
          JournalLine.Validate(JournalLine."Shortcut Dimension 1 Code");
          JournalLine."Shortcut Dimension 2 Code":=objTempLoans."Global Dimension 2 Code";
          JournalLine.Validate(JournalLine."Shortcut Dimension 2 Code");
          JournalLine."Bal. Account Type":=JournalLine."bal. account type"::"G/L Account";
          JournalLine."Bal. Account No.":='';
          JournalLine.Validate(JournalLine."Bal. Account No.");
          if JournalLine.Amount<>0 then JournalLine.Insert;
        end;
        
        //Vendor Comm
        LineNo+=10000;
        JournalLine.Init;
        JournalLine."Line No.":=LineNo;
        JournalLine."Journal Template Name":=JTemplate;
        JournalLine."Journal Batch Name":=JBatch;
        JournalLine."Document No.":=AgentTransactions."Document No.";
        JournalLine."External Document No.":=AgentTransactions."Document No.";
        JournalLine."Account Type":=JournalLine."account type"::Vendor;
        JournalLine."Account No.":=VendorCommAcc;
        JournalLine.Validate(JournalLine."Account No.");
        JournalLine."Posting Date":=AgentTransactions."Transaction Date";
        JournalLine.Description:=PadStr('Vendor Commission '+AgentTransactions.Description + ' by ' + FosaACCNo/*AgentTransactions."Account No."*/ ,50);
        JournalLine.Validate(JournalLine."Currency Code");
        JournalLine.Amount:=Vendorcomm*-1;
        JournalLine.Validate(JournalLine.Amount);
        JournalLine."Shortcut Dimension 1 Code":=objTempLoans."Global Dimension 1 Code";
        JournalLine.Validate(JournalLine."Shortcut Dimension 1 Code");
        JournalLine."Shortcut Dimension 2 Code":=objTempLoans."Global Dimension 2 Code";
        JournalLine.Validate(JournalLine."Shortcut Dimension 2 Code");
        JournalLine."Bal. Account Type":=JournalLine."bal. account type"::"G/L Account";
        JournalLine."Bal. Account No.":='';
        JournalLine.Validate(JournalLine."Bal. Account No.");
        if JournalLine.Amount<>0 then JournalLine.Insert;
        
        
        //Sacco Comm
        LineNo+=10000;
        JournalLine.Init;
        JournalLine."Line No.":=LineNo;
        JournalLine."Journal Template Name":=JTemplate;
        JournalLine."Journal Batch Name":=JBatch;
        JournalLine."Document No.":=AgentTransactions."Document No.";
        JournalLine."External Document No.":=AgentTransactions."Document No.";
        JournalLine."Account Type":=JournalLine."account type"::"G/L Account";
        JournalLine."Account No.":=SaccoCommAcc;
        JournalLine.Validate(JournalLine."Account No.");
        JournalLine."Posting Date":=AgentTransactions."Transaction Date";
        JournalLine.Description:=PadStr('Sacco Commission '+AgentTransactions.Description + ' by ' + FosaACCNo/*AgentTransactions."Account No."*/ ,50);
        JournalLine.Validate(JournalLine."Currency Code");
        JournalLine.Amount:=SaccoComm*-1;
        JournalLine.Validate(JournalLine.Amount);
        JournalLine."Shortcut Dimension 1 Code":=objTempLoans."Global Dimension 1 Code";
        JournalLine.Validate(JournalLine."Shortcut Dimension 1 Code");
        JournalLine."Shortcut Dimension 2 Code":=objTempLoans."Global Dimension 2 Code";
        JournalLine.Validate(JournalLine."Shortcut Dimension 2 Code");
        JournalLine."Bal. Account Type":=JournalLine."bal. account type"::"G/L Account";
        JournalLine."Bal. Account No.":='';
        JournalLine.Validate(JournalLine."Bal. Account No.");
        if JournalLine.Amount<>0 then JournalLine.Insert;

    end;

    local procedure PostCashWithdrawal(AgentTransactions: Record "Agent Transactions Two";AgentApplications: Record "Agent Applications Two"): Boolean
    var
        LineNo: Integer;
        GenJournalLine: Record "Gen. Journal Line";
        GeneralSetUp: Record "General Set-Up";
        AgentApplicationsTwo: Record "Agent Applications Two";
        TariffDetails: Record "Tariff Details Two";
        TariffHeader: Record "Tariff Header";
        EXDUTYTOCHARGEINTERNAL: Decimal;
    begin
        GeneralSetUp.Get;
        LineNo:=LineNo+10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        /*GenJournalLine."Account Type":=GenJournalLine."Account Type"::"Bank Account";
        GenJournalLine."Account No.":=AgentTransactions."Account No 2";
        GenJournalLine.VALIDATE(GenJournalLine."Account No.");*/
        AgentApplicationsTwo.Reset;
        AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplicationsTwo.SetRange("Internal Agent",true);
        if AgentApplicationsTwo.FindFirst then begin
        GenJournalLine."Account Type":=GenJournalLine."account type"::"Bank Account";
        GenJournalLine."Account No.":=AgentApplicationsTwo."Internal Float Account";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        //MESSAGE('AM HERE 1');
        end else begin
        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
        GenJournalLine."Account No.":=AgentTransactions."Account No 2";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        //MESSAGE('AM HERE 2');
        end;
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Agent Code" ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=AgentTransactions.Amount*-1;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
        
        LineNo:=LineNo+10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
        GenJournalLine."Account No.":=AgentTransactions."Account No.";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=AgentTransactions.Amount;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
          // IF saccoAccount.GET(Account) THEN BEGIN
        if (SavingsAccounts."Product Type"='LENGO') or (SavingsAccounts."Product Type"='JD') then begin
        //ProductFactory
        if ProductFactory.Get(SavingsAccounts."Product Type") then begin
              if SavingsAccounts."Last Withdrawal Date"=0D then SavingsAccounts."Last Withdrawal Date":=20250101D; SavingsAccounts.Modify;
              if (CalcDate(ProductFactory."Withdrawal Interval",SavingsAccounts."Last Withdrawal Date")>Today) then
        //      MPESATRANS.Messages:='Withrawal can only happen after '+FORMAT(ProductFactory."Withdrawal Interval");//'Account No. ' + MPESATRANS."Account No." +' FORMAT(saccoAccount.Status);
        //        MPESATRANS."Needs Change":=TRUE;
        //        MPESATRANS.Posted:=FALSE;
        //        MPESATRANS.MODIFY;
        //        Response :=2;
                exit;
                // ERROR('Withrawal can only happen after %1',ProdF."Withdrawal Interval")
              end;
              end;
              end;
           end;
           //END;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
        
        //Charge.
        LineNo+=10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
        GenJournalLine."Account No.":=AgentTransactions."Account No.";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + 'Commission Fee ' ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        
        AgentApplicationsTwo.Reset;
        AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplicationsTwo.SetRange("Internal Agent",false);
        if AgentApplicationsTwo.FindFirst then begin
        GenJournalLine.Amount:=Totalcomm;
        end else
        GenJournalLine.Amount:=Totalcomm-Agentcomm;
        
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
        //INT
        EXDUTYTOCHARGEINTERNAL:=0;
        TariffHeader.Reset;
                            TariffHeader.SetRange(TariffHeader."Trans Type Agents",AgentTransactions."Transaction Type");
                            if TariffHeader.FindFirst then begin
        
        TariffDetails.Reset;
                                    TariffDetails.SetRange(TariffDetails.Code,TariffHeader.Code,TariffHeader.Code);
                                    TariffDetails.SetFilter(TariffDetails."Lower Limit",'<=%1',AgentTransactions.Amount);
                                    TariffDetails.SetFilter(TariffDetails."Upper Limit",'>=%1',AgentTransactions.Amount);
                                    if TariffDetails.FindFirst then begin
                                        if TariffDetails."Use Percent"=true then
                                          Agentcomm:=(TariffDetails.Percentage/100)*AgentTransactions.Amount
                                        else
                                        Agentcomm := TariffDetails."Agent Comm";
                                        SaccoComm := TariffDetails."Sacco Comm";
                                        Vendorcomm := TariffDetails."Vendor Comm";
                                        EXDUTYTOCHARGEINTERNAL:= TariffDetails."Charge Amount"-TariffDetails."Sacco Comm";
                                        Totalcomm:=SaccoComm+Vendorcomm+Agentcomm;
                                       // MESSAGE('%1 the total comm',Totalcomm);
                                    end;
                                    end;
                                    //INT
        //Excise Duty.
        LineNo+=10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
        GenJournalLine."Account No.":=AgentTransactions."Account No.";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr('Excise Duty',50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        AgentApplicationsTwo.Reset;
        AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplicationsTwo.SetRange("Internal Agent",true);
        if AgentApplicationsTwo.FindFirst then begin
        GenJournalLine.Amount:=EXDUTYTOCHARGEINTERNAL*(GeneralSetUp."Excise Duty (%)"/100);
        end;
        AgentApplicationsTwo.Reset;
        AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplicationsTwo.SetRange("Internal Agent",false);
        if AgentApplicationsTwo.FindFirst then begin
        GenJournalLine.Amount:=Totalcomm*(GeneralSetUp."Excise Duty (%)"/100);
        end;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":=GeneralSetUp."Excise Duty G/L";
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
        
        //Agent Comm
        AgentApplicationsTwo.Reset;
        AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplicationsTwo.SetRange("Internal Agent",false);
        if AgentApplicationsTwo.FindFirst then begin
            LineNo+=10000;
            GenJournalLine.Init;
            GenJournalLine."Line No.":=LineNo;
            GenJournalLine."Journal Template Name":=JTemplate;
            GenJournalLine."Journal Batch Name":=JBatch;
            GenJournalLine."Document No.":=AgentTransactions."Document No.";
            GenJournalLine."External Document No.":=AgentTransactions."Document No.";
            GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
            //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
            GenJournalLine."Account No.":=AgentApplicationsTwo."Comm Account"; //AgentTransactions."Account No 2";
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
            GenJournalLine.Description:=PadStr(AgentTransactions.Description + 'Commission by ' + AgentTransactions."Account No." ,50);
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            GenJournalLine.Amount:=Agentcomm*-1;
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Shortcut Dimension 1 Code":='';
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine."Shortcut Dimension 2 Code":='';
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
            GenJournalLine."Bal. Account No.":='';
            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
            if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
            if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
        end;
        
        //Vendor Comm
        LineNo+=10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
        GenJournalLine."Account No.":=VendorCommAcc;
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + 'Commission by ' + AgentTransactions."Account No." ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=Vendorcomm*-1;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
        
        //Sacco Comm
        LineNo+=10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        GenJournalLine."Account Type":=GenJournalLine."account type"::"G/L Account";
        GenJournalLine."Account No.":=SaccoCommAcc;
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + 'Commission by ' + AgentTransactions."Account No." ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=SaccoComm*-1;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
        //Post Journal Lines.
        SavingsAccounts."Last Withdrawal Date":=Today;
        SavingsAccounts.Modify;
        if PostJournal(JTemplate,JBatch) then begin
        CommitAgentTransaction(AgentTransactions);
        if (Totalcomm<>0) or (SaccoComm<>0) or (Agentcomm<>0) or (Vendorcomm<>0) then
           LogCommissions(AgentTransactions);
        exit(true);
        end else exit(false);

    end;

    local procedure PostCashDeposit(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        LineNo: Integer;
        GenJournalLine: Record "Gen. Journal Line";
        AgentApplications: Record "Agent Applications Two";
    begin
        //ERROR(FORMAT(Agentcomm));
        LineNo:=LineNo+10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
        GenJournalLine."Account No.":=AgentTransactions."Account No.";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Agent Code" ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=AgentTransactions.Amount*-1;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';

        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

        LineNo:=LineNo+10000;

        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        AgentApplications.Reset;
        AgentApplications.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplications.SetRange("Internal Agent",true);
        if AgentApplications.FindFirst then begin
        GenJournalLine."Account Type":=GenJournalLine."account type"::"Bank Account";
        GenJournalLine."Account No.":=AgentApplications."Internal Float Account";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        //MESSAGE('AM HERE 1');
        end else begin
        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
        GenJournalLine."Account No.":=AgentTransactions."Account No 2";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        //MESSAGE('AM HERE 2');
        end;
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=AgentTransactions.Amount;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

        //Charge.      //Charges from an external account
        LineNo+=10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
        GenJournalLine."Account Type":=GenJournalLine."account type"::"G/L Account";//GenJournalLine."Account Type"::Savings;
        GenJournalLine."Account No.":=GeneralSetUp."Agency Expense Account";//AgentTransactions."Account No.";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + 'Commission Fee ' ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        //GenJournalLine.Amount:=Totalcomm;

        AgentApplications.Reset;
        AgentApplications.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplications.SetRange("Internal Agent",false);
        if AgentApplications.FindFirst then begin
          GenJournalLine.Amount:=Totalcomm;//-Agentcomm;
        end else begin
          GenJournalLine.Amount:=Totalcomm;//-Agentcomm;
        end;

        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

        //Excise Duty.
        if ChargeExciseDuty then begin
            LineNo+=10000;
            GenJournalLine.Init;
            GenJournalLine."Line No.":=LineNo;
            GenJournalLine."Journal Template Name":=JTemplate;
            GenJournalLine."Journal Batch Name":=JBatch;
            GenJournalLine."Document No.":=AgentTransactions."Document No.";
            GenJournalLine."External Document No.":=AgentTransactions."Document No.";
            //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
            GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
            GenJournalLine."Account No.":=AgentTransactions."Account No.";
            GenJournalLine.Validate(GenJournalLine."Account No.");
            GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
            GenJournalLine.Description:=PadStr('Excise Duty',50);
            GenJournalLine.Validate(GenJournalLine."Currency Code");
            GenJournalLine.Amount:=Totalcomm*(GeneralSetUp."Excise Duty (%)"/100);
            GenJournalLine.Validate(GenJournalLine.Amount);
            GenJournalLine."Shortcut Dimension 1 Code":='';
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
            GenJournalLine."Shortcut Dimension 2 Code":='';
            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
            GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
            GenJournalLine."Bal. Account No.":=GeneralSetUp."Excise Duty G/L";
            GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
            if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
            if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
        end;
        //Agent Comm
        AgentApplications.Reset;
        AgentApplications.SetRange("Agent Code",AgentTransactions."Agent Code");
        AgentApplications.SetRange("Internal Agent",false);
        if AgentApplications.FindFirst then begin
          LineNo+=10000;
          GenJournalLine.Init;
          GenJournalLine."Line No.":=LineNo;
          GenJournalLine."Journal Template Name":=JTemplate;
          GenJournalLine."Journal Batch Name":=JBatch;
          GenJournalLine."Document No.":=AgentTransactions."Document No.";
          GenJournalLine."External Document No.":=AgentTransactions."Document No.";
          GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
          //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
          GenJournalLine."Account No.":=AgentComAcc;//AgentTransactions."Account No 2";
          GenJournalLine.Validate(GenJournalLine."Account No.");
          GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
          GenJournalLine.Description:=PadStr(AgentTransactions.Description + 'Commission by ' + AgentTransactions."Account No." ,50);
          GenJournalLine.Validate(GenJournalLine."Currency Code");
          GenJournalLine.Amount:=Agentcomm*-1;
          GenJournalLine.Validate(GenJournalLine.Amount);
          GenJournalLine."Shortcut Dimension 1 Code":='';
          GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
          GenJournalLine."Shortcut Dimension 2 Code":='';
          GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
          GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
          GenJournalLine."Bal. Account No.":='';
          GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
          if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
          if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
        end;
        //Vendor Comm
        LineNo+=10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
        GenJournalLine."Account No.":=VendorCommAcc;
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + 'Commission by ' + AgentTransactions."Account No." ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=Vendorcomm*-1;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

        //Sacco Comm
        LineNo+=10000;
        GenJournalLine.Init;
        GenJournalLine."Line No.":=LineNo;
        GenJournalLine."Journal Template Name":=JTemplate;
        GenJournalLine."Journal Batch Name":=JBatch;
        GenJournalLine."Document No.":=AgentTransactions."Document No.";
        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
        GenJournalLine."Account Type":=GenJournalLine."account type"::"G/L Account";
        GenJournalLine."Account No.":=SaccoCommAcc;
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
        GenJournalLine.Description:=PadStr(AgentTransactions.Description + 'Commission by ' + AgentTransactions."Account No." ,50);
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=SaccoComm*-1;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine."Shortcut Dimension 2 Code":='';
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":='';
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;


        //Post Journal Lines.
        if PostJournal(JTemplate,JBatch) then begin

        if (Totalcomm<>0) or (SaccoComm<>0) or (Agentcomm<>0) or (Vendorcomm<>0) then
          LogCommissions(AgentTransactions);
        CommitAgentTransaction(AgentTransactions);
        exit(true);

        end else exit(false);
    end;

    local procedure PostJournal(UserTemplate: Text;UserBatch: Text) JournalPosted: Boolean
    var
        GenJournalLine: Record "Gen. Journal Line";
    begin
        JournalPosted:=false;
        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name",UserTemplate);
        GenJournalLine.SetRange("Journal Batch Name",UserBatch);
        if GenJournalLine.FindFirst then begin
          Codeunit.Run(Codeunit::"Gen. Jnl.-Post New",GenJournalLine);
          JournalPosted:=true;
        end;
        exit(JournalPosted);
    end;

    local procedure CommitAgentTransaction(Agent_Transactions: Record "Agent Transactions Two")
    begin
        Agent_Transactions.Posted:=true;
        Agent_Transactions."Date Posted":=Today;
        Agent_Transactions."Time Posted":=Time;
        Agent_Transactions.Modify;
        Commit;
    end;

    local procedure PostMinistatement(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        LineNo: Integer;
        GenJournalLine: Record "Gen. Journal Line";
        GeneralSetUp: Record "General Set-Up";
        SavingsAccounts: Record "Savings Accounts";
        ProductType: Code[30];
        ProductFactory: Record "Product Factory";
        AgentApplicationsTwo: Record "Agent Applications Two";
    begin
        GeneralSetUp.Get;
        SavingsAccounts.Reset;
        SavingsAccounts.SetRange("No.",AgentTransactions."Account No.");
        if SavingsAccounts.FindFirst then begin
            ProductType:=SavingsAccounts."Product Type";
            ProductFactory.Reset;
            ProductFactory.SetRange("Product ID",ProductType);
            if ProductFactory.FindFirst then begin
                if (ProductFactory."Product Category"=ProductFactory."product category"::"Deposit Contribution") or
                (ProductFactory."Product Category"=ProductFactory."product category"::"Share Capital") then begin

                    //Charge.
                    LineNo+=10000;
                    GenJournalLine.Init;
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Journal Template Name":=JTemplate;
                    GenJournalLine."Journal Batch Name":=JBatch;
                    GenJournalLine."Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                    //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                    GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No.":=AgentTransactions."Alternative Account";//AgentTransactions."Account No.";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                    GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' Fee ' ,50);
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=Totalcomm;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":='';
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                    if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                    //Agent Comm
                    //Agent Comm
                AgentApplicationsTwo.Reset;
                AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
                AgentApplicationsTwo.SetRange("Internal Agent",false);
                if AgentApplicationsTwo.FindFirst then begin
                    LineNo+=10000;
                    GenJournalLine.Init;
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Journal Template Name":=JTemplate;
                    GenJournalLine."Journal Batch Name":=JBatch;
                    GenJournalLine."Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
                    //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                    GenJournalLine."Account No.":=AgentApplicationsTwo."Comm Account";//AgentComAcc; //AgentTransactions."Account No 2";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                    GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=Agentcomm*-1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":='';
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                    if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
                  end;
                    //Vendor Comm
                    LineNo+=10000;
                    GenJournalLine.Init;
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Journal Template Name":=JTemplate;
                    GenJournalLine."Journal Batch Name":=JBatch;
                    GenJournalLine."Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
                    GenJournalLine."Account No.":=VendorCommAcc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                    GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=Vendorcomm*-1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":='';
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                    if GenJournalLine.Amount<>0 then GenJournalLine.Insert;


                    //Sacco Comm
                    LineNo+=10000;
                    GenJournalLine.Init;
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Journal Template Name":=JTemplate;
                    GenJournalLine."Journal Batch Name":=JBatch;
                    GenJournalLine."Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."Account Type":=GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Account No.":=SaccoCommAcc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                    GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=SaccoComm*-1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":='';
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                    if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                    //Post Journal Lines.
                    if PostJournal(JTemplate,JBatch) then begin
                      CommitAgentTransaction(AgentTransactions);
                      if (Totalcomm<>0) or (SaccoComm<>0) or (Agentcomm<>0) or (Vendorcomm<>0) then
                          LogCommissions(AgentTransactions);
                      exit(true);
                    end else exit(false);

                end else begin//for product type

                        //Charge.
                        LineNo+=10000;
                        GenJournalLine.Init;
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Journal Template Name":=JTemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No.":=AgentTransactions."Account No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' Fee ' ,50);
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=Totalcomm;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":='';
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                        //Agent Comm
                    AgentApplicationsTwo.Reset;
                    AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
                    AgentApplicationsTwo.SetRange("Internal Agent",false);
                    if AgentApplicationsTwo.FindFirst then begin
                        LineNo+=10000;
                        GenJournalLine.Init;
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Journal Template Name":=JTemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
                        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
                        GenJournalLine."Account No.":=AgentComAcc; //AgentTransactions."Account No 2";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=Agentcomm*-1;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":='';
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
                      end;
                        //Vendor Comm
                        LineNo+=10000;
                        GenJournalLine.Init;
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Journal Template Name":=JTemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
                        GenJournalLine."Account No.":=VendorCommAcc;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=Vendorcomm*-1;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":='';
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                        //Sacco Comm
                        LineNo+=10000;
                        GenJournalLine.Init;
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Journal Template Name":=JTemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."Account Type":=GenJournalLine."account type"::"G/L Account";
                        GenJournalLine."Account No.":=SaccoCommAcc;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=SaccoComm*-1;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":='';
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                        //IF AgentTransactions.Amount >GeneralSetUp."Agency Balance Minimum Amt" THEN BEGIN
                          //Post Journal Lines.
                          if PostJournal(JTemplate,JBatch) then begin
                              CommitAgentTransaction(AgentTransactions);
                              if (Totalcomm<>0) or (SaccoComm<>0) or (Agentcomm<>0) or (Vendorcomm<>0) then
                                  LogCommissions(AgentTransactions);
                              exit(true);
                          end else exit(false);
                        //END ELSE EXIT(FALSE);
                end;
            end;
        end;
    end;

    local procedure PostMinistatementtwo(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        LineNo: Integer;
        GenJournalLine: Record "Gen. Journal Line";
        GeneralSetUp: Record "General Set-Up";
        SavingsAccounts: Record "Savings Accounts";
        ProductType: Code[30];
        ProductFactory: Record "Product Factory";
        AgentApplicationsTwo: Record "Agent Applications Two";
    begin
        GeneralSetUp.Get;
        SavingsAccounts.Reset;
        SavingsAccounts.SetRange("No.",AgentTransactions."Account No.");
        if SavingsAccounts.FindFirst then begin
            ProductType:=SavingsAccounts."Product Type";
            ProductFactory.Reset;
            ProductFactory.SetRange("Product ID",ProductType);
            if ProductFactory.FindFirst then begin
                if (ProductFactory."Product Category"=ProductFactory."product category"::"Deposit Contribution") or
                (ProductFactory."Product Category"=ProductFactory."product category"::"Share Capital") then begin

                    //Charge.
                    LineNo+=10000;
                    GenJournalLine.Init;
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Journal Template Name":=JTemplate;
                    GenJournalLine."Journal Batch Name":=JBatch;
                    GenJournalLine."Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                    //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                    GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No.":=AgentTransactions."Alternative Account";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                    GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' Fee ' ,50);
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=Totalcomm;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":='';
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                    if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                    //Agent Comm
                AgentApplicationsTwo.Reset;
                AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
                AgentApplicationsTwo.SetRange("Internal Agent",false);
                if AgentApplicationsTwo.FindFirst then begin
                    LineNo+=10000;
                    GenJournalLine.Init;
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Journal Template Name":=JTemplate;
                    GenJournalLine."Journal Batch Name":=JBatch;
                    GenJournalLine."Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
                    //GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                    GenJournalLine."Account No.":=AgentComAcc; //SaccoCommAcc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                    GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=Agentcomm*-1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":='';
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                    if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
                   end;
                    //Vendor Comm
                    LineNo+=10000;
                    GenJournalLine.Init;
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Journal Template Name":=JTemplate;
                    GenJournalLine."Journal Batch Name":=JBatch;
                    GenJournalLine."Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
                    GenJournalLine."Account No.":=VendorCommAcc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                    GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=Vendorcomm*-1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":='';
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                    if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                    //Sacco Comm
                    LineNo+=10000;
                    GenJournalLine.Init;
                    GenJournalLine."Line No.":=LineNo;
                    GenJournalLine."Journal Template Name":=JTemplate;
                    GenJournalLine."Journal Batch Name":=JBatch;
                    GenJournalLine."Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                    GenJournalLine."Account Type":=GenJournalLine."account type"::"G/L Account";
                    GenJournalLine."Account No.":=SaccoCommAcc;
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                    GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount:=SaccoComm*-1;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Shortcut Dimension 1 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine."Shortcut Dimension 2 Code":='';
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No.":='';
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                    if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                    //Post Journal Lines.
                    if PostJournal(JTemplate,JBatch) then begin
                        CommitAgentTransaction(AgentTransactions);
                        if (Totalcomm<>0) or (SaccoComm<>0) or (Agentcomm<>0) or (Vendorcomm<>0) then
                          LogCommissions(AgentTransactions);
                        exit(true);
                    end else exit(false);

                end else begin //else for product type
                        GeneralSetUp.Get;
                        //Charge.
                        LineNo+=10000;
                        GenJournalLine.Init;
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Journal Template Name":=JTemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::Vendor;
                        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No.":=AgentTransactions."Account No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' Fee ' ,50);
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=Totalcomm;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":='';
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                        //Agent Comm
                    AgentApplicationsTwo.Reset;
                    AgentApplicationsTwo.SetRange("Agent Code",AgentTransactions."Agent Code");
                    AgentApplicationsTwo.SetRange("Internal Agent",false);
                    if AgentApplicationsTwo.FindFirst then begin
                        LineNo+=10000;
                        GenJournalLine.Init;
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Journal Template Name":=JTemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
                        //GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                        GenJournalLine."Account No.":=AgentComAcc; //SaccoCommAcc;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=Agentcomm*-1;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":='';
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;
                      end;
                        //Vendor Comm
                        LineNo+=10000;
                        GenJournalLine.Init;
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Journal Template Name":=JTemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."Account Type":=GenJournalLine."account type"::Vendor;
                        GenJournalLine."Account No.":=VendorCommAcc;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=Vendorcomm*-1;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":='';
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                        //Sacco Comm
                        LineNo+=10000;
                        GenJournalLine.Init;
                        GenJournalLine."Line No.":=LineNo;
                        GenJournalLine."Journal Template Name":=JTemplate;
                        GenJournalLine."Journal Batch Name":=JBatch;
                        GenJournalLine."Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."External Document No.":=AgentTransactions."Document No.";
                        GenJournalLine."Account Type":=GenJournalLine."account type"::"G/L Account";
                        GenJournalLine."Account No.":=SaccoCommAcc;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date":=AgentTransactions."Transaction Date";
                        GenJournalLine.Description:=PadStr(AgentTransactions.Description + ' by ' + AgentTransactions."Account No." ,50);
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount:=SaccoComm*-1;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Shortcut Dimension 1 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code":='';
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                        GenJournalLine."Bal. Account No.":='';
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        if GenJournalLine."Shortcut Dimension 1 Code"='' then begin
         if  SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GenJournalLine."Shortcut Dimension 1 Code":=SavingsAccounts."Global Dimension 1 Code";
           GenJournalLine."Shortcut Dimension 2 Code":=SavingsAccounts."Global Dimension 2 Code";
           end;
           end;
                        if GenJournalLine.Amount<>0 then GenJournalLine.Insert;

                       // IF AgentTransactions.Amount >GeneralSetUp."Agency Balance Minimum Amt" THEN BEGIN
                          //Post Journal Lines.
                          if PostJournal(JTemplate,JBatch) then begin
                              CommitAgentTransaction(AgentTransactions);
                              if (Totalcomm<>0) or (SaccoComm<>0) or (Agentcomm<>0) or (Vendorcomm<>0) then
                                 LogCommissions(AgentTransactions);
                              exit(true);
                          end else exit(false);
                        //END ELSE EXIT(FALSE);
                end;
            end;
        end;
    end;

    local procedure AgencyTarrifs(AgentTransactionsTwo: Record "Agent Transactions Two")
    var
        AgentApp: Record "Agent Applications Two";
        GenBatches: Record "Gen. Journal Batch";
        GenJournalLine: Record "Gen. Journal Line";
        GenSetup: Record "General Set-Up";
        TariffHeader: Record "Tariff Header";
        TariffDetails: Record "Tariff Details Two";
    begin
        GeneralSetUp.Get;
        TariffHeader.Reset;
        TariffHeader.SetRange(TariffHeader."Trans Type Agents",AgentTransactionsTwo."Transaction Type");
        //MESSAGE('%1 the transaction type:' ,AgentTransactionsTwo."Transaction Type" );
        if TariffHeader.FindFirst then begin
        //  ChargeExciseDuty:=TariffHeader."Charge Excise Duty";
          VendorCommAcc:=GeneralSetUp."Vendor Commission Account";
          SaccoCommAcc:=GeneralSetUp."Sacco Comm G/L";
            TariffDetails.Reset;
            TariffDetails.SetRange(TariffDetails.Code,TariffHeader.Code,TariffHeader.Code);
            TariffDetails.SetFilter(TariffDetails."Lower Limit",'<=%1',AgentTransactionsTwo.Amount);
            TariffDetails.SetFilter(TariffDetails."Upper Limit",'>=%1',AgentTransactionsTwo.Amount);
            if TariffDetails.FindFirst then begin
              Agentcomm := TariffDetails."Agent Comm";
              SaccoComm := TariffDetails."Sacco Comm";
              Vendorcomm := TariffDetails."Vendor Comm";
              Totalcomm := TariffDetails."Charge Amount";
            end;
        end;

    end;

    local procedure "**************************"()
    begin
    end;


    procedure InitAgencyPostingNew(TheDocumentNo: Text): Boolean
    var
        AgentTransactions: Record "Agent Transactions Two";
        GenBatches: Record "Gen. Journal Batch";
        GenJournalLine: Record "Gen. Journal Line";
        GenSetup: Record "General Set-Up";
        AgentApp: Record "Agent Applications Two";
        TariffHeader: Record "Tariff Header";
        TariffDetails: Record "Tariff Details Two";
        txt_AgentTransactions: label 'Agent Transactions';
        SavingsAccounts: Record "Savings Accounts";
        Temp: Record "Banking User Template";
        TxtAtrasDesc: label '%1 by Agent %2';
    begin
        GenSetup.Get();
        
        GenSetup.TestField(GenSetup."Agency Posting Batch");
        GenSetup.TestField(GenSetup."Agency Posting Template");
        //GenSetup.TESTFIELD("Sacco Commission Account");
        //GenSetup.TESTFIELD("Vendor Commission Account");
        //GenSetup.TESTFIELD("Bill Account");
        JTemplate:=GenSetup."Agency Posting Template";
        JBatch:=GenSetup."Agency Posting Batch";
        
        
        /*Temp.GET(USERID);
        Temp.TESTFIELD("ATM Charges Journal Batch");
        Temp.TESTFIELD("ATM Charges Journal Template");
        
        JBatch:=Temp."ATM Charges Journal Batch";
        JTemplate:=Temp."ATM Charges Journal Template";
        */
        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name",JTemplate);
        GenJournalLine.SetRange("Journal Batch Name",JBatch);
        GenJournalLine.DeleteAll;
        
        AgentTransactions.Reset;
        AgentTransactions.SetRange("Document No.",TheDocumentNo);
        AgentTransactions.SetRange(AgentTransactions.Posted,false);
        //AgentTransactions.SETCURRENTKEY("Document No.");
        //AgentTransactions.SETASCENDING("Document No.",FALSE);
        if AgentTransactions.Find('-') then  begin
        InitializeVariables;
        AgentApp.Reset;
        AgentApp.SetRange("Agent Code",AgentTransactions."Agent Code");
        //AgentApp.SETRANGE("Internal Agent",FALSE);
        if AgentApp.FindFirst then begin
        
          AgentAccount:=AgentApp.Account;
          ThePostingOptionAccount := Thepostingoptionaccount::Savings;
          if AgentApp."Internal Agent" then begin
              AgentAccount := AgentApp."Internal Float Account";
              ThePostingOptionAccount := Thepostingoptionaccount::"Bank Account";
          end;
          AgentCommAcc:=AgentApp."Comm Account";
        
          AgentTransactionDescription:=PadStr(StrSubstNo(TxtAtrasDesc,AgentTransactions."Transaction Type",AgentTransactions."Agent Code"),50);
          //Get Transaction Charges
          if not AgentApp."Internal Agent" then begin
              TariffHeader.Reset;
              TariffHeader.SetRange("Trans Type Agents",AgentTransactions."Transaction Type");
              if TariffHeader.FindFirst then begin
        //      ChargeExciseDuty:=TariffHeader."Charge Excise Duty";
                SaccoCommAcc:=TariffHeader."Sacco Commission Account";
                VendorCommAcc:=TariffHeader."Vendor Commission Account";
                ExciseDutyAcc:=GenSetup."Excise Duty G/L";
                ExciseDutyPercentage:=GenSetup."Excise Duty (%)";
                ChargeExciseDuty := TariffHeader."Charge Excise Duty";
        
                TariffDetails.Reset;
                TariffDetails.SetRange(TariffDetails.Code,TariffHeader.Code,TariffHeader.Code);
                TariffDetails.SetFilter(TariffDetails."Lower Limit",'<=%1',AgentTransactions.Amount);
                TariffDetails.SetFilter(TariffDetails."Upper Limit",'>=%1',AgentTransactions.Amount);
                if TariffDetails.FindFirst then begin
                  Agentcomm := TariffDetails."Agent Comm";
                  SaccoComm := TariffDetails."Sacco Comm";
                  Vendorcomm := TariffDetails."Vendor Comm";
                  Totalcomm := TariffDetails."Charge Amount";
                end;
              end;
           end;
        end;
        
        
        // Get Global dimensions
        if SavingsAccounts.Get(AgentTransactions."Account No.") then begin
           GlobalDim1 := SavingsAccounts."Global Dimension 1 Code";
           GlobalDim2 := SavingsAccounts."Global Dimension 2 Code";
        end;
        
        case AgentTransactions."Transaction Type" of
        
          //Deposit Transaction.
          AgentTransactions."transaction type"::Deposit : exit(PostCashDeposit(AgentTransactions));
        
          //Withdrawal Transaction.
          AgentTransactions."transaction type"::Withdrawal : exit(PostCashWithdrawalNew(AgentTransactions));
        
          //Register New Member.
          AgentTransactions."transaction type"::MemberRegistration : exit(PostMemberRegistration(AgentTransactions));
        
          //Loan Repayment..
          AgentTransactions."transaction type"::LoanRepayment : exit(PostCreditReceipt(AgentTransactions));
        
          // Micro Schedule
          AgentTransactions."transaction type"::"Micro-Group" : exit(PostMicroGroup(AgentTransactions));
        
         // Bio Registration
          AgentTransactions."transaction type"::BioRegistration : exit(PostBioRegistration(AgentTransactions));
        
        // Loan Application
          AgentTransactions."transaction type"::LoanApplication : exit(PostLoanApplication(AgentTransactions));
        
          // Account Opening
          AgentTransactions."transaction type"::"Account-Opening" : exit(PostAccountOpening(AgentTransactions));
        
          // Account Transfer
          AgentTransactions."transaction type"::Transfer : exit(PostAccountTransfer(AgentTransactions));
        
          // Member activation, Ministatement
          //AgentTransactions."Transaction Type"::" MemberActivation"
          //AgentTransactions."Transaction Type"::Memberactivation,AgentTransactions."Transaction Type"::Ministatment: EXIT(TRUE);
        
          else exit(false);
        
        end;
        end;

    end;

    local procedure PostMemberRegistration(AgentTransactions: Record "Agent Transactions Two") Response: Boolean
    var
        MemberApplication: Record "Member Application";
        txt_Nationality: label 'KENYA';
        NOKApp: Record "Next of KIN Application";
        AgNOK: Record "Agent Next Of Kin Details";
        VirtualRegistrations: Record "Agency Virtual Registrations";
        AgentBiometricData: Record "Agent Biometric Data";
        AutoOpenSavingAccs: Record "Savings Account Registration";
        AgentApp: Record "Agent Applications Two";
        StringName: Text;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        NextofKIN: Record "Next of KIN Application";
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
    begin
        //IF VirtualRegistrations.GET(AgentTransactions."Id No") THEN;
        
        MemberApplication.Init;
        StringName:=AgentTransactions."Account Name";
        MemberApplication.Name:=AgentTransactions."Account Name";
        MemberApplication."First Name":=SplitThisString(StringName,' ');
        MemberApplication."Second Name":=SplitThisString(StringName,' ');
        MemberApplication."Last Name":=SplitThisString(StringName,' ')+' '+
        SplitThisString(StringName,' ');
        MemberApplication."Search Name":=AgentTransactions."Account Name";
        MemberApplication.Salutation:=AgentTransactions.Salutation;
        MemberApplication."Marital Status":=AgentTransactions."Marital Status";
        MemberApplication."Application Date":=AgentTransactions."Transaction Date";
        MemberApplication.Gender:=AgentTransactions.Gender;
        MemberApplication.Nationality:='KENYA';
        MemberApplication."ID No.":=AgentTransactions."Id No";
        MemberApplication."Phone No.":=AgentTransactions.Telephone;
        MemberApplication."Mobile Phone No":=AgentTransactions.Telephone;
        MemberApplication."Agent Code":=AgentTransactions."Agent Code";
        MemberApplication."Agent Doc No":=AgentTransactions."Document No.";
        MemberApplication."Date of Birth":=AgentTransactions."Date Of Birth";
        MemberApplication."Member Segment":='ORIGINAL';
        MemberApplication."Member Category":='A';
        //MemberApplication."Administrative Location":=AgentTransactions.Locality;
        //MemberApplication."Administrative Sub-Location":=AgentTransactions.Locality;
        //MemberApplication."Administrative Village":=AgentTransactions."Nearest Market";
        MemberApplication.Source:=MemberApplication.Source::Agency;
        if AgentBiometricData.Get(AgentTransactions."Id No") then
          begin
              AgentBiometricData.CalcFields(PassportPhoto,Signature);
              MemberApplication.Signature:=AgentBiometricData.Signature;
              MemberApplication.Picture:=AgentBiometricData.PassportPhoto;
        
            end;
        
        MemberApplication."Recruited by Type":=MemberApplication."recruited by type"::Others;
        MemberApplication."Recruited By":=AgentTransactions."Agent Code";
        if AgentApp.Get(AgentTransactions."Agent Code") then
            MemberApplication."Recruited By Name":=AgentApp.Name;
        MemberApplication."Branch Code":=AgentTransactions."Branch Code";
        MemberApplication."Responsibility Center":='BR-'+AgentTransactions."Branch Code";
        //MemberApplication."Read/Write":=MemberApplication."Read/Write"::Yes;
        //MemberApplication.VALIDATE("Self Employed",TRUE);
        MemberApplication."Nearest Land Mark":=Format(AgentTransactions.Latitude)+' x '+Format(AgentTransactions.Longitude);
        
        if MemberApplication.Insert(true) then begin
               //PostTrans.InitAgencyPosting(DocumentNo);
        
           AgNOK.Reset;
           AgNOK.SetRange("Document No",AgentTransactions."Document No.");
           if AgNOK.FindFirst then
             repeat
                   NOKApp.Init;
                   NOKApp."Account No" := MemberApplication."No.";
                   NOKApp.Name:=AgNOK."Next Of Kin Name";
                   NOKApp.Relationship := AgNOK."Next Of Kin RelationShip";
                   NOKApp.Telephone := AgNOK."Next Of Kin Phone";
                   NOKApp."ID No.":= AgNOK."Next Of Kin ID";
                   NOKApp.Insert;
              until AgNOK.Next = 0;
        
        
            /*AutoOpenSavingAccs.INIT;
            AutoOpenSavingAccs."No.":=MemberApplication."No.";
            AutoOpenSavingAccs.VALIDATE(AutoOpenSavingAccs."Product Type",'106');
            AutoOpenSavingAccs.INSERT;*/
        
            /*VarVariant := MemberApplication;
            IF CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) THEN
              CustomApprovals.OnSendDocForApproval(VarVariant);*/
        
            PostRegistrationAmount(AgentTransactions);
            LineNo+=50000;
            CommissionPostedFromAgentControlAccount:=true;
            PostCommissions(LineNo,AgentTransactions);
            CommitAgentTransaction(AgentTransactions);
        
          exit(true);
        
        end else exit(false);
        //end here

    end;

    local procedure PostRegistrationAmount(AgentTrans: Record "Agent Transactions Two")
    var
        LineNo: Integer;
        GeneralSetUp: Record "General Set-Up";
    begin
        if AgentTrans.Amount > 0 then begin
             GeneralSetUp.Get;
             GeneralSetUp.TestField("Agency Control Account");
             LineNo+=10000;
              JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::"G/L Account",AgentTrans."Document No.",AgentTransactionDescription,-AgentTrans.Amount
              ,GeneralSetUp."Agency Control Account",Today,ThePostingOptionAccount,AgentAccount,AgentTrans."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

             if Totalcomm<>0 then begin
                PostCommissions(LineNo,AgentTrans);
                if ChargeExciseDuty then
                  PostExciseDuty(LineNo,AgentTrans);
             end;

             //Post Journal Lines.
            PostJournal(JTemplate,JBatch)

         end;
    end;

    local procedure PostCreditReceiptNew(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        CreditAccounts: Record "Credit Accounts";
        BankingSetup: Record "Banking User Template";
        BankAccount: Record "Bank Account";
        Loans: Record Loans;
        GenJournalLine: Record "Gen. Journal Line";
        BalRemaining: Decimal;
        InterestAmount: Decimal;
        LineNo: Integer;
    begin
        //Get Loan.
        Loans.Reset;
        Loans.SetRange(Loans."Loan No.",AgentTransactions."Loan No");
        if Loans.FindFirst then Loans.CalcFields("Outstanding Interest","Outstanding Balance","Outstanding Bills");
        LineNo+=10000;
        JournalPosting.PostJournal(JTemplate,JBatch,LineNo,ThePostingOptionAccount,AgentTransactions."Document No.",AgentTransactionDescription,AgentTransactions.Amount
        ,AgentAccount,Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        BalRemaining := 0;
        BalRemaining := AgentTransactions.Amount - Totalcomm;
        ChargeFromExternalAmount:=true;
        if ChargeExciseDuty then BalRemaining -= Totalcomm*(ExciseDutyPercentage/100);

        if Totalcomm<>0 then begin
            PostCommissions(LineNo,AgentTransactions);
            if ChargeExciseDuty then
              PostExciseDuty(LineNo,AgentTransactions);
        end;

        //Payable Interest.
        InterestAmount:=Loans."Outstanding Interest";
        if InterestAmount>BalRemaining then
           InterestAmount:=BalRemaining;

        //Payable Balance.
        if InterestAmount > 0 then
           BalRemaining -= InterestAmount;

        if BalRemaining>Loans."Outstanding Balance" then begin
           if Loans."Outstanding Balance" > 0 then begin
              PostExcessDeposit(60000,AgentTransactions,BalRemaining-Loans."Outstanding Balance");
              BalRemaining:=Loans."Outstanding Balance";
           end else begin
              PostExcessDeposit(60000,AgentTransactions,BalRemaining);
              BalRemaining:=0;
           end;
        end;

        //Generate Journal Lines.
        if InterestAmount>0 then GenerateLoansJournal(AgentTransactions,1,InterestAmount,102,JTemplate,JBatch,Loans."Loan Account",Loans."Disbursement Account No");
        if BalRemaining>0 then
          begin
            GenerateLoansJournal(AgentTransactions,0,BalRemaining,101,JTemplate,JBatch,Loans."Loan Account",Loans."Disbursement Account No");
            if Loans."Outstanding Bills" > 0 then
                 PostBills(80000,AgentTransactions,BalRemaining,Loans."Loan Account");
          end;

        //Post Journal Lines.
        if PostJournal(JTemplate,JBatch) then begin

          CommitAgentTransaction(AgentTransactions);
          exit(true);

        end else exit(false);
    end;

    local procedure GenerateLoansJournalNew(AgentTransactions: Record "Agent Transactions Two";TheTransType: Option Repayment,"Interest ";LoanAmount: Decimal;LineNo: Integer;UserTemplate: Text;UserBatch: Text;LoanAccount: Text): Boolean
    var
        JournalLine: Record "Gen. Journal Line";
    begin
        if LoanAmount <> 0 then begin

          LoanTransactionType:=0;
          case TheTransType of
            Thetranstype::"Interest ": LoanTransactionType := Loantransactiontype::"Interest Paid";
            Thetranstype::Repayment: LoanTransactionType := Loantransactiontype::Repayment;
          end;

          LineNo+=10000;
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Credit,AgentTransactions."Document No.",AgentTransactionDescription,-LoanAmount
          ,LoanAccount,Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,LoanTransactionType,AgentTransactions."Loan No",'','',0,'',0);

        end;
    end;

    local procedure PostCashWithdrawalNew(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        LineNo: Integer;
        GenJournalLine: Record "Gen. Journal Line";
        GeneralSetUp: Record "General Set-Up";
    begin
        LineNo+=10000;
        if AgentTransactions.Amount <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",AgentTransactionDescription,AgentTransactions.Amount
          ,AgentTransactions."Account No.",Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        LineNo+=10000;
        if AgentTransactions.Amount <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,ThePostingOptionAccount,AgentTransactions."Document No.",AgentTransactionDescription,AgentTransactions.Amount*-1
          ,AgentAccount,Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        if Totalcomm<>0 then begin
           PostCommissions(LineNo,AgentTransactions);
           if ChargeExciseDuty then
              PostExciseDuty(LineNo,AgentTransactions);
        end;

        //Post Journal Lines.
        if PostJournal(JTemplate,JBatch) then begin

          CommitAgentTransaction(AgentTransactions);
          exit(true);

        end else exit(false);
    end;

    local procedure PostCashDepositNew(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        LineNo: Integer;
        GenJournalLine: Record "Gen. Journal Line";
    begin
        LineNo+=10000;
        if AgentTransactions.Amount <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",AgentTransactionDescription,AgentTransactions.Amount*-1
          ,AgentTransactions."Account No.",Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        LineNo+=10000;
        if AgentTransactions.Amount <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,ThePostingOptionAccount,AgentTransactions."Document No.",AgentTransactionDescription,AgentTransactions.Amount
          ,AgentAccount,Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        if Totalcomm<>0 then begin
           PostCommissions(LineNo,AgentTransactions);
           if ChargeExciseDuty then
              PostExciseDuty(LineNo,AgentTransactions);
        end;

        //Post Journal Lines.
        if PostJournal(JTemplate,JBatch) then begin

          CommitAgentTransaction(AgentTransactions);
          exit(true);

        end else exit(false);
    end;

    local procedure PostLoanApplication(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        NewLoanRec: Record Loans;
        Memb: Record Members;
        LoansProcess: Codeunit "Loans Process";
        CreditAccounts: Record "Credit Accounts";
        AcctNo: Code[20];
        ProdFac: Record "Product Factory";
        SavingsAccounts: Record "Savings Accounts";
        Amt: Decimal;
        LoanPostedSms: label 'Your %1 loan has been posted successfully';
    begin
        Memb.Reset;
        Memb.SetRange("ID No.",AgentTransactions."Id No");
        Memb.SetRange(Status,Memb.Status::Active);
        if Memb.FindFirst then;

        NewLoanRec.Reset;
        NewLoanRec.SetRange("Member No.",Memb."No.");
        NewLoanRec.SetRange(Posted,false);
        NewLoanRec.SetRange("Loan Product Type",AgentTransactions."Product Type");
        if NewLoanRec.FindFirst then
           NewLoanRec.DeleteAll;

        NewLoanRec.Init;
        if NewLoanRec.Insert(true) then begin
              NewLoanRec."Application Date" := AgentTransactions."Transaction Date";
              NewLoanRec.Validate("Member No.",Memb."No.");
              //NewLoanRec."Phone No":=AgentTransactions.Telephone;
              NewLoanRec."Global Dimension 1 Code":='FOSA';
              NewLoanRec."Global Dimension 2 Code":='00';
              NewLoanRec.Validate("Loan Product Type",AgentTransactions."Product Type");
              NewLoanRec."Requested Amount":=AgentTransactions.Amount;
              NewLoanRec."Approved Amount":=AgentTransactions.Amount;
              NewLoanRec."Recommended Amount":=AgentTransactions.Amount;
              NewLoanRec."Recovery Mode":=NewLoanRec."recovery mode"::Salary;
              ProdFac.Get(AgentTransactions."Product Type");
              AcctNo:=ProdFac."Account No. Prefix"+Memb."No."+ProdFac."Account No. Suffix";
              if not CreditAccounts.Get(AcctNo) then
                AcctNo := LoansProcess."CreateLoan Account"(Memb."No.",ProdFac."Product ID");
              NewLoanRec."Loan Account":=AcctNo;
              NewLoanRec.Status:=NewLoanRec.Status::Approved;
              NewLoanRec.Posted:=true;
              NewLoanRec."Disbursement Date":=Today;
              if NewLoanRec.Modify then begin
                  SavingsAccounts.Reset;
                  SavingsAccounts.SetRange("Member No.",Memb."No.");
                  SavingsAccounts.SetRange("Loan Disbursement Account",true);
                  if SavingsAccounts.FindFirst then
                    SavingsAccounts.TestField(Blocked,SavingsAccounts.Blocked::" ");

                  //Debit loan
                  LineNo+=10000;
                  JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Credit,AgentTransactions."Document No.",AgentTransactionDescription,AgentTransactions.Amount
                  ,AcctNo,Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",NewLoanRec."Global Dimension 1 Code",NewLoanRec."Global Dimension 2 Code",Loantransactiontype::Loan,NewLoanRec."Loan No.",'','',0,'',0);

                  // Credit savings;
                  LineNo+=10000;
                  JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",AgentTransactionDescription,-AgentTransactions.Amount
                  ,SavingsAccounts."No.",Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",NewLoanRec."Global Dimension 1 Code",NewLoanRec."Global Dimension 2 Code",0,'','','',0,'',0);

                  //Accrue Interest
                  Amt:=0;
                  LineNo:=LineNo+10000;
                  Amt:=AgentTransactions.Amount*(ProdFac."Interest Rate (Min.)"/12)*0.01*NewLoanRec.Installments;
                  JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Credit,AgentTransactions."Document No.",AgentTransactionDescription,Amt,AcctNo,Today,Optionsaccounts::"G/L Account",
                  ProdFac."Loan Interest Account [G/L]",AgentTransactions."Document No.",NewLoanRec."Global Dimension 1 Code",NewLoanRec."Global Dimension 2 Code",Loantransactiontype::"Interest Due",NewLoanRec."Loan No.",'','',0,'',0);

                  if PostJournal(JTemplate,JBatch) then begin
                    SendSms.SendSms(Smssource::AGENCY,Memb."Phone No.",StrSubstNo(LoanPostedSms,NewLoanRec."Loan Product Type Name"),'','',false);
                    CommitAgentTransaction(AgentTransactions);
                  end;
                  exit(true);


              end;
        end;
    end;

    local procedure PostJournalNew(UserTemplate: Text;UserBatch: Text) JournalPosted: Boolean
    var
        GenJournalLine: Record "Gen. Journal Line";
    begin
        JournalPosted:=false;
        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name",UserTemplate);
        GenJournalLine.SetRange("Journal Batch Name",UserBatch);
        if GenJournalLine.FindFirst then begin
          Codeunit.Run(Codeunit::"Gen. Jnl.-Post New",GenJournalLine);
          JournalPosted:=true;
        end;
        exit(JournalPosted);
    end;

    local procedure CommitAgentTransactionNew(Agent_Transactions: Record "Agent Transactions Two")
    begin
        Agent_Transactions.Posted:=true;
        Agent_Transactions."Date Posted":=Today;
        Agent_Transactions."Time Posted":=Time;
        Agent_Transactions.Modify;
        Commit;
    end;

    local procedure PostCommissions(LineNo: Integer;AgentTransactions: Record "Agent Transactions Two")
    var
        TextCharge: label ' Charges';
        TextComm: label ' Commissions';
        AccNo: Code[20];
    begin

        //Post charges
        if not ChargeFromExternalAmount and (Totalcomm <> 0) then begin
           GSetUp.Get;
           GSetUp.TestField("Agency Expense Account");
           LineNo:=LineNo+10000;
           OptionsAccounts := Optionsaccounts::Savings;
           AccNo := AgentTransactions."Account No.";
           if CommissionPostedFromAgentControlAccount then begin
             OptionsAccounts:=Optionsaccounts::"G/L Account";
             AccNo := GSetUp."Agency Expense Account";
          end;

          if Totalcomm <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",PadStr(AgentTransactions.Description + TextCharge ,50), Totalcomm
          ,AgentTransactions."Account No.",Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);
        end;

        //Post commissions
        //Agent Commission
        LineNo:=LineNo+10000;
        if Agentcomm <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",PadStr(AgentTransactions.Description + TextComm ,50), Agentcomm *-1
          ,AgentCommAcc,Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        //Vendor Commission
        LineNo:=LineNo+10000;
        if Vendorcomm <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Vendor,AgentTransactions."Document No.",PadStr(AgentTransactions.Description + TextComm ,50), Vendorcomm *-1
          ,VendorCommAcc,Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);


        //Sacco Commission
        LineNo+=10000;
        if SaccoComm <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::"G/L Account",AgentTransactions."Document No.",PadStr(AgentTransactions.Description + TextComm ,50), SaccoComm *-1
          ,SaccoCommAcc,Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        if (Totalcomm<>0) or (SaccoComm<>0) or (Agentcomm<>0) or (Vendorcomm<>0) then
           LogCommissions(AgentTransactions);
    end;

    local procedure PostExciseDuty(LineNo: Integer;AgentTransactions: Record "Agent Transactions Two")
    var
        TextExc: label 'Excise Duty';
        AccNo: Code[30];
    begin
        //Excise Duty.
        LineNo+=1000;
        if Totalcomm<>0 then begin
           if not ChargeFromExternalAmount then
            JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",PadStr(AgentTransactions.Description + TextExc ,50),Totalcomm*(ExciseDutyPercentage/100)
            ,AgentTransactions."Account No.",Today,Optionsaccounts::"G/L Account",ExciseDutyAcc,AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0)
           else
             JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::"G/L Account",AgentTransactions."Document No.",PadStr(AgentTransactions.Description + TextExc ,50),-Totalcomm*(ExciseDutyPercentage/100)
            ,ExciseDutyAcc,Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);
        end;
    end;

    local procedure PostExcessDeposit(LineNo: Integer;AgentTransactions: Record "Agent Transactions Two";ExcessDepositAmount: Decimal)
    var
        LoansData: Record Loans;
        SavAccounts: Record "Savings Accounts";
    begin
        if LoansData.Get(AgentTransactions."Loan No") then begin
           SavAccounts.Reset;
           SavAccounts.SetRange("Member No.",LoansData."Member No.");
           SavAccounts.SetRange("Product Category",SavAccounts."product category"::"Deposit Contribution");
           if SavAccounts.FindFirst then begin
            LineNo:=LineNo+10000;
            if ExcessDepositAmount <> 0 then
              JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",AgentTransactionDescription, ExcessDepositAmount *-1
              ,SavAccounts."No.",Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);
            end;
        end
    end;

    local procedure InitializeVariables()
    begin
        Agentcomm :=0;
        SaccoComm := 0;
        Vendorcomm := 0;
        Totalcomm := 0;
        AgentAccount:='';
        SaccoCommAcc:='';
        VendorCommAcc:='';
        AgentCommAcc:='';
        ExciseDutyAcc:='';
        ExciseDutyPercentage:=0;
        GlobalDim1:='';
        GlobalDim1:='';
        AgentTransactionDescription := '';
        ChargeExciseDuty:=false;
        ChargeFromExternalAmount:=false;
        CommissionPostedFromAgentControlAccount:=false;
    end;

    local procedure ValidateMemberRegistration(IdNo: Code[10])
    var
        Members: Record Members;
        TextErrorMem: label 'Member Id No Already Exists';
    begin
        Members.Reset;
        Members.SetRange("ID No.",IdNo);
        if Members.FindFirst then Error(TextErrorMem);
    end;

    local procedure PostBills(LineNo: Integer;AgentTransactions: Record "Agent Transactions Two";Amount: Decimal;LoanAccount: Code[20])
    var
        GeneralSetUp: Record "General Set-Up";
        LoansBills: Record Loans;
    begin
        LoansBills.Get(AgentTransactions."Loan No");
        if ProductFactory.Get(LoansBills."Loan Product Type") then begin
          //ProductFactory.TESTFIELD(ProductFactory."Billed Account");
          if Amount <> 0 then
            //JournalPosting.PostJournal(JTemplate,JBatch,LineNo,OptionsAccounts::Credit,AgentTransactions."Document No.",AgentTransactionDescription,
          //-Amount,LoanAccount,TODAY,OptionsAccounts::"G/L Account",ProductFactory."Billed Account",AgentTransactions."Document No.",GlobalDim1,GlobalDim2,LoanTransactionType::Bills,AgentTransactions."Loan No",'','',0,'',0);
        ;end;
    end;

    local procedure PostMicroGroup(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        LineNo: Integer;
        AgentApp: Record "Agent Applications Two";
        AgentGroupSchedule: Record "Agent Group Schedule";
    begin
        LineNo+=10000;
        AgentApp.Get(AgentTransactions."Agent Code");
        AgentApp.TestField("Internal Float Account");
        AgentGroupSchedule.Get(AgentTransactions."Document No.");
        if AgentGroupSchedule."Total Group Paid Amount" <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",AgentTransactionDescription,AgentGroupSchedule."Total Group Paid Amount"
          ,AgentTransactions."Account No.",Today,Optionsaccounts::"Bank Account",AgentApp."Internal Float Account",AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        if Totalcomm<>0 then begin
           PostCommissions(LineNo,AgentTransactions);
           if ChargeExciseDuty then
              PostExciseDuty(LineNo,AgentTransactions);
        end;

        //Post Journal Lines.
        if PostJournal(JTemplate,JBatch) then begin

          CommitAgentTransaction(AgentTransactions);
          exit(true);

        end else exit(false);
    end;

    local procedure PostBioRegistration(AgentTrans: Record "Agent Transactions Two"): Boolean
    var
        ImageData: Record "Image Data";
        AgentBiometricData: Record "Agent Biometric Data";
        ImageDataRecExists: Boolean;
        Member: Record Members;
    begin
        if not AgentBiometricData.Get(AgentTrans."Id No") then exit(false);

        Member.Reset;
        Member.SetRange("ID No.",AgentTrans."Id No");
        if not Member.FindFirst then exit(false);

        ImageDataRecExists := true;
        ImageData.Reset;
        ImageData.SetRange("Member No",Member."No.");
        if not ImageData.FindFirst then begin
          ImageDataRecExists := false;
          ImageData.Init;
          ImageData."Member No":=Member."No.";
          ImageData."ID Number":=Member."ID No.";
        end;


        AgentBiometricData.CalcFields(FingerOne,FingerTwo,FingerThree,FingerFour);
        ImageData.FingerOne:=AgentBiometricData.FingerOne;
        ImageData.FingerTwo:=AgentBiometricData.FingerTwo;
        ImageData.FingerThree:=AgentBiometricData.FingerThree;
        ImageData.FingerFour := AgentBiometricData.FingerFour;

        if ImageDataRecExists then
           ImageData.Modify
        else
           ImageData.Insert;

        Member."BSS Registered":=true;
        Member.Modify;

        CommitAgentTransaction(AgentTrans);

        exit(true);
    end;

    local procedure PostAccountOpening(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        SacAccApp: Record "Savings Account Application";
        Memb: Record Members;
        RegProcess: Codeunit "Registration Process";
    begin
        Memb.Reset;
        Memb.SetRange("ID No.",AgentTransactions."Id No");
        Memb.SetRange(Status,Memb.Status::Active);
        Memb.FindFirst;
        
        SacAccApp.Init;
        if SacAccApp.Insert(true) then begin
            SacAccApp.Validate("Member No.",Memb."No.");
            SacAccApp.Validate("Product Type",AgentTransactions."Product Type");
            SacAccApp."Agent Code":=AgentTransactions."Agent Code";
            SacAccApp."Agent Doc No":=AgentTransactions."Document No.";
            SacAccApp."Created By Agent":=true;
            SacAccApp.Status:=SacAccApp.Status::Created;
            SacAccApp."Created By Agent":=true;
            SacAccApp."Created By":=UserId;
           /* IF SacAccApp."Product Category"=SacAccApp."Product Category"::"Micro Credit Deposits" THEN
               BEGIN
                   IF AgentTransactions."Group Code" <> '' THEN
                     SacAccApp.VALIDATE("Group Account No",AgentTransactions."Group Code");
               END;*/
           /* IF SacAccApp."Product Category"=SacAccApp."Product Category"::"Junior Savings" THEN
              BEGIN
        
                   SacAccApp."Junior Account Name":=AgentTransactions."Junior Acc Name";
                   SacAccApp."Junior Date of Birth":=AgentTransactions."Junior Acc Date Of Birth";
                END;*/
              //SacAccApp.VALIDATE("Group Account No",AgentTransactions.gr
        
            RegProcess.AccountRegistration(SacAccApp);
        
        
            /*VarVariant := SacAccApp;
            IF CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) THEN
               CustomApprovals.OnSendDocForApproval(VarVariant);*/
            CommitAgentTransaction(AgentTransactions);
            exit(true);
        end;

    end;

    local procedure PostAccountTransfer(AgentTransactions: Record "Agent Transactions Two"): Boolean
    var
        SavingsAccounts: Record "Savings Accounts";
        Memb: Record Members;
    begin
        LineNo+=10000;
        if AgentTransactions.Amount <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",AgentTransactionDescription,AgentTransactions.Amount
          ,AgentTransactions."Account No.",Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        LineNo+=10000;
        if AgentTransactions.Amount <> 0 then
          JournalPosting.PostJournal(JTemplate,JBatch,LineNo,Optionsaccounts::Savings,AgentTransactions."Document No.",AgentTransactionDescription,-AgentTransactions.Amount
          ,AgentTransactions."Destination Account No",Today,Optionsaccounts::"G/L Account",'',AgentTransactions."Document No.",GlobalDim1,GlobalDim2,0,'','','',0,'',0);

        if Totalcomm<>0 then begin
           PostCommissions(LineNo,AgentTransactions);
           if ChargeExciseDuty then
              PostExciseDuty(LineNo,AgentTransactions);
        end;

        //Post Journal Lines.
        if PostJournal(JTemplate,JBatch) then begin

          CommitAgentTransaction(AgentTransactions);
          exit(true);

        end;
    end;


    procedure SplitThisString(var Text: Text[100];Separator: Text[1]) Token: Text[100]
    var
        Pos: Integer;
    begin
        Pos := StrPos(Text,Separator);

        if Pos > 0 then begin
          Token := CopyStr(Text,1,Pos-1);
          if Pos+1 <= StrLen(Text) then
            Text := CopyStr(Text,Pos+1)
          else
            Text := '';
        end else begin
          Token := Text;
          Text := '';
        end;
    end;

    local procedure LogCommissions(ATrans: Record "Agent Transactions Two")
    var
        AgentTransactionsCharged: Record "Agent Transactions Charged";
    begin
        AgentTransactionsCharged.Init;
        AgentTransactionsCharged."Document No":=ATrans."Document No.";
        AgentTransactionsCharged."Total Commission":=Totalcomm;
        AgentTransactionsCharged."Sacco Commission":=SaccoComm;
        AgentTransactionsCharged."Vendor Commission":=Vendorcomm;
        AgentTransactionsCharged."Agent Comission":=Agentcomm;
        AgentTransactionsCharged."Date Logged":=ATrans."Transaction Date";
        AgentTransactionsCharged."Time Logged":=Dt2Time(ATrans."Transaction Time");
        AgentTransactionsCharged.Insert;
    end;
}
