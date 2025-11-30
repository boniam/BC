#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532214 pageextension70000086 extends "Sales Order Statistics" 
{
    layout
    {

        //Unsupported feature: Property Modification (Name) on "VATAmount(Control 16)".

    }

    //Unsupported feature: Code Modification on "RefreshOnAfterGetRecord(PROCEDURE 10)".

    //procedure RefreshOnAfterGetRecord();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CurrPage.CAPTION(STRSUBSTNO(Text000,"Document Type"));

        IF PrevNo = "No." THEN
        #4..82
        TempVATAmountLine4.MODIFYALL(Modified,FALSE);

        PrevTab := -1;

        UpdateHeaderInfo(2,TempVATAmountLine2);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..85
        */
    //end;
}
