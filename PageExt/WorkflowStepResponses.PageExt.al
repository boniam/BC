#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532265 pageextension70000137 extends "Workflow Step Responses" 
{

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        WorkflowStep.GET("Workflow Code","Response Step ID");
        "Response Description" := WorkflowStep.GetDescription;
        MODIFY;

        UpdateNextStepDescription;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        WorkflowStep.GET("Workflow Code","Response Step ID");
        "Response Description" := WorkflowStep.GetResponseDescription;
        #3..5
        */
    //end;
}
