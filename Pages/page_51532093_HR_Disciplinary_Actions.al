#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532093 "HR Disciplinary Actions"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "HR Disciplinary Actions";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Action Code"; Rec."Action Code")
                {
                    ApplicationArea = All;
                }
                field(Instance; Rec.Instance)
                {
                    ApplicationArea = All;
                }
                field("Recommended Action"; Rec."Recommended Action")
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

