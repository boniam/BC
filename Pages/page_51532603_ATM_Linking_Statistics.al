#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532603 "ATM Linking Statistics"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "ATM Linking  Statistics";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Linking Type"; Rec."Linking Type")
                {
                    ApplicationArea = All;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                }
                field("Activity Date"; Rec."Activity Date")
                {
                    ApplicationArea = All;
                }
                field("Activity Time"; Rec."Activity Time")
                {
                    ApplicationArea = All;
                }
                field("Reason for change"; Rec."Reason for change")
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

