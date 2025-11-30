#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532283 pageextension70000155 extends "Item Availability by Event" 
{

    //Unsupported feature: Code Modification on "Initialize(PROCEDURE 1)".

    //procedure Initialize();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        Item.SETRANGE("Drop Shipment Filter",FALSE);
        CalcInventoryPageData.Initialize(Item,ForecastName,IncludeBlanketOrders,0D,IncludePlanningSuggestions);
        LastUpdateTime := CURRENTDATETIME;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CalcInventoryPageData.Initialize(Item,ForecastName,IncludeBlanketOrders,0D,IncludePlanningSuggestions);
        LastUpdateTime := CURRENTDATETIME;
        */
    //end;
}
