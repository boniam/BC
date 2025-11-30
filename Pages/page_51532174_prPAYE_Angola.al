#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532174 "prPAYE Angola"
{
    PageType = List;
    SourceTable = "prPAYE Angola";
    SourceTableView = sorting("Tier Code")
                      order(ascending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tier Code"; Rec."Tier Code")
                {
                    ApplicationArea = All;
                }
                field("Min. Amount"; Rec."Min. Amount")
                {
                    ApplicationArea = All;
                }
                field("Max. Amount"; Rec."Max. Amount")
                {
                    ApplicationArea = All;
                }
                field("Excess Amount"; Rec."Excess Amount")
                {
                    ApplicationArea = All;
                }
                field(Rate; Rec.Rate)
                {
                    ApplicationArea = All;
                }
                field("Fixed Amount"; Rec."Fixed Amount")
                {
                    ApplicationArea = All;
                }
                field("Tax Code"; Rec."Tax Code")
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

