#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532291 pageextension70000163 extends "Transfer Order" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on "Post(Action 66)".


        //Unsupported feature: Property Insertion (RunObject) on "Post(Action 66)".


        //Unsupported feature: Property Modification (Name) on "PostAndPrint(Action 67)".


        //Unsupported feature: Property Insertion (RunObject) on "PostAndPrint(Action 67)".

        modify(Post)
        {
            Visible = false;
        }
        modify(PostAndPrint)
        {
            Visible = false;
        }
    }

    //Unsupported feature: Code Modification on "ShipmentDateOnAfterValidate(PROCEDURE 19068710)".

    //procedure ShipmentDateOnAfterValidate();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(TRUE);
        */
    //end;


    //Unsupported feature: Code Modification on "ShippingAgentServiceCodeOnAfte(PROCEDURE 19046563)".

    //procedure ShippingAgentServiceCodeOnAfte();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(TRUE);
        */
    //end;


    //Unsupported feature: Code Modification on "ShippingAgentCodeOnAfterValida(PROCEDURE 19008956)".

    //procedure ShippingAgentCodeOnAfterValida();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(TRUE);
        */
    //end;


    //Unsupported feature: Code Modification on "ShippingTimeOnAfterValidate(PROCEDURE 19029567)".

    //procedure ShippingTimeOnAfterValidate();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(TRUE);
        */
    //end;


    //Unsupported feature: Code Modification on "OutboundWhseHandlingTimeOnAfte(PROCEDURE 19078070)".

    //procedure OutboundWhseHandlingTimeOnAfte();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(TRUE);
        */
    //end;


    //Unsupported feature: Code Modification on "ReceiptDateOnAfterValidate(PROCEDURE 19074743)".

    //procedure ReceiptDateOnAfterValidate();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(TRUE);
        */
    //end;


    //Unsupported feature: Code Modification on "InboundWhseHandlingTimeOnAfter(PROCEDURE 19076948)".

    //procedure InboundWhseHandlingTimeOnAfter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CurrPage.TransferLines.PAGE.UpdateForm(TRUE);
        */
    //end;
}
