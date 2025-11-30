#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532704 "Business Incomes"
{
    AutoSplitKey = true;
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = List;
    SourceTable = "Business Income";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("First Day of Current Month"; Rec."First Day of Current Month")
                {
                    ApplicationArea = All;
                }
                field("Total Credits (Internal)"; Rec."Total Credits (Internal)")
                {
                    ApplicationArea = All;
                }
                field("Total Debits (Internal)"; Rec."Total Debits (Internal)")
                {
                    ApplicationArea = All;
                }
                field("Average Amount (Internal)"; Rec."Average Amount (Internal)")
                {
                    ApplicationArea = All;
                }
                field("Average Amount (External)"; Rec."Average Amount (External)")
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

