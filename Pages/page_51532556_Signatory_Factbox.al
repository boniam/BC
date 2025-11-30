#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532556 "Signatory Factbox"
{
    PageType = List;
    SourceTable = "Account Signatories";

    layout
    {
        area(content)
        {
            repeater(Control6)
            {
                field("ID Number"; Rec."ID Number")
                {
                    ApplicationArea = All;
                }
                field(Signatory; Rec.Signatory)
                {
                    ApplicationArea = All;
                }
                field("Must Sign"; Rec."Must Sign")
                {
                    ApplicationArea = All;
                }
                field("Must be Present"; Rec."Must be Present")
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

