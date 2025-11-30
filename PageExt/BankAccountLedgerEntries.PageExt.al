#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532207 pageextension70000079 extends "Bank Account Ledger Entries" 
{
    actions
    {

        //Unsupported feature: Code Modification on ""Reverse Transaction"(Action 37).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CLEAR(ReversalEntry);
            IF Reversed THEN
              ReversalEntry.AlreadyReversedEntry(TABLECAPTION,"Entry No.");
            IF "Journal Batch Name" = '' THEN
              ReversalEntry.TestFieldError;
            TESTFIELD("Transaction No.");
            ReversalEntry.ReverseTransaction("Transaction No.");
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            UserSetup.RESET;
             UserSetup.SETRANGE(UserSetup."User ID",USERID);
             IF UserSetup.FIND('-') THEN
              BEGIN
               IF UserSetup."Allow Reversal"=FALSE THEN
                 ERROR('You Have No Rights. Please Contact Your Systems Administrator')
                END;




            #1..7
            */
        //end;
    }

    var
        UserSetup: Record "User Setup";
}
