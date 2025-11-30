#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532419 "Cash Office Setup"
{
    ApplicationArea = All;
    PageType = Card;
    SourceTable = "Cash Office Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Normal Payments No"; Rec."Normal Payments No")
                {
                    ApplicationArea = All;
                    Caption = 'Payment Voucher';
                }
                field("Cheque Reject Period"; Rec."Cheque Reject Period")
                {
                    ApplicationArea = All;
                }
                field("Minimum Cheque Creation Amount"; Rec."Minimum Cheque Creation Amount")
                {
                    ApplicationArea = All;
                }
                field("Petty Cash Payments No"; Rec."Petty Cash Payments No")
                {
                    ApplicationArea = All;
                }
                field("Board PVs Nos."; Rec."Board PVs Nos.")
                {
                    ApplicationArea = All;
                }
                field("Current Budget"; Rec."Current Budget")
                {
                    ApplicationArea = All;
                }
                field("Current Budget Start Date"; Rec."Current Budget Start Date")
                {
                    ApplicationArea = All;
                }
                field("Current Budget End Date"; Rec."Current Budget End Date")
                {
                    ApplicationArea = All;
                }
                field("Bank Deposit No."; Rec."Bank Deposit No.")
                {
                    ApplicationArea = All;
                }
                field("InterBank Transfer No."; Rec."InterBank Transfer No.")
                {
                    ApplicationArea = All;
                }
                field("Surrender Template"; Rec."Surrender Template")
                {
                    ApplicationArea = All;
                }
                field("Surrender  Batch"; Rec."Surrender  Batch")
                {
                    ApplicationArea = All;
                }
                field("Receipts No"; Rec."Receipts No")
                {
                    ApplicationArea = All;
                    Caption = 'Bank Receipts No';
                }
                field("Cash Receipt Nos"; Rec."Cash Receipt Nos")
                {
                    ApplicationArea = All;
                }
                field("Cashier Transfer Nos"; Rec."Cashier Transfer Nos")
                {
                    ApplicationArea = All;
                }
                field("Default Bank Deposit Slip A/C"; Rec."Default Bank Deposit Slip A/C")
                {
                    ApplicationArea = All;
                }
                field("Imprest Req No"; Rec."Imprest Req No")
                {
                    ApplicationArea = All;
                    Caption = 'Imprest Req No.';
                }
                field("Imprest Surrender No"; Rec."Imprest Surrender No")
                {
                    ApplicationArea = All;
                }
                field("Staff Claim No."; Rec."Staff Claim No.")
                {
                    ApplicationArea = All;
                }
                field("Other Staff Advance No."; Rec."Other Staff Advance No.")
                {
                    ApplicationArea = All;
                }
                field("Staff Advance Surrender No."; Rec."Staff Advance Surrender No.")
                {
                    ApplicationArea = All;
                    Caption = 'Other Staff Adv. Surrender No';
                }
                field("Use Central Payment System"; Rec."Use Central Payment System")
                {
                    ApplicationArea = All;
                }
                field("Journal Voucher Nos"; Rec."Journal Voucher Nos")
                {
                    ApplicationArea = All;
                }
                field("Grant Surrender Nos"; Rec."Grant Surrender Nos")
                {
                    ApplicationArea = All;
                }
                field("Cash Purchases"; Rec."Cash Purchases")
                {
                    ApplicationArea = All;
                }
                field("Overtime Claim Nos"; Rec."Overtime Claim Nos")
                {
                    ApplicationArea = All;
                }
                field("Benevolent Claim Nos"; Rec."Benevolent Claim Nos")
                {
                    ApplicationArea = All;
                }
            }
            group("Cash Limit")
            {
                Caption = 'Cash Limit';
                field("Apply Cash Expenditure Limit"; Rec."Apply Cash Expenditure Limit")
                {
                    ApplicationArea = All;
                }
                field("Expenditure Limit Amount(LCY)"; Rec."Expenditure Limit Amount(LCY)")
                {
                    ApplicationArea = All;
                }
                field("Prompt Cash Reimbursement"; Rec."Prompt Cash Reimbursement")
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

