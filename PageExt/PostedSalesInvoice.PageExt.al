#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532143 pageextension70000044 extends "Posted Sales Invoice" 
{
    layout
    {

        //Unsupported feature: Code Modification on ""Currency Code"(Control 87).OnAssistEdit".

        //trigger OnAssistEdit()
        //>>>> ORIGINAL CODE:
        //begin
            /*
            ChangeExchangeRate.SetParameter("Currency Code","Currency Factor","Posting Date");
            ChangeExchangeRate.EDITABLE(FALSE);
            IF ChangeExchangeRate.RUNMODAL = ACTION::OK THEN BEGIN
              "Currency Factor" := ChangeExchangeRate.GetParameter;
              MODIFY;
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..6
            CLEAR(ChangeExchangeRate);
            */
        //end;
    }
    actions
    {


        //Unsupported feature: Code Modification on "CreateInCRM(Action 29).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            CRMIntegrationManagement.CreateNewRecordInCRM(RECORDID,FALSE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            CRMIntegrationManagement.CreateNewRecordInCRM(RECORDID,FALSE);
            IF CRMCouplingManagement.IsRecordCoupledToCRM(RECORDID) THEN BEGIN
              VALIDATE("Coupled to CRM",TRUE);
              MODIFY;
            END;
            */
        //end;


        //Unsupported feature: Code Modification on "SendCustom(Action 5).OnAction".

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

    var
        ChangeExchangeRate: Page "Change Exchange Rate";
}
