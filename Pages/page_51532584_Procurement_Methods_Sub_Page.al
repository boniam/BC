#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532584 "Procurement Methods Sub Page"
{
    PageType = ListPart;
    SourceTable = "Procurement Method Stages";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Stage; Rec.Stage)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Minimum Duration"; Rec."Minimum Duration")
                {
                    ApplicationArea = All;
                }
                field("Maximum Duration"; Rec."Maximum Duration")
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

