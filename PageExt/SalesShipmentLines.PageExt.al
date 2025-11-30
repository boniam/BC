#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532298 pageextension70000170 extends "Sales Shipment Lines" 
{

    //Unsupported feature: Code Modification on "IsFirstLine(PROCEDURE 2)".

    //procedure IsFirstLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TempSalesShptLine.RESET;
        TempSalesShptLine.COPYFILTERS(Rec);
        TempSalesShptLine.SETRANGE("Document No.",DocNo);
        IF NOT TempSalesShptLine.FINDFIRST THEN BEGIN
          SalesShptLine.COPYFILTERS(Rec);
          SalesShptLine.SETRANGE("Document No.",DocNo);
          IF SalesShptLine.FINDFIRST THEN BEGIN
            TempSalesShptLine := SalesShptLine;
            TempSalesShptLine.INSERT;
          END;
        END;
        IF TempSalesShptLine."Line No." = LineNo THEN
          EXIT(TRUE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..6
          SalesShptLine.FINDFIRST;
          TempSalesShptLine := SalesShptLine;
          TempSalesShptLine.INSERT;
        #11..13
        */
    //end;
}
