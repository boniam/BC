#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532917 "HR General Manager Role Centre"
{
    Caption = 'Role Center';
    PageType = RoleCenter;
    PromotedActionCategories = 'Manage,Process,Report,Employees,Jobs,Payroll';

    layout
    {
        area(rolecenter)
        {
            group(Control29)
            {
                part(Control28; "HR General Manager Cue")
                {
                    Caption = 'HR Manager Cue';
                }
                part(Control85; "Copy Profile")
                {
                    Visible = false;
                }
            }
            group(Control26)
            {
                systempart(Control24; MyNotes)
                {
                }
                systempart(Control81; Outlook)
                {
                }
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("HR Jobs")
            {
                ApplicationArea = All;
                Caption = 'HR Jobs';
                Image = Job;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Report "HR Jobs";
            }
            action("HR Employees")
            {
                ApplicationArea = All;
                Caption = 'HR Employees';
                Image = CustomerList;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Report "HR Employee List";
            }
            action("HR Job Occupants")
            {
                ApplicationArea = All;
                Caption = 'HR Job Occupants';
                Image = AddContacts;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Report "HR Job Occupants";
            }
            action("HR Jobs (Vacant & Occupied)")
            {
                ApplicationArea = All;
                Caption = 'HR Jobs (Vacant & Occupied)';
                Image = JobRegisters;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Report "HR Jobs (Vacant)";
            }
            action("HR Job Responsibilities")
            {
                ApplicationArea = All;
                Caption = 'HR Job Responsibilities';
                Image = JobResponsibility;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Report "HR Job Responsibilities";
            }
            action("HR Job Requirements")
            {
                ApplicationArea = All;
                Caption = 'HR Job Requirements';
                Image = JobLines;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Report "HR Job Requirements";
            }
            action("Pay Advice")
            {
                ApplicationArea = All;
                Caption = 'Pay Advice';
                Image = Currencies;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report prPaySlip2Local;
            }
            action("Payroll Benefits")
            {
                ApplicationArea = All;
                Caption = 'Payroll Benefits';
                Image = Resource;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "prAllowances Report";
            }
            action("Payroll Deductions")
            {
                ApplicationArea = All;
                Caption = 'Payroll Deductions';
                Image = AdjustEntries;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "prDeductions Report";
            }
            action("Payroll Provident Fund")
            {
                ApplicationArea = All;
                Caption = 'Payroll Provident Fund';
                Image = BankContact;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report P10A;
            }
            action("Ghana Pension Scheme Tier1")
            {
                ApplicationArea = All;
                Caption = 'Ghana Pension Scheme Tier1';
                Image = PaymentForecast;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report P10;
            }
            action("Ghana Pension Scheme Tier2")
            {
                ApplicationArea = All;
                Caption = 'Ghana Pension Scheme Tier2';
                Image = PaymentHistory;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "PR Payroll Summary";
            }
            action("Ghana Pension Old Scheme")
            {
                ApplicationArea = All;
                Caption = 'Ghana Pension Old Scheme';
                Image = Payment;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "PR NHIF";
            }
            action("Payroll Bank Details")
            {
                ApplicationArea = All;
                Caption = 'Payroll Bank Details';
                Image = Bank;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "PR Other PR Customers (Listin)";
            }
            action("Payroll Bank DetailsByBranch")
            {
                ApplicationArea = All;
                Caption = 'Payroll Bank DetailsByBranch';
                Image = BankAccount;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "PR Bank Summary";
            }
            action("prPayroll Bank Summary")
            {
                ApplicationArea = All;
                Caption = 'prPayroll Bank Summary';
                Image = BankAccountStatement;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "PR E-Mail Individual Payslip";
            }
            action("Payroll Details")
            {
                ApplicationArea = All;
                Caption = 'Payroll Details';
                Image = CustomerLedger;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "prPayroll Details";
            }
            action("GRA Form 51")
            {
                ApplicationArea = All;
                Caption = 'GRA Form 51';
                Image = AdjustVATExemption;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "prGRA Form 51";
            }
            action("NAPSA Report")
            {
                ApplicationArea = All;
                Caption = 'NAPSA Report';
                Image = Allocations;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report prNSSF;
            }
            action("ZRA Form 51")
            {
                ApplicationArea = All;
                Caption = 'ZRA Form 51';
                Image = "1099Form";
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Report "prZRA Form 51";
            }
        }
        area(sections)
        {
            group("Jobs Management")
            {
                Caption = 'Jobs Management';
                Image = ResourcePlanning;
                action(Action58)
                {
                    ApplicationArea = All;
                    Caption = 'HR Jobs';
                    Image = Job;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "HR Jobs List";
                }
                separator(Action3)
                {
                }
                action("HR Job Qualifications")
                {
                    ApplicationArea = All;
                    Caption = 'HR Job Qualifications';
                    RunObject = Page "HR Job Qualifications";
                }
            }
            group("Recruitment Management")
            {
                Caption = 'Recruitment Management';
                Image = Marketing;
                action("HR Employee Requisitions")
                {
                    ApplicationArea = All;
                    Caption = 'HR Employee Requisitions';
                    RunObject = Page "HR Employee Requisitions List";
                }
                action("HR Job Applications")
                {
                    ApplicationArea = All;
                    Caption = 'HR Job Applications';
                    RunObject = Page "HR Job Applications List";
                }
                action("HR Shortlisting")
                {
                    ApplicationArea = All;
                    Caption = 'HR Shortlisting';
                    RunObject = Page "HR Shortlisting List";
                }
                action("HR Job Applicant(s) Qualified")
                {
                    ApplicationArea = All;
                    Caption = 'HR Job Applicant(s) Qualified';
                    RunObject = Page "HR Job Applicants Qualified Ca";
                }
                action("HR Job Applicant(s) UnQualified")
                {
                    ApplicationArea = All;
                    Caption = 'HR Job Applicant(s) UnQualified';
                    RunObject = Page "HR Applicants UnQualified L";
                }
                action("HR Successful Job Applicant(s)")
                {
                    ApplicationArea = All;
                    Caption = 'HR Successful Job Applicant(s)';
                    RunObject = Page "HR Job Applicants Qualified Ca";
                }
                action("HR Job Applicants Uploaded")
                {
                    ApplicationArea = All;
                    Caption = 'HR Job Applicants Uploaded';
                    RunObject = Page "HR Job Applicants Uploaded";
                }
                action("HR Employee Requisitions Approved")
                {
                    ApplicationArea = All;
                    Caption = 'HR Employee Requisitions Approved';
                    RunObject = Page "HR Employee Reqs List Approved";
                }
            }
            group("Employee Management")
            {
                Caption = 'Employee Management';
                Image = HumanResources;
                action("HR Induction Schedule")
                {
                    ApplicationArea = All;
                    Caption = 'HR Induction Schedule';
                    RunObject = Page "HR Induction Schedule List";
                }
                action("Unapproved HR Employee-List (All)")
                {
                    ApplicationArea = All;
                    Caption = 'Unapproved HR Employee-List (All)';
                    RunObject = Page "HR Employee List - Pending App";
                }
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
                action("Deactivated HR Employee-List")
                {
                    ApplicationArea = All;
                    Caption = 'Deactivated HR Employee-List';
                    RunObject = Page "HR Employee-List Disabled";
                }
            }
            group("Employee Confirmation")
            {
                Caption = 'Employee Confirmation';
                Image = Confirm;
                action("HR Employee Confirmation")
                {
                    ApplicationArea = All;
                    Caption = 'HR Employee Confirmation';
                    RunObject = Page "HR Employee Confirmation List";
                }
            }
            group("Employee Promotion")
            {
                Caption = 'Employee Promotion';
                Image = ExecuteBatch;
                action("HR Promotion Recommendations")
                {
                    ApplicationArea = All;
                    Caption = 'HR Promotion Recommendations';
                    RunObject = Page "HR Promotion Recommend List";
                }
                action("Effected HR Promotion Recommendations")
                {
                    ApplicationArea = All;
                    Caption = 'Effected HR Promotion Recommendations';
                    RunObject = Page "HR Promotion Recommend AppList";
                }
            }
            group("Employee Transfer")
            {
                Caption = 'Employee Transfer';
                Image = Departments;
                action("HR Employee Transfer")
                {
                    ApplicationArea = All;
                    Caption = 'HR Employee Transfer';
                    RunObject = Page "HR Employee Transfer List";
                }
                action("Effected HR Employee Transfer")
                {
                    ApplicationArea = All;
                    Caption = 'Effected HR Employee Transfer';
                    RunObject = Page "HR Employee Transfer List Effe";
                }
            }
            group("Asset Transfer")
            {
                Caption = 'Asset Transfer';
                Image = FixedAssets;
                action("HR Asset Transfer")
                {
                    ApplicationArea = All;
                    Caption = 'HR Asset Transfer';
                    RunObject = Page "HR Asset Transfer List";
                }
                action("Effected HR Asset Transfer")
                {
                    ApplicationArea = All;
                    Caption = 'Effected HR Asset Transfer';
                    RunObject = Page "HR EffectedAsset Transfer List";
                }
            }
            group("Overtime Management")
            {
                Caption = 'Overtime Management';
                Image = Reconcile;
                action("HR Overtime")
                {
                    ApplicationArea = All;
                    Caption = 'HR Overtime';
                    RunObject = Page "HR Overtime List";
                }
                action("HR Overtime Rates")
                {
                    ApplicationArea = All;
                    Caption = 'HR Overtime Rates';
                    RunObject = Page "HR Overtime Rates List";
                }
                action("HR Converted Overtime")
                {
                    ApplicationArea = All;
                    Caption = 'HR Converted Overtime';
                    RunObject = Page "HR Overtime List - Converted";
                }
            }
            group("360 degrees Appraisal")
            {
                Caption = '360 degrees Appraisal';
                Image = Calculator;
                action("HR 360 Appraisals List - Appraisee")
                {
                    ApplicationArea = All;
                    Caption = 'HR 360 Appraisals List - Appraisee';
                    RunObject = Page "HR 360 Appraisals List - TS";
                }
                action("HR 360 Appraisals List - Supervisor")
                {
                    ApplicationArea = All;
                    Caption = 'HR 360 Appraisals List - Supervisor';
                    RunObject = Page "HR 360 Appraisals List - TA";
                }
                action("HR 360 Appraisals List - Evaluation")
                {
                    ApplicationArea = All;
                    Caption = 'HR 360 Appraisals List - Evaluation';
                    RunObject = Page "HR 360 Appraisals List - EV";
                }
                action("HR Appraisal Evaluation Areas - Job Specific")
                {
                    ApplicationArea = All;
                    Caption = 'HR Appraisal Evaluation Areas - Job Specific';
                    RunObject = Page "HR Appraisal Eval Areas - JS";
                }
                action("HR Appraisal Evaluation Areas - Employee's Peers")
                {
                    ApplicationArea = All;
                    Caption = 'HR Appraisal Evaluation Areas - Employee''s Peers';
                    RunObject = Page "HR Appraisal Eval Areas - EP";
                }
                action("HR Appraisal Evaluation Areas - Employee's Subordinates")
                {
                    ApplicationArea = All;
                    Caption = 'HR Appraisal Evaluation Areas - Employee''s Subordinates';
                    RunObject = Page "HR Appraisal Eval Areas - ES";
                }
                action("HR Appraisal Evaluation Areas - External Sources")
                {
                    ApplicationArea = All;
                    Caption = 'HR Appraisal Evaluation Areas - External Sources';
                    RunObject = Page "HR Appraisal Eval Areas - ExS";
                }
                action("Human Resource Unit of Measure")
                {
                    ApplicationArea = All;
                    Caption = 'Human Resource Unit of Measure';
                    RunObject = Page "Human Resource Unit of Measure";
                }
            }
            group("BSC Appraisal")
            {
                Caption = 'BSC Appraisal';
                Image = CostAccounting;
                action("HR BSC List Target Setting")
                {
                    ApplicationArea = All;
                    Caption = 'HR BSC List Target Setting';
                    RunObject = Page "HR BSC List Targets";
                }
                action("HR BSC List Review")
                {
                    ApplicationArea = All;
                    Caption = 'HR BSC List Review';
                    RunObject = Page "HR BSC List Review";
                }
                action("HR BSC List End Year")
                {
                    ApplicationArea = All;
                    Caption = 'HR BSC List End Year';
                    RunObject = Page "HR BSC List End Year";
                }
            }
            group("Training Management")
            {
                Caption = 'Training Management';
                Image = Payables;
                action("HR Training Needs")
                {
                    ApplicationArea = All;
                    Caption = 'HR Training Needs';
                    RunObject = Page "HR Training Needs List";
                }
                action("HR Training Applications")
                {
                    ApplicationArea = All;
                    Caption = 'HR Training Applications';
                    RunObject = Page "HR Training Application List";
                }
                action("HR Training Applications - Approved")
                {
                    ApplicationArea = All;
                    Caption = 'HR Training Applications - Approved';
                    RunObject = Page "HR Training App List -Approved";
                }
            }
            group("Succession Planning")
            {
                Caption = 'Succession Planning';
                Image = ResourcePlanning;
                action("HR Jobs to Succeed")
                {
                    ApplicationArea = All;
                    Caption = 'HR Jobs to Succeed';
                    RunObject = Page "HR Jobs to Succeed List";
                }
                action("HR Succession Planning List")
                {
                    ApplicationArea = All;
                    Caption = 'HR Succession Planning List';
                    RunObject = Page "HR Succession Planning List";
                }
            }
            group("Disciplinary Management")
            {
                Caption = 'Disciplinary Management';
                Image = Statistics;
                action("HR Disciplinary Cases")
                {
                    ApplicationArea = All;
                    Caption = 'HR Disciplinary Cases';
                    RunObject = Page "HR Disciplinary Cases List N";
                }
                action("HR Closed Disciplinary Cases")
                {
                    ApplicationArea = All;
                    Caption = 'HR Closed Disciplinary Cases';
                    RunObject = Page "HR Disciplinary Cases ListClsd";
                }
                action("HR Disciplinary Actions")
                {
                    ApplicationArea = All;
                    Caption = 'HR Disciplinary Actions';
                    RunObject = Page "HR Disciplinary Actions";
                }
            }
            group("Leave Management")
            {
                Caption = 'Leave Management';
                Image = Capacities;
                action("HR Leave Applications")
                {
                    ApplicationArea = All;
                    Caption = 'HR Leave Applications';
                    RunObject = Page "HR Leave Applications List";
                }
                action("HR Leave Reimbursments")
                {
                    ApplicationArea = All;
                    Caption = 'HR Leave Reimbursments';
                    RunObject = Page "HR Leave Reimbursment List";
                }
                action("HR Leave Types")
                {
                    ApplicationArea = All;
                    Caption = 'HR Leave Types';
                    RunObject = Page "HR Leave Types";
                }
                action("HR Leave Periods")
                {
                    ApplicationArea = All;
                    Caption = 'HR Leave Periods';
                    RunObject = Page "HR Leave Period List";
                }
                action("HR Leave Applications History")
                {
                    ApplicationArea = All;
                    Caption = 'HR Leave Applications History';
                    RunObject = Page "HR Leave Applications History";
                }
            }
            group("Company Activities")
            {
                Caption = 'Company Activities';
                Image = Dimensions;
                action("HR Company Activities")
                {
                    ApplicationArea = All;
                    Caption = 'HR Company Activities';
                    RunObject = Page "HR Company Activities List";
                }
                action("HR Closed Company Activities")
                {
                    ApplicationArea = All;
                    Caption = 'HR Closed Company Activities';
                    RunObject = Page "HR Company Activities List Clo";
                }
            }
            group("Exit Management")
            {
                Caption = 'Exit Management';
                Image = Alerts;
                action("HR Exit Interviews")
                {
                    ApplicationArea = All;
                    Caption = 'HR Exit Interviews';
                    RunObject = Page "HR Exit Interview list";
                }
                action("HR Closed Exit Interviews")
                {
                    ApplicationArea = All;
                    Caption = 'HR Closed Exit Interviews';
                    RunObject = Page "Closed HR Exit Interview list";
                }
            }
            group(Approvals)
            {
                Caption = 'Approvals';
                Image = AdministrationSalesPurchases;
                action("Approval Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Approval Entries';
                    RunObject = Page "Approval Entries";
                }
            }
        }
    }
}

