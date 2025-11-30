#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532416 "Procurement Type"
{
    PageType = List;
    SourceTable = "Procurement Limit Code";

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                field("Procurement Code"; Rec."Procurement Code")
                {
                    ApplicationArea = All;
                }
                field("Procurement Type"; Rec."Procurement Type")
                {
                    ApplicationArea = All;
                }
                field("Procurement Amount Type"; Rec."Procurement Amount Type")
                {
                    ApplicationArea = All;
                }
                field("Min. Amount"; Rec."Min. Amount")
                {
                    ApplicationArea = All;
                }
                field("Max Amount"; Rec."Max Amount")
                {
                    ApplicationArea = All;
                }
                field("Fixed Amount"; Rec."Fixed Amount")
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

