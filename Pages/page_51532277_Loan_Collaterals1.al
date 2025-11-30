#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532277 "Loan Collaterals1"
{
    PageType = List;
    SourceTable = "Loan Collateral";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Client Code"; Rec."Client Code")
                {
                    ApplicationArea = All;
                }
                field("Collateral Registration"; Rec."Collateral Registration")
                {
                    ApplicationArea = All;
                }
                field("Collateral Type"; Rec."Collateral Type")
                {
                    ApplicationArea = All;
                }
                field("Collateral Total Value"; Rec."Collateral Total Value")
                {
                    ApplicationArea = All;
                }
                field("Collateral Multiplier"; Rec."Collateral Multiplier")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Collateral Value"; Rec."Collateral Value")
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

