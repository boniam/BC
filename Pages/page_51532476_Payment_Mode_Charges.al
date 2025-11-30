#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532476 "Payment Mode Charges"
{
    PageType = List;
    SourceTable = "Payment Mode Charges";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Payment Mode Type"; Rec."Payment Mode Type")
                {
                    ApplicationArea = All;
                }
                field("Amount Min."; Rec."Amount Min.")
                {
                    ApplicationArea = All;
                }
                field("Amount Max."; Rec."Amount Max.")
                {
                    ApplicationArea = All;
                }
                field(Charges; Rec.Charges)
                {
                    ApplicationArea = All;
                }
                field("Posting Account"; Rec."Posting Account")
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

