#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532264 pageextension70000136 extends Workflows 
{

    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        RefreshTempWorkflowBufferRow;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        RefreshTempWorkflowBuffer
        */
    //end;


    //Unsupported feature: Code Modification on "RefreshTempWorkflowBuffer(PROCEDURE 1)".

    //procedure RefreshTempWorkflowBuffer();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF "Workflow Code" = '' THEN
          EXIT;

        WorkflowCode := "Workflow Code";

        IF Workflow.GET(WorkflowCode) THEN
          CurrentWorkflowChanged := ("Category Code" <> Workflow.Category) OR (Description <> Workflow.Description)
        ELSE
          CurrentWorkflowChanged := TRUE;

        Workflow.SETRANGE(Template,FALSE);

        TempWorkflowBuffer.COPY(Rec,TRUE);
        TempWorkflowBuffer.RESET;
        TempWorkflowBuffer.SETFILTER("Workflow Code",'<>%1','');
        TempWorkflowBuffer.SETRANGE(Template,FALSE);

        WorkflowCountChanged := Workflow.COUNT <> TempWorkflowBuffer.COUNT;

        IF CurrentWorkflowChanged OR WorkflowCountChanged THEN BEGIN
          InitBufferForWorkflows(Rec);
          IF Workflow.GET(WorkflowCode) THEN;
          Refresh := TRUE;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        IF Workflow.GET("Workflow Code") THEN
          CurrentWorkflowChanged := ("Category Code" <> Workflow.Category) OR (Description <> Workflow.Description);
        #10..21
          CurrPage.UPDATE(FALSE);
          IF FINDFIRST THEN;
        END;
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "RefreshTempWorkflowBuffer(PROCEDURE 1).WorkflowCode(Variable 1004)".

}
