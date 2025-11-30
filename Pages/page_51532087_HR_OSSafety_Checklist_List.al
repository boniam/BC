#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532087 "HR OSSafety Checklist List"
{
    PageType = ListPart;
    SourceTable = "HR OSSafety Checklist";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(SafetyNo; Rec.SafetyNo)
                {
                    ApplicationArea = All;
                }
                field("Safety Rules"; Rec."Safety Rules")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Observed; Rec.Observed)
                {
                    ApplicationArea = All;
                }
                field("Not Observed"; Rec."Not Observed")
                {
                    ApplicationArea = All;
                }
                field("Observation Made"; Rec."Observation Made")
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

