#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532057 "HR Employee Grievance List"
{
    ApplicationArea = All;
    CardPageID = "HR Employee Grievance Card";
    PageType = List;
    SourceTable = "HR Employee Grievance";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                }
                field("Employee First Name"; Rec."Employee First Name")
                {
                    ApplicationArea = All;
                }
                field("Employee Last Name"; Rec."Employee Last Name")
                {
                    ApplicationArea = All;
                }
                field("Date Of Grievance"; Rec."Date Of Grievance")
                {
                    ApplicationArea = All;
                }
                field("Release Date"; Rec."Release Date")
                {
                    ApplicationArea = All;
                }
                field("Follow Up Date"; Rec."Follow Up Date")
                {
                    ApplicationArea = All;
                }
                field("Follow Up Completed"; Rec."Follow Up Completed")
                {
                    ApplicationArea = All;
                }
                field("Follow Up Date (Actual Date)"; Rec."Follow Up Date (Actual Date)")
                {
                    ApplicationArea = All;
                }
                field("Cause Of Grievance"; Rec."Cause Of Grievance")
                {
                    ApplicationArea = All;
                }
                field("Outcome Of Grievance"; Rec."Outcome Of Grievance")
                {
                    ApplicationArea = All;
                }
                field("Letter Sent To Employee"; Rec."Letter Sent To Employee")
                {
                    ApplicationArea = All;
                }
                field("Letter Sent By Whom"; Rec."Letter Sent By Whom")
                {
                    ApplicationArea = All;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

