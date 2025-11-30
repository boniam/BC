#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532135 "prInsurance Policies"
{
    PageType = List;
    SourceTable = prInsurancePolicies;

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                field("Policy Number"; Rec."Policy Number")
                {
                    ApplicationArea = All;
                }
                field("Insurance Code"; Rec."Insurance Code")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Deduct premium"; Rec."Deduct premium")
                {
                    ApplicationArea = All;
                }
                field(balance; Rec.balance)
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

