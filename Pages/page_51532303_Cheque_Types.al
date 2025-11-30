#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532303 "Cheque Types"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "Cheque Types";
    UsageCategory = Tasks;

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
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Clearing Days"; Rec."Clearing Days")
                {
                    ApplicationArea = All;
                }
                field("Clearing  Days"; Rec."Clearing  Days")
                {
                    ApplicationArea = All;
                }
                field("Cheque Limit"; Rec."Cheque Limit")
                {
                    ApplicationArea = All;
                }
                field("Clearing Charge Code"; Rec."Clearing Charge Code")
                {
                    ApplicationArea = All;
                }
                field("Clearing Charges GL Account"; Rec."Clearing Charges GL Account")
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

