#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532333 pageextension70000205 extends "Inventory Analysis Report" 
{
    layout
    {

        //Unsupported feature: Code Modification on "CurrentReportName(Control 40).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IF AnalysisReportMgt.LookupReportName(GETRANGEMAX("Analysis Area"),CurrentReportName) THEN BEGIN
              Text := CurrentReportName;
              CurrentReportNameOnAfterValidate;
              EXIT(TRUE);
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            IF AnalysisReportMgt.LookupReportName(GETRANGEMAX("Analysis Area"),CurrentReportName) THEN BEGIN
              Text := CurrentReportName;
              EXIT(TRUE);
            END;
            */
        //end;


        //Unsupported feature: Code Modification on "CurrentReportName(Control 40).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            AnalysisReportMgt.CheckReportName(CurrentReportName,Rec);
            CurrentReportNameOnAfterValidate;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            AnalysisReportMgt.CheckReportName(CurrentReportName,Rec);
            CurrentReportNameOnAfterValida;
            */
        //end;


        //Unsupported feature: Code Modification on "CurrentLineTemplate(Control 9).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            AnalysisReportMgt.CheckAnalysisLineTemplName(CurrentLineTemplate,Rec);
            CurrentLineTemplateOnAfterValidate;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            AnalysisReportMgt.CheckAnalysisLineTemplName(CurrentLineTemplate,Rec);
            CurrentLineTemplateOnAfterVali;
            */
        //end;


        //Unsupported feature: Code Modification on "CurrentColumnTemplate(Control 8).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IF AnalysisReportMgt.LookupColumnName(GETRANGEMAX("Analysis Area"),CurrentColumnTemplate) THEN BEGIN
              Text := CurrentColumnTemplate;
              CurrentColumnTemplateOnAfterValidate;
              EXIT(TRUE);
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            IF AnalysisReportMgt.LookupColumnName(GETRANGEMAX("Analysis Area"),CurrentColumnTemplate) THEN BEGIN
              Text := CurrentColumnTemplate;
              EXIT(TRUE);
            END;
            */
        //end;


        //Unsupported feature: Code Modification on "CurrentColumnTemplate(Control 8).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            AnalysisReportMgt.GetColumnTemplate(GETRANGEMAX("Analysis Area"),CurrentColumnTemplate);
            CurrentColumnTemplateOnAfterValidate;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            AnalysisReportMgt.GetColumnTemplate(GETRANGEMAX("Analysis Area"),CurrentColumnTemplate);
            CurrentColumnTemplateOnAfterVa;
            */
        //end;


        //Unsupported feature: Code Modification on "CurrentSourceTypeFilter(Control 27).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            SETRANGE("Source Type Filter",CurrentSourceTypeFilter);
            CurrentSourceTypeNoFilter := '';
            AnalysisReportMgt.SetSourceNo(Rec,CurrentSourceTypeNoFilter);
            CurrentSourceTypeFilterOnAfterValidate;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..3
            CurrentSourceTypeFilterOnAfter;
            */
        //end;


        //Unsupported feature: Code Modification on "CurrentSourceTypeNoFilter(Control 25).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CurrentSourceTypeNoFilterOnAfterValidate;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            CurrentSourceTypeNoFilterOnAft;
            */
        //end;
    }

    //Unsupported feature: Property Modification (Name) on "CurrentReportNameOnAfterValidate(PROCEDURE 19043622)".


    //Unsupported feature: Property Modification (Name) on "CurrentLineTemplateOnAfterValidate(PROCEDURE 19002239)".


    //Unsupported feature: Property Modification (Name) on "CurrentColumnTemplateOnAfterValidate(PROCEDURE 19007060)".


    //Unsupported feature: Property Modification (Name) on "CurrentSourceTypeNoFilterOnAfterValidate(PROCEDURE 19027013)".


    //Unsupported feature: Property Modification (Name) on "CurrentSourceTypeFilterOnAfterValidate(PROCEDURE 19072332)".

}
