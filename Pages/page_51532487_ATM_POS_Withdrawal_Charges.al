#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532487 "ATM POS Withdrawal Charges"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "POS CommissionN";
    UsageCategory = Administration;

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
                field("Sacco Charge"; Rec."Sacco Charge")
                {
                    ApplicationArea = All;
                }
                field("Bank Charge"; Rec."Bank Charge")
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

