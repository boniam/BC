#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532907 "HR Emp. Login Management List"
{
    ApplicationArea = All;
    Caption = 'HR Employee Login Management List';
    CardPageID = "HR Emp. Login Management Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "HR Employee Login Management";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Staff No."; Rec."Staff No.")
                {
                    ApplicationArea = All;
                }
                field("Staff Name"; Rec."Staff Name")
                {
                    ApplicationArea = All;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control9; Outlook)
            {
            }
            systempart(Control10; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                action("HR Shift Assignment")
                {
                    ApplicationArea = All;
                    Caption = 'HR Shift Assignment';
                    Image = ReopenPeriod;
                    RunObject = Page "HR Shift Assignment List";
                    RunPageLink = "Staff No." = field("Staff No.");
                }
            }
        }
    }
}

