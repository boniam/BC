#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532163 "Basic Payroll Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724808)
            {
                systempart(Control1901420308; Outlook)
                {
                }
            }
            group(Control1900724708)
            {
                part(Control17; "My Job Queue")
                {
                    Visible = false;
                }
                part(Control1907692008; "My Customers")
                {
                }
                part(Control1902476008; "My Vendors")
                {
                }
                part(Control1903012608; "Copy Profile")
                {
                    Visible = false;
                }
                systempart(Control1901377608; MyNotes)
                {
                }
            }
        }
    }

    actions
    {
        area(embedding)
        {
            action("General Journals")
            {
                ApplicationArea = All;
                Caption = 'General Journals';
                Image = Journal;
                RunObject = Page "General Journal Batches";
                RunPageView = where("Template Type" = const(General),
                                    Recurring = const(false));
            }
            action(Salary)
            {
                ApplicationArea = All;
                Caption = 'Salary';
                RunObject = Page "Salary List";
                Visible = false;
            }
            action("Absence Registration")
            {
                ApplicationArea = All;
                Caption = 'Absence Registration';
                RunObject = Page "Absence Registration";
            }
            action("Staff Loan Accounts")
            {
                ApplicationArea = All;
                Caption = 'Staff Loan Accounts';
                Image = Customer;
                RunObject = Page "Customer List";
                RunPageView = where("Customer Posting Group" = const('STAFF'));
            }
            //TODO action("Employee Loans")
            // {
            //     ApplicationArea = All;
            //     RunObject = Page prAssignEmployeeLoans;
            // }
            action("Payment Journals")
            {
                ApplicationArea = All;
                Caption = 'Payment Journals';
                Image = Journals;
                RunObject = Page "General Journal Batches";
                RunPageView = where("Template Type" = const(Payments),
                                    Recurring = const(false));
            }
        }
        area(sections)
        {
            group("Human Resources")
            {
                Caption = 'Human Resources';
                action(Employees)
                {
                    ApplicationArea = All;
                    Caption = 'Employees';
                    RunObject = Page "HR Employee List - Pending App";
                }
            }
            group("Employee Tasks")
            {
                Caption = 'Employee Tasks';
                action("Purchase Invoice")
                {
                    ApplicationArea = All;
                    RunObject = Page "Purchase Invoices";
                }
            }
            group("Approval Entries")
            {
                Caption = 'Approval Entries';
                action(Action1102755020)
                {
                    ApplicationArea = All;
                    Caption = 'Approval Entries';
                    RunObject = Page "Approval Entries";
                }
                action("Approval Request Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Approval Request Entries';
                    RunObject = Page "Approval Request Entries";
                }
            }
            group("Payroll Setup")
            {
                Caption = 'Payroll Setup';
                action("Rates & Ceilings")
                {
                    ApplicationArea = All;
                    Caption = 'Rates & Ceilings';
                    RunObject = Page "prRates & Ceilings List";
                }
                action(Dimensions)
                {
                    ApplicationArea = All;
                    Caption = 'Dimensions';
                    RunObject = Page Dimensions;
                }
                action("PAYE Setup")
                {
                    ApplicationArea = All;
                    Caption = 'PAYE Setup';
                    RunObject = Page "prP.A.Y.E Setup";
                }
                action("Transactions Setup")
                {
                    ApplicationArea = All;
                    Caption = 'Transactions Setup';
                    RunObject = Page "PR Transaction Codes List";
                }
                action("Salary Grades")
                {
                    ApplicationArea = All;
                    Caption = 'Salary Grades';
                    RunObject = Page "Salary Grades";
                }
                action("Bank Structure")
                {
                    ApplicationArea = All;
                    Caption = 'Bank Structure';
                    RunObject = Page "PR Bank Accounts";
                }
                action("Membership Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Membership Groups';
                    RunObject = Page "prMembership Groups";
                }
                action("Payroll Type")
                {
                    ApplicationArea = All;
                    Caption = 'Payroll Type';
                    RunObject = Page "prPayroll Type";
                }
                action("Posting Groups")
                {
                    ApplicationArea = All;
                    Caption = 'Posting Groups';
                    RunObject = Page "prEmployee Posting Group";
                }
            }
            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                action("Posted Purchase Receipts")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Receipts';
                    RunObject = Page "Posted Purchase Receipts";
                }
                action("Posted Purchase Invoices")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                }
                action("Employee Loans")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Loans';
                    RunObject = Page prPostedAssignEmployeeLoans;
                }
            }
        }
        area(creation)
        {
            action(Employee)
            {
                ApplicationArea = All;
                Caption = 'Employee';
                Image = Employee;
                RunObject = Page "HR E-Mail Parameters List";
            }
            action(Staff)
            {
                ApplicationArea = All;
                Caption = 'Staff';
                Image = Customer;
                Promoted = false;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;
                RunObject = Page "Customer Card";
                RunPageMode = Create;
            }
            action("Navi&gate")
            {
                ApplicationArea = All;
                Caption = 'Navi&gate';
                Image = Navigate;
                RunObject = Page Navigate;
            }
        }
        area(processing)
        {
            separator(Action67)
            {
                Caption = 'Tasks';
                IsHeader = true;
            }
            action("Journal Transfer")
            {
                ApplicationArea = All;
                Caption = 'Journal Transfer';
                Image = TransferToGeneralJournal;
                RunObject = Report "PR Transfer To Journal";
            }
            action("Period Management")
            {
                ApplicationArea = All;
                Caption = 'Period Management';
                Image = AccountingPeriods;
                RunObject = Page "PR Payroll Periods";
            }
            action(Action1102755089)
            {
                ApplicationArea = All;
                Caption = 'Rates & Ceilings';
                Image = PayrollStatistics;
                RunObject = Page "PR Rates & Ceilings";
            }
            action(Action1102755036)
            {
                ApplicationArea = All;
                Caption = 'Posting Groups';
                Image = Group;
                RunObject = Page "prEmployee Posting Group";
            }
            action("Mass Update Transactions")
            {
                ApplicationArea = All;
                Caption = 'Mass Update Transactions';
                Image = UpdateDescription;
                RunObject = Report "prPayroll Cheque Details";
            }
            action("Allowance Variations")
            {
                ApplicationArea = All;
                Caption = 'Allowance Variations';
                Image = Allocations;
                RunObject = Page "Allowance Var";
            }
            action("Deduction Variations")
            {
                ApplicationArea = All;
                Caption = 'Deduction Variations';
                Image = RemoveLine;
                RunObject = Page "Deductions Var";
            }
            action("Processed Allowance Variations")
            {
                ApplicationArea = All;
                Caption = 'Processed Allowance Variations';
                Image = CalculateCost;
                RunObject = Page "Processed Allowance Variations";
            }
            action("Processed Deduction Variations")
            {
                ApplicationArea = All;
                Caption = 'Processed Deduction Variations';
                Image = CalculateLines;
                RunObject = Page "Processed Deduction Variations";
            }
            action("Generate 13th Month")
            {
                ApplicationArea = All;
                Caption = 'Generate 13th Month';
                Image = CalculateCalendar;
                RunObject = Report "Job Interview results";
            }
            separator(Action1102755043)
            {
                Caption = 'Reset';
            }
            action("Clear Weekend OT")
            {
                ApplicationArea = All;
                Caption = 'Clear Weekend OT';
                Image = ClearLog;
                RunObject = Report "Clear Weekend OT";
            }
            action("Clear Old Code Variations")
            {
                ApplicationArea = All;
                Caption = 'Clear Old Code Variations';
                Image = ClearLog;
                RunObject = Report "Clear Old Code Variations";
            }
            action("Up-Process Variations")
            {
                ApplicationArea = All;
                Caption = 'Up-Process Variations';
                Image = CalculateRegenerativePlan;
                RunObject = Report "Up-Process Variations";
            }
            separator(Action1102755047)
            {
                Caption = 'PAYE Reset';
            }
            action("Mark as Does Not Pay PAYE")
            {
                ApplicationArea = All;
                Caption = 'Mark as Does Not Pay PAYE';
                Image = CheckList;
                RunObject = Report "Mark as DOES NOT pay PAYE";
            }
            action("Mark as Pays PAYE")
            {
                ApplicationArea = All;
                Caption = 'Mark as Pays PAYE';
                Image = CheckList;
                RunObject = Report "Mark as PAYS PAYE";
            }
            action("Update Employee PAYE")
            {
                ApplicationArea = All;
                Caption = 'Update Employee PAYE';
                Image = UpdateDescription;
                RunObject = Report "Update Employee PAYE";
            }
        }
    }
}

