#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532170 prOtherSetups
{
    PageType = List;
    SourceTable = PrOtherSetups;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Range; Rec.Range)
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field(Period; Rec.Period)
                {
                    ApplicationArea = All;
                }
                field("Transaction Code"; Rec."Transaction Code")
                {
                    ApplicationArea = All;
                }
                field("Period Type"; Rec."Period Type")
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

