#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532737 "BDE Management Lines"
{
    PageType = ListPart;
    SourceTable = "BDE Management Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Product Type"; Rec."Product Type")
                {
                    ApplicationArea = All;
                }
                field("Pruduct Name"; Rec."Pruduct Name")
                {
                    ApplicationArea = All;
                }
                field("Individual Target"; Rec."Individual Target")
                {
                    ApplicationArea = All;
                }
                field("Group Target"; Rec."Group Target")
                {
                    ApplicationArea = All;
                }
                field("No. Sold"; Rec."No. Sold")
                {
                    ApplicationArea = All;
                }
                field(Disbursed; Rec.Disbursed)
                {
                    ApplicationArea = All;
                }
                field("Pending Sact"; Rec."Pending Sact")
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

