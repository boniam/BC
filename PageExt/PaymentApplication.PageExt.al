#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532253 pageextension70000125 extends "Payment Application" 
{
    actions
    {

        //Unsupported feature: Code Modification on "ShowBankTransactionDetails(Action 38).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            DataExchField.SETRANGE("Data Exch. No.",BankAccReconLine."Data Exch. Entry No.");
            DataExchField.SETRANGE("Line No.",BankAccReconLine."Data Exch. Line No.");
            PAGE.RUN(PAGE::"Bank Statement Line Details",DataExchField);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            DataExchField.SETRANGE("Data Exch. No.",BankAccReconLine."Posting Exch. Entry No.");
            DataExchField.SETRANGE("Line No.",BankAccReconLine."Posting Exch. Line No.");
            PAGE.RUN(PAGE::"Bank Statement Line Details",DataExchField);
            */
        //end;
    }
}
