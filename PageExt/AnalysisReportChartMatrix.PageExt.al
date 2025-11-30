#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532239 pageextension70000111 extends "Analysis Report Chart Matrix" 
{

    //Unsupported feature: Code Modification on "UpdateColumnCaptions(PROCEDURE 19)".

    //procedure UpdateColumnCaptions();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CLEAR(ColumnCaptions);
        AnalysisReportChartSetup.FilterAnalysisColumn(AnalysisColumn);

        #4..7
              ColumnCaptions[ColumnNo] := AnalysisColumn."Column Header";
              ColumnLineNos[ColumnNo] := AnalysisColumn."Line No.";
            END;
          UNTIL (AnalysisColumn.NEXT = 0) OR (ColumnNo >= ARRAYLEN(ColumnCaptions));
        MaxColumns := ColumnNo;
        // Set unused columns to blank to prevent RTC to display control ID as caption
        FOR i := MaxColumns + 1 TO ARRAYLEN(ColumnCaptions) DO
          ColumnCaptions[i] := ' ';
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..10
          UNTIL AnalysisColumn.NEXT = 0;
        #12..15
        */
    //end;
}
