#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532335 "Tiered Charges Header"
{
    PageType = Card;
    SourceTable = "Tiered Charges Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
            group(Control6)
            {
                part(Control5; "Tiered Charges Lines")
                {
                    SubPageLink = Code = field(Code);
                }
            }
        }
    }

    actions
    {
    }
}

