#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532225 pageextension70000097 extends "Acc. Schedule Overview" 
{

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        UseAmtsInAddCurr := FALSE;
        GLSetup.GET;
        IF NewCurrentSchedName <> '' THEN
          CurrentSchedName := NewCurrentSchedName;
        #5..37
        SETRANGE("G/L Budget Filter");
        UpdateDimFilterControls;
        DateFilter := GETFILTER("Date Filter");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #2..40
        */
    //end;
}
