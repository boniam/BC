#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532217 "Product Factory"
{
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Activities, ,Category7_caption,Category8_caption,Category9_caption,Approvals';
    SourceTable = "Product Factory";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Product ID"; Rec."Product ID")
                {
                    ApplicationArea = All;
                }
                field("Product Description"; Rec."Product Description")
                {
                    ApplicationArea = All;
                }
                field("Product Class Type"; Rec."Product Class Type")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        DocumentControl;
                    end;
                }
                field("Min. Customer Age"; Rec."Min. Customer Age")
                {
                    ApplicationArea = All;
                }
                field("Max. Member Age"; Rec."Max. Member Age")
                {
                    ApplicationArea = All;
                }
                field("Interest Rate (Min.)"; Rec."Interest Rate (Min.)")
                {
                    ApplicationArea = All;
                }
                field("Interest Rate (Max.)"; Rec."Interest Rate (Max.)")
                {
                    ApplicationArea = All;
                    Editable = InterestEdit;
                }
                field("Dormancy Period"; Rec."Dormancy Period")
                {
                    ApplicationArea = All;
                }
                field("Customer Segment"; Rec."Customer Segment")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Account No. Prefix"; Rec."Account No. Prefix")
                {
                    ApplicationArea = All;
                }
                field("Account No. Suffix"; Rec."Account No. Suffix")
                {
                    ApplicationArea = All;
                }
                field("Statement Charge"; Rec."Statement Charge")
                {
                    ApplicationArea = All;
                }
                field("Closure Fee"; Rec."Closure Fee")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Recovery Priority"; Rec."Recovery Priority")
                {
                    ApplicationArea = All;
                }
                field("Search Code"; Rec."Search Code")
                {
                    ApplicationArea = All;
                }
                field("Allow WEB"; Rec."Allow WEB")
                {
                    ApplicationArea = All;
                }
            }
            group(Finance)
            {
                Caption = 'Finance';
                Visible = FinancialsVisible;
                field(Currency; Rec.Currency)
                {
                    ApplicationArea = All;
                }
                field("Product Posting Group"; Rec."Product Posting Group")
                {
                    ApplicationArea = All;
                }
                field("Loan  Account [G/L]"; Rec."Loan  Account [G/L]")
                {
                    ApplicationArea = All;
                }
                field("Loan Interest Account [G/L]"; Rec."Loan Interest Account [G/L]")
                {
                    ApplicationArea = All;
                }
                field("Loan Receivable Account[G/L]"; Rec."Loan Receivable Account[G/L]")
                {
                    ApplicationArea = All;
                }
                field("Suspend Interest Account [G/L]"; Rec."Suspend Interest Account [G/L]")
                {
                    ApplicationArea = All;
                }
                field("Bill Account Due"; Rec."Bill Account Due")
                {
                    ApplicationArea = All;
                }
                field("Bill Account Paid"; Rec."Bill Account Paid")
                {
                    ApplicationArea = All;
                }
                field("Penalty Paid Account"; Rec."Penalty Paid Account")
                {
                    ApplicationArea = All;
                }
                field("Loan Appraisal Income Acc."; Rec."Loan Appraisal Income Acc.")
                {
                    ApplicationArea = All;
                }
                field("Accrue Monthly"; Rec."Accrue Monthly")
                {
                    ApplicationArea = All;
                }
                field("Monthly Charges"; Rec."Monthly Charges")
                {
                    ApplicationArea = All;
                }
                field("Accrual Fee Acc. (Income)"; Rec."Accrual Fee Acc. (Income)")
                {
                    ApplicationArea = All;
                }
                field(Target; Rec.Target)
                {
                    ApplicationArea = All;
                }
            }
            group("Saving Product")
            {
                Caption = 'Saving Product';
                Visible = SavingsProductVisible;
                field("Loan Disbursement Account"; Rec."Loan Disbursement Account")
                {
                    ApplicationArea = All;
                }
                field("Product Category"; Rec."Product Category")
                {
                    ApplicationArea = All;
                }
                field("Auto Open Account"; Rec."Auto Open Account")
                {
                    ApplicationArea = All;
                }
                field("Loan Security Inclination"; Rec."Loan Security Inclination")
                {
                    ApplicationArea = All;
                }
                field("Allow Multiple Accounts"; Rec."Allow Multiple Accounts")
                {
                    ApplicationArea = All;
                }
                field("Minimum Contribution"; Rec."Minimum Contribution")
                {
                    ApplicationArea = All;
                }
                field("Minimum Balance"; Rec."Minimum Balance")
                {
                    ApplicationArea = All;
                }
                field(Notice; Rec.Notice)
                {
                    ApplicationArea = All;
                }
                field("Withdrawal Interval"; Rec."Withdrawal Interval")
                {
                    ApplicationArea = All;
                }
                field("Maximum No. of Withdrawal"; Rec."Maximum No. of Withdrawal")
                {
                    ApplicationArea = All;
                }
                field("Earns Interest"; Rec."Earns Interest")
                {
                    ApplicationArea = All;
                }
                field("Interest Calc Min Balance"; Rec."Interest Calc Min Balance")
                {
                    ApplicationArea = All;
                }
                field("Interest Expense Account"; Rec."Interest Expense Account")
                {
                    ApplicationArea = All;
                }
                field("Interest Payable Account"; Rec."Interest Payable Account")
                {
                    ApplicationArea = All;
                }
                field("Dividend Calc. Method"; Rec."Dividend Calc. Method")
                {
                    ApplicationArea = All;
                }
                field("Withholding Tax Account"; Rec."Withholding Tax Account")
                {
                    ApplicationArea = All;
                }
                field("WithHolding Tax"; Rec."WithHolding Tax")
                {
                    ApplicationArea = All;
                }
                field("Allow Over Draft"; Rec."Allow Over Draft")
                {
                    ApplicationArea = All;
                }
                field("Credit Limit(Overdraft)"; Rec."Credit Limit(Overdraft)")
                {
                    ApplicationArea = All;
                }
                field("Automatic Overdraft"; Rec."Automatic Overdraft")
                {
                    ApplicationArea = All;
                }
                field("Over Draft Interest %"; Rec."Over Draft Interest %")
                {
                    ApplicationArea = All;
                }
                field("Over Draft Interest Account"; Rec."Over Draft Interest Account")
                {
                    ApplicationArea = All;
                }
                field("Allow Multiple Over Draft"; Rec."Allow Multiple Over Draft")
                {
                    ApplicationArea = All;
                }
                field("Savings Duration"; Rec."Savings Duration")
                {
                    ApplicationArea = All;
                }
                field("Can Guarantee Loan"; Rec."Can Guarantee Loan")
                {
                    ApplicationArea = All;
                }
                field("Savings Withdrawal penalty"; Rec."Savings Withdrawal penalty")
                {
                    ApplicationArea = All;
                }
                field("Member Category"; Rec."Member Category")
                {
                    ApplicationArea = All;
                    Caption = 'Applicable To member category';
                }
            }
            group("Credit Product")
            {
                Caption = 'Credit Product';
                Visible = CreditProductVisible;
                field(Gurantorship; Rec.Gurantorship)
                {
                    ApplicationArea = All;
                }
                field("Maximum Guarantors"; Rec."Maximum Guarantors")
                {
                    ApplicationArea = All;
                }
                field("Minimum Guarantors"; Rec."Minimum Guarantors")
                {
                    ApplicationArea = All;
                }
                field("Minimum Guarantor Deposits"; Rec."Minimum Guarantor Deposits")
                {
                    ApplicationArea = All;
                }
                field("Minimum Guarantors on Max Amt"; Rec."Minimum Guarantors on Max Amt")
                {
                    ApplicationArea = All;
                }
                field("Max Amt on Guarantors"; Rec."Max Amt on Guarantors")
                {
                    ApplicationArea = All;
                }
                field("Interest Calculation Method"; Rec."Interest Calculation Method")
                {
                    ApplicationArea = All;
                }
                field("Min. Re-application Period"; Rec."Min. Re-application Period")
                {
                    ApplicationArea = All;
                }
                field("Minimum Loan Amount"; Rec."Minimum Loan Amount")
                {
                    ApplicationArea = All;
                }
                field("Maximum Loan Amount"; Rec."Maximum Loan Amount")
                {
                    ApplicationArea = All;
                }
                field("Prefferential Default installm"; Rec."Prefferential Default installm")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Parameter Type"; Rec."Appraisal Parameter Type")
                {
                    ApplicationArea = All;
                }
                field("Ordinary Default Intallments"; Rec."Ordinary Default Intallments")
                {
                    ApplicationArea = All;
                }
                field("Repay Mode"; Rec."Repay Mode")
                {
                    ApplicationArea = All;
                }
                field("Does not Require Batching"; Rec."Does not Require Batching")
                {
                    ApplicationArea = All;
                }
                field("Net Salary Multiplier %"; Rec."Net Salary Multiplier %")
                {
                    ApplicationArea = All;
                }
                field("Grace Period - Interest"; Rec."Grace Period - Interest")
                {
                    ApplicationArea = All;
                }
                field("Grace Period - Principle"; Rec."Grace Period - Principle")
                {
                    ApplicationArea = All;
                }
                field("Installment Repayment Interval"; Rec."Installment Repayment Interval")
                {
                    ApplicationArea = All;
                }
                field("Compute Interest Due on Postin"; Rec."Compute Interest Due on Postin")
                {
                    ApplicationArea = All;
                }
                field("Compute Bills on Posting"; Rec."Compute Bills on Posting")
                {
                    ApplicationArea = All;
                }
                field("Fixed Loan Term"; Rec."Fixed Loan Term")
                {
                    ApplicationArea = All;
                }
                field("Ordinary Deposits Multiplier"; Rec."Ordinary Deposits Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Preferential Dep. Multiplier"; Rec."Preferential Dep. Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Repayment Frequency"; Rec."Repayment Frequency")
                {
                    ApplicationArea = All;
                }
                field("Loan Span"; Rec."Loan Span")
                {
                    ApplicationArea = All;
                }
                field("Nature of Loan Type"; Rec."Nature of Loan Type")
                {
                    ApplicationArea = All;
                }
                field("Type of Discounting"; Rec."Type of Discounting")
                {
                    ApplicationArea = All;
                }
                field("Discounting %"; Rec."Discounting %")
                {
                    ApplicationArea = All;
                }
                field("Computation %"; Rec."Computation %")
                {
                    ApplicationArea = All;
                }
                field("No. Of Months for Appr. Saving"; Rec."No. Of Months for Appr. Saving")
                {
                    ApplicationArea = All;
                }
                field("No. of Salary Times"; Rec."No. of Salary Times")
                {
                    ApplicationArea = All;
                }
                field("Salary Period"; Rec."Salary Period")
                {
                    ApplicationArea = All;
                }
                field("Maximum Deposit Contribution"; Rec."Maximum Deposit Contribution")
                {
                    ApplicationArea = All;
                }
                field("Minimum Deposit Tiered"; Rec."Minimum Deposit Tiered")
                {
                    ApplicationArea = All;
                }
                field("Minimum Deposit Tiered Code"; Rec."Minimum Deposit Tiered Code")
                {
                    ApplicationArea = All;
                }
                field("Minimum Dep. Contribution %"; Rec."Minimum Dep. Contribution %")
                {
                    ApplicationArea = All;
                }
                field("Minimum Deposit Balance"; Rec."Minimum Deposit Balance")
                {
                    ApplicationArea = All;
                }
                field("Share Capital Loan"; Rec."Share Capital Loan")
                {
                    ApplicationArea = All;
                }
                field("Source of Funds"; Rec."Source of Funds")
                {
                    ApplicationArea = All;
                }
                field("Source Of Funds No."; Rec."Source Of Funds No.")
                {
                    ApplicationArea = All;
                }
                field("Minimum Deposit Contribution"; Rec."Minimum Deposit Contribution")
                {
                    ApplicationArea = All;
                }
                field("View Online"; Rec."View Online")
                {
                    ApplicationArea = All;
                }
                field("Allow Multiple Running Loans"; Rec."Allow Multiple Running Loans")
                {
                    ApplicationArea = All;
                }
                field("Requires Salary Processing"; Rec."Requires Salary Processing")
                {
                    ApplicationArea = All;
                }
                field("Mobile Loan"; Rec."Mobile Loan")
                {
                    ApplicationArea = All;
                }
                field("Loan Group"; Rec."Loan Group")
                {
                    ApplicationArea = All;
                }
                field("Loan Classification"; Rec."Loan Classification")
                {
                    ApplicationArea = All;
                }
                field("% Recovery from Bonus"; Rec."% Recovery from Bonus")
                {
                    ApplicationArea = All;
                }
                field("Loan Category"; Rec."Loan Category")
                {
                    ApplicationArea = All;
                }
                field("Autorecovery From Account"; Rec."Autorecovery From Account")
                {
                    ApplicationArea = All;
                }
                field("Annual Loan"; Rec."Annual Loan")
                {
                    ApplicationArea = All;
                }
                field("Special Recovery Cut off"; Rec."Special Recovery Cut off")
                {
                    ApplicationArea = All;
                }
                field("Recover Share Capital"; Rec."Recover Share Capital")
                {
                    ApplicationArea = All;
                }
                field("Excempt Lumpsum Fee"; Rec."Excempt Lumpsum Fee")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            group(ActionGroup79)
            {
                action("Product Charges")
                {
                    ApplicationArea = All;
                    Image = SetupPayment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Loan Product Charges";
                    RunPageLink = "Product Code" = field("Product ID");
                }
                action("Appraisal Salary setup")
                {
                    ApplicationArea = All;
                    Caption = 'Appraisal Salary setup';
                    Image = Evaluate;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Prod. Appraisal Salary Set-up";
                    RunPageLink = "Product ID" = field("Product ID");
                }
                action("Related Product")
                {
                    ApplicationArea = All;
                    Image = Relatives;
                    Promoted = true;
                    RunObject = Page "Related Product List";
                    RunPageLink = "Product Code" = field("Product ID");
                }
                action("Recovery Modes")
                {
                    ApplicationArea = All;
                    Image = ReceivableBill;
                    Promoted = true;
                    RunObject = Page "Product Recovery Modes";
                    RunPageLink = "Product ID" = field("Product ID");
                }
                action("Loans To Bridge")
                {
                    ApplicationArea = All;
                    Image = Payment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Loan Products To Bridge";
                    RunPageLink = "Product Code" = field("Product ID");
                }
            }
        }
        area(navigation)
        {
            action("Product Application Document")
            {
                ApplicationArea = All;
                Image = Documents;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Product Document";
                RunPageLink = "Product ID" = field("Product ID");
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        DocumentControl;
    end;

    var
        FinancialsVisible: Boolean;
        SavingsProductVisible: Boolean;
        CreditProductVisible: Boolean;
        DocumentEdit: Boolean;
        InterestEdit: Boolean;


    procedure DocumentControl()
    begin
        FinancialsVisible := true;

        if Rec."Product Class Type" = Rec."product class type"::" " then begin
            FinancialsVisible := false;
            SavingsProductVisible := false;
            CreditProductVisible := false;
            InterestEdit := false;
        end;

        if Rec."Product Class Type" = Rec."product class type"::Loan then begin
            InterestEdit := true;
            CreditProductVisible := true;
        end else begin
            InterestEdit := false;
            CreditProductVisible := false;
        end;

        if Rec."Product Class Type" = Rec."product class type"::Savings then begin
            InterestEdit := false;
            SavingsProductVisible := true;
        end else begin
            InterestEdit := true;
            SavingsProductVisible := false;
        end;
    end;
}

