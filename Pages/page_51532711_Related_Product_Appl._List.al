#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532711 "Related Product Appl. List"
{
    PageType = List;
    SourceTable = "Related Product Application";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Related Product Code"; Rec."Related Product Code")
                {
                    ApplicationArea = All;
                }
                field("Related Product Desc"; Rec."Related Product Desc")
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

