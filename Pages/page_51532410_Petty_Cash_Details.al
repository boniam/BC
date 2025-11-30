#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532410 "Petty Cash Details"
{
    PageType = Card;
    SourceTable = "Imprest Details-User";

    layout
    {
        area(content)
        {
            repeater(Control1102758000)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field("Account No:"; Rec."Account No:")
                {
                    ApplicationArea = All;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Due Date"; Rec."Due Date")
                {
                    ApplicationArea = All;
                }
                field("Imprest Holder"; Rec."Imprest Holder")
                {
                    ApplicationArea = All;
                }
                field("Actual Spent"; Rec."Actual Spent")
                {
                    ApplicationArea = All;
                }
                field("Apply to"; Rec."Apply to")
                {
                    ApplicationArea = All;
                }
                field("Apply to ID"; Rec."Apply to ID")
                {
                    ApplicationArea = All;
                }
                field("Surrender Date"; Rec."Surrender Date")
                {
                    ApplicationArea = All;
                }
                field(Surrendered; Rec.Surrendered)
                {
                    ApplicationArea = All;
                }
                field("M.R. No"; Rec."M.R. No")
                {
                    ApplicationArea = All;
                }
                field("Date Issued"; Rec."Date Issued")
                {
                    ApplicationArea = All;
                }
                field("Type of Surrender"; Rec."Type of Surrender")
                {
                    ApplicationArea = All;
                }
                field("Dept. Vch. No."; Rec."Dept. Vch. No.")
                {
                    ApplicationArea = All;
                }
                field("Cash Surrender Amt"; Rec."Cash Surrender Amt")
                {
                    ApplicationArea = All;
                }
                field("Bank/Petty Cash"; Rec."Bank/Petty Cash")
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

