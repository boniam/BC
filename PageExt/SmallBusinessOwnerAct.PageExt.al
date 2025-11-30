#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532366 pageextension70000238 extends "Small Business Owner Act." 
{

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        RESET;
        IF NOT GET THEN BEGIN
          INIT;
          INSERT;
        END;
        SETFILTER("Due Date Filter",'<=%1',WORKDATE);
        SETFILTER("Overdue Date Filter",'<%1',WORKDATE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..5
        SETFILTER("Overdue Date Filter",'<%1',WORKDATE);
        */
    //end;
}
