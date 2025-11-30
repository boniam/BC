#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532038 tableextension70000008 extends "Vendor Ledger Entry" 
{

    //Unsupported feature: Code Insertion on "OnDelete".

    //trigger OnDelete()
    //begin
        /*
        ERROR('You are not allowed to Delete ledger entries!!');
        */
    //end;


    //Unsupported feature: Code Insertion on "OnModify".

    //trigger OnModify()
    //begin
        /*
        ERROR('You are not allowed to modify ledger entries!');
        */
    //end;


    //Unsupported feature: Code Modification on "DrillDownOnEntries(PROCEDURE 1)".

    //procedure DrillDownOnEntries();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        VendLedgEntry.RESET;
        DtldVendLedgEntry.COPYFILTER("Vendor No.",VendLedgEntry."Vendor No.");
        DtldVendLedgEntry.COPYFILTER("Currency Code",VendLedgEntry."Currency Code");
        DtldVendLedgEntry.COPYFILTER("Initial Entry Global Dim. 1",VendLedgEntry."Global Dimension 1 Code");
        DtldVendLedgEntry.COPYFILTER("Initial Entry Global Dim. 2",VendLedgEntry."Global Dimension 2 Code");
        VendLedgEntry.SETCURRENTKEY("Vendor No.","Posting Date");
        VendLedgEntry.SETRANGE(Open,TRUE);
        PAGE.RUN(0,VendLedgEntry);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..6
        //VendLedgEntry.SETRANGE(Open,TRUE);
        PAGE.RUN(0,VendLedgEntry);
        */
    //end;
}
