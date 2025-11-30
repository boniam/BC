#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532855 "HR Induction Participants List"
{
    PageType = List;
    SourceTable = "HR Staff  Induction";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Participant Code"; Rec."Participant Code")
                {
                    ApplicationArea = All;
                }
                field("Participant Name"; Rec."Participant Name")
                {
                    ApplicationArea = All;
                }
                field(From; Rec.From)
                {
                    ApplicationArea = All;
                }
                field("To Date"; Rec."To Date")
                {
                    ApplicationArea = All;
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                }
                field("Days Attended"; Rec."Days Attended")
                {
                    ApplicationArea = All;
                }
                field("Induction Status"; Rec."Induction Status")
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

