#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532486 "ATM Transactions (ONLY)"
{
    ApplicationArea = All;
    Editable = false;
    PageType = List;
    SourceTable = "ATM Transactions";
    SourceTableView = where(Source = const(ATM));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control2)
            {
                field("Trace ID"; Rec."Trace ID")
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Posting S"; Rec."Posting S")
                {
                    ApplicationArea = All;
                }
                field("Error Message"; Rec."Error Message")
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
                field("Unit ID"; Rec."Unit ID")
                {
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
                field("Trans Time"; Rec."Trans Time")
                {
                    ApplicationArea = All;
                }
                field("Transaction Time"; Rec."Transaction Time")
                {
                    ApplicationArea = All;
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                }
                field(Source; Rec.Source)
                {
                    ApplicationArea = All;
                }
                field(Reversed; Rec.Reversed)
                {
                    ApplicationArea = All;
                }
                field("Reversed Posted"; Rec."Reversed Posted")
                {
                    ApplicationArea = All;
                }
                field("Reversal Trace ID"; Rec."Reversal Trace ID")
                {
                    ApplicationArea = All;
                }
                field("Transaction Description"; Rec."Transaction Description")
                {
                    ApplicationArea = All;
                }
                field("Withdrawal Location"; Rec."Withdrawal Location")
                {
                    ApplicationArea = All;
                }
                field("Entry No"; Rec."Entry No")
                {
                    ApplicationArea = All;
                }
                field("Transaction Type Charges"; Rec."Transaction Type Charges")
                {
                    ApplicationArea = All;
                }
                field("Card Acceptor Terminal ID"; Rec."Card Acceptor Terminal ID")
                {
                    ApplicationArea = All;
                }
                field("ATM Card No"; Rec."ATM Card No")
                {
                    ApplicationArea = All;
                }
                field("Customer Names"; Rec."Customer Names")
                {
                    ApplicationArea = All;
                }
                field("Process Code"; Rec."Process Code")
                {
                    ApplicationArea = All;
                }
                field("Is Coop Bank"; Rec."Is Coop Bank")
                {
                    ApplicationArea = All;
                }
                field("POS Vendor"; Rec."POS Vendor")
                {
                    ApplicationArea = All;
                }
                field("Reference No"; Rec."Reference No")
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

