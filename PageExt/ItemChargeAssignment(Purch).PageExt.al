#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532296 pageextension70000168 extends "Item Charge Assignment (Purch)" 
{

    //Unsupported feature: Code Modification on "QtytoAssignOnAfterValidate(PROCEDURE 19000177)".

    //procedure QtytoAssignOnAfterValidate();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CurrPage.UPDATE(FALSE);
        UpdateQtyAssgnt;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CurrPage.UPDATE(TRUE);
        UpdateQtyAssgnt;
        */
    //end;
}
