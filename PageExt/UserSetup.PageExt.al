#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532134 pageextension70000040 extends "User Setup"
{
    layout
    {
        addafter("User ID")
        {
            field("Notify Aniversary"; rec."Notify Aniversary")
            {
                ApplicationArea = All;
            }
        }
        addafter("Allow Posting To")
        {
            field("Allow Posting From [Time]"; rec."Allow Posting From [Time]")
            {
                ApplicationArea = All;
            }
            field("Allow Posting To [Time]"; rec."Allow Posting To [Time]")
            {
                ApplicationArea = All;
            }
            field("Mobile Number"; rec."Mobile Number")
            {
                ApplicationArea = All;
            }
            field("Approver ID"; Rec."Approver ID")
            {
                ApplicationArea = All;
            }
            field(Substitute; Rec.Substitute)
            {
                ApplicationArea = All;
            }
            field("E-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
            }
        }
        addafter("Register Time")
        {
            field("Global Dimension 1 Code"; rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
            }
            field("Global Dimension 2 Code"; rec."Global Dimension 2 Code")
            {
                ApplicationArea = All;
            }
            field("Responsibility Centre"; rec."Responsibility Centre")
            {
                ApplicationArea = All;
            }
        }
        addafter("Time Sheet Admin.")
        {
            field("Unlimited PV Amount Approval"; rec."Unlimited PV Amount Approval")
            {
                ApplicationArea = All;
            }
            field("PV Amount Approval Limit"; rec."PV Amount Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Unlimited PettyAmount Approval"; rec."Unlimited PettyAmount Approval")
            {
                ApplicationArea = All;
            }
            field("Petty C Amount Approval Limit"; rec."Petty C Amount Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Unlimited Imprest Amt Approval"; rec."Unlimited Imprest Amt Approval")
            {
                ApplicationArea = All;
            }
            field("Imprest Amount Approval Limit"; rec."Imprest Amount Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Unlimited Store RqAmt Approval"; rec."Unlimited Store RqAmt Approval")
            {
                ApplicationArea = All;
            }
            field("Store Req. Amt Approval Limit"; rec."Store Req. Amt Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Shortcut Dimension 3 Code"; rec."Shortcut Dimension 3 Code")
            {
                ApplicationArea = All;
            }
            field("Shortcut Dimension 4 Code"; rec."Shortcut Dimension 4 Code")
            {
                ApplicationArea = All;
            }
            field("Unlimited ImprestSurr Amt Appr"; rec."Unlimited ImprestSurr Amt Appr")
            {
                ApplicationArea = All;
            }
            field("ImprestSurr Amt Approval Limit"; rec."ImprestSurr Amt Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Unlimited Interbank Amt Appr"; rec."Unlimited Interbank Amt Appr")
            {
                ApplicationArea = All;
            }
            field("Interbank Amt Approval Limit"; rec."Interbank Amt Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Imprest Account"; rec."Imprest Account")
            {
                ApplicationArea = All;
            }
            field("Post JVs"; rec."Post JVs")
            {
                ApplicationArea = All;
            }
            field("Post Bank Rec"; rec."Post Bank Rec")
            {
                ApplicationArea = All;
            }
            field("Unlimited Receipt Amt Approval"; rec."Unlimited Receipt Amt Approval")
            {
                ApplicationArea = All;
            }
            field("Receipt Amt Approval Limit"; rec."Receipt Amt Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Unlimited Claim Amt Approval"; rec."Unlimited Claim Amt Approval")
            {
                ApplicationArea = All;
            }
            field("Claim Amt Approval Limit"; rec."Claim Amt Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Unlimited Advance Amt Approval"; rec."Unlimited Advance Amt Approval")
            {
                ApplicationArea = All;
            }
            field("Advance Amt Approval Limit"; rec."Advance Amt Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Unlimited AdvSurr Amt Approval"; rec."Unlimited AdvSurr Amt Approval")
            {
                ApplicationArea = All;
            }
            field("Allow Collateral Release"; rec."Allow Collateral Release")
            {
                ApplicationArea = All;
            }
            field("AdvSurr Amt Approval Limit"; rec."AdvSurr Amt Approval Limit")
            {
                ApplicationArea = All;
            }
            field("Other Advance Staff Account"; rec."Other Advance Staff Account")
            {
                ApplicationArea = All;
            }
            field("Employee No."; rec."Employee No.")
            {
                ApplicationArea = All;
            }
            field("Office/Group"; rec."Office/Group")
            {
                ApplicationArea = All;
            }
            field("Show Hidden"; rec."Show Hidden")
            {
                ApplicationArea = All;
            }
            field("Allow Payroll"; Rec."Allow Payroll")
            {
                ApplicationArea = All;
            }
            field("Allow Reversal"; Rec."Allow Reversal")
            {
                ApplicationArea = All;
            }
            field("Companies Access"; Rec."Companies Access")
            {
                ApplicationArea = All;
            }
            field("Modify Agent Device ID"; Rec."Modify Agent Device ID")
            {
                ApplicationArea = All;
            }
            field("Allow Viewing of SavingsAccts"; Rec."Allow Viewing of SavingsAccts")
            {
                ApplicationArea = All;
                Caption = 'Allow Viewing of All Staff Accounts';
            }
            field("Member No"; Rec."Member No")
            {
                ApplicationArea = All;
            }
            field("charge statement"; Rec."charge statement")
            {
                ApplicationArea = All;
            }
            field("View/Print Statement"; Rec."View/Print Statement")
            {
                ApplicationArea = All;
            }
            field("View journal"; Rec."View journal")
            {
                ApplicationArea = All;
            }
            field("View Banks"; Rec."View Banks")
            {
                ApplicationArea = All;
            }
            field("Can Edit Bank"; Rec."Can Edit Bank")
            {
                ApplicationArea = All;
            }
            field("Can Edit Chart of Accounts"; Rec."Can Edit Chart of Accounts")
            {
                ApplicationArea = All;
            }
            field("Staff/Farm No"; Rec."Staff/Farm No")
            {
                ApplicationArea = All;
            }
            field("Edit Paybill"; Rec."Edit Paybill")
            {
                ApplicationArea = All;
            }
            field("Edit Acc Schedules"; Rec."Edit Acc Schedules")
            {
                ApplicationArea = All;
            }
            field("View Savings Statement"; Rec."View Savings Statement")
            {
                ApplicationArea = All;
            }
        }
    }
}
