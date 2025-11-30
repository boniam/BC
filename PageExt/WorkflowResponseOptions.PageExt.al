#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532266 pageextension70000138 extends "Workflow Response Options" 
{

    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        SetVisibilityOptions;
        GetEventTable;
        CALCFIELDS("Field Caption");
        TableFieldCaption := "Field Caption";
        ApplyAllValues := ("Field No." = 0);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        SetVisibilityOptions;
        #3..5
        */
    //end;

    //Unsupported feature: Variable Insertion (Variable: WorkflowStep) (VariableCollection) on "LookupFieldCaptionForApplyNewValues(PROCEDURE 17)".



    //Unsupported feature: Code Modification on "LookupFieldCaptionForApplyNewValues(PROCEDURE 17)".

    //procedure LookupFieldCaptionForApplyNewValues();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        WorkflowStepApply.SETRANGE(Argument,ID);
        IF WorkflowStepApply.FINDFIRST THEN BEGIN
          WorkflowStepRevert.SETRANGE("Workflow Code",WorkflowStepApply."Workflow Code");
          WorkflowStepRevert.SETRANGE("Function Name",WorkflowResponseHandling.RevertValueForFieldCode);

          IF WorkflowStepRevert.FINDSET THEN
            REPEAT
              WorkflowStepArgument.GET(WorkflowStepRevert.Argument);
              IF WorkflowStepArgument."Field No." <> 0 THEN BEGIN
                IF AddSeparator THEN
                  Separator := '|';
                AddSeparator := TRUE;
                FilterForTable += Separator + FORMAT(WorkflowStepArgument."Table No.");
                FilterForField += Separator + FORMAT(WorkflowStepArgument."Field No.");
              END;
            UNTIL WorkflowStepRevert.NEXT = 0;

          EXIT(LookupFieldCaption(FilterForTable,FilterForField));
        END;
        EXIT('');
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        WorkflowStep.SETRANGE(Argument,ID);
        IF WorkflowStep.FINDFIRST THEN BEGIN
          WorkflowStep.SETRANGE("Workflow Code",WorkflowStep."Workflow Code");
          WorkflowStep.SETRANGE("Function Name",WorkflowResponseHandling.RevertValueForFieldCode);

          IF WorkflowStep.FINDSET THEN
            REPEAT
              WorkflowStepArgument.GET(WorkflowStep.Argument);
        #9..15
            UNTIL WorkflowStep.NEXT = 0;
        #17..20
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "LookupFieldCaptionForApplyNewValues(PROCEDURE 17).WorkflowStepApply(Variable 1001)".


    //Unsupported feature: Deletion (VariableCollection) on "LookupFieldCaptionForApplyNewValues(PROCEDURE 17).WorkflowStepRevert(Variable 1000)".

}
