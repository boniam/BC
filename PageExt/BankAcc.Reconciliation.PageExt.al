#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532208 pageextension70000080 extends "Bank Acc. Reconciliation"
{

    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Bank Acc. Reconciliation"(Page 379)".

    layout
    {
        addafter(BankAccountNo)
        {
            field("Reconciliation Type"; rec."Reconciliation Type")
            {
                ApplicationArea = All;
            }
            field("Reconciliation Based On"; rec."Reconciliation Based On")
            {
                ApplicationArea = All;
            }
        }
        addafter(StatementEndingBalance)
        {
            field("Notes Line 1"; rec."Notes Line 1")
            {
                ApplicationArea = All;
            }
            field("Notes Line 2"; rec."Notes Line 2")
            {
                ApplicationArea = All;
            }
            field("Notes Line 3"; rec."Notes Line 3")
            {
                ApplicationArea = All;
            }
            field("Notes Line 4"; rec."Notes Line 4")
            {
                ApplicationArea = All;
            }
            field("Notes Line 5"; rec."Notes Line 5")
            {
                ApplicationArea = All;
            }
            field("Notes Line 6"; rec."Notes Line 6")
            {
                ApplicationArea = All;
            }
        }
    }


    actions
    {
        // modify(ActionContainer1900000003)
        // {
        //     Visible = false;
        // }
        // modify("&Recon.")
        // {
        //     Visible = false;
        // }
        // modify("&Card")
        // {
        //     Visible = false;
        // }
        // modify(ActionContainer1900000004)
        // {
        //     Visible = false;
        // }
        modify("F&unctions")
        {
            Visible = false;
        }
        modify(SuggestLines)
        {
            Visible = false;
        }
        modify("Transfer to General Journal")
        {
            Visible = false;
        }
        modify("Ba&nk")
        {
            Visible = false;
        }
        modify(ImportBankStatement)
        {
            Visible = false;
        }
        modify("M&atching")
        {
            Visible = false;
        }
        modify(MatchAutomatically)
        {
            Visible = false;
        }
        modify(MatchManually)
        {
            Visible = false;
        }
        modify(RemoveMatch)
        {
            Visible = false;
        }
        modify(All)
        {
            Visible = false;
        }
        modify(NotMatched)
        {
            Visible = false;
        }
        modify("P&osting")
        {
            Visible = false;
        }
        modify("&Test Report")
        {
            Visible = false;
        }
        modify(Post)
        {
            Visible = false;
        }
        modify(PostAndPrint)
        {
            Visible = false;
        }
        addfirst(navigation)
        {
            // group("&Recon.")
            // {
            //     Caption = '&Recon.';
            //     Image = BankAccountRec;
            // }
            // action("&Card")
            // {
            // TODO    ApplicationArea = All;
            //     Caption = '&Card';
            //     Image = EditLines;
            //     RunObject = Page "Bank Account Card";
            //     RunPageLink = "No." = field("Bank Account No.");
            //     ShortCutKey = 'Shift+F7';

            // }
        }
    }
}//TODO
// XmlPort UnknownXmlPort50025;
//     ReportReportCodeunit "Match Bank Rec. Lines"PagePageCodeunit "Match Bank Rec. Lines"PagePageCodeunit "Match Bank Rec. Lines"PagePagePagePagePagePageCodeunit "Bank Acc. Recon. Post (Yes/No)"Codeunit ""
