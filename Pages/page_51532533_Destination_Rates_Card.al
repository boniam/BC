#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532533 "Destination Rates Card"
{
    PageType = Card;
    SourceTable = "Destination Rate Entry";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Advance Code"; Rec."Advance Code")
                {
                    ApplicationArea = All;
                }
                field("Destination Code"; Rec."Destination Code")
                {
                    ApplicationArea = All;
                }
                field(Currency; Rec.Currency)
                {
                    ApplicationArea = All;
                }
                field("Destination Type"; Rec."Destination Type")
                {
                    ApplicationArea = All;
                }
                field("Daily Rate (Amount)"; Rec."Daily Rate (Amount)")
                {
                    ApplicationArea = All;
                }
                field("Employee Job Group"; Rec."Employee Job Group")
                {
                    ApplicationArea = All;
                }
                field("Destination Name"; Rec."Destination Name")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control11; Outlook)
            {
            }
            systempart(Control12; Notes)
            {
            }
            systempart(Control13; MyNotes)
            {
            }
            systempart(Control14; Links)
            {
            }
        }
    }

    actions
    {
    }
}

