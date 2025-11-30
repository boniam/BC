#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532128 pageextension70000037 extends "Account Schedule" 
{

    //Unsupported feature: Code Modification on "SetupAccSchedLine(PROCEDURE 3)".

    //procedure SetupAccSchedLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        AccSchedLine := Rec;
        IF "Line No." = 0 THEN BEGIN
          AccSchedLine := xRec;
          AccSchedLine.SETRANGE("Schedule Name",CurrentSchedName);
          IF AccSchedLine.NEXT = 0 THEN
            AccSchedLine."Line No." := xRec."Line No." + 10000
          ELSE BEGIN
            IF AccSchedLine.FINDLAST THEN
              AccSchedLine."Line No." += 10000;
            AccSchedLine.SETRANGE("Schedule Name");
          END;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..3
        #5..7
            AccSchedLine.SETRANGE("Schedule Name",AccSchedLine."Schedule Name");
        #8..12
        */
    //end;
}
