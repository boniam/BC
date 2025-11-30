#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532114 "HR OSAccident Card"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "HR OSAccident";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Accident No"; Rec."Accident No")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
            part(Control5; "HR OSAccident Line")
            {
                SubPageLink = "Accident No" = field("Accident No");
            }
            part(Control6; "HR OSMeasure Line")
            {
                SubPageLink = "Measure No" = field("Accident No");
            }
        }
    }

    actions
    {
    }
}

