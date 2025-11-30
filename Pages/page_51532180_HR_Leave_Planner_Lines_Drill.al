#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532180 "HR Leave Planner Lines Drill"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "HR Leave Planner Drill";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application Code"; Rec."Application Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Leave Type"; Rec."Leave Type")
                {
                    ApplicationArea = All;
                }
                field("Days Applied"; Rec."Days Applied")
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
                field("Return Date"; Rec."Return Date")
                {
                    ApplicationArea = All;
                }
                field("Applicant Comments"; Rec."Applicant Comments")
                {
                    ApplicationArea = All;
                }
                field(Reliever; Rec.Reliever)
                {
                    ApplicationArea = All;
                }
                field("Reliever Name"; Rec."Reliever Name")
                {
                    ApplicationArea = All;
                }
                field(Month; Rec.Month)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Employee No" := Rec.GetFilter("Employee No");
        if Evaluate(Rec.Month, Rec.GetFilter(Month)) then
            Rec.Month := Rec.Month;
        if Evaluate(Rec.Year, Rec.GetFilter(Year)) then
            Rec.Year := Rec.Year;

        Commit;
        Rec."User ID" := UserId;
    end;

    trigger OnOpenPage()
    begin
        Rec.SetFilter(Rec."User ID", UserId)
    end;
}

