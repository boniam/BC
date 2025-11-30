#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532236 "Dividend Setup"
{
    ApplicationArea = All;
    PageType = Card;
    SourceTable = "Dividend SetUp";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
            group("Period Filter")
            {
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
            }
            group(Loans)
            {
                field("Dividend Discounting"; Rec."Dividend Discounting")
                {
                    ApplicationArea = All;
                }
                field("Defaulter Recovery"; Rec."Defaulter Recovery")
                {
                    ApplicationArea = All;
                }
                field("Loan Arrears Recovery"; Rec."Loan Arrears Recovery")
                {
                    ApplicationArea = All;
                }
                field("Dividend Instructions"; Rec."Dividend Instructions")
                {
                    ApplicationArea = All;
                }
            }
            group(Savings)
            {
                field("Minimum Shares Recovery"; Rec."Minimum Shares Recovery")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Minimum Shares Account"; Rec."Minimum Shares Account")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Minimum Capitalized"; Rec."Minimum Capitalized")
                {
                    ApplicationArea = All;
                }
            }
            group(Charges)
            {
                field("Transaction Type"; Rec."Transaction Type")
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

