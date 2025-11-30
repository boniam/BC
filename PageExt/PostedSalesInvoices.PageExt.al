#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532158 pageextension70000052 extends "Posted Sales Invoices" 
{
    actions
    {

        //Unsupported feature: Code Modification on "CreateInCRM(Action 12).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CurrPage.SETSELECTIONFILTER(SalesInvoiceHeader);
            SalesInvoiceHeader.NEXT;

            #4..6
              SalesInvoiceHeaderRecordRef.GETTABLE(SalesInvoiceHeader);
              CRMIntegrationManagement.CreateNewRecordsInCRM(SalesInvoiceHeaderRecordRef);
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..9

            REPEAT
              IF CRMCouplingManagement.IsRecordCoupledToCRM(SalesInvoiceHeader.RECORDID) THEN BEGIN
                SalesInvoiceHeader.VALIDATE("Coupled to CRM",TRUE);
                SalesInvoiceHeader.MODIFY;
              END;
            UNTIL SalesInvoiceHeader.NEXT = 0;
            */
        //end;


        //Unsupported feature: Code Modification on "SendCustom(Action 7).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            SalesInvHeader := Rec;
            CurrPage.SETSELECTIONFILTER(SalesInvHeader);
            // Call SendRecords to open sending profile dialog
            SalesInvHeader.SendRecords;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            SalesInvHeader := Rec;
            CurrPage.SETSELECTIONFILTER(SalesInvHeader);
            SalesInvHeader.SendRecords;
            */
        //end;
    }

    var
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
}
