#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532788 "HR Training Cost"
{
    PageType = List;
    SourceTable = "HR Training Cost";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Cost Item"; Rec."Cost Item")
                {
                    ApplicationArea = All;
                }
                field("Cost Item Description"; Rec."Cost Item Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Cost; Rec.Cost)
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

