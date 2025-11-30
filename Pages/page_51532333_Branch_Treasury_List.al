#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532333 "Branch Treasury List"
{
    ApplicationArea = All;
    CardPageID = "Branch Treasury";
    Editable = false;
    PageType = List;
    SourceTable = "Branch Treasury Accounts";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Treasury Name"; Rec."Treasury Name")
                {
                    ApplicationArea = All;
                }
                field("Bank Balances"; Rec."Bank Balances")
                {
                    ApplicationArea = All;
                }
                field("Vault Balance"; Rec."Vault Balance")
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
        }
    }

    actions
    {
    }
}

