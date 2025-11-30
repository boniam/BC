#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532214 "Member Nos. Series"
{
    ApplicationArea = All;
    PageType = Card;
    SourceTable = "Credit Nos. Series";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                Visible = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
            }
            group("Member Management")
            {
                field("Member Application Nos."; Rec."Member Application Nos.")
                {
                    ApplicationArea = All;
                }
                field("Member Nos."; Rec."Member Nos.")
                {
                    ApplicationArea = All;
                }
                field("Accounts Application"; Rec."Accounts Application")
                {
                    ApplicationArea = All;
                }
                field("Dividend Rate No."; Rec."Dividend Rate No.")
                {
                    ApplicationArea = All;
                }
                field("SMS Subscription"; Rec."SMS Subscription")
                {
                    ApplicationArea = All;
                }
                field("SMS Code"; Rec."SMS Code")
                {
                    ApplicationArea = All;
                }
                field("BBF Claims"; Rec."BBF Claims")
                {
                    ApplicationArea = All;
                }
                field("BDE Application"; Rec."BDE Application")
                {
                    ApplicationArea = All;
                }
            }
            group(Securities)
            {
                field("Member Closure Nos."; Rec."Member Closure Nos.")
                {
                    ApplicationArea = All;
                }
                field("Member Reactivation Nos."; Rec."Member Reactivation Nos.")
                {
                    ApplicationArea = All;
                }
            }
            group("Credit Management ")
            {
                field("Loan Nos."; Rec."Loan Nos.")
                {
                    ApplicationArea = All;
                }
                field("Loan Batch Nos"; Rec."Loan Batch Nos")
                {
                    ApplicationArea = All;
                }
                field("Billing Nos."; Rec."Billing Nos.")
                {
                    ApplicationArea = All;
                    Caption = 'Billing Nos.';
                }
                field("Checkoff No."; Rec."Checkoff No.")
                {
                    ApplicationArea = All;
                }
                field("Advice No."; Rec."Advice No.")
                {
                    ApplicationArea = All;
                }
                field("Loan Reschedule"; Rec."Loan Reschedule")
                {
                    ApplicationArea = All;
                }
                field("Loan Batch Posting Series"; Rec."Loan Batch Posting Series")
                {
                    ApplicationArea = All;
                }
                field("Withdrawal Notice"; Rec."Withdrawal Notice")
                {
                    ApplicationArea = All;
                }
                field("Guarantors Substitution"; Rec."Guarantors Substitution")
                {
                    ApplicationArea = All;
                }
                field("Loan Recovery"; Rec."Loan Recovery")
                {
                    ApplicationArea = All;
                }
                field("Product Factory"; Rec."Product Factory")
                {
                    ApplicationArea = All;
                }
                field("Loan Security Nos."; Rec."Loan Security Nos.")
                {
                    ApplicationArea = All;
                }
                field("Loan Security Collection Nos"; Rec."Loan Security Collection Nos")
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

