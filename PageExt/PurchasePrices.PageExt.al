#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532330 pageextension70000202 extends "Purchase Prices" 
{

    //Unsupported feature: Code Modification on "SetRecFilters(PROCEDURE 1)".

    //procedure SetRecFilters();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF VendNoFilter <> '' THEN
          SETFILTER("Vendor No.",VendNoFilter)
        ELSE
        #4..12
        END ELSE
          SETRANGE("Item No.");

        CheckFilters(DATABASE::Vendor,VendNoFilter);
        CheckFilters(DATABASE::Item,ItemNoFilter);

        CurrPage.UPDATE(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..15
        CurrPage.UPDATE(FALSE);
        */
    //end;


    //Unsupported feature: Code Modification on "VendNoFilterOnAfterValidate(PROCEDURE 19075608)".

    //procedure VendNoFilterOnAfterValidate();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF Item.GET("Item No.") THEN
          CurrPage.SAVERECORD;
        SetRecFilters;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CurrPage.SAVERECORD;
        SetRecFilters;
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "VendNoFilterOnAfterValidate(PROCEDURE 19075608).Item(Variable 1000)".

}
