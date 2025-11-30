#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532370 pageextension70000242 extends "G/L Entries Dim. Overv. Matrix" 
{

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        MATRIX_CurrentColumnOrdinal := 0;
        IF MATRIX_PKFirstCaptionInSet <> '' THEN
          MatrixRecord.SETPOSITION(MATRIX_PKFirstCaptionInSet);
        IF MATRIX_OnFindRecord('=') THEN BEGIN
          MATRIX_CurrentColumnOrdinal := 1;
          REPEAT
        #7..14
        END;

        MATRIX_CurrentColumnOrdinal := MATRIX_CurrentColumnOrdinal;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        MATRIX_CurrentColumnOrdinal := 0;
        MatrixRecord.SETPOSITION(MATRIX_PKFirstCaptionInSet);
        #4..17
        */
    //end;
}
