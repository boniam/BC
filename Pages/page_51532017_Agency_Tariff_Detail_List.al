#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532017 "Agency Tariff Detail List"
{
    PageType = ListPart;
    SourceTable = "Tariff Details Two";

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
                field("Lower Limit"; Rec."Lower Limit")
                {
                    ApplicationArea = All;
                }
                field("Upper Limit"; Rec."Upper Limit")
                {
                    ApplicationArea = All;
                }
                field("Charge Amount"; Rec."Charge Amount")
                {
                    ApplicationArea = All;
                }
                field("Agent Comm"; Rec."Agent Comm")
                {
                    ApplicationArea = All;
                }
                field("Vendor Comm"; Rec."Vendor Comm")
                {
                    ApplicationArea = All;
                }
                field("Sacco Comm"; Rec."Sacco Comm")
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

