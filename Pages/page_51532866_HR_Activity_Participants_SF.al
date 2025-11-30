#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532866 "HR Activity Participants SF"
{
    Caption = 'Activity Participants';
    PageType = ListPart;
    SaveValues = true;
    SourceTable = "HR Activity Participants";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                field(Notified; Rec.Notified)
                {
                    ApplicationArea = All;
                }
                field(Participant; Rec.Participant)
                {
                    ApplicationArea = All;
                }
                field("Participant Name"; Rec."Participant Name")
                {
                    ApplicationArea = All;
                }
                field("Participant E-Mail"; Rec."Participant E-Mail")
                {
                    ApplicationArea = All;
                }
                field("Participant Role"; Rec."Participant Role")
                {
                    ApplicationArea = All;
                }
                field(Contribution; Rec.Contribution)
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

