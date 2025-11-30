#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532174 pageextension70000060 extends "Incoming Documents" 
{
    layout
    {

        //Unsupported feature: Code Modification on "Status(Control 17).OnDrillDown".

        //trigger OnDrillDown()
        //>>>> ORIGINAL CODE:
        //begin
            /*
            ErrorMessage.SetContext(RECORDID);
            ErrorMessage.ShowErrorMessages(FALSE);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            ErrorMessage.ShowErrorMessagesInContext(RECORDID,FALSE);
            */
        //end;
    }
    actions
    {

        //Unsupported feature: Property Modification (Image) on "CreateManually(Action 63)".


        //Unsupported feature: Property Modification (PromotedCategory) on "CreateManually(Action 63)".


        //Unsupported feature: Property Deletion (Enabled) on "ReceiveFromOCR(Action 47)".

        moveafter(Setup;CreateManually)
    }


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IsDataExchTypeEditable := TRUE;
        HasCamera := CameraProvider.IsAvailable;
        IF HasCamera THEN
          CameraProvider := CameraProvider.Create;
        EnableReceiveFromOCR := WaitingToReceiveFromOCR;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..4
        */
    //end;


    //Unsupported feature: Code Modification on "SetControlVisibility(PROCEDURE 9)".

    //procedure SetControlVisibility();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        EnableReceiveFromOCR := WaitingToReceiveFromOCR;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        */
    //end;
}
