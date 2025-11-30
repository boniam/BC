#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532157 "Payroll Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1)
            {
                //TODO part("Salary List"; "PR Salary List (ALL)")
                // {
                // }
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
    }

    actions
    {
        area(reporting)
        {
            action("Pay Advice")
            {
                ApplicationArea = All;
                Caption = 'Pay Advice';
                Image = Currencies;
                RunObject = Report prPaySlip2Local;
            }
            action("Payroll Benefits")
            {
                ApplicationArea = All;
                Caption = 'Payroll Benefits';
                Image = Resource;
                RunObject = Report "prAllowances Report";
            }
            action("Payroll Deductions")
            {
                ApplicationArea = All;
                Caption = 'Payroll Deductions';
                Image = AdjustEntries;
                RunObject = Report "prDeductions Report";
            }
            action("Payroll Provident Fund")
            {
                ApplicationArea = All;
                Caption = 'Payroll Provident Fund';
                Image = BankContact;
                RunObject = Report P10A;
            }
            action("Ghana Pension Scheme Tier1")
            {
                ApplicationArea = All;
                Caption = 'Ghana Pension Scheme Tier1';
                Image = PaymentForecast;
                RunObject = Report P10;
            }
            action("Ghana Pension Scheme Tier2")
            {
                ApplicationArea = All;
                Caption = 'Ghana Pension Scheme Tier2';
                Image = PaymentHistory;
                RunObject = Report "PR Payroll Summary";
            }
            action("Ghana Pension Old Scheme")
            {
                ApplicationArea = All;
                Caption = 'Ghana Pension Old Scheme';
                Image = Payment;
                RunObject = Report "PR NHIF";
            }
            action("Payroll Bank Details")
            {
                ApplicationArea = All;
                Caption = 'Payroll Bank Details';
                Image = Bank;
                RunObject = Report "PR Other PR Customers (Listin)";
            }
            action("Payroll Bank DetailsByBranch")
            {
                ApplicationArea = All;
                Caption = 'Payroll Bank DetailsByBranch';
                Image = BankAccount;
                RunObject = Report "PR Bank Summary";
            }
            action("prPayroll Bank Summary")
            {
                ApplicationArea = All;
                Caption = 'prPayroll Bank Summary';
                Image = BankAccountStatement;
                RunObject = Report "PR E-Mail Individual Payslip";
            }
            action("Payroll Details")
            {
                ApplicationArea = All;
                Caption = 'Payroll Details';
                Image = CustomerLedger;
                RunObject = Report "prPayroll Details";
            }
            action("GRA Form 51")
            {
                ApplicationArea = All;
                Caption = 'GRA Form 51';
                Image = AdjustVATExemption;
                RunObject = Report "prGRA Form 51";
            }
            action("NAPSA Report")
            {
                ApplicationArea = All;
                Caption = 'NAPSA Report';
                Image = Allocations;
                RunObject = Report prNSSF;
            }
            action("ZRA Form 51")
            {
                ApplicationArea = All;
                Caption = 'ZRA Form 51';
                Image = "1099Form";
                RunObject = Report "prZRA Form 51";
            }
        }
        area(embedding)
        {
            action("Salary List")
            {
                ApplicationArea = All;
                Caption = 'Salary List';
                RunObject = Page "PR Salary List (ALL)";
            }
        }
        area(sections)
        {
            group("Human Resources")
            {
                Caption = 'Human Resources';
                Image = HRSetup;
                action("Approved HR Employee-List (All)")
                {
                    ApplicationArea = All;
                    Caption = 'Approved HR Employee-List (All)';
                    RunObject = Page "HR Employee List - Active";
                }
                action("Approved HR Employee-List (Permanent)")
                {
                    ApplicationArea = All;
                    Caption = 'Approved HR Employee-List (Permanent)';
                    RunObject = Page "HR Employee List - New";
                }
                action("Approved HR Employee-List (Contract)")
                {
                    ApplicationArea = All;
                    Caption = 'Approved HR Employee-List (Contract)';
                    RunObject = Page "HR Employee-List (Contract) Ap";
                }
                action("Approved HR Employee-List (Casuals)")
                {
                    ApplicationArea = All;
                    Caption = 'Approved HR Employee-List (Casuals)';
                    RunObject = Page "HR Employee-List (Casuals) App";
                }
                action("Approved HR Employee-List (Interns)")
                {
                    ApplicationArea = All;
                    Caption = 'Approved HR Employee-List (Interns)';
                    RunObject = Page "HR Employee-List (Interns) App";
                }
            }
            group("Approval Entries")
            {
                Caption = 'Approval Entries';
                Image = Capacities;
                action(Action1102755020)
                {
                    ApplicationArea = All;
                    Caption = 'Approval Entries';
                    RunObject = Page "Approval Entries";
                }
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
            action("Generate Mass Transactions")
            {
                ApplicationArea = All;
                Caption = 'Generate Mass Transactions';
                Image = LedgerEntries;
                RunObject = Report "Generate Mass Transactions";
            }
            action("Allowance Variations")
            {
                ApplicationArea = All;
                Caption = 'Allowance Variations';
                Image = VATEntries;
                RunObject = Page "Allowance Var";
            }
            action("Deductions Variations")
            {
                ApplicationArea = All;
                Caption = 'Deductions Variations';
                Image = WarehouseRegisters;
                RunObject = Page "Deductions Var";
            }
            action("Processed Allowance Variations")
            {
                ApplicationArea = All;
                Caption = 'Processed Allowance Variations';
                Image = AdjustEntries;
                RunObject = Page "Processed Allowance Variations";
            }
            action("Processed Deduction Variations")
            {
                ApplicationArea = All;
                Caption = 'Processed Deduction Variations';
                Image = Allocations;
                RunObject = Page "Processed Deduction Variations";
            }
        }
    }
}

