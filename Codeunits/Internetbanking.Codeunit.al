#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532024 Internetbanking
{

    trigger OnRun()
    begin
        //MESSAGE(FORMAT(CreateToken('29379930','667925218','test','12345')));
    end;

    var
        Charges: Record "Transaction Charges";
        filename: Text[100];
        OnlineUsers: Record "Online Users New";
        MemberCardExisting: Record Members;
        MemberCard: Record Members;
        LoanCard: Record Loans;
        ProductType: Record "Product Factory";
        ReturnCode: Code[10];
        ReturnDecimal: Decimal;
        ReturnInt: Integer;
        ReturnBoolean: Boolean;
        ReturnDateTime: DateTime;
        ReturnDate: Date;
        ReturnList: Text;
        ImageData: Record "Image Data";
        CreditAccounts: Record "Credit Accounts";
        SavingsAccounts: Record "Savings Accounts";
        SavingsAccount: Record "Savings Accounts";
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        CreditLedgerEntry: Record "Credit Ledger Entry";
        smtpSetup: Record "SMS Setup";
        smtpMail: Codeunit "Email Message";
        EMAIL: Codeunit Email;
        FILEFOLDER: label 'E:\webbanking\Reports\';
        AuditTrailCard: Record "Audit Trail New";
        TokensCard: Record "Online Tokens New";
        SpecialRequestCard: Record "Online Special Requests";
        SMSCard: Record "M-SACCO SMS Messages";
        OnlineLoansCard: Record "Online Loans Application New";
        OnlineGuarantors: Record "Online Loan Guarantors New";
        NewApplicationNumber: Integer;
        MiniBalance: Decimal;
        MsaccoServices: Record "M-SACCO Other Services";
        RepaymentAmount: Decimal;
        InterestRepaymentAmount: Decimal;
        LoanOutstanding: Decimal;
        Interest: Decimal;
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        POSTJOURNAL: Codeunit "Journal Posting";
        OptionsAccounts: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        OptionTransactionTypes: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        OptionSMS: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit","Chq Book",Internetbanking;
        Documentno: Code[10];
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        MpesaApplications: Record "M-SACCO Applications";
        MpesaAppD: Record "M-SACCO Application Details";
        MemberApplications: Record "Member Application";
        MemberApplication: Record "Member Application";
        ATMApplications: Record "ATM Applications";
        ChequeBookCard: Record "Cheque Book Application";
        HREmployees: Record "HR Employees";
        PRSalaryCard: Record "PR Salary Card";
        PREmployeeP9: Record "PR Employee P9 Info";
        PRPayrollPeriods: Record "PR Payroll Periods";
        MemberCardChanges: Record "Reactivate/Deactivate Header";
        SendSmsToMember: Codeunit SendSms;
        CompanyInformation: Record "Company Information";
        AccountChargesSetup: Record "M-SACCO Account Setup";
        OnlineTransactions: Record "Online Transactions New";
        ATMCardTypes: Record "ATM Card Types";
        ChequeSetUp: Record "Cheque Set Up";
        StandingOrderControl: Record "Standing Order Control";
        StandingOrderHeader: Record "Standing Order Header";
        StandingOrderHeaderExisting: Record "Standing Order Header";
        StandingOrderLinesExisting: Record "Standing Order Lines";
        StandingOrderLines: Record "Standing Order Lines";
        BankingNoSetup: Record "Banking No Setup";
        CreditNosSeries: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        RecordLink: Record "Record Link";
        BondCardPrevious: Record Bond;
        BondCard: Record Bond;
        BondSetup: Record "Bond Setup";
        BondCompany: Record "Bond Company";
        BondSecurity: Record "Bond Security";
        BondTypes: Option " ","Bid-Bond","Perfomance Bond";
        SaccoBranches: Record "Dimension Value";
        DividendInstructionsCardExisting: Record "Dividend Instructions - Member";
        DividendInstructionsCard: Record "Dividend Instructions - Member";
        DividendsProgressionCard: Record "Dividend Progression";
        ATMLinkingStatistics: Record "ATM Linking  Statistics";
        ATMTransactions: Record "ATM Transactions";
        MemberChanges: Record "Reactivate/Deactivate Header";
        ATMApplicationsExisting: Record "ATM Applications";
        ChequeApplicationExisting: Record "Cheque Book Application";
        OnlineUsersExisting: Record "Online Users New";
        Dateformula1: DateFormula;
        Dateformula2: DateFormula;
        CheckOffHeader: Record "Checkoff Header";
        CheckOffHeaderExisting: Record "Checkoff Header";
        SalaryHeader: Record "Salary Header";
        SalaryLines: Record "Salary Lines";
        SalalryHeaderExisting: Record "Salary Header";
        SalaryBuffer: Record "Rejection Reason";
        SalaryBufferExisting: Record "Rejection Reason";
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        BankIntegrationTransactions: Record "Recovery Lines";
        CoopBank: label '37';
        FamilyBank: label '82';
        BankIntegrationTransactionsExisting: Record "Recovery Lines";
        DividendProgression: Record "Dividend Progression";


    procedure SendSms(Source: Text; Recipient: Text; SmsMessage: Text): Boolean
    begin
        //OptionSMS::"ATM Collection"
        SendSmsToMember.SendSms(Optionsms::Internetbanking, Recipient, SmsMessage, '', '', false);
    end;


    procedure SendEmail(ToEmail: Text; EmailSubject: Text; EmailBody: Text)
    begin
        if ToEmail <> '' then begin
            CompanyInformation.Get;
            smtpSetup.Get;
            smtpMail.Create(CompanyInformation."E-Mail", ToEmail, EmailSubject, true, true);
            //smtpMail.AppendToBody('************DO NOT REPLY*************');
            smtpMail.AppendToBody('<br><br>');
            smtpMail.AppendToBody('Dear Sir/Madam');
            smtpMail.AppendToBody('<br><br>');
            smtpMail.AppendToBody(EmailBody);
            smtpMail.AppendToBody('<br><br>');
            smtpMail.AppendToBody('<a href="http://members.lainishasacco.co.ke" target=_blank> Lainisha SACCO Internetbanking </a>');
            smtpMail.AppendToBody('<br><br>');
            smtpMail.AppendToBody('Thanks & Regards');
            smtpMail.AppendToBody('<br><br>');
            smtpMail.AppendToBody('<HR>');
            smtpMail.AppendToBody('This is a system generated mail. For any complains/ compliments kindly  reply to this email ID or call ' + CompanyInformation."Phone No." + '.');
            EMAIL.Send(smtpMail, Enum::"Email Scenario"::Default);

        end;
    end;

    local procedure SendApproval(ariant: Variant)
    begin
        VarVariant := ariant; //Rec;
        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
            CustomApprovals.OnSendDocForApproval(VarVariant);
    end;


    procedure AuditTrail(idNo: Text; TextDesc: Text[250])
    begin
        AuditTrailCard.Reset;
        if AuditTrailCard.FindLast then
            NewApplicationNumber := AuditTrailCard.No + 1
        else
            NewApplicationNumber := 1;
        AuditTrailCard.No := NewApplicationNumber;

        AuditTrailCard.User := idNo;
        AuditTrailCard.Description := TextDesc;
        AuditTrailCard.Date := CurrentDatetime;
        AuditTrailCard.Insert;
    end;

    local procedure ChargeTransfer(): Decimal
    begin
        ReturnDecimal := 0;
        Charges.Reset;
        Charges.SetRange(Charges."Transaction Type", 'TRANSFER');
        if Charges.Find('-') then begin
            Charges.TestField(Charges."G/L Account");
            ReturnDecimal := Charges."Charge Amount";
            //  MPesaChargesAccount:=Charges."G/L Account";
        end;
        exit(ReturnDecimal);
    end;

    local procedure GetChargeAccount(): Text
    begin
        ReturnList := '0';
        Charges.Reset;
        Charges.SetRange(Charges."Transaction Type", 'TRANSFER');
        if Charges.Find('-') then begin
            Charges.TestField(Charges."G/L Account");
            // MPesaCharges:=Charges."Charge Amount";
            ReturnList := Charges."G/L Account";
        end;
        exit(ReturnList);
    end;


    procedure BlockAccount(MemberNo: Text[100]): Boolean
    begin
        ReturnBoolean := false;
        OnlineUsers.Reset;
        OnlineUsers.SetRange(OnlineUsers."ID Number", MemberNo);
        if OnlineUsers.Find('-') then begin
            OnlineUsers.Blocked := true;
            OnlineUsers."Date Created" := CurrentDatetime;
            OnlineUsers."Last Login" := CurrentDatetime;
            OnlineUsers.Modify;
            ReturnBoolean := true;
        end;
        exit(ReturnBoolean);
    end;


    procedure GeneratePayslip(idNo: Text; PeriodName: Text): Text[100]
    begin
        filename := FILEFOLDER + idNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        // Erase(filename);

        HREmployees.Reset;
        Evaluate(ReturnInt, idNo);

        HREmployees.SetRange(HREmployees."ID Number", ReturnInt);

        if HREmployees.Find('-') then begin

            PRPayrollPeriods.Reset;
            PRPayrollPeriods.SetRange("Period Name", PeriodName);
            if PRPayrollPeriods.Find('-') then begin
                PRSalaryCard.Reset;
                PRSalaryCard.SetRange(PRSalaryCard."Employee Code", HREmployees."No.");
                PRSalaryCard.SetRange(PRSalaryCard."Period Filter", PRPayrollPeriods."Date Opened");
                if PRSalaryCard.Find('-') then begin
                    //TODO RECREF.GET(PRSalaryCard);
                    Report.SaveAs(Report::"PR Individual Payslip", '', ReportFormat::Pdf, OUTSTREAM, RECREF);
                    //TODO  Report.SaveAsPdf(Report::"PR Individual Payslip", filename, PRSalaryCard);
                end;
            end;
        end;
        exit(filename);
    end;


    procedure GenerateP9(idNo: Text; From: Integer): Text[100]
    begin
        filename := FILEFOLDER + idNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        //Erase(filename);

        HREmployees.Reset;
        Evaluate(ReturnInt, idNo);
        Message(Format(ReturnInt));
        HREmployees.SetRange(HREmployees."ID Number", ReturnInt);

        if HREmployees.Find('-') then begin
            PREmployeeP9.SetRange(PREmployeeP9."Employee Code", HREmployees."No.");
            PREmployeeP9.SetRange("Period Year", From);
            if PREmployeeP9.Find('-') then begin
                Report.SaveAs(Report::P9, '', ReportFormat::Pdf, VarVariant);
            end;
        end;

        exit(filename);
    end;


    procedure GenerateCounterStatement(IdNo: Text; MemberNo: Text): Text[100]
    begin
        filename := FILEFOLDER + IdNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        //Erase(filename);
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);

        if MemberCard.Find('-') then
            // REPORT.SAVEASPDF(REPORT::"Counter Service Statement-Comb",filename,MemberCard);

            exit(filename);
    end;


    procedure GenerateAccountStatement(IdNo: Text; MemberNo: Text; AccountNo: Text; "Start Date": Date; "End Date": Date): Text[100]
    begin
        filename := FILEFOLDER + IdNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        //Erase(filename);
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);

        if MemberCard.Find('-') then begin
            SavingsAccount.Reset;
            SavingsAccount.SetRange(SavingsAccount."No.", AccountNo);
            ///SavingsAccount.SETRANGE(SavingsAccount."Member No.",MemberNo);
            SavingsAccount.SetRange(SavingsAccount."Date Filter", "Start Date", "End Date");


            if SavingsAccount.Find('-') then begin
                RECREF.GetTable(SavingsAccount);
                Report.SaveAs(Report::"Savings Statement", '', ReportFormat::Pdf, OUTSTREAM, RECREF);
            end;
        end;
        exit(filename);
    end;


    procedure GenerateStatement(IdNo: Text; MemberNo: Text; "Start Date": Date; "End Date": Date): Text[100]
    begin
        filename := FILEFOLDER + IdNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        // Erase(filename);
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        //MemberCard.SETRANGE(MemberCard."Date Filter",20140101D,20150909D);
        if MemberCard.Find('-') then begin
            //TEST1
            Report.SaveAs(Report::"Member Statement", '', ReportFormat::Pdf, VarVariant);
        end;
        exit(filename);
    end;


    procedure GeneratDividendsSlip(IdNo: Text[100]; MemberNo: Text[100]): Text[100]
    begin

        filename := FILEFOLDER + IdNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        //Erase(filename);
        DividendProgression.Reset;
        DividendProgression.SetRange("Member No", MemberNo);

        //MemberCard.SETRANGE(MemberCard."Date Filter",20140101D,20150909D);
        if DividendProgression.Find('-') then begin
            Report.SaveAs(Report::"Dividend Slip", '', ReportFormat::PDF, VarVariant);
        end;
        exit(filename);
    end;


    procedure GenerateLoansRegister(IdNo: Text; MemberNo: Text[100]): Text[100]
    begin
        filename := FILEFOLDER + IdNo;
        //filename :=WEBREPORTS+filenameFromApp;
        filename += '.pdf';
        //TODO if Exists(filename) then
        // Erase(filename);

        LoanCard.Reset;
        LoanCard.SetRange(LoanCard."Member No.", MemberNo);
        if LoanCard.Find('-') then begin
            Report.SaveAs(Report::"Loan Register", '', ReportFormat::PDF, VarVariant);
        end;
        exit(filename);
    end;


    procedure GenerateLoansGuaranteed(IdNo: Text[100]; MemberNo: Text[100]): Text[100]
    begin
        filename := FILEFOLDER + IdNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        //Erase(filename);
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);

        //MemberCard.SETRANGE(MemberCard."Date Filter",20140101D,20150909D);
        if MemberCard.Find('-') then begin
            Report.SaveAs(Report::"Loan Guaranteed", '', ReportFormat::PDF, VarVariant);
        end;
        exit(filename);
    end;


    procedure GenerateLoansGuarantors(IdNo: Text[100]; BosaNo: Text[100]): Text[100]
    begin
        filename := FILEFOLDER + IdNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        // Erase(filename);
        CreditAccounts.Reset;
        CreditAccounts.SetRange(CreditAccounts."Member No.", BosaNo);
        //MemberCard.SETRANGE(MemberCard."Date Filter",20140101D,20150909D);
        if CreditAccounts.Find('-') then begin
            Report.SaveAs(Report::"Loan Guarators Reports", '', ReportFormat::PDF, VarVariant);
        end;
        exit(filename);
    end;


    procedure GenerateLoansStatement(IdNo: Text[100]; MemberNo: Text[100]; LoanNo: Text): Text[100]
    begin
        filename := FILEFOLDER + IdNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        //Erase(filename);

        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);

        //MemberCard.SETRANGE(MemberCard."Date Filter",20140101D,20150909D);
        if MemberCard.Find('-') then begin
            CreditAccounts.Reset;
            LoanCard.Get(LoanNo);
            CreditAccounts.SetRange("Member No.", MemberNo);
            CreditAccounts.SetRange("No.", LoanCard."Loan Account");
            if CreditAccounts.Find('-') then begin
                Report.SaveAs(Report::"Credit Statement", '', ReportFormat::Pdf, VarVariant);
            end;
        end;
        exit(filename);
    end;


    procedure GenerateDividendStatement(IdNo: Text[100]; MemberNo: Text[100]): Text[100]
    begin
        /*filename :=FILEFOLDER+IdNo;
        filename += '.pdf';
         //TODO if Exists(filename) THEN
          ERASE(filename);
        MemberCard.RESET;
        MemberCard.SETRANGE(MemberCard."No.",MemberNo);
        
        //MemberCard.SETRANGE(MemberCard."Date Filter",20140101D,20150909D);
        IF MemberCard.FIND('-') THEN BEGIN
        REPORT.SAVEASPDF(REPORT::"Dividend Register",filename,MemberCard);
        END;
        EXIT(filename);*/

        filename := FILEFOLDER + IdNo;
        filename += '.pdf';
        //TODO if Exists(filename) then
        //Erase(filename);

        DividendsProgressionCard.Reset;
        DividendsProgressionCard.SetRange(DividendsProgressionCard."Member No", MemberNo);

        if DividendsProgressionCard.Find('-') then begin
            Report.SaveAs(Report::"Dividend Slip", '', ReportFormat::PDF, VarVariant);
        end;
        exit(filename);

    end;


    procedure GetCreditsBalance(MemberNo: Text[100]; EndDate: DateTime): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."ID No.", MemberNo);

        if MemberCard.Find('-') then begin
            CreditAccounts.Reset;
            CreditAccounts.SetRange(CreditAccounts."Member No.", MemberNo);
            if CreditAccounts.Find('-') then begin
                repeat
                    CreditLedgerEntry.Reset;
                    CreditLedgerEntry.SetRange(CreditLedgerEntry."Member No.", MemberNo);
                    CreditLedgerEntry.SetRange(CreditLedgerEntry."Date Filter", 0D, Today);
                    if CreditLedgerEntry.Find('-') then begin
                        repeat
                            ReturnDecimal := ReturnDecimal + CreditLedgerEntry."Amount (LCY)";
                        until CreditLedgerEntry.Next = 0;
                    end;
                until CreditLedgerEntry.Next = 0;
            end;
        end;
        exit(ReturnDecimal);
    end;


    procedure GetSavingsBalance(MemberNo: Text[100]; EndDate: DateTime): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."ID No.", MemberNo);

        if MemberCard.Find('-') then begin
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", MemberNo);
            if SavingsAccounts.Find('-') then begin
                repeat
                    SavingsLedgerEntry.Reset;
                    SavingsLedgerEntry.SetRange(SavingsLedgerEntry."Member No.", MemberNo);
                    SavingsLedgerEntry.SetRange(SavingsLedgerEntry."Date Filter", 0D, Today);
                    if SavingsLedgerEntry.Find('-') then begin
                        repeat
                            ReturnDecimal := ReturnDecimal + SavingsLedgerEntry."Amount (LCY)";
                        until SavingsLedgerEntry.Next = 0;
                    end;
                until SavingsAccounts.Next = 0;
            end;
        end;
        exit(ReturnDecimal);
    end;


    procedure GetDeposits(MemberNo: Text[100]): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        if MemberCard.Find('-') then begin
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", MemberNo);
            SavingsAccounts.SetRange("Product Category", SavingsAccounts."product category"::"Deposit Contribution");
            if SavingsAccounts.Find('-') then begin
                repeat
                    SavingsAccounts.CalcFields("Balance (LCY)");
                    ReturnDecimal := ReturnDecimal + Abs(SavingsAccounts."Balance (LCY)");
                until SavingsAccounts.Next = 0;
            end;
        end;
        exit(ReturnDecimal);
    end;


    procedure FosaSavings(AccountNo: Text[100]): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", AccountNo);
        if MemberCard.Find('-') then begin
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", AccountNo);
            SavingsAccounts.SetRange("Product Type", 'SAVINGS');

            if SavingsAccounts.Find('-') then begin
                repeat
                    SavingsAccounts.CalcFields("Balance (LCY)");
                    ReturnDecimal := ReturnDecimal + SavingsAccounts."Balance (LCY)";
                until SavingsAccounts.Next = 0;
            end;
        end;
        exit(ReturnDecimal);
    end;


    procedure GetAvailableShares(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        /*MemberCard.RESET;
        MemberCard.SETRANGE(MemberCard."No.",MemberNo);
        IF MemberCard.FIND('-') THEN BEGIN*/

        SavingsAccounts.Reset;
        // SavingsAccounts.SETRANGE(SavingsAccounts."Member No.", MemberNo);
        SavingsAccounts.SetRange("No.", MemberNo);
        if SavingsAccounts.Find('-') then begin
            repeat
                SavingsAccounts.CalcFields("Balance (LCY)");
                ReturnDecimal := ReturnDecimal + Abs(SavingsAccounts."Balance (LCY)");
            until SavingsAccounts.Next = 0;
        end;
        ReturnDecimal := ReturnDecimal / 100;
        // END;
        //MemberCard.CALCFIELDS(MemberCard.);

        exit(ReturnDecimal);

    end;


    procedure GetFixedDeposits(idNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."ID No.", idNo);
        if MemberCard.Find('-') then begin
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", MemberCard."No.");
            SavingsAccounts.SetRange("Product Category", SavingsAccounts."product category"::"Fixed Deposit");
            if SavingsAccounts.Find('-') then begin
                repeat
                    SavingsAccounts.CalcFields("Balance (LCY)");
                    ReturnDecimal := ReturnDecimal + Abs(SavingsAccounts."Balance (LCY)");
                until SavingsAccounts.Next = 0;
            end;
        end;
        exit(ReturnDecimal);
    end;


    procedure GetJuniorSavings(idNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."ID No.", idNo);
        if MemberCard.Find('-') then begin
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", MemberCard."No.");
            SavingsAccounts.SetRange("Product Category", SavingsAccounts."product category"::"Junior Savings");
            if SavingsAccounts.Find('-') then begin
                repeat
                    SavingsAccounts.CalcFields("Balance (LCY)");
                    ReturnDecimal := ReturnDecimal + Abs(SavingsAccounts."Balance (LCY)");
                until SavingsAccounts.Next = 0;
            end;
        end;
        exit(ReturnDecimal);
    end;


    procedure GetTotalShares(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        if MemberCard.Find('-') then begin
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", MemberNo);
            SavingsAccounts.SetRange("Product Type", 'SC');

            if SavingsAccounts.Find('-') then begin
                repeat
                    SavingsAccounts.CalcFields("Balance (LCY)");
                    ReturnDecimal := ReturnDecimal + Abs(SavingsAccounts."Balance (LCY)");
                until SavingsAccounts.Next = 0;
            end;
        end;
        exit(ReturnDecimal);
    end;


    procedure GetBenevolent(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."ID No.", MemberNo);
        if MemberCard.Find('-') then begin
            ReturnDecimal := 9000;
        end;
        //MemberCard.CALCFIELDS(MemberCard.);

        exit(ReturnDecimal);
    end;


    procedure GetLoanQualification(BosaNo: Text; LoanType: Text): Decimal
    begin
        ReturnDecimal := 9000000;

        exit(ReturnDecimal);
    end;


    procedure GetLoanTypes(): Text
    begin
    end;


    procedure GetLoanBalances(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        LoanCard.Reset;
        LoanCard.SetRange(LoanCard."Member No.", MemberNo);
        LoanCard.SetRange(LoanCard.Posted, true);
        if LoanCard.Find('-') then begin
            repeat
                LoanCard.CalcFields(LoanCard."Outstanding Balance");
                // IF (Loan."Outstanding Balance" >0) THEN
                begin
                    ReturnDecimal := ReturnDecimal + LoanCard."Outstanding Balance";//+LoanCard.Interest;
                end

            until LoanCard.Next = 0;
        end;
        exit(ReturnDecimal);
    end;


    procedure Loanbalance(LoanNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        LoanCard.Reset;
        LoanCard.SetRange(LoanCard."Loan No.", LoanNo);

        if LoanCard.Find('-') then begin
            repeat
                LoanCard.CalcFields(LoanCard."Outstanding Balance");
                // IF (Loan."Outstanding Balance" >0) THEN
                begin
                    ReturnDecimal := ReturnDecimal + LoanCard."Outstanding Balance";//+LoanCard.Interest;
                end

            until LoanCard.Next = 0;
        end;
        exit(ReturnDecimal);
    end;


    procedure GetLoanTypeBalances(MemberNo: Text; LoanType: Text): Decimal
    begin
        ReturnDecimal := 0;
        LoanCard.Reset;
        LoanCard.SetRange(LoanCard."Loan Product Type", LoanType);
        LoanCard.SetRange(LoanCard."Member No.", MemberNo);

        if LoanCard.Find('-') then begin
            repeat
                LoanCard.CalcFields(LoanCard."Outstanding Balance");
                // IF (Loan."Outstanding Balance" >0) THEN
                begin
                    ReturnDecimal := ReturnDecimal + LoanCard."Outstanding Balance";//+LoanCard.Interest;
                end

            until LoanCard.Next = 0;
        end;
        exit(ReturnDecimal)
    end;


    procedure GetBorrowingPower(idNo: Text; LoanType: Code[10]): Decimal
    begin
        //ReturnDecimal :=0;



        ReturnDecimal := 90000000;
        exit(ReturnDecimal);
    end;


    procedure UpdateOnlineUsersTable(memberNo: Text[200]; Idnumber: Text[200]; PhoneNumber: Text[200]; Email: Text[200]; BosaNo: Text[200]; FosaNo: Text[200]; MicroNo: Text[200]; Password: Text[200]) inserted: Boolean
    begin
        OnlineUsers.Reset;
        OnlineUsers.SetRange(OnlineUsers."BOSA No", memberNo);
        if OnlineUsers.Find('-') then begin
            OnlineUsers.Password := Password;
            OnlineUsers."Date Created" := CurrentDatetime;
            OnlineUsers."Last Login" := CurrentDatetime;
            OnlineUsers.Modify;
        end;
    end;


    procedure InsertOnlineUsersTable(memberNo: Text[200]; Idnumber: Text[200]; Password: Text[200]) inserted: Boolean
    begin
        inserted := false;
        if MemberCard.Get(memberNo) then begin
            OnlineUsersExisting.Reset;
            OnlineUsersExisting.SetRange(OnlineUsersExisting."ID Number", Idnumber);

            if OnlineUsersExisting.Find('+') then begin
                OnlineUsersExisting.Password := Password;
                OnlineUsersExisting."Changed Password" := false;
                OnlineUsersExisting."Date Created" := CurrentDatetime;
                OnlineUsersExisting."Last Login" := CurrentDatetime;
                // OnlineUsersExisting.Employer :=MemberCard."Employer Code";
                OnlineUsersExisting.Modify;
                inserted := true;
                if (MemberCard."E-Mail" <> '') then
                    SendEmail(MemberCard."E-Mail", ' Lainisha Sacco Society Limited Portal', 'Your Lainisha Sacco Society Limited Portal password is ' +
                                                             Password + ' Please change it at login.');

            end else begin
                Message('Member not found');
                OnlineUsers.Reset;
                OnlineUsers."BOSA No" := memberNo;
                OnlineUsers."Changed Password" := false;
                OnlineUsers."ID Number" := Idnumber;
                OnlineUsers.Password := Password;
                OnlineUsers."Date Created" := CurrentDatetime;
                OnlineUsers."Last Login" := CurrentDatetime;
                //OnlineUsers.Employer :=MemberCard."Employer Code";
                OnlineUsers.Insert;
                inserted := true;
                if (MemberCard."E-Mail" <> '') then
                    SendEmail(MemberCard."E-Mail", 'Lainisha Sacco Society Limited Portal', 'Your Lainisha Sacco Society Limited Portal password is ' +
                                                             Password + ' Please change it at login.');

            end;
        end;
    end;


    procedure Login(Username: Text[200]; Password: Text[200]) logged: Boolean
    begin
        OnlineUsers.Reset;
        OnlineUsers.SetRange(OnlineUsers."ID Number", Username);
        OnlineUsers.SetRange(OnlineUsers.Password, Password);
        OnlineUsers.SetRange(OnlineUsers."Changed Password", true);
        if OnlineUsers.Find('-') then begin
            logged := true;
        end
        else begin
            logged := false;
        end;
    end;


    procedure CreateToken(idNo: Text; MemberNo: Text; Category: Text; token: Text): Boolean
    begin
        MemberCard.Reset;
        MemberCard.SetRange("No.", MemberNo);
        if MemberCard.Find('-') then begin

            TokensCard.Reset;

            /*IF TokensCard.FINDLAST THEN
            NewApplicationNumber := TokensCard.No + 1
            ELSE
            NewApplicationNumber := 1;

            TokensCard.No :=NewApplicationNumber;
            */
            TokensCard.Category := Category;
            TokensCard.IdNo := idNo;
            TokensCard.Token := token;
            TokensCard.MemberNo := MemberNo;
            TokensCard."Date Created" := CurrentDatetime;
            TokensCard.Verified := false;
            TokensCard.Insert;
            if (MemberCard."Mobile Phone No" <> '') then begin
                ReturnList := 'Your validation token is ' + token;
                SendSmsToMember.SendSms(Optionsms::Internetbanking, MemberCard."Mobile Phone No", ReturnList, '', '', false);
            end;

            /*IF (MemberCard."E-Mail" <> '') THEN
            SendEmail (MemberCard."E-Mail",'Validation Token', ReturnList);
            */
            exit(true);
        end
        else
            exit(false);

    end;


    procedure CheckToken(idNo: Text; MemberNo: Text; Token: Text; Category: Text) tokenChecked: Boolean
    begin
        TokensCard.Reset;
        TokensCard.SetRange(TokensCard.IdNo, idNo);
        TokensCard.SetRange(TokensCard.MemberNo, MemberNo);
        TokensCard.SetRange(TokensCard.Category, Category);
        TokensCard.SetRange(Token, Token);
        TokensCard.SetRange(TokensCard.Verified, false);
        if TokensCard.Find('-') then begin  //TokensCard."Date Verified" :=CURRENTDATETIME;
            TokensCard.Verified := true;
            // TokensCard.DateVerified :=CURRENTDATETIME;
            TokensCard.Modify;
            tokenChecked := true;
        end
        else begin
            tokenChecked := false;
        end;
    end;


    procedure ChangePassword(MemberNo: Text; Password: Text)
    begin
        OnlineUsers.Reset;
        OnlineUsers.SetRange(OnlineUsers."BOSA No", MemberNo);
        if OnlineUsers.Find('-') then begin
            OnlineUsers.Password := Password;
            OnlineUsers."Date Created" := CurrentDatetime;
            OnlineUsers."Last Login" := CurrentDatetime;
            OnlineUsers."Changed Password" := true;
            OnlineUsers.Modify(true);
        end;
    end;


    procedure OnlineLoanApplication(idNo: Code[10]; BosaNo: Code[10]; LoanType: Code[10]; loanAmount: Decimal; repaymentPeriod: Decimal; basicPay: Decimal; Allowances: Decimal; deductions: Decimal) GeneratedApplicationNo: Integer
    var
        NewApplicationNo: Integer;
    begin

        begin
            OnlineLoansCard.Reset;

            if OnlineLoansCard.FindLast then
                NewApplicationNo := OnlineLoansCard."Application No" + 1
            else
                NewApplicationNo := 1;

            ProductType.Get(LoanType);
            MemberCard.Reset;
            MemberCard.SetRange(MemberCard."No.", BosaNo);
            if MemberCard.Find('-') then begin

                OnlineLoansCard."Application No" := NewApplicationNo;
                OnlineLoansCard."Application Date" := CurrentDatetime;
                OnlineLoansCard."Id No" := MemberCard."ID No.";
                OnlineLoansCard."BOSA No" := MemberCard."No.";
                OnlineLoansCard."Member Names" := MemberCard.Name;
                OnlineLoansCard.Email := MemberCard."E-Mail";
                OnlineLoansCard."Membership No" := MemberCard."No.";
                OnlineLoansCard.Telephone := MemberCard."Phone No.";
                OnlineLoansCard."Loan Type" := LoanType;
                OnlineLoansCard."Loan Type Description" := ProductType."Product Description";
                OnlineLoansCard."Loan Amount" := loanAmount;
                OnlineLoansCard."Repayment Period" := repaymentPeriod;
                OnlineLoansCard."Basic Pay" := basicPay;
                OnlineLoansCard."Total Allowances" := Allowances;
                OnlineLoansCard.TotalDeduction := deductions;
                OnlineLoansCard."Interest Rate" := ProductType."Interest Rate (Max.)";
                OnlineLoansCard."Min No Of Guarantors" := ProductType."Minimum Guarantors";
                //OnlineLoansCard."Sent To Bosa Loans" := FALSE;
                OnlineLoansCard.submitted := false;
                OnlineLoansCard.Refno := '0';
                OnlineLoansCard."Loan No" := '0';
                OnlineLoansCard.Insert(true);
                GeneratedApplicationNo := OnlineLoansCard."Application No";
            end;
        end;
        //SendEmail email TO CreditAccounts officer
        //send sms to applicatnt
    end;


    procedure UploadDocumentOnlineLoans(LoanApplicationNo: Integer; DocUrl: Text; Narration: Text; Uploaded_By: Text; Company: Text; DocTrackingValue: Text)
    begin
        begin
            OnlineLoansCard.Reset;
            OnlineLoansCard.SetRange(OnlineLoansCard."Application No", LoanApplicationNo);
            if OnlineLoansCard.Find('-') then begin

                RecordLink.Init;

                RecordLink."Record ID" := OnlineLoansCard.MyRecId;
                RecordLink.URL1 := DocUrl;
                // RecordLink."Doc Tracking Value" := DocTrackingValue;
                RecordLink.Description := Narration;
                RecordLink."User ID" := UserId;
                RecordLink.Company := Company;
                RecordLink.Created := CurrentDatetime;
                RecordLink."Link ID" := (LoanApplicationNo);
                //TODO RecordLink."Record ID" := LoanApplicationNo;
                RecordLink.Insert(true);

            end
        end;
    end;


    procedure GuaranteeingPower(idNo: Text; MemberNo: Text; LoanType: Code[10]) GPower: Decimal
    begin
        GPower := 0;
        if MemberCard.Get(MemberNo) then begin

        end;
    end;


    procedure RequestGuarantorship(idNo: Text; guarantor: Text; AppNo: Integer) guaranteed: Boolean
    begin
        guaranteed := false;

        OnlineLoansCard.Reset;
        OnlineLoansCard.SetRange("Application No", AppNo);
        if OnlineLoansCard.Find('-') then begin
            MemberCardExisting.Get(OnlineLoansCard."BOSA No");
            OnlineGuarantors.Reset;
            if OnlineGuarantors.FindLast then
                NewApplicationNumber := OnlineGuarantors."Entry No" + 1
            else
                NewApplicationNumber := 1;
            //create in online gurantors table
            MemberCard.Reset;
            MemberCard.SetRange(MemberCard."No.", guarantor);

            if MemberCard.Find('-') then begin

                OnlineGuarantors."Entry No" := NewApplicationNumber;
                OnlineGuarantors."Loan Application No" := AppNo;
                OnlineGuarantors."Guarantor No." := MemberCard."No.";
                OnlineGuarantors."Guarantor Names" := MemberCard.Name;
                OnlineGuarantors."Guarantor Email" := MemberCard."E-Mail";
                OnlineGuarantors."Guarantor ID No" := MemberCard."ID No.";
                OnlineGuarantors."Guarantor Phone" := MemberCard."Phone No.";
                OnlineGuarantors."Applicant No" := MemberCardExisting."No.";
                OnlineGuarantors."Applicant Name" := MemberCardExisting.Name;
                OnlineGuarantors."Applicant Mobile" := MemberCardExisting."Phone No.";
                OnlineGuarantors.Approved := false;
                OnlineGuarantors."Approval Status" := false;
                OnlineGuarantors.Insert;

                OnlineLoansCard.Get(AppNo);
                //send sms to guarantor
                ReturnList := 'Dear Member, ' + MemberCardExisting.Name + ' has requested loan Guarantorship. Kindly login to the portal to accept or reject the request';
                SendSmsToMember.SendSms(Optionsms::"Loan Guarantors", MemberCard."Phone No.", ReturnList, '', '', false);
                //send email to guarantor

                guaranteed := true;
            end;
        end;

        //send email to guarantor
    end;


    procedure GuaranteeLoan(LoanNo: Integer; MemberNo: Text; Status: Boolean): Boolean
    begin
        OnlineGuarantors.Reset;
        OnlineGuarantors.SetRange(OnlineGuarantors."Loan Application No", LoanNo);
        OnlineGuarantors.SetRange(OnlineGuarantors."Guarantor No.", MemberNo);
        if OnlineGuarantors.Find('-') then begin
            OnlineGuarantors.Approved := Status;
            OnlineGuarantors."Approval Status" := true;
            OnlineGuarantors.Modify;

            //send sms/email to loanee
            MemberCard.Get(OnlineGuarantors."Applicant No");
            ReturnList := 'Dear Member, your loan guarantorship have been rejected. Login to member portal for details';
            if (Status) then
                ReturnList := 'Dear Member, your loan guarantorship have been approved. Login to member portal for details';

            SendSmsToMember.SendSms(Optionsms::"Loan Guarantors", MemberCard."Phone No.", ReturnList, '', '', false);

            //send sms/email to guarantor
            MemberCard.Get(MemberNo);
            ReturnList := 'Dear Member, you have rejected loan Guarantorship.';
            if (Status) then ReturnList := 'Dear Member, you have approved loan Guarantorship.';
            SendSmsToMember.SendSms(Optionsms::"Loan Guarantors", MemberCard."Phone No.", ReturnList, '', '', false);
        end;
    end;


    procedure SubmitLoan(LoanNo: Integer)
    begin
        OnlineLoansCard.Reset;
        OnlineLoansCard.SetRange(OnlineLoansCard."Application No", LoanNo);
        if OnlineLoansCard.Find('-') then begin
            OnlineLoansCard.submitted := true;
            OnlineLoansCard.Modify;
            /*
          //send email to loans officer
          IF MemberCard.GET(OnlineLoansCard."BOSA No") THEN BEGIN
             ReturnList := FORMAT('A new loan application of KES %1 has being made by member: %2.', OnlineLoansCard."Loan Amount", MemberCard."No.");
            //HREmployees.GET(MemberCard.);
            //SendEmail('smwangi@coretec.co.ke','Loan Application',ReturnList);

            //send sms to member
            ReturnList := 'Dear Member, your loan application have been submitted for evaluation.';
           // SendSmsToMember.SendSms(OptionSMS::"Loan Application",MemberCard."Phone No.",ReturnList,'','',FALSE);
            //SendSmsToMember.SendSms(OptionSMS::"Loan Application",MemberCard."Phone No.",ReturnList,'','',FALSE);
          END;*/
        end;

    end;


    procedure GeneratePicture(BosaNo: Text) BaseImage: Text
    var
        IStream: InStream;
        ToFile: Text;
        Bytes: Array[3] of Byte;
        // Convert: dotnet Convert;
        MemoryStream: JsonArray;
    begin
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", BosaNo);
        if MemberCard.Find('-') then begin

            ImageData.Reset;
            ImageData.SetRange("Member No", BosaNo);
            if ImageData.Find('-') then begin
                if ImageData.Picture.Hasvalue then begin
                    ImageData.CalcFields(Picture);
                    ImageData.Picture.CreateInstream(IStream);
                    //TODO MemoryStream := MemoryStream.MemoryStream();
                    //CopyStream(MemoryStream, IStream);
                    // Bytes := MemoryStream.GetBuffer();
                    // BaseImage := Convert.ToBase64String(Bytes);
                end;


            end;
        end;
    end;


    procedure MonthlyAdviceList(MemberNo: Text) response: Text
    begin
        //ReturnList :=':::^12^5^12000:::^12^5^12000:::^14^5^12000';
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        if MemberCard.Find('-') then begin
            //get a list of savings accounsts
            // Monthly Contribution
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", MemberNo);
            /*
              IF SavingsAccounts.FIND('-') THEN BEGIN
                REPEAT
                  IF (SavingsAccounts.mothMonthly Contribution" >0) AND (SavingsAccounts."Product Name" <>'REGISTRATION FEES')  THEN
                 ReturnList := ReturnList+ ':::'+ SavingsAccounts."No." +' - ' +SavingsAccounts."Product Name"+'^'+FORMAT(SavingsAccounts."Monthly Contribution");//+LoanCard.Interest;
                UNTIL SavingsAccounts.NEXT =0;
                END;
            */
            //get list of running loans
            LoanCard.Reset;
            LoanCard.SetRange(LoanCard."Member No.", MemberNo);
            LoanCard.SetRange(LoanCard.Posted, true);
            if LoanCard.Find('-') then begin
                repeat
                    LoanCard.CalcFields(LoanCard."Outstanding Balance");
                    if (LoanCard."Outstanding Balance" > 0) then begin
                        ReturnList := ReturnList + '::: Loan - ' + LoanCard."Loan No." + '^' + Format(LoanCard.Repayment);//+LoanCard.Interest;
                    end

                until LoanCard.Next = 0;
            end;
            //get list of accounts
        end;
        exit(ReturnList);

    end;


    procedure GetQuartelyBalances(AccountNo: Text; day: Integer; month: Integer; year: Integer): Decimal
    var
        daterange: Date;
        dateRangeT: Text;
    begin
        SavingsAccount.Reset;
        SavingsAccount.SetRange("No.", AccountNo);
        daterange := Dmy2date(day, month, year);
        dateRangeT := '..' + Format(daterange);
        SavingsAccount.SetFilter("Date Filter", dateRangeT);
        if SavingsAccount.Find('-') then begin
            SavingsAccount.CalcFields("Balance (LCY)");
            ReturnDecimal := SavingsAccount."Balance (LCY)";
        end;

        exit(ReturnDecimal);
    end;


    procedure AllocateDividends(IdNo: Text; MemberNo: Text; AllocateTo: Text; Amount: Decimal; Account: Text) response: Text
    begin
        response := 'ERROR: dividends allocation failed';

        DividendInstructionsCardExisting.Reset;
        if AllocateTo = 'loan' then begin
            DividendInstructionsCardExisting.SetRange("Account Type", DividendInstructionsCardExisting."account type"::Credit);
            DividendInstructionsCardExisting.SetRange("Loan No.", Account);
        end else begin
            DividendInstructionsCardExisting.SetRange("Account Type", DividendInstructionsCardExisting."account type"::Savings);
            DividendInstructionsCardExisting.SetRange("Account No.", Account);
        end;

        if DividendInstructionsCardExisting.Find('+') then
            response := 'ERROR: allocation for the account already existing'
        else begin


            MemberCard.Reset;
            MemberCard.SetRange(MemberCard."No.", MemberNo);
            if MemberCard.Find('-') then begin
                DividendInstructionsCard.Init;
                DividendInstructionsCard.Amount := Amount;
                DividendInstructionsCard."Member No." := MemberNo;

                if AllocateTo = 'loan' then begin
                    DividendInstructionsCard."Loan No." := Account;
                    LoanCard.Get(Account);
                    DividendInstructionsCard."Account No." := LoanCard."Loan Account";
                    DividendInstructionsCard."Loan No." := Account;
                    DividendInstructionsCard."Account Type" := DividendInstructionsCard."account type"::Credit;

                end else begin
                    DividendInstructionsCard."Account No." := Account;
                    DividendInstructionsCard."Account Type" := DividendInstructionsCard."account type"::Savings;
                end;

                DividendInstructionsCard."Recovery Type" := DividendInstructionsCard."recovery type"::"Based on Amount";
                DividendInstructionsCard."Sent Online" := true;
                DividendInstructionsCard.Insert;
                response := 'OK, dividends allocation successful';

                //send sms
            end;
        end;
    end;


    procedure GetSharesOnMarket(): Decimal
    begin
        ReturnDecimal := 0;

        exit(ReturnDecimal);
    end;


    procedure BidShares(idNo: Text; memberNo: Text; MID: Integer; Price: Decimal): Text
    var
        TotalCost: Decimal;
        SellingCharges: Decimal;
        BiddingCharges: Decimal;
        BiddingCost: Decimal;
        NoofSharesMID: Decimal;
        BidderAccount: Text;
        SellerAccount: Text;
        BidderSharesAccount: Text;
        SellerSharesAccount: Text;
    begin
        ReturnList := 'ERROR: Failed to place bid';

        exit(ReturnList);
    end;

    local procedure TransferShares(MID: Integer)
    var
        SellerPrime: Text;
        SellerSharesAccount: Text;
        BuyerSharesAccount: Text;
        BuyerPrime: Text;
        BiddingCost: Decimal;
        BiddingCharges: Decimal;
        SellerCharges: Decimal;
    begin
    end;


    procedure GetPortalConfigurations(): Text
    begin

        exit(ReturnList);
    end;


    procedure FloatShares(idNo: Text; MemberNo: Text; NoofShares: Decimal; Price: Decimal; FosaAccount: Text) SharesFloated: Text
    begin
        SharesFloated := 'ERROR: floating failed';
    end;


    procedure FosaAccountBalance(idNo: Text; Account: Text): Decimal
    begin
        ReturnDecimal := GetAccountBalance(Account);
        exit(ReturnDecimal);
    end;


    procedure CheckIfAccountExists(AccountNo: Text) Exists: Boolean
    begin
        SavingsAccounts.Reset;
        SavingsAccounts.SetRange(SavingsAccounts."No.", AccountNo);
        if SavingsAccounts.Find('-') then
            ReturnBoolean := true
        else
            ReturnBoolean := false;
        exit(ReturnBoolean);
    end;


    procedure ATMCardApplication(idNo: Text; BosaNo: Text; "Account No": Text; CardType: Text; Narration: Text) ReturnedText: Text
    begin
        ReturnedText := 'ERROR: Application failed';

        SavingsAccounts.Reset;
        SavingsAccounts.SetRange(SavingsAccounts."No.", "Account No");
        if SavingsAccounts.Find('-') then begin

            //check if existing
            ATMApplicationsExisting.Reset;
            ATMApplicationsExisting.SetRange(ATMApplicationsExisting."Account No", "Account No");
            ATMApplicationsExisting.SetRange(ATMApplicationsExisting.Status, ATMApplicationsExisting.Status::Open);
            //ATMApplicationsExisting.SETRANGE("Request Type",ATMApplicationsExisting."Request Type"::New);
            if ATMApplicationsExisting.Find('-') then
                ReturnedText := 'ERROR: you have a pending application.'
            else begin
                //check balance to cover the charges
                ReturnDecimal := GetAccountBalance(SavingsAccounts."No.");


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
                ATMApplications."Account No" := SavingsAccounts."No.";
                ATMApplications.Validate("Account No");
                ATMApplications."Responsibility Center" := SavingsAccounts."Responsibility Center";
                ATMApplications."Shortcut Dimension 1 Code" := SavingsAccounts."Global Dimension 1 Code";
                ATMApplications."Shortcut Dimension 2 Code" := SavingsAccounts."Global Dimension 2 Code";
                ATMApplications.Status := ATMApplications.Status::Open;
                ATMApplications."Terms Read and Understood" := true;
                ATMApplications.Insert(true);

                //insert to buffer table
                SpecialRequestCard.Reset;
                if SpecialRequestCard.FindLast then
                    NewApplicationNumber := SpecialRequestCard."Application No" + 1
                else
                    NewApplicationNumber := 1;

                SpecialRequestCard."Application No" := NewApplicationNumber;
                SpecialRequestCard."Application Date" := CurrentDatetime;
                //SpecialRequestCard."Cheque Leaves" :=ChequeType;
                SpecialRequestCard."Request Type" := SpecialRequestCard."request type"::"ATM Card";
                SpecialRequestCard."Id No" := idNo;
                SpecialRequestCard."Member No" := BosaNo;
                //SpecialRequestCard."Cheque Type" :=ChequeType;
                SpecialRequestCard."Account No" := "Account No";
                SpecialRequestCard.Narration := 'ATM card Application on account' + "Account No";
                SpecialRequestCard.Insert;


                VarVariant := ATMApplications; //Rec;
                if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                    CustomApprovals.OnSendDocForApproval(VarVariant);
                ReturnedText := 'Ok, Application successful. Awaiting processing.';

                SendSmsToMember.SendSms(Optionsms::"ATM Collection", SavingsAccounts."Mobile Phone No", 'ATM application is been processed. You will receive confirmation text when complete', '', '', false);

            end;
        end;
    end;


    procedure ATMCardReplacement(idNo: Text; BosaNo: Text; "Account No": Text; CardType: Text; Narration: Text) ReturnedText: Text
    begin

        ReturnedText := 'ERROR: Application failed';
        /*
        MemberCard.RESET;
        MemberCard.SETRANGE(MemberCard."No.",BosaNo);
        IF MemberCard.FIND('-') THEN BEGIN */
        SavingsAccounts.Reset;
        SavingsAccounts.SetRange(SavingsAccounts."No.", "Account No");
        //SavingsAccounts.SETRANGE("Member No.", MemberCard."No.");
        if SavingsAccounts.Find('-') then begin

            //check if existing
            ATMApplicationsExisting.Reset;
            ATMApplicationsExisting.SetRange(ATMApplicationsExisting."Account No", "Account No");
            ATMApplicationsExisting.SetRange(ATMApplicationsExisting.Status, ATMApplicationsExisting.Status::Open);
            //ATMApplicationsExisting.SETRANGE("Request Type",ATMApplicationsExisting."Request Type"::Replacement);
            if ATMApplicationsExisting.Find('-') then
                ReturnedText := 'ERROR: you have a pending application.'
            else begin

                //disable atm
                ReturnList := ATMCardDisable(idNo, "Account No", 'Renew ATM card');

                ATMApplications.Init;
                //set up no series
                BankingNoSetup.Get();
                BankingNoSetup.TestField(BankingNoSetup."ATM Application Nos");
                NoSeriesMgt.InitSeries(BankingNoSetup."ATM Application Nos", 'ATM', 0D, ATMApplications."No.", ATMApplications."No. Series");

                ATMApplications."Application Date" := Today;
                ATMApplications."Form No" := ATMApplications."No.";
                ATMApplications."Request Type" := ATMApplications."request type"::Replacement;
                ATMApplications."Card Type" := CardType;
                ATMApplications."Account Type" := ATMApplications."account type"::Savings;
                ATMApplications."Account No" := SavingsAccounts."No.";
                ATMApplications.Validate("Account No");
                ATMApplications."Responsibility Center" := SavingsAccounts."Responsibility Center";
                ATMApplications."Shortcut Dimension 1 Code" := SavingsAccounts."Global Dimension 1 Code";
                ATMApplications."Shortcut Dimension 2 Code" := SavingsAccounts."Global Dimension 2 Code";
                ATMApplications.Status := ATMApplications.Status::Open;
                ATMApplications."Terms Read and Understood" := true;
                ATMApplications.Insert(true);

                VarVariant := ATMApplications; //Rec;
                if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                    CustomApprovals.OnSendDocForApproval(VarVariant);

                //insert to buffer table
                SpecialRequestCard.Reset;
                if SpecialRequestCard.FindLast then
                    NewApplicationNumber := SpecialRequestCard."Application No" + 1
                else
                    NewApplicationNumber := 1;

                SpecialRequestCard."Application No" := NewApplicationNumber;
                SpecialRequestCard."Application Date" := CurrentDatetime;
                //SpecialRequestCard."Cheque Leaves" :=ChequeType;
                SpecialRequestCard."Request Type" := SpecialRequestCard."request type"::MSACCO;
                SpecialRequestCard."Id No" := idNo;
                SpecialRequestCard."Member No" := SavingsAccount."Member No.";
                //SpecialRequestCard."Cheque Type" :=ChequeType;
                SpecialRequestCard."Account No" := "Account No";
                SpecialRequestCard.Narration := 'ATM Card renewal on account' + "Account No";
                SpecialRequestCard.Insert;
                ReturnedText := 'Ok, Application successful. Awaiting processing.';

                SendSmsToMember.SendSms(Optionsms::"ATM Collection", SavingsAccounts."Mobile Phone No", 'ATM renewal is been processed. You will receive confirmation text when complete', '', '', false);

            end;
        end else
            ReturnedText := 'ERROR: account not found';
        //END ELSE ReturnedText :='ERROR: Member account not found';

    end;


    procedure ATMCardDisable(idNo: Text; "Account No": Text; Narration: Text): Text
    begin
        /*
        MsaccoServices.RESET;
          MsaccoServices.SETRANGE(MsaccoServices.Posted,FALSE);
          MsaccoServices.SETRANGE(MsaccoServices."Transaction Type",MsaccoServices."Transaction Type"::"Stop ATM");
          IF MsaccoServices.FIND('-') THEN BEGIN
            SavingsAccounts.RESET;
            SavingsAccounts.SETRANGE(SavingsAccounts."No.",MsaccoServices."Account No");
            IF SavingsAccounts.FIND('-') THEN BEGIN
        
              SavingsAccounts."ATM No.":='';
              SavingsAccounts.MODIFY;
              MsaccoServices.Posted:=TRUE;
              MsaccoServices.MODIFY;
        
           // Sendsms.SendSms(OptionSMS::"ATM Collection",SavingsAccounts."M-PESA Mobile No",'Dear '+ SavingsAccounts.Name + ' you have succesfully blocked your ATM card','','',FALSE);
           //SendSms('ATM Collection' ,SavingsAccounts."M-PESA Mobile No",'Dear '+ SavingsAccounts.Name + ' you have succesfully blocked your ATM card');
            END;
          END;*/
        ReturnList := 'ERROR: Application failed';
        SavingsAccounts.Reset;
        SavingsAccounts.SetRange(SavingsAccounts."No.", "Account No");
        if SavingsAccounts.Find('-') then begin
            SavingsAccount.Get("Account No");
            SavingsAccounts."ATM No." := '';
            // SavingsAccounts."ATM Delinked Date":=TODAY;
            // "Delinked By":=USERID;
            // "ATM Delinked":=TRUE;
            // "Card Status":="Card Status"::Frozen;
            //MODIFY;
            SavingsAccounts.Modify;

            ATMLinkingStatistics.Init;
            ATMLinkingStatistics."Account No." := SavingsAccounts."No.";
            ATMLinkingStatistics."Activity Date" := Today;
            //ATMLinkingStatistics."ATM Application No.":="ATM Application No.";
            ATMLinkingStatistics."Linking Type" := ATMLinkingStatistics."linking type"::Delinking;
            ATMLinkingStatistics."User ID" := UserId;
            ATMLinkingStatistics."Activity Time" := Time;
            ATMLinkingStatistics."Reason for change" := Narration + ' - ' + SavingsAccount."ATM No.";
            ATMLinkingStatistics.Insert(true);


            //insert to buffer table
            SpecialRequestCard.Reset;
            if SpecialRequestCard.FindLast then
                NewApplicationNumber := SpecialRequestCard."Application No" + 1
            else
                NewApplicationNumber := 1;

            SpecialRequestCard."Application No" := NewApplicationNumber;
            SpecialRequestCard."Application Date" := CurrentDatetime;
            //SpecialRequestCard."Cheque Leaves" :=ChequeType;
            //SpecialRequestCard."Request Type" :=SpecialRequestCard."Request Type"::"ATM Card Disable";
            SpecialRequestCard."Id No" := idNo;
            SpecialRequestCard."Member No" := SavingsAccount."Member No.";
            //SpecialRequestCard."Cheque Type" :=ChequeType;
            SpecialRequestCard."Account No" := "Account No";
            SpecialRequestCard.Narration := 'ATM card disable on account' + "Account No";
            SpecialRequestCard.Insert;

            //send sms
            //IF SavingsAccount.GET("Account No") THEN
            //  BEGIN
            SendSmsToMember.SendSms(Optionsms::"ATM Collection", SavingsAccount."Mobile Phone No", 'Dear Member, your ATM has been deactivated successfully. SACCO', ATMApplications."No.", SavingsAccount."No.", false);
            // END;
            ReturnList := 'OK, ATM deactivated successfully';



        end else
            ReturnList := 'ERROR: account not found';
        exit(ReturnList);

    end;


    procedure GetATMCardNumber(idNo: Text; AccountNo: Text) cardNumber: Text
    begin
        cardNumber := 'Card not found';
        SavingsAccount.Reset;
        SavingsAccount.SetRange(SavingsAccount."No.", AccountNo);
        // SavingsAccount.SETRANGE(SavingsAccount."ID No.",idNo) ;
        if SavingsAccount.Find('-') then begin
            cardNumber := SavingsAccount."ATM No.";
        end;
    end;


    procedure MsaccoApplication(idNo: Text; "Account No": Text; "Existing Phone": Text; "New Phone": Text) AccountCreated: Text
    begin
        SavingsAccount.Reset;
        SavingsAccount.SetRange(SavingsAccount."No.", "Account No");
        //SavingsAccount.SETRANGE(SavingsAccount."ID No.",idNo) ;
        if SavingsAccount.Find('-') then begin

            MpesaApplications.Reset;
            MpesaApplications.SetRange(MpesaApplications."MPESA Mobile No", "Account No");

            if MpesaApplications.Find('-') then begin
                AccountCreated := ' Account already linked';
            end
            else begin
                MpesaAppD.Reset;
                MpesaAppD.SetRange(MpesaAppD."Application No", "Account No");
                if MpesaAppD.Find('-') then begin
                    AccountCreated := ' There is already a pending application';
                end else begin
                    MpesaApplications.Init;
                    MpesaApplications."Date Entered" := Today;
                    MpesaApplications."Time Entered" := Time;
                    MpesaApplications."Entered By" := UserId;
                    MpesaApplications."Document Serial No" := SavingsAccount."ID No.";
                    MpesaApplications."Document Date" := Today;
                    MpesaApplications."Customer ID No" := SavingsAccount."ID No.";
                    MpesaApplications."Customer Name" := SavingsAccount.Name;
                    MpesaApplications."MPESA Mobile No" := SavingsAccount."Mobile Phone No";
                    MpesaApplications."MPESA Corporate No" := '651474';
                    MpesaApplications."App Status" := MpesaApplications."app status"::Approved;
                    //MpesaApplications."Approved By":=USERID;
                    MpesaApplications."Sent To Server" := MpesaApplications."sent to server"::No;
                    // MpesaApplications."1st Approval By" :=USERID;
                    MpesaApplications.Status := MpesaApplications.Status::Open;
                    MpesaApplications."Withdrawal Limit Code" := '70K';
                    MpesaApplications.Validate(MpesaApplications."Withdrawal Limit Code");
                    MpesaApplications."Application Type" := MpesaApplications."application type"::Initial;
                    MpesaApplications."Virtual Registration" := false;
                    MpesaApplications.Insert(true);

                    MpesaAppD.Init;
                    MpesaAppD."Application No" := MpesaApplications.No;
                    MpesaAppD."Account Type" := MpesaAppD."account type"::Creditor;
                    MpesaAppD."Account No." := SavingsAccount."No.";
                    MpesaAppD.Description := SavingsAccount.Name;
                    MpesaAppD.Insert;

                    VarVariant := MpesaApplications; //Rec;
                    if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                        CustomApprovals.OnSendDocForApproval(VarVariant);

                    //insert to buffer table
                    SpecialRequestCard.Reset;
                    if SpecialRequestCard.FindLast then
                        NewApplicationNumber := SpecialRequestCard."Application No" + 1
                    else
                        NewApplicationNumber := 1;

                    SpecialRequestCard."Application No" := NewApplicationNumber;
                    SpecialRequestCard."Application Date" := CurrentDatetime;
                    //SpecialRequestCard."Cheque Leaves" :=ChequeType;
                    SpecialRequestCard."Request Type" := 3;//SpecialRequestCard."Request Type"::MSACCO;
                    SpecialRequestCard."Id No" := idNo;
                    SpecialRequestCard."Member No" := SavingsAccount."Member No.";
                    //SpecialRequestCard."Cheque Type" :=ChequeType;
                    SpecialRequestCard."Account No" := "Account No";
                    SpecialRequestCard.Narration := 'MLainisha application on account ' + "Account No";
                    SpecialRequestCard.Insert;

                    AccountCreated := ' MLainisha application undergoing approval';
                    SendSmsToMember.SendSms(Optionsms::MSACCO, SavingsAccount."Mobile Phone No", 'MLainisha application is been processed. You will receive confirmation text when complete', '', '', false);

                end;
            end;

        end else begin
            AccountCreated := ' MSITMA application failed';
        end;
    end;


    procedure AccountTransfer(idNo: Text; MemberNo: Text; AccountFrom: Text; AccountTo: Text; Amount: Decimal; Narration: Text) transfered: Text
    begin
        transfered := 'ERROR transaction failed';
        SavingsAccounts.Reset;
        SavingsAccounts.SetRange(SavingsAccounts."No.", AccountFrom);

        if SavingsAccounts.Find('-') then begin
            if ((SavingsAccount.Blocked = SavingsAccount.Blocked::All) or (SavingsAccount.Blocked = SavingsAccount.Blocked::Debit)) then
                transfered := 'ERROR You are not allowed to withdraw from this account'

            else
                SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
            MiniBalance := GetAccountBalance(SavingsAccounts."No.");

            if (MiniBalance > (Amount + ChargeTransfer())) then begin
                // Documentno:='100000';


                SavingsAccount.Reset;
                SavingsAccount.SetRange(SavingsAccount."No.", AccountTo);
                if SavingsAccount.Find('-') then begin

                    //insert to buffer table
                    OnlineTransactions.Reset;
                    if OnlineTransactions.FindLast then
                        NewApplicationNumber := OnlineTransactions."Document No." + 1
                    else
                        NewApplicationNumber := 1;

                    OnlineTransactions."Document No." := NewApplicationNumber;//Documentno;
                    OnlineTransactions."Document Date" := CurrentDatetime;
                    OnlineTransactions.Amount := Amount;
                    OnlineTransactions.Description := Narration;
                    OnlineTransactions."Transaction Date" := CurrentDatetime;
                    OnlineTransactions."Transaction Type" := OnlineTransactions."transaction type"::"Online Transfer";
                    OnlineTransactions."Account No." := AccountFrom;
                    OnlineTransactions."Account To" := AccountTo;
                    OnlineTransactions."Utility Type" := '';
                    OnlineTransactions."Member No" := MemberNo;
                    OnlineTransactions.Posted := false;
                    //OnlineTransactions.Status:=OnlineTransactions.Status::Pending;
                    OnlineTransactions.Insert;

                    Documentno := 'TRANS' + Format(NewApplicationNumber);
                    //DELETE LINES
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", 'INTERNET');
                    GenJournalLine.SetRange("Journal Batch Name", 'INTERNETB');
                    GenJournalLine.DeleteAll;

                    //Account From
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('INTERNET', 'INTERNETB', LineNo, Optionsaccounts::Savings, Documentno, 'OFT to ' + AccountTo, Amount
                    , AccountFrom, Today, Optionsaccounts::"G/L Account", '', 'OFT to ' + AccountTo, SavingsAccounts."Global Dimension 1 Code", SavingsAccounts."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    /*//charges from account
                    IF (ChargeTransfer()>0) THEN BEGIN
                      LineNo:=LineNo+10000;
                      POSTJOURNAL.PostJournal('INTERNET','INTERNETB',LineNo,OptionsAccounts::Savings,Documentno,'OFT to '+AccountTo+' charge', ChargeTransfer()
                      , AccountFrom,TODAY,OptionsAccounts::"G/L Account",'','OFT to '+AccountTo+' charge',SavingsAccounts."Global Dimension 1 Code",SavingsAccounts."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);

                  END;*/
                    // Account to
                    LineNo := LineNo + 10000;
                    POSTJOURNAL.PostJournal('INTERNET', 'INTERNETB', LineNo, Optionsaccounts::Savings, Documentno, 'OFT from ' + AccountFrom, Amount * -1
                    , AccountTo, Today, Optionsaccounts::"G/L Account", '', 'OFT from ' + AccountFrom, SavingsAccounts."Global Dimension 1 Code", SavingsAccount."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                    /* // Charges to to
                     IF (ChargeTransfer()>0) THEN BEGIN
                      LineNo:=LineNo+10000;
                      POSTJOURNAL.PostJournal('INTERNET','INTERNETB',LineNo,OptionsAccounts::Savings,Documentno,'Funds Transfer charges', ChargeTransfer()*-1
                      ,GetChargeAccount(),TODAY,OptionsAccounts::"G/L Account",'','OFTC from '+AccountFrom,SavingsAccounts."Global Dimension 1 Code",SavingsAccount."Global Dimension 2 Code",OptionTransactionTypes::" ",'','','',0,'',0);
                      END;
                      */
                    POSTJOURNAL.CompletePosting('INTERNET', 'INTERNETB');

                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", 'INTERNET');
                    GenJournalLine.SetRange("Journal Batch Name", 'INTERNETB');
                    GenJournalLine.DeleteAll;

                    //update
                    OnlineTransactions.Reset;
                    OnlineTransactions.SetRange(OnlineTransactions."Document No.", NewApplicationNumber);
                    if OnlineTransactions.Find('-') then begin
                        OnlineTransactions.Posted := true;
                        // OnlineTransactions.Status:=OnlineTransactions.Status::Successful;
                        OnlineTransactions."Date Posted" := CurrentDatetime;
                        OnlineTransactions.Modify;
                    end;
                    /*
                  SendSmsToMember.SendSms(OptionSMS::"InterAccount Transfer",SavingsAccounts."M Pawa Mobile No."
                  ,'Funds transfer successful. Your new '+AccountFrom+ ' a/c bal is ' +FORMAT(GetAccountBalance( AccountFrom))
                  ,Documentno, AccountFrom,FALSE );*/
                    transfered := 'OK, transaction successful';
                end;

            end else
                transfered := 'ERROR Insufficient funds in your account';
        end;

    end;


    procedure MpesaTransfer(idNo: Text; MemberNo: Text; AccountFrom: Text; AccountTo: Text; Amount: Decimal; Narration: Text) transfered: Text
    var
        MPesaAccount: Text;
    begin
        transfered := 'ERROR: Transaction failed';

        SavingsAccount.Reset;
        SavingsAccount.SetRange(SavingsAccount."No.", AccountFrom);
        if SavingsAccount.Find('-') then begin
            ReturnDecimal := GetAccountBalance(SavingsAccount."No.");

            //insert to buffer table
            OnlineTransactions.Reset;
            if OnlineTransactions.FindLast then
                NewApplicationNumber := OnlineTransactions."Document No." + 1
            else
                NewApplicationNumber := 1;

            if (ReturnDecimal > Amount) then begin //AND Amount<>0

                OnlineTransactions."Document No." := NewApplicationNumber;
                OnlineTransactions."Document Date" := CurrentDatetime;
                OnlineTransactions.Amount := Amount;
                OnlineTransactions.Description := Narration;
                OnlineTransactions."Transaction Date" := CurrentDatetime;
                OnlineTransactions."Transaction Type" := OnlineTransactions."transaction type"::"Mpesa Transfer";
                OnlineTransactions."Account No." := AccountFrom;
                OnlineTransactions."Account To" := AccountTo;
                OnlineTransactions."Utility Type" := 'Mpesa';
                OnlineTransactions.Posted := false;
                //OnlineTransactions.Status :=OnlineTransactions.Status::Pending;
                OnlineTransactions.Insert;

                //connect from msacco server
                transfered := 'Ok, mpesa transfer process is underway.';

                //send sms to member
                SendSmsToMember.SendSms(Optionsms::"InterAccount Transfer", SavingsAccount."Mobile Phone No", 'Mpesa transfer processing is underway, you will receive confirmation sms when complete.', '', '', false);

            end else
                transfered := 'ERROR: Inadequate funds';
        end;
    end;


    procedure GetChequeSetUpList(): Text
    begin
        ChequeSetUp.Reset;
        if ChequeSetUp.Find('-') then begin
            repeat
                ReturnList := ReturnList + ':::' + ChequeSetUp."Cheque Code" + '$' + ChequeSetUp."Cheque Code" + ' - ' + ChequeSetUp."Number Of Leaf" + ' leaves at KES ' + Format(ChequeSetUp.Amount);
            until ChequeSetUp.Next = 0;
        end;
        exit(ReturnList);
    end;


    procedure GetATMCardTypesList(): Text
    begin
        ATMCardTypes.Reset;
        if ATMCardTypes.Find('-') then begin
            repeat
                ReturnList := ReturnList + ':::' + ATMCardTypes.Code + '$' + ATMCardTypes.Description;
            until ATMCardTypes.Next = 0;
        end;
        exit(ReturnList);
    end;


    procedure AdjustDeposits(idNo: Text; MemberNo: Text; AccountNo: Text; Amount: Decimal) returnedValue: Text
    begin
        /*
        //should contain OK if successful if not then contain ERROR
         returnedValue:= 'ERROR: transaction failed';
          SavingsAccounts.RESET;
          SavingsAccounts.SETRANGE(SavingsAccounts."No.",AccountNo) ;
          IF SavingsAccounts.FIND('-') THEN BEGIN
            ProductType.RESET;
            ProductType.SETRANGE(ProductType."Product ID",SavingsAccounts."Product Type");
            IF ProductType.FIND('-') THEN
              MiniBalance:=ProductType."Minimum Balance";
        
           IF (MiniBalance <Amount) THEN BEGIN
            SavingsAccounts."Monthly Contribution":=Amount;
             SavingsAccounts.MODIFY;
             returnedValue:= 'OK, transaction successful';
             END;
          END;//send sms
          //MemberCardChanges
        
        */

        ReturnList := 'ERROR: Monthly contribution request failed. ';
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        if MemberCard.Find('-') then begin
            ReturnList := 'ERROR: Member details found. ';
            MemberCardChanges.Reset;
            //MemberCardChanges.SETRANGE("Account Type",MemberChanges."Account Type"::Member );
            MemberCardChanges.SetRange("Account Type", MemberCardChanges."account type"::Savings);
            MemberCardChanges.SetRange(MemberCardChanges."Account No.", MemberNo);
            MemberCardChanges.SetRange(Status, MemberCardChanges.Status::Approved);
            if MemberCardChanges.Find('-') then
                ReturnList := 'ERROR: Member details change request record exists. '
            else begin
                ReturnList := 'ERROR: Member details change request record dont  exists. ';
                MemberChanges.Reset;
                MemberChanges."Account Type" := MemberChanges."account type"::Savings;
                MemberChanges."Application Date" := Today;
                MemberChanges."Account No." := AccountNo;
                MemberChanges.Validate("Account No.");
                MemberChanges."Created By" := UserId;
                MemberChanges."Pledge Amount" := Amount;

                MemberChanges.Insert(true);

                //send approval
                SendApproval(MemberChanges);

                ReturnList := 'OK, Monthly contribution change request under processing. ';

                SendSmsToMember.SendSms(Optionsms::"Account Status", MemberCard."Phone No.", ReturnList, '', '', false);

            end;
        end;// ELSE ReturnList :='ERROR: There is a change request undergoing approval';
        exit(ReturnList);

    end;


    procedure SavingsAccountTypesList(MemberNo: Text) AccountTyList: Text
    begin
    end;


    procedure LoanRepayment(IdNo: Text; MemberNo: Text; AccountFrom: Text; LoanNo: Text; Amount: Decimal) responseText: Text
    var
        LoanAccount: Code[50];
        DisbursementAccount: Code[50];
    begin
        responseText := 'Loan Repayment failed';
        ReturnDecimal := 0;

        SavingsAccounts.Reset;
        SavingsAccounts.SetRange(SavingsAccounts."No.", AccountFrom);
        if SavingsAccounts.Find('-') then begin
            ReturnDecimal := GetAccountBalance(SavingsAccounts."No.");

            //are there charges for loan repayment
            if (ReturnDecimal) >= (Amount) then begin

                //insert to buffer table
                OnlineTransactions.Reset;
                if OnlineTransactions.FindLast then
                    NewApplicationNumber := OnlineTransactions."Document No." + 1
                else
                    NewApplicationNumber := 1;

                OnlineTransactions."Document No." := NewApplicationNumber;
                OnlineTransactions."Document Date" := CurrentDatetime;
                OnlineTransactions.Amount := Amount;
                OnlineTransactions.Description := LoanNo + ' loan repayment';
                OnlineTransactions."Transaction Date" := CurrentDatetime;
                OnlineTransactions."Transaction Type" := OnlineTransactions."transaction type"::"Loan Repayment";
                OnlineTransactions."Account No." := AccountFrom;
                OnlineTransactions."Account To" := LoanNo;
                OnlineTransactions.Posted := false;
                OnlineTransactions.Insert;

                Documentno := 'TRANS' + Format(NewApplicationNumber);


                LoanCard.Reset;
                LoanCard.SetRange(LoanCard."Loan No.", LoanNo);
                if LoanCard.Find('-') then begin
                    LoanCard.CalcFields(LoanCard."Outstanding Balance", LoanCard."Outstanding Interest");
                    Interest := LoanCard."Outstanding Interest";
                    LoanOutstanding := LoanCard."Outstanding Balance";


                    if (LoanCard."Disbursement Account No" <> '') then
                        DisbursementAccount := AccountFrom//LoanCard."Disbursement Account No"
                    else
                        DisbursementAccount := AccountFrom;//GetPrimeAccount(MemberNo);

                    if Interest > 0 then begin
                        InterestRepaymentAmount := 0;
                        if Amount > Interest then begin
                            InterestRepaymentAmount := Interest
                        end else begin
                            InterestRepaymentAmount := Amount;
                        end;

                        //Interest Repayment
                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('INTERNET', 'INTERNETB', LineNo, Optionsaccounts::Savings, Documentno, 'Loan Interest Repayment', InterestRepaymentAmount
                        , DisbursementAccount, Today, Optionsaccounts::"G/L Account", '', AccountFrom,
                        SavingsAccounts."Global Dimension 1 Code", SavingsAccounts."Global Dimension 2 Code",
                        Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('INTERNET', 'INTERNETB', LineNo, Optionsaccounts::Credit, Documentno, 'Loan Interest Repayment', InterestRepaymentAmount * -1
                        , LoanCard."Loan Account", Today, Optionsaccounts::"G/L Account", '', AccountFrom,
                        SavingsAccounts."Global Dimension 1 Code", SavingsAccounts."Global Dimension 2 Code", Optiontransactiontypes::"Interest Paid", LoanNo, '', '', 0, '', 0);

                    end;
                    RepaymentAmount := Amount - InterestRepaymentAmount;
                    if RepaymentAmount > 0 then begin
                        if LoanOutstanding < RepaymentAmount then RepaymentAmount := LoanOutstanding;

                        LineNo := LineNo + 10000;
                        // Cr Member Loan Account - Principal Loan Repayment
                        POSTJOURNAL.PostJournal('INTERNET', 'INTERNETB', LineNo, Optionsaccounts::Savings, Documentno, 'Loan Principal Repayment', RepaymentAmount
                        , DisbursementAccount, Today, Optionsaccounts::"G/L Account", '', AccountFrom,
                        SavingsAccounts."Global Dimension 1 Code", SavingsAccounts."Global Dimension 2 Code", Optiontransactiontypes::" ", '', '', '', 0, '', 0);

                        LineNo := LineNo + 10000;
                        POSTJOURNAL.PostJournal('INTERNET', 'INTERNETB', LineNo, Optionsaccounts::Credit, Documentno, 'Loan Principal Repayment', RepaymentAmount * -1
                        , LoanCard."Loan Account", Today, Optionsaccounts::"G/L Account", '', AccountFrom,
                        SavingsAccounts."Global Dimension 1 Code", SavingsAccounts."Global Dimension 2 Code", Optiontransactiontypes::Repayment, LoanNo, '', '', 0, '', 0);

                    end;
                end;

                // Complete Journal Posting
                POSTJOURNAL.CompletePosting('INTERNET', 'INTERNETB');

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", 'INTERNET');
                GenJournalLine.SetRange("Journal Batch Name", 'INTERNETB');
                GenJournalLine.DeleteAll;

                responseText := 'OK, Loan Repaid successfully';
                ReturnList := 'Dear Member, loan repayment of KES ' + Format(Amount) + ' successful for loan No: ' + LoanNo;
                SendSmsToMember.SendSms(Optionsms::Internetbanking, SavingsAccounts."Mobile Phone No", ReturnList, '', '', false);
                OnlineTransactions.Reset;
                OnlineTransactions.SetRange(OnlineTransactions."Document No.", NewApplicationNumber);
                if OnlineTransactions.Find('-') then begin
                    OnlineTransactions.Posted := true;
                    OnlineTransactions."Date Posted" := CurrentDatetime;
                    OnlineTransactions.Modify;
                end;
            end;

        end;
    end;


    procedure GetAccountBalance(Account: Text[30]) AccountBal: Decimal
    begin
        SavingsAccounts.Reset;
        SavingsAccounts.SetRange(SavingsAccounts."No.", Account);
        if SavingsAccounts.Find('-') then begin
            ProductType.Reset;
            ProductType.SetRange(ProductType."Product ID", SavingsAccounts."Product Type");
            if ProductType.Find('-') then begin
                MiniBalance := ProductType."Minimum Balance";
            end;

            SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
            SavingsAccounts.CalcFields(SavingsAccounts."ATM Transactions");
            SavingsAccounts.CalcFields(SavingsAccounts."Uncleared Cheques");
            AccountBal := SavingsAccounts."Balance (LCY)" - (SavingsAccounts."ATM Transactions" + SavingsAccounts."Uncleared Cheques" + MiniBalance);
        end
        else begin
            AccountBal := 0;
        end;
    end;


    procedure SavingsAccountOpening(BosaNo: Text; AccountType: Text; Amount: Decimal; AccountName: Text) AccountCreated: Text
    var
        Suffix: Integer;
        SuffixText: Code[10];
    begin
        ReturnBoolean := false;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", BosaNo);
        if MemberCard.Find('-') then begin
            //check if member has same type of product account and add a suffix if the product factory allows multiple accounts
            SavingsAccounts.Reset;
            SavingsAccounts.SetRange(SavingsAccounts."Member No.", BosaNo);
            SavingsAccounts.SetRange(SavingsAccounts."Product Type", AccountType);
            Suffix := SavingsAccounts.Count;

            SuffixText := Format(Suffix);

            // MESSAGE (FORMAT(Suffix));

            // Monthly Contribution
            //SavingsAccounts.RESET;
            // SavingsAccounts.SETRANGE(SavingsAccounts."Member No.", BosaNo);

            if (ProductType.Get(AccountType)) then begin
                ReturnBoolean := ProductType."Allow Multiple Accounts";
            end;

            if SavingsAccounts.Find('-') then begin
                if ReturnBoolean = false then AccountCreated := 'You already have account of this type';
            end
            else begin
                if (ReturnBoolean = false) then SuffixText := '';
                //Create a member account
                SavingsAccount.Init;
                Message('Creating account');
                if ProductType.Get(AccountType) then
                    SavingsAccount."No." := ProductType."Account No. Prefix" + MemberCard."No." +/*+'-'+*/SuffixText;
                SavingsAccount."Product Type" := AccountType;
                SavingsAccount.Validate(SavingsAccount."Product Type");
                SavingsAccount."Product Name" := ProductType."Product Description";
                SavingsAccount.Name := UpperCase(AccountName);//UPPERCASE(MemberCard.Name);//
                SavingsAccount."Search Name" := UpperCase(AccountName);//UPPERCASE(MemberCard.Name);//UPPERCASE(Name);
                SavingsAccount.Validate(SavingsAccount."Member No.", MemberCard."No.");
                SavingsAccount.City := MemberCard.City;//City;
                SavingsAccount.County := MemberCard.City;
                SavingsAccount."Phone No." := MemberCard."Phone No.";
                SavingsAccount."Registration Date" := Today;
                SavingsAccount.Status := SavingsAccounts.Status::New;
                SavingsAccount."Date of Birth" := MemberCard."Date of Birth";//"Date of Birth";
                SavingsAccount."ID No." := MemberCard."ID No.";
                SavingsAccount."Mobile Phone No" := MemberCard."Mobile Phone No";
                SavingsAccount."Global Dimension 1 Code" := MemberCard."Global Dimension 1 Code";//'BK' ;
                SavingsAccount."Customer Posting Group" := ProductType."Product Posting Group";//='SAV';
                SavingsAccount."Global Dimension 2 Code" := MemberCard."Global Dimension 2 Code";//MemberCard."Branch Code";//'Nairobi';
                SavingsAccount.Gender := MemberCard.Gender;
                SavingsAccount."Last Date Modified" := Today;
                SavingsAccount."Pledge Amount" := Amount;
                // SavingsAccounts."Virtual Member":=TRUE;
                SavingsAccount."Created By" := UserId;
                SavingsAccount.Insert(true);

                AccountCreated := 'Savings account created successfully';
                SendSms('Accounts', MemberCard."Mobile Phone No", AccountCreated);
            end;//**
        end else begin
            AccountCreated := 'Member no. not found';

        end;

    end;


    procedure GetSaccoBranches() response: Text
    begin
        SaccoBranches.Reset;
        SaccoBranches.SetRange(SaccoBranches."Dimension Code", 'BRANCH');
        if SaccoBranches.Find('-') then begin
            repeat
                ReturnList := ReturnList + ':::' + SaccoBranches.Code + '$' + SaccoBranches.Name;
            until SaccoBranches.Next = 0;
        end;
        response := ReturnList;
    end;


    procedure GetDividends(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        if MemberCard.Find('-') then begin
            DividendsProgressionCard.Reset;
            DividendsProgressionCard.SetRange(DividendsProgressionCard."Member No", MemberNo);

            if DividendsProgressionCard.Find('-') then begin
                repeat
                    ReturnDecimal := ReturnDecimal + DividendsProgressionCard."Gross Dividends";
                until DividendsProgressionCard.Next = 0;
            end;

        end;
        exit(ReturnDecimal);
    end;


    procedure GetNetDividends(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        if MemberCard.Find('-') then begin
            DividendsProgressionCard.Reset;
            DividendsProgressionCard.SetRange(DividendsProgressionCard."Member No", MemberNo);

            if DividendsProgressionCard.Find('-') then begin
                repeat
                    ReturnDecimal := ReturnDecimal + DividendsProgressionCard."Net Dividends";
                until DividendsProgressionCard.Next = 0;
            end;

        end;
        exit(ReturnDecimal);
    end;


    procedure GetWTaxDividends(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        if MemberCard.Find('-') then begin
            DividendsProgressionCard.Reset;
            DividendsProgressionCard.SetRange(DividendsProgressionCard."Member No", MemberNo);

            if DividendsProgressionCard.Find('-') then begin
                repeat
                    ReturnDecimal := ReturnDecimal + DividendsProgressionCard."Witholding Tax";
                until DividendsProgressionCard.Next = 0;
            end;

        end;
        exit(ReturnDecimal);
    end;


    procedure GetCapitalizedDividends(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        if MemberCard.Find('-') then begin
            DividendsProgressionCard.Reset;
            DividendsProgressionCard.SetRange(DividendsProgressionCard."Member No", MemberNo);

            if DividendsProgressionCard.Find('-') then begin
                repeat
                // ReturnDecimal :=ReturnDecimal+DividendsProgressionCard.;
                until DividendsProgressionCard.Next = 0;
            end;

        end;
        exit(ReturnDecimal);
    end;


    procedure GetAllocatedDividends(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", MemberNo);
        if MemberCard.Find('-') then begin
            DividendInstructionsCard.Reset;
            DividendInstructionsCard.SetRange(DividendInstructionsCard."Member No.", MemberNo);

            if DividendInstructionsCard.Find('-') then begin
                repeat
                    ReturnDecimal := ReturnDecimal + DividendInstructionsCard.Amount;
                until DividendInstructionsCard.Next = 0;
            end;

        end;
        exit(ReturnDecimal);
    end;


    procedure GetRebatesAdvance(MemberNo: Text): Decimal
    begin
        ReturnDecimal := 0;

        exit(ReturnDecimal);
    end;


    procedure GetPayrollPeriods() response: Text
    begin
        PRPayrollPeriods.Reset;

        if PRPayrollPeriods.Find('-') then begin
            repeat
                ReturnList := ReturnList + ':::' + Format(PRPayrollPeriods."Date Opened") + '$' + PRPayrollPeriods."Period Name";
            until PRPayrollPeriods.Next = 0;
        end;
        response := ReturnList;
    end;


    procedure GetLoanLastPaymentDate(LoanNo: Code[20]): Date
    begin
        ReturnDecimal := 0;
        CreditLedgerEntry.Reset;
        CreditLedgerEntry.SetRange("Loan No", LoanNo);
        CreditLedgerEntry.SetCurrentkey("Posting Date");
        if CreditLedgerEntry.FindLast then begin
            ReturnDate := CreditLedgerEntry."Posting Date";
            Message(CreditLedgerEntry."Document No.");
        end;

        exit(ReturnDate);
    end;


    procedure MemberUpdate(IdNo: Text; BosaNo: Text; Gender: Text; maritalStatus: Text; phoneNo: Text; PersonalEmail: Text; dob: Date; Currentddress: Text; jobTitle: Text): Text
    begin
        ReturnList := 'ERROR: Member details change request failed. ';
        MemberCard.Reset;
        MemberCard.SetRange(MemberCard."No.", BosaNo);
        if MemberCard.Find('-') then begin
            //check if member application is exisiting


            ReturnList := 'ERROR: Member details found. ';
            MemberCardChanges.Reset;
            //MemberCardChanges.SETRANGE("Account Type",MemberChanges."Account Type"::Member );
            MemberCardChanges.SetRange("Account Type", MemberCardChanges."account type"::Member);
            MemberCardChanges.SetRange(MemberCardChanges."Account No.", BosaNo);
            if MemberCardChanges.Find('-') then begin
                if ((MemberCardChanges.Status = MemberCardChanges.Status::Open) or (MemberCardChanges.Status = MemberCardChanges.Status::Pending)) then
                    ReturnList := 'ERROR: You already have an existing profile change request. Kindly contact customer care for more information. ';
            end
            else begin
                ReturnList := 'ERROR: Member details change request record dont  exists. ';
                MemberChanges.Reset;
                MemberChanges."Account Type" := MemberChanges."account type"::Member;
                MemberChanges."Application Date" := Today;
                MemberChanges."Account No." := BosaNo;
                MemberChanges.Validate("Account No.");
                MemberChanges."Created By" := UserId;

                if Gender <> '' then begin
                    if (Gender = 'Male') then MemberChanges.Gender := MemberChanges.Gender::" " else MemberChanges.Gender := MemberChanges.Gender::Male;
                end;
                if maritalStatus <> '' then begin
                    if maritalStatus = 'Divorced' then MemberChanges."Marital Status" := MemberChanges."marital status"::Devorced;
                    if maritalStatus = 'Married' then MemberChanges."Marital Status" := MemberChanges."marital status"::Married;
                    if maritalStatus = 'Single' then MemberChanges."Marital Status" := MemberChanges."marital status"::Single;
                    if maritalStatus = 'Widow' then MemberChanges."Marital Status" := MemberChanges."marital status"::Widow;
                    if maritalStatus = 'Widower' then MemberChanges."Marital Status" := MemberChanges."marital status"::Widower;
                end;
                MemberChanges.Validate(MemberChanges."Marital Status");
                MemberChanges.Validate(MemberChanges.Gender);
                MemberChanges."Phone No." := phoneNo;
                MemberChanges."E-Mail" := PersonalEmail;
                MemberChanges."Current Address" := Currentddress;
                MemberChanges."Date of Birth" := dob;
                //MemberChanges."Payroll/Staff No." :=jobTitle;
                MemberChanges.Insert(true);

                //sendapproval
                SendApproval(MemberChanges);
                ReturnList := 'OK, Member details change request under processing. ';

                SendSmsToMember.SendSms(Optionsms::"Account Status", MemberCard."Phone No.", ReturnList, '', '', false);

            end;
        end;// ELSE ReturnList :='ERROR: There is a change request undergoing approval';
        exit(ReturnList);
    end;


    procedure GetPrimeAccount(MemberNo: Text) PrimeAccount: Code[50]
    begin
        SavingsAccount.Reset;
        SavingsAccount.SetRange(SavingsAccount."Member No.", MemberNo);
        SavingsAccount.SetRange(SavingsAccount."Product Type", '801');
        if SavingsAccount.Find('+') then begin
            PrimeAccount := SavingsAccount."No.";

        end;
    end;


    procedure GenerateCheckOffStatement(IdNo: Text; AccountNo: Text): Text
    begin
        filename := FILEFOLDER + IdNo;
        filename += '.xlsx';
        //TODO if Exists(filename) then
        // Erase(filename);

        CheckOffHeader.Reset;
        CheckOffHeader.SetRange(CheckOffHeader."No.", AccountNo);

        //MemberCard.SETRANGE(MemberCard."Date Filter",20140101D,20150909D);
        if CheckOffHeader.Find('-') then begin
            Report.SaveAs(Report::"Checkoff Advice - Cummulative", '', ReportFormat::Excel, VarVariant);
        end;
        exit(filename);
    end;


    procedure GetTransactionalNumber(AccountNo: Text): Text
    begin
        ReturnList := '0';
        SavingsAccount.Reset;
        SavingsAccount.SetRange("No.", AccountNo);
        //SavingsAccount.SETRANGE("Product Type",'');
        SavingsAccount.SetRange(Status, SavingsAccount.Status::Active);

        if SavingsAccount.Find('-') then begin
            ReturnList := SavingsAccount."Transactional Mobile No";
        end;

        exit(ReturnList);
    end;


    procedure GetAccountName(AccountNumber: Text) AccountName: Text
    begin
        AccountName := ':::';
        if SavingsAccount.Get(AccountNumber) then begin
            AccountName := AccountName + SavingsAccount."No." + ':::' + SavingsAccount.Name + ':::';
        end;
    end;

    VAR
        RECREF: RecordRef;
        ISTREAM: InStream;
        OUTSTREAM: OutStream;
}
