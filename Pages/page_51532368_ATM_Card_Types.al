#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532368 "ATM Card Types"
{
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "ATM Card Types";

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
                field("Application Charge Code"; Rec."Application Charge Code")
                {
                    ApplicationArea = All;
                }
                field("Replacement Charge Code"; Rec."Replacement Charge Code")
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

