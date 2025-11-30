#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532181 "prTransaction Code"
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
                field("Transaction Code"; Rec."Transaction Code")
                {
                    ApplicationArea = All;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                }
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
                field("Amount Preference"; Rec."Amount Preference")
                {
                    ApplicationArea = All;
                    ValuesAllowed = "Posted Amount", "Take Lower ", "Take Higher";
                }
                field("Is Cash"; Rec."Is Cash")
                {
                    ApplicationArea = All;
                }
                field("Is Income/Deduction"; Rec."Is Income/Deduction")
                {
                    ApplicationArea = All;
                }
                field(Taxable; Rec.Taxable)
                {
                    ApplicationArea = All;
                }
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
                group(Loans)
                {
                    Caption = 'Loans';
                    field("Interest Rate"; Rec."Interest Rate")
                    {
                        ApplicationArea = All;
                        Caption = 'Interest Rate';
                    }
                    field("Repayment Method"; Rec."Repayment Method")
                    {
                        ApplicationArea = All;
                        ValuesAllowed = Reducing, "Straight line", Amortized;
                    }
                    field("Fringe Benefit"; Rec."Fringe Benefit")
                    {
                        ApplicationArea = All;
                    }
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
                field("IsCoop/LnRep"; Rec."IsCoop/LnRep")
                {
                    ApplicationArea = All;
                    Caption = 'Is Loan/Coop';
                }
            }
            group("Other Set-Ups")
            {
                Caption = 'Other Set-Ups';
                field("IsTransfer Allowance"; Rec."IsTransfer Allowance")
                {
                    ApplicationArea = All;
                }
                field("IsLeave Allowance"; Rec."IsLeave Allowance")
                {
                    ApplicationArea = All;
                }
                field("Is Salary Advance"; Rec."Is Salary Advance")
                {
                    ApplicationArea = All;
                }
                field("Is HR Loan"; Rec."Is HR Loan")
                {
                    ApplicationArea = All;
                }
                field("Special Transactions"; Rec."Special Transactions")
                {
                    ApplicationArea = All;
                }
                field("IsTraining Deduction"; Rec."IsTraining Deduction")
                {
                    ApplicationArea = All;
                }
                field("Deduct Premium"; Rec."Deduct Premium")
                {
                    ApplicationArea = All;
                }
                field("coop parameters"; Rec."coop parameters")
                {
                    ApplicationArea = All;
                    Caption = 'coop parameters';
                    DrillDown = false;
                }
                field(Suspended; Rec.Suspended)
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

