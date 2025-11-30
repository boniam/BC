#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532144 "Pension Contribution Details"
{
    PageType = List;
    SourceTable = "prPension Details";

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                field("Employee Code"; Rec."Employee Code")
                {
                    ApplicationArea = All;
                }
                field("Inception Date"; Rec."Inception Date")
                {
                    ApplicationArea = All;
                }
                field("Pension Number"; Rec."Pension Number")
                {
                    ApplicationArea = All;
                }
                field(Company; Rec.Company)
                {
                    ApplicationArea = All;
                }
                field("Transaction Code"; Rec."Transaction Code")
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

