#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532130 pageextension70000038 extends "G/L Registers" 
{
    actions
    {

        //Unsupported feature: Code Modification on "ReverseRegister(Action 32).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            TESTFIELD("No.");
            ReversalEntry.ReverseRegister("No.");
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



            TESTFIELD("No.");
            ReversalEntry.ReverseRegister("No.");
            */
        //end;
    }

    var
        UserSetup: Record "User Setup";
}
