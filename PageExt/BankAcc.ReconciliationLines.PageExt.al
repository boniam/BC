#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532209 pageextension70000081 extends "Bank Acc. Reconciliation Lines" 
{
    layout
    {

        //Unsupported feature: Code Insertion on ""Statement Amount"(Control 8)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
            /*
            //TESTFIELD(Imported,FALSE);
            */
        //end;


        //Unsupported feature: Code Insertion on "Difference(Control 12)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
            /*
            TESTFIELD(Imported,FALSE);
            */
        //end;
    }
    actions
    {

        //Unsupported feature: Property Modification (RunPageLink) on "ShowStatementLineDetails(Action 9)".

    }


    //Unsupported feature: Code Modification on "OnDeleteRecord".

    //trigger OnDeleteRecord(): Boolean
    //>>>> ORIGINAL CODE:
    //begin
        /*
        SetUserInteractions;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        SetUserInteractions;
        //IF Imported = TRUE THEN ERROR('System can not allow deletion of Imported Statement Lines, import the bank statement');
        */
    //end;
}
