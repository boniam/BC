#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532172 pageextension70000059 extends "Incoming Document"
{
    layout
    {
        modify("Vendor Phone No.")
        {
            Visible = false;
        }
    }
    actions
    {

        //Unsupported feature: Property Modification (Level) on "CreateManually(Action 285)".


        //Unsupported feature: Property Modification (Image) on "CreateManually(Action 285)".


        //Unsupported feature: Property Modification (PromotedCategory) on "CreateManually(Action 285)".

        //TODO modify(ReceiveFromOCR)
        // {
        //   //TODO  Enabled = "OCR Status" = "OCR Status"::Sent;
        // }
        moveafter(Setup; CreateManually)
    }

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    URL := GetURL;
    ShowErrors;
    EnableReceiveFromOCR := WaitingToReceiveFromOCR;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    URL := GetURL;
    ShowErrors;
    */
    //end;


    //Unsupported feature: Code Modification on "OnInit".

    //trigger OnInit()
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IsDataExchTypeEditable := TRUE;
    EnableReceiveFromOCR := WaitingToReceiveFromOCR;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    IsDataExchTypeEditable := TRUE;
    */
    //end;
}
