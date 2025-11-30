#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532311 "Banking User Setup"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "Banking User Template";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(UserID; Rec.UserID)
                {
                    ApplicationArea = All;
                }
                field("Cashier Journal Template"; Rec."Cashier Journal Template")
                {
                    ApplicationArea = All;
                }
                field("Cashier Journal Batch"; Rec."Cashier Journal Batch")
                {
                    ApplicationArea = All;
                }
                field("Salary Journal Template"; Rec."Salary Journal Template")
                {
                    ApplicationArea = All;
                }
                field("Salary Journal Batch"; Rec."Salary Journal Batch")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Default  Bank"; Rec."Default  Bank")
                {
                    ApplicationArea = All;
                }
                field("Bankers Cheque Account"; Rec."Bankers Cheque Account")
                {
                    ApplicationArea = All;
                }
                field("Cheque Clearance Account"; Rec."Cheque Clearance Account")
                {
                    ApplicationArea = All;
                }
                field("No of Open Transactions"; Rec."No of Open Transactions")
                {
                    ApplicationArea = All;
                }
                field("Loans Template"; Rec."Loans Template")
                {
                    ApplicationArea = All;
                }
                field("Loans Batch"; Rec."Loans Batch")
                {
                    ApplicationArea = All;
                }
                field("Check Off Template"; Rec."Check Off Template")
                {
                    ApplicationArea = All;
                }
                field("Check Off Batch"; Rec."Check Off Batch")
                {
                    ApplicationArea = All;
                }
                field("Max. Deposit Limit"; Rec."Max. Deposit Limit")
                {
                    ApplicationArea = All;
                }
                field("Max. Withdrawal Limit"; Rec."Max. Withdrawal Limit")
                {
                    ApplicationArea = All;
                }
                field("Max. Cashier Withholding"; Rec."Max. Cashier Withholding")
                {
                    ApplicationArea = All;
                }
                field("Min. Balance"; Rec."Min. Balance")
                {
                    ApplicationArea = All;
                }
                field("Excess Account"; Rec."Excess Account")
                {
                    ApplicationArea = All;
                }
                field("Shortage Account"; Rec."Shortage Account")
                {
                    ApplicationArea = All;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("MPESA Disbursement A/c"; Rec."MPESA Disbursement A/c")
                {
                    ApplicationArea = All;
                }
                field("Cheque Disbursement A/c"; Rec."Cheque Disbursement A/c")
                {
                    ApplicationArea = All;
                }
                field("Bills Template"; Rec."Bills Template")
                {
                    ApplicationArea = All;
                }
                field("Bills Batch"; Rec."Bills Batch")
                {
                    ApplicationArea = All;
                }
                field("Interest Account Template"; Rec."Interest Account Template")
                {
                    ApplicationArea = All;
                }
                field("Interest Account Batch"; Rec."Interest Account Batch")
                {
                    ApplicationArea = All;
                }
                field("Over Draft Template"; Rec."Over Draft Template")
                {
                    ApplicationArea = All;
                }
                field("Over Draft Batch"; Rec."Over Draft Batch")
                {
                    ApplicationArea = All;
                }
                field("Transfer Journal Template"; Rec."Transfer Journal Template")
                {
                    ApplicationArea = All;
                }
                field("Transfer Journal Batch"; Rec."Transfer Journal Batch")
                {
                    ApplicationArea = All;
                }
                field("ATM Charges Journal Template"; Rec."ATM Charges Journal Template")
                {
                    ApplicationArea = All;
                }
                field("ATM Charges Journal Batch"; Rec."ATM Charges Journal Batch")
                {
                    ApplicationArea = All;
                }
                field("Cheque Discounting Template"; Rec."Cheque Discounting Template")
                {
                    ApplicationArea = All;
                }
                field("Cheque Discounting Batch"; Rec."Cheque Discounting Batch")
                {
                    ApplicationArea = All;
                }
                field("Autorecovery Journal Template"; Rec."Autorecovery Journal Template")
                {
                    ApplicationArea = All;
                }
                field("Autorecovery Journal Batch"; Rec."Autorecovery Journal Batch")
                {
                    ApplicationArea = All;
                }
                field("Accrual. Fee.Journal Template"; Rec."Accrual. Fee.Journal Template")
                {
                    ApplicationArea = All;
                }
                field("Accrual. Fee. Journal Batch"; Rec."Accrual. Fee. Journal Batch")
                {
                    ApplicationArea = All;
                }
                field("Supervisor Mobile No"; Rec."Supervisor Mobile No")
                {
                    ApplicationArea = All;
                }
                field("Supervisor E-Mail"; Rec."Supervisor E-Mail")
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

