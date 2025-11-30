#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532136 "PR Transaction Code Card"
{
    PageType = Card;
    SourceTable = "prTransaction Codes";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
                field("Transaction Code"; Rec."Transaction Code")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    ApplicationArea = All;
                }
                //TODO field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                // {
                //     ApplicationArea = All;
                // }
                // field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                // {
                //     ApplicationArea = All;
                // }
                field(Frequency; Rec.Frequency)
                {
                    ApplicationArea = All;
                    ValuesAllowed = Fixed, Varied;
                }
                field("Balance Type"; Rec."Balance Type")
                {
                    ApplicationArea = All;
                    ValuesAllowed = None, Increasing, Reducing;
                }
                field("Is Cash"; Rec."Is Cash")
                {
                    ApplicationArea = All;
                }
                field(Taxable; Rec.Taxable)
                {
                    ApplicationArea = All;
                }
                //TODO field("Is Transport Non Taxable"; Rec."Is Transport Non Taxable")
                // {
                //     ApplicationArea = All;
                // }
                field("Is Formula"; Rec."Is Formula")
                {
                    ApplicationArea = All;
                }
                field(Formula; Rec.Formula)
                {
                    ApplicationArea = All;
                }
                label(Control1102756053)
                {
                    ApplicationArea = All;
                    CaptionClass = Text19025872;
                }
                field("Include Employer Deduction"; Rec."Include Employer Deduction")
                {
                    ApplicationArea = All;
                }
                field("Employer Deduction"; Rec."Employer Deduction")
                {
                    ApplicationArea = All;
                }
                field("Is Formula for employer"; Rec."Is Formula for employer")
                {
                    ApplicationArea = All;
                }
                label(Control1102756054)
                {
                    ApplicationArea = All;
                    CaptionClass = Text19080001;
                }
                field("GL Account"; Rec."GL Account")
                {
                    ApplicationArea = All;
                }
                field(Subledger; Rec.Subledger)
                {
                    ApplicationArea = All;
                    Caption = 'Posting to Subledger';
                }
                field(CustomerPostingGroup; Rec.CustomerPostingGroup)
                {
                    ApplicationArea = All;
                    Caption = 'Debtor Posting Group';
                }
            }
            group("Other Set-Ups")
            {
                Caption = 'Other Set-Ups';
                field("Amount Preference"; Rec."Amount Preference")
                {
                    ApplicationArea = All;
                }
                field("Special Transactions3"; Rec."Special Transactions")
                {
                    ApplicationArea = All;
                    Caption = 'Special Transactions';
                }
                field("Repayment Method"; Rec."Repayment Method")
                {
                    ApplicationArea = All;
                }
                field("Interest Rate"; Rec."Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("Fringe Benefit"; Rec."Fringe Benefit")
                {
                    ApplicationArea = All;
                }
                field("Deduct Premium"; Rec."Deduct Premium")
                {
                    ApplicationArea = All;
                }
                field("IsCoop/LnRep2"; Rec."IsCoop/LnRep")
                {
                    ApplicationArea = All;
                    Caption = 'Coop Parameter';
                }
                field("coop parameters"; Rec."coop parameters")
                {
                    ApplicationArea = All;
                    DrillDown = false;
                }
                //TODO field("Savings Product Type"; Rec."Savings Product Type")
                // {
                //     ApplicationArea = All;
                // }
                field(Suspended; Rec.Suspended)
                {
                    ApplicationArea = All;
                }
                field("IsLeave Allowance"; Rec."IsLeave Allowance")
                {
                    ApplicationArea = All;
                }
                field("Loan Product Type"; Rec."Transaction Code")
                {
                    ApplicationArea = All;
                }
                field("Based on Loans"; Rec."Is HR Loan")
                {
                    ApplicationArea = All;
                }
                field("Is Commission"; Rec."IsActing Allowance")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    var
        Text19025872: label 'E.g ([005]+[020]*[24])/2268';
        Text19080001: label 'E.g ([005]+[020]*[24])/2268';
}

