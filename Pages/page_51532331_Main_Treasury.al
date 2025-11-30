#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532331 "Main Treasury"
{
    PageType = Card;
    SourceTable = "Main Treasury Account";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Bank Balances"; Rec."Bank Balances")
                {
                    ApplicationArea = All;
                }
                field("Treasury Name"; Rec."Treasury Name")
                {
                    ApplicationArea = All;
                }
                field("Vault Balances"; Rec."Vault Balances")
                {
                    ApplicationArea = All;
                }
                field("Till Balances"; Rec."Till Balances")
                {
                    ApplicationArea = All;
                }
                field(Total; Rec.Total)
                {
                    ApplicationArea = All;
                }
            }
            group("Treasury View")
            {
                Caption = 'Treasury View';
                chartpart(TRS00001; TRS00001)
                {
                }
            }
        }
    }

    actions
    {
    }
}

