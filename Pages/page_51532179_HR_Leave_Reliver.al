#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532179 "HR Leave Reliver"
{
    PageType = List;
    SourceTable = "HR Leave Reliver";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Employee; Rec.Employee)
                {
                    ApplicationArea = All;
                }
                field("Reliver Code"; Rec."Reliver Code")
                {
                    ApplicationArea = All;
                }
                field("Reliver Name"; Rec."Reliver Name")
                {
                    ApplicationArea = All;
                }
                field(Duties; Rec.Duties)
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

