#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532334 pageextension70000206 extends "Warehouse Movement Subform" 
{

    //Unsupported feature: Code Modification on "ChangeUOM(PROCEDURE 1)".

    //procedure ChangeUOM();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TESTFIELD("Action Type");
        TESTFIELD("Breakbulk No.",0);
        TESTFIELD("Qty. to Handle");
        WhseChangeOUM.DefWhseActLine(Rec);
        WhseChangeOUM.RUNMODAL;
        IF WhseChangeOUM.ChangeUOMCode(WhseActLine) = TRUE THEN
          ChangeUOMCode(Rec,WhseActLine);
        CLEAR(WhseChangeOUM);
        CurrPage.UPDATE(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        TESTFIELD("Action Type");
        TESTFIELD("Breakbulk No.",0);
        #4..9
        */
    //end;
}
