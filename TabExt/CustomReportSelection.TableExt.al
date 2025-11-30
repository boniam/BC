#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532109 tableextension70000079 extends "Custom Report Selection" 
{
    fields
    {
        modify(Usage)
        {
            OptionCaption = 'Usage';

            //Unsupported feature: Property Modification (OptionString) on "Usage(Field 3)".

        }
        modify("Report ID")
        {
            TableRelation = AllObj."Object ID" where ("Object Type"=const(Report));
        }

        //Unsupported feature: Code Modification on ""Report ID"(Field 5).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CALCFIELDS("Report Caption");
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            MODIFY;
            CALCFIELDS("Report Caption");
            */
        //end;

        //Unsupported feature: Deletion on ""Custom Report Layout ID"(Field 7).OnValidate".



        //Unsupported feature: Code Insertion on ""Custom Report Description"(Field 8)".

        //trigger OnLookup(var Text: Text): Boolean
        //var
            //CustomReportLayout: Record "Custom Report Layout";
            //CustomReportLayouts: Page "Custom Report Layouts";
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
    }

    //Unsupported feature: Variable Insertion (Variable: CustMembr) (VariableCollection) on "PrintCustomReports(PROCEDURE 2)".



    //Unsupported feature: Code Modification on "PrintCustomReports(PROCEDURE 2)".

    //procedure PrintCustomReports();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        DocumentRecordRef.GETTABLE(HeaderDoc);
        CASE DocumentRecordRef.NUMBER OF
          DATABASE::"Sales Invoice Header":
        #4..56
                  END;
              END
            END;
          DATABASE::"Service Invoice Header":
            EXIT(0);
          DATABASE::"Service Cr.Memo Header":
        #63..66
            ERROR(UnsupportedReportErr);
        END;

        IF GETFILTER(Usage) <> '' THEN
          CustomReportSelection2.SETFILTER(Usage,GETFILTER(Usage));

        IF CustomReportSelection2.FIND('-') THEN BEGIN
          REPEAT
            CustomLayoutPresent := CustomReportLayout.GET(CustomReportSelection2."Custom Report Layout ID");
        #76..104

          EXIT(CustomReportSelection2."Report ID");
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..59
            //
            DATABASE::Members:
            BEGIN
              CustMembr := HeaderDoc;
              CustMembr.SETRANGE("No.",SalesInvoiceHeader."No.");
              CustMembr.GET(CustMembr."No.");
              SetCustomReportSelectionRange(
                CustomReportSelection2,DATABASE::Members,CustMembr."No.",
                CustomReportSelection2.Usage::Member);
            END;

        #60..69
        #73..107
        */
    //end;
}
