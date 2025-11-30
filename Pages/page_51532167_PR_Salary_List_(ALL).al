#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532167 "PR Salary List (ALL)"
{
    ApplicationArea = All;
    CardPageID = "PR Header Salary Card - ALL";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Navigate,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "HR Employees";
    SourceTableView = where(Status = const(Active));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; REC."No.")
                {
                    ApplicationArea = All;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    ApplicationArea = All;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                }
                field("Date Of Join"; Rec."Date Of Join")
                {
                    ApplicationArea = All;
                }
                field("Contract Type"; Rec."Contract Type")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field("Posting Group"; Rec."Posting Group")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field(Status; REC.Status)
                {
                    ApplicationArea = All;
                    Caption = 'Employment Status';
                    Style = StandardAccent;
                    StyleExpr = true;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Transactions)
            {
                Caption = 'Transactions';
                action("Assign Earning/Deductions")
                {
                    ApplicationArea = All;
                    Caption = 'Assign Earning/Deductions';
                    Image = List;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "PR Employee Transactions";
                    RunPageLink = "Employee Code" = field("No.");
                }
            }
        }
        area(processing)
        {
            action(ViewPayslip)
            {
                ApplicationArea = All;
                Caption = 'View Payslip';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    PRPeriod.Reset;
                    PRPeriod.SetRange(PRPeriod.Closed, false);
                    if PRPeriod.Find('-') then begin
                        SelectedPeriod := PRPeriod."Date Opened";
                    end else begin
                        Error('No Payroll period found');
                    end;

                    //Display payslip report
                    PRSalaryCard.SetRange("Employee Code", REC."No.");
                    PRSalaryCard.SetRange(PRSalaryCard."Period Filter", SelectedPeriod);

                    Report.Run(Report::"PR Individual Payslip", true, false, PRSalaryCard);
                end;
            }
            action("Process Payroll")
            {
                ApplicationArea = All;
                Caption = 'Process Payroll';
                Image = PayrollStatistics;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Text000: label '@1@@@@@@@@@@@@@@@@@@@@@';
                begin

                    PRPeriod.Reset;
                    PRPeriod.SetRange(PRPeriod.Closed, false);
                    if PRPeriod.Find('-') then begin
                        SelectedPeriod := PRPeriod."Date Opened";
                    end else begin
                        Error('No Payroll period found');
                    end;

                    if PRSalaryCard.Get(REC."No.") then begin
                        HREmployeePR.Reset;
                        HREmployeePR.SetRange(HREmployeePR.Status, HREmployeePR.Status::Active);
                        if HREmployeePR.Find('-') then begin
                            ProgressWindow.Open('Processing Salary #1#################################################################');
                            repeat
                                ProgressWindow.Update(1, HREmployeePR."No." + ':' + HREmployeePR."Full Name");
                                if PRSalaryCard.Get(HREmployeePR."No.") then begin
                                    ProcessPayroll.fnProcesspayroll(HREmployeePR."No.", HREmployeePR."Date Of Join"
                                    , PRSalaryCard."Basic Pay", PRSalaryCard."Pays PAYE", PRSalaryCard."Pays NSSF", PRSalaryCard."Pays NHIF"
                                    , SelectedPeriod, SelectedPeriod, '', '', HREmployeePR."Date Of Leaving", true,
                                    HREmployeePR."Department Code", PRSalaryCard."Insurance Certificate?", PRSalaryCard."Disable NHIF Relief", PRSalaryCard."Disable Payee");
                                end else begin
                                    //ERROR('Employee not found in PR Salary Card table, please capture Basic PY information');
                                end;
                            until HREmployeePR.Next = 0;
                            ProgressWindow.Close;
                        end;

                        Commit;

                        //CODEUNIT
                        PRSalaryCard.Reset;
                        PRSalaryCard.SetRange("Employee Code", REC."No.");
                        PRSalaryCard.SetRange(PRSalaryCard."Period Filter", SelectedPeriod);

                        //AFTER SUCCESS PROCSSING PRINT INDIVIDUAL PAYSLIP
                        Report.Run(Report::"PR Individual Payslip", true, false, PRSalaryCard);
                    end;
                end;
            }
            action("Process Current")
            {
                ApplicationArea = All;
                Caption = 'Process Current';
                Image = Period;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    Text000: label '@1@@@@@@@@@@@@@@@@@@@@@';
                begin

                    PRPeriod.Reset;
                    PRPeriod.SetRange(PRPeriod.Closed, false);
                    if PRPeriod.Find('-') then begin
                        SelectedPeriod := PRPeriod."Date Opened";
                    end else begin
                        Error('No Payroll period found');
                    end;

                    if PRSalaryCard.Get(REC."No.") then begin
                        HREmployeePR.Reset;
                        HREmployeePR.SetRange(HREmployeePR.Status, HREmployeePR.Status::Active);
                        HREmployeePR.SetRange(HREmployeePR."No.", REC."No.");
                        if HREmployeePR.Find('-') then begin
                            ProgressWindow.Open('Processing Salary #1#################################################################');
                            repeat
                                ProgressWindow.Update(1, HREmployeePR."No." + ':' + HREmployeePR."Full Name");
                                if PRSalaryCard.Get(HREmployeePR."No.") then begin
                                    ProcessPayroll.fnProcesspayroll(HREmployeePR."No.", HREmployeePR."Date Of Join"
                                    , PRSalaryCard."Basic Pay", PRSalaryCard."Pays PAYE", PRSalaryCard."Pays NSSF", PRSalaryCard."Pays NHIF"
                                    , SelectedPeriod, SelectedPeriod, '', '', HREmployeePR."Date Of Leaving", true,
                                    HREmployeePR."Department Code", PRSalaryCard."Insurance Certificate?", PRSalaryCard."Disable NHIF Relief", PRSalaryCard."Disable Payee");
                                end else begin
                                    //ERROR('Employee not found in PR Salary Card table, please capture Basic PY information');
                                end;
                            until HREmployeePR.Next = 0;
                            ProgressWindow.Close;
                        end;

                        Commit;

                        //CODEUNIT
                        PRSalaryCard.Reset;
                        PRSalaryCard.SetRange("Employee Code", REC."No.");
                        PRSalaryCard.SetRange(PRSalaryCard."Period Filter", SelectedPeriod);

                        //AFTER SUCCESS PROCSSING PRINT INDIVIDUAL PAYSLIP
                        Report.Run(Report::"PR Individual Payslip", true, false, PRSalaryCard);
                    end;
                end;
            }
            action("Salary Increment")
            {
                ApplicationArea = All;
                Caption = 'Salary Increment';
                Image = Sales;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Report "Salary increment";
            }
            action("Check Off Advice")
            {
                ApplicationArea = All;
                Caption = 'Check off Advice';
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    /*
                    PRPeriod.RESET;
                    PRPeriod.SETRANGE(PRPeriod.Closed,FALSE);
                    IF PRPeriod.FIND('-') THEN
                      BEGIN
                        Loans.RESET;
                        Loans.SETRANGE(Loans.Posted,TRUE);
                        Loans.SETRANGE(Loans."Loan Product Type",)
                        IF Loans.FIND('-') THEN
                          BEGIN
                          REPEAT
                              PREmployeeTrans.RESET;
                              BEGIN
                              PREmployeeTrans.INIT;
                              PREmployeeTrans."Employee Code":=Loans."Staff No";
                              PREmployeeTrans."Transaction Code":=TCode;
                              PREmployeeTrans."Amortized Loan Total Repay Amt":=Loans.Repayment;
                              PREmployeeTrans.Balance:=Loans."Approved Amount";
                              PREmployeeTrans."Loan Interest Rate":=Loans.Interest;
                              PREmployeeTrans."Loan Number":=Loans."Loan No.";
                              PREmployeeTrans.INSERT;
                            END;
                         UNTIL PREmployeeTrans.NEXT=0;
                       END
                      END;*/


                    PRPeriod.Reset;
                    PRPeriod.SetRange(PRPeriod.Closed, false);
                    if PRPeriod.Find('-') then
                        HREMP.Reset;
                    HREMP.SetRange(Status, HREMP.Status::Active);
                    HREMP.SetRange("No.", '20037');
                    if HREMP.Find('-') then begin
                        repeat
                            Loans.Reset;
                            Loans.SetRange(Loans.Posted, true);
                            Loans.SetRange("Staff No", HREMP."No.");
                            Loans.SetRange("Loan Span", Loans."loan span"::"Long Term");
                            Loans.SetFilter("Outstanding Balance", '>0');
                            if Loans.Find('-') then begin
                                repeat
                                    PRTransCodes.Reset;
                                    PRTransCodes.SetRange(PRTransCodes."Transaction Code", Loans."Loan Product Type");
                                    if PRTransCodes.FindFirst then begin
                                        PREmployeeTrans.Reset;
                                        PREmployeeTrans.SetRange("Loan Number", Loans."Loan No.");
                                        PREmployeeTrans.SetRange("Transaction Code", PRTransCodes."Transaction Code");
                                        if not PREmployeeTrans.FindFirst then begin

                                            Message('KKY');
                                        end else begin
                                            Message('Y');
                                            PREmployeeTrans.Init;
                                            PREmployeeTrans."Employee Code" := Loans."Staff No";
                                            PREmployeeTrans."Transaction Code" := PRTransCodes."Transaction Code";
                                            PREmployeeTrans."Transaction Name" := PRTransCodes."Transaction Name";
                                            PREmployeeTrans."Amortized Loan Total Repay Amt" := Loans.Repayment;
                                            PREmployeeTrans."Payroll Period" := PRPeriod."Date Opened";
                                            PREmployeeTrans.Balance := Loans."Approved Amount";
                                            PREmployeeTrans."Loan Interest Rate" := Loans.Interest;
                                            PREmployeeTrans."Loan Number" := Loans."Loan No.";
                                            PREmployeeTrans.Insert;
                                        end;
                                    end;
                                until Loans.Next = 0;
                            end;
                        until HREMP.Next = 0;
                    end;

                end;
            }
            action("Update Loan Deductions")
            {
                ApplicationArea = All;
                Caption = 'Update Loan Deductions';
                Image = UnlimitedCredit;
                Promoted = true;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PRTransactionCodes: Record "prTransaction Codes";
                    PREmployeeTransactions: Record "PR Employee Transactions";
                    HREmployees: Record "HR Employees";
                    ProductFactory: Record "Product Factory";
                    Loans: Record Loans;
                    PRTransactionCodesN: Record "prTransaction Codes";
                    PREmployeeTransactionsN: Record "PR Employee Transactions";
                    PayPeriod: Record "PR Payroll Periods";
                    dtOpenPeriod: Date;
                    strPeriodName: Text;
                begin
                    if not Confirm('Are you sure you want to update staff loan details?') then exit;
                    PayPeriod.SetRange(PayPeriod.Closed, false);
                    if PayPeriod.Find('-') then begin
                        strPeriodName := PayPeriod."Period Name";
                        dtOpenPeriod := PayPeriod."Date Opened";
                        //MESSAGE(FORMAT(dtOpenPeriod));
                    end;
                    if PRSalaryCard.Get(REC."No.") then begin
                        HREmployees.Reset;
                        //HREmployees.SETRANGE("No.",'07MM');
                        //HREmployees.SETRANGE("No.",Rec."No.");
                        HREmployees.SetRange(HREmployees.Status, HREmployees.Status::Active);
                        if HREmployees.Find('-') then begin
                            //IF HREmployees.GET("No.") THEN
                            //  BEGIN
                            repeat
                                Loans.Reset;
                                Loans.SetRange("Staff No", HREmployees."No.");
                                //Loans.SETFILTER("Outstanding Balance",'>%1',0);
                                if Loans.Find('-') then begin
                                    repeat
                                        //  MESSAGE(Loans."Loan Product Type");
                                        PRTransactionCodes.Reset;
                                        //PRTransactionCodes.SETRANGE(CustomerPostingGroup,'LOANS');
                                        PRTransactionCodes.SetRange(PRTransactionCodes."Transaction Code", Loans."Loan Product Type");
                                        if PRTransactionCodes.Find('-') then begin
                                            repeat
                                                //   MESSAGE('Hereii %1',PRTransactionCodes."Loan Product Type");
                                                PREmployeeTransactions.Reset;
                                                PREmployeeTransactions.SetRange("Employee Code", HREmployees."No."/*'26MM'*/);
                                                PREmployeeTransactions.SetRange("Transaction Code", PRTransactionCodes."Transaction Code");
                                                PREmployeeTransactions.SetRange(PREmployeeTransactions."Payroll Period", dtOpenPeriod);
                                                if PREmployeeTransactions.Find('-') then begin
                                                    repeat
                                                        /*//Modify existing
                                                        Loans.CALCFIELDS("Outstanding Balance","Outstanding Interest","Outstanding Bills");
                                                        //MESSAGE(HREmployees."No.");
                                                        //PREmployeeTransactions."Loan Number":=Loans."Loan No.";
                                                        IF Loans."Loan Principle Repayment"<>0 THEN
                                                        PREmployeeTransactions.Amount:=ABS(Loans."Loan Principle Repayment")+ABS(Loans."Outstanding Interest") ELSE
                                                        PREmployeeTransactions.Amount:=ABS(Loans."Approved Amount"/Loans.Installments)+ABS(Loans."Outstanding Interest");
                                                        PREmployeeTransactions.Balance:=Loans."Outstanding Balance";
                                                        PREmployeeTransactions."Amortized Loan Total Repay Amt":=PREmployeeTransactions.Amount;//PREmployeeTransactions.Amount;//ABS(Loans."Loan Principle Repayment")+ABS(Loans."Outstanding Interest");
                                                        PREmployeeTransactions."Loan Interest Rate":=Loans.Interest;
                                                        PREmployeeTransactions."#of Repayments":=Loans.Installments;
                                                        PREmployeeTransactions."Original Amount":=Loans."Approved Amount";
                                                        */
                                                        if PREmployeeTransactions."Loan Number" <> '' then begin
                                                            LoanApp.Reset;
                                                            LoanApp.SetRange("Loan No.", PREmployeeTransactions."Loan Number");
                                                            LoanApp.SetFilter("Outstanding Balance", '>%1', 0);
                                                            if LoanApp.Find('-') then begin
                                                                PREmployeeTransactions.Validate("Loan Number")
                                                            end else begin
                                                                PREmployeeTransactions.Amount := 0;
                                                                PREmployeeTransactions.Balance := 0;
                                                                PREmployeeTransactions."Amortized Loan Total Repay Amt" := 0;
                                                            end;

                                                            //MESSAGE(PREmployeeTransactions."Loan Number");
                                                            PREmployeeTransactions.Modify;
                                                        end;
                                                    until PREmployeeTransactions.Next = 0;
                                                end;/* ELSE
                                  BEGIN
                                    //Insert if not existing
                    
                    
                                    END;*/
                                                    /*PREmployeeTransactionsN.RESET;
                                                    PREmployeeTransactionsN.SETRANGE("Employee Code",HREmployees."No.");
                                                    PREmployeeTransactionsN.SETRANGE("Transaction Code",PRTransactionCodes."Transaction Code");
                                                    PREmployeeTransactionsN.SETRANGE(PREmployeeTransactionsN."Payroll Period",dtOpenPeriod);
                                                    IF NOT PREmployeeTransactionsN.FIND('-') THEN
                                                      BEGIN
                                                        REPEAT
                                                        //Modify existing
                                                        Loans.CALCFIELDS("Outstanding Balance","Outstanding Interest","Outstanding Bills");
                                                        //MESSAGE(HREmployees."No.");
                                                        PREmployeeTransactionsN.INIT;
                                                        PREmployeeTransactionsN."Employee Code":=HREmployees."No.";
                                                        PREmployeeTransactionsN."Transaction Code":=PRTransactionCodes."Transaction Code";
                                                        PREmployeeTransactionsN."Transaction Name":=PRTransactionCodes."Transaction Name";
                                                        PREmployeeTransactionsN.VALIDATE("Transaction Code");
                                                        //Get the open/current period

                                                        PREmployeeTransactionsN."Loan Number":=Loans."Loan No.";
                                                        IF Loans."Loan Principle Repayment"<>0 THEN
                                                        PREmployeeTransactionsN.Amount:=ABS(Loans."Loan Principle Repayment")+ABS(Loans."Outstanding Interest") ELSE
                                                        PREmployeeTransactionsN.Amount:=ABS(Loans."Approved Amount"/Loans.Installments)+ABS(Loans."Outstanding Interest");
                                                        PREmployeeTransactionsN.Balance:=Loans."Outstanding Balance";
                                                        PREmployeeTransactionsN."Amortized Loan Total Repay Amt":=PREmployeeTransactionsN.Amount;//ABS(Loans."Loan Principle Repayment")+ABS(Loans."Outstanding Interest");
                                                        PREmployeeTransactionsN."Loan Interest Rate":=Loans.Interest;
                                                        PREmployeeTransactionsN."#of Repayments":=Loans.Installments;
                                                        PREmployeeTransactionsN."Original Amount":=Loans."Approved Amount";
                                                        PREmployeeTransactionsN."Payroll Period":=dtOpenPeriod;

                                                        //PREmployeeTransactions.VALIDATE("Loan Number");
                                                        PREmployeeTransactionsN.INSERT;

                                                        UNTIL PREmployeeTransactionsN.NEXT=0;
                                                        END;*/
                                            until PRTransactionCodes.Next = 0;
                                        end;
                                    //PREmployeeTransactions.RESET;
                                    //premp
                                    until Loans.Next = 0;
                                end;
                            until HREmployees.Next = 0;
                        end;
                    end;
                    Message('Update Complete');

                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        UserSetup.Reset;
        UserSetup.SetRange(UserSetup."User ID", UserId);
        if UserSetup.Find('-') then begin
            if UserSetup."Allow Payroll" = false then
                Error('You have no rights')
        end
    end;

    var
        Text000: label '@1@@@@@@@@@@@@@@@@@@@@@';
        PRSalaryCard: Record "PR Salary Card";
        PRPeriod: Record "PR Payroll Periods";
        SelectedPeriod: Date;
        PeriodName: Text[30];
        PeriodMonth: Integer;
        PeriodYear: Integer;
        ProcessPayroll: Codeunit "PR Payroll Processing II";
        HREmployeePR: Record "HR Employees";
        ProgressWindow: Dialog;
        PREmployeeTrans: Record "PR Employee Transactions";
        HREMP: Record "HR Employees";
        i: Integer;
        PRPeriodT: Record "PR Period Transactions";
        PRTransCodes: Record "prTransaction Codes";
        PrevPayrollPeriod: Date;
        LoanStatus: Option " ","Fully Paid","Partly Paid";
        LoanTransCode: Code[10];
        InterestTransCode: Code[10];
        PREmployeeTrans_2: Record "PR Employee Transactions";
        PREmployeeTrans_3: Record "PR Employee Transactions";
        PREmployeeTrans_4: Record "PR Employee Transactions";
        PRTransCodes_2: Record "prTransaction Codes";
        LoanTransCode_2: Code[10];
        InterestTransCode_2: Code[10];
        ApprovalEntry: Record "Approval Entry";
        NewBasicPay: Decimal;
        PrvitalSetup: Record "PR Vital Setup Info";
        Increase: Decimal;
        UserSetup: Record "User Setup";
        Loans: Record Loans;
        TCode: Code[20];
        LoanApp: Record Loans;
}


