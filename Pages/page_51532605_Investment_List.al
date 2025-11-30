#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532605 "Investment List"
{
    CardPageID = "Investment Card";
    DeleteAllowed = false;
    Editable = false;
    PageType = List;
    SourceTable = "Investment Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Investment No"; Rec."Investment No")
                {
                    ApplicationArea = All;
                }
                field("Investment Type Code"; Rec."Investment Type Code")
                {
                    ApplicationArea = All;
                }
                field("Investment Type Description"; Rec."Investment Type Description")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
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

