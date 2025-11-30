#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532246 "FD Interest Calculation"
{
    AutoSplitKey = true;
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "FD Interest Calculation Rules";

    layout
    {
        area(content)
        {
            repeater(Control1102760000)
            {
                field("Minimum Amount"; Rec."Minimum Amount")
                {
                    ApplicationArea = All;
                }
                field("Maximum Amount"; Rec."Maximum Amount")
                {
                    ApplicationArea = All;
                }
                field("Interest Rate"; Rec."Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("Allowed Margin"; Rec."Allowed Margin")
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

