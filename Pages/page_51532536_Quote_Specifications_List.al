#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532536 "Quote Specifications List"
{
    PageType = List;
    SourceTable = "Quote Specifications";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Value/Weight"; Rec."Value/Weight")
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

