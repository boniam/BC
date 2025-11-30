#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532102 "HR Setup"
{
    ApplicationArea = All;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    RefreshOnActivate = false;
    SourceTable = "HR Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Default Leave Posting Template"; Rec."Default Leave Posting Template")
                {
                    ApplicationArea = All;
                }
                field("Positive Leave Posting Batch"; Rec."Positive Leave Posting Batch")
                {
                    ApplicationArea = All;
                }
                field("Negative Leave Posting Batch"; Rec."Negative Leave Posting Batch")
                {
                    ApplicationArea = All;
                }
            }
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Job ID Nos"; Rec."Job ID Nos")
                {
                    ApplicationArea = All;
                }
                field("Employee Requisition Nos."; Rec."Employee Requisition Nos.")
                {
                    ApplicationArea = All;
                }
                field("Job Application Nos"; Rec."Job Application Nos")
                {
                    ApplicationArea = All;
                }
                field("Induction Nos"; Rec."Induction Nos")
                {
                    ApplicationArea = All;
                }
                field("Employee Nos."; Rec."Employee Nos.")
                {
                    ApplicationArea = All;
                }
                field("Leave Application Nos."; Rec."Leave Application Nos.")
                {
                    ApplicationArea = All;
                }
                field("Leave Reimbursment Nos."; Rec."Leave Reimbursment Nos.")
                {
                    ApplicationArea = All;
                }
                field("Leave Planner Nos."; Rec."Leave Planner Nos.")
                {
                    ApplicationArea = All;
                }
                field("Traning Needs Nos."; Rec."Traning Needs Nos.")
                {
                    ApplicationArea = All;
                }
                field("Training Application Nos."; Rec."Training Application Nos.")
                {
                    ApplicationArea = All;
                }
                field("Interns Req. Nos"; Rec."Interns Req. Nos")
                {
                    ApplicationArea = All;
                }
                field("Disciplinary Cases Nos."; Rec."Disciplinary Cases Nos.")
                {
                    ApplicationArea = All;
                }
                field("Employee Transfer Nos."; Rec."Employee Transfer Nos.")
                {
                    ApplicationArea = All;
                }
                field("Employee Promotion No."; Rec."Employee Promotion No.")
                {
                    ApplicationArea = All;
                }
                field("Exit Interview Nos"; Rec."Exit Interview Nos")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Nos"; Rec."Appraisal Nos")
                {
                    ApplicationArea = All;
                }
                field("Company Activities"; Rec."Company Activities")
                {
                    ApplicationArea = All;
                }
                field("Employee Asset Transfer No."; Rec."Employee Asset Transfer No.")
                {
                    ApplicationArea = All;
                }
                field("Transport Req Nos"; Rec."Transport Req Nos")
                {
                    ApplicationArea = All;
                }
                field("Transport Allocation Nos."; Rec."Transport Allocation Nos.")
                {
                    ApplicationArea = All;
                }
                field("Succession Planning Nos."; Rec."Succession Planning Nos.")
                {
                    ApplicationArea = All;
                }
                field("Medical Claims Nos"; Rec."Medical Claims Nos")
                {
                    ApplicationArea = All;
                }
                field("Overtime Req Nos."; Rec."Overtime Req Nos.")
                {
                    ApplicationArea = All;
                }
                field("Incident Nos."; Rec."Incident Nos.")
                {
                    ApplicationArea = All;
                }
                field("Investigation Nos."; Rec."Investigation Nos.")
                {
                    ApplicationArea = All;
                }
                field("Employee Confirmation No."; Rec."Employee Confirmation No.")
                {
                    ApplicationArea = All;
                }
                field("PR Deduction Nos."; Rec."PR Deduction Nos.")
                {
                    ApplicationArea = All;
                }
                field("PR Allowances Nos."; Rec."PR Allowances Nos.")
                {
                    ApplicationArea = All;
                }
                field("Base Calendar"; Rec."Base Calendar")
                {
                    ApplicationArea = All;
                }
                field("Salary Advance Nos."; Rec."Salary Advance Nos.")
                {
                    ApplicationArea = All;
                }
                field(test; Rec.test)
                {
                    ApplicationArea = All;
                }
                field("Back To Office Nos"; Rec."Back To Office Nos")
                {
                    ApplicationArea = All;
                }
                field("Disciplinary Withdrawal Nos."; Rec."Disciplinary Withdrawal Nos.")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Appeal Nos"; Rec."Appraisal Appeal Nos")
                {
                    ApplicationArea = All;
                }
                field("Disciplinary Appeal Nos"; Rec."Disciplinary Appeal Nos")
                {
                    ApplicationArea = All;
                }
            }
            group(Appraisal)
            {
                Caption = 'Appraisal';
                field("Appraisal Method"; Rec."Appraisal Method")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Template"; Rec."Appraisal Template")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Batch"; Rec."Appraisal Batch")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Posting Period[FROM]"; Rec."Appraisal Posting Period[FROM]")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Posting Period[TO]"; Rec."Appraisal Posting Period[TO]")
                {
                    ApplicationArea = All;
                }
                field("Target Setting Month"; Rec."Target Setting Month")
                {
                    ApplicationArea = All;
                }
                field("Max Appraisal Rating"; Rec."Max Appraisal Rating")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Interval"; Rec."Appraisal Interval")
                {
                    ApplicationArea = All;
                }
                field("Quaterly Intervals"; Rec."Quaterly Intervals")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin

        Rec.Reset;
        if not Rec.Get then begin
            Rec.Init;
            Rec.Insert;
        end;
    end;
}

