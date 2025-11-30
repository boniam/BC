#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532267 "Member Collaterals"
{
    AutoSplitKey = true;
    DelayedInsert = true;
    DeleteAllowed = false;
    PageType = List;
    SourceTable = Collateral;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Member No"; Rec."Member No")
                {
                    ApplicationArea = All;
                }
                field("Date Collateralised"; Rec."Date Collateralised")
                {
                    ApplicationArea = All;
                }
                field("Collateral Type"; Rec."Collateral Type")
                {
                    ApplicationArea = All;
                }
                field("Collateral Value"; Rec."Collateral Value")
                {
                    ApplicationArea = All;
                }
                field("Registration/Certificate No."; Rec."Registration/Certificate No.")
                {
                    ApplicationArea = All;
                }
                field("Internal Account(Lien)"; Rec."Internal Account(Lien)")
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

