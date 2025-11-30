#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532236 pageextension70000108 extends "Error Messages" 
{

    //Unsupported feature: Code Modification on "SetRecords(PROCEDURE 1)".

    //procedure SetRecords();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF TempErrorMessage.FINDFIRST THEN;
        IF TempErrorMessage.ISTEMPORARY THEN
          COPY(TempErrorMessage,TRUE)
        ELSE
          TempErrorMessage.CopyToTemp(Rec);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        IF TempErrorMessage.FINDFIRST THEN;
        COPY(TempErrorMessage,TRUE);
        */
    //end;
}
