#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532728 "Collateral Collection - List"
{
    ApplicationArea = All;
    CardPageID = "Collateral Collection Card";
    DeleteAllowed = false;
    Editable = false;
    PageType = List;
    SourceTable = "Securities Collection Register";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                }
                field(Collateral; Rec.Collateral)
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5; Notes)
            {
            }
            systempart(Control6; MyNotes)
            {
            }
            systempart(Control7; Links)
            {
            }
        }
    }

    actions
    {
    }
}

