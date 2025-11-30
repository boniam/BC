#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532646 "Delegate Tariffs"
{
    PageType = List;
    SourceTable = "Delegates Tariff";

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
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                }
                field("Payment Frequency"; Rec."Payment Frequency")
                {
                    ApplicationArea = All;
                }
                field(CalculationMethod; Rec.CalculationMethod)
                {
                    ApplicationArea = All;
                }
                field("Rate Per KM"; Rec."Rate Per KM")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Maximum No Paid"; Rec."Maximum No Paid")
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

