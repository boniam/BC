#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532392 pageextension70000264 extends "Vendor Report Selections"
{
    layout
    {

        //Unsupported feature: Code Insertion (VariableCollection) on "CustomReportDescription(Control 6).OnDrillDown".

        //trigger (Variable: CustomReportLayout)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "CustomReportDescription(Control 6).OnDrillDown".

        //trigger OnDrillDown()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LookupCustomReportDescription;
        CurrPage.UPDATE;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CustomReportLayout.SETCURRENTKEY("Report ID","Company Name",Type);
        CustomReportLayout.SETRANGE("Report ID","Report ID");
        CustomReportLayout.SETFILTER("Company Name",'%1|%2','',COMPANYNAME);
        CustomReportLayouts.SETTABLEVIEW(CustomReportLayout);
        IF CustomReportLayouts.RUNMODAL = ACTION::OK THEN BEGIN
          CustomReportLayouts.GETRECORD(CustomReportLayout);
          "Custom Report Layout ID" := CustomReportLayout.ID;
          MODIFY;
          CALCFIELDS("Custom Report Description");
        END;
        */
        //end;
        // modify(CustomReportDescription)
        // {
        //     Visible = false;
        // }//TODO

        //Unsupported feature: Property Deletion (Lookup) on "CustomReportDescription(Control 6)".


        //Unsupported feature: Property Deletion (DrillDown) on "CustomReportDescription(Control 6)".

    }

    var
        CustomReportLayout: Record "Custom Report Layout";
        CustomReportLayouts: Page "Custom Report Layouts";
}
