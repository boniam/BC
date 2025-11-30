#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532252 pageextension70000124 extends "Payment Reconciliation Journal"
{
    layout
    {
        modify("Shortcut Dimension 1 Code")
        {
            Visible = false;
        }
        modify("Shortcut Dimension 2 Code")
        {
            Visible = false;
        }
        // modify("ShortcutDimCode[3]")
        // {
        //     Visible = false;
        // }
        // modify("ShortcutDimCode[4]")
        // {
        //     Visible = false;
        // }
        // modify("ShortcutDimCode[5]")
        // {
        //     Visible = false;
        // }
        // modify("ShortcutDimCode[6]")
        // {
        //     Visible = false;
        // }
        // modify("ShortcutDimCode[7]")
        // {
        //     Visible = false;//TODO
        // }
        // modify("ShortcutDimCode[8]")
        // {
        //     Visible = false;
        // }
    }
    actions
    {

        //Unsupported feature: Property Modification (RunPageLink) on "ShowBankTransactionDetails(Action 27)".


        //Unsupported feature: Property Deletion (ShortCutKey) on "Dimensions(Action 38)".

    }

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    MatchDetails := PaymentMatchingDetails.MergeMessages(Rec);

    GetAppliedPmtEntriesInfo(AppliedPmtEntry,StatementToRemAmtDifference);
    ShowShortcutDimCode(ShortcutDimCode);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    */
    //end;
}
