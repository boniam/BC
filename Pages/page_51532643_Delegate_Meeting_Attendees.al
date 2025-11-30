#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532643 "Delegate Meeting Attendees"
{
    PageType = List;
    SourceTable = "Delegates Meeting Attendees";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Delegate No."; Rec."Delegate No.")
                {
                    ApplicationArea = All;
                }
                field("Delegate Name"; Rec."Delegate Name")
                {
                    ApplicationArea = All;
                }
                field("Delegate Email"; Rec."Delegate Email")
                {
                    ApplicationArea = All;
                }
                field("Delegate Phone"; Rec."Delegate Phone")
                {
                    ApplicationArea = All;
                }
                field("Delegate Position"; Rec."Delegate Position")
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

