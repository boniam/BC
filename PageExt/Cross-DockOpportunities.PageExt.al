#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532295 pageextension70000167 extends "Cross-Dock Opportunities" 
{

    //Unsupported feature: Code Modification on "CalcValues(PROCEDURE 2)".

    //procedure CalcValues();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CrossDockMgt.CalcCrossDockedItems(ItemNo2,VariantCode2,'',LocationCode2,Dummy,QtyOnCrossDockBase);
        QtyOnCrossDockBase += CrossDockMgt.CalcCrossDockReceivedNotPutAway(LocationCode2,ItemNo2,VariantCode2);

        IF TemplateName2 = '' THEN BEGIN
          ReceiptLine.GET(NameNo2,LineNo2);
        #6..15
        "Location Code" := LocationCode2;
        "Unit of Measure Code" := UOMCode2;
        "Qty. per Unit of Measure" := QtyPerUOM2;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CrossDockMgt.CalcCrossDockedItems(ItemNo2,VariantCode2,'',LocationCode2,Dummy,QtyOnCrossDockBase);
        #3..18
        */
    //end;
}
