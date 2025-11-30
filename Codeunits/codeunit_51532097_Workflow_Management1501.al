#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532097 "Workflow Management1501"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Workflow Management"(Codeunit 1501)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=06192025D;
        //      Time=144534T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Workflow Management"(Codeunit 1501);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          RecRef.GETTABLE(Variant);
        //                                          IF WorkflowBlockingManagement.IsBlockedFor(RecRef.NUMBER) THEN
        //                                            EXIT;
        //                                          IF FindEventWorkflowStepInstance(ActionableWorkflowStepInstance,FunctionName,Variant,xVariant) THEN
        //                                            ExecuteResponses(Variant,xVariant,ActionableWorkflowStepInstance);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          RecRef.GETTABLE(Variant);
        //                                          SLEEP(1000);
        //                                          #2..5
        //                                        END;
        //  
        //                           Target=HandleEventWithxRec(PROCEDURE 25) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          RecRef.GETTABLE(Variant);
        //                                          xRecRef.GETTABLE(xVariant);
        //                                          IF WorkflowBlockingManagement.IsBlockedFor(RecRef.NUMBER) THEN
        //                                            EXIT;
        //  
        //                                          #6..16
        //  
        //                                          IF ActionableStepFound THEN
        //                                            ExecuteResponses(Variant,xVariant,ActionableWorkflowStepInstance);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          RecRef.GETTABLE(Variant);
        //                                          xRecRef.GETTABLE(xVariant);
        //                                          SLEEP(1000);
        //                                          #3..19
        //                                        END;
        //  
        //                           Target=HandleEventWithxRecOnKnownWorkflowInstance(PROCEDURE 31) }
        //    }
        //    CODE
        //    {
        //  
        //      BEGIN
        //      END.
        //    }
        //  }
        //  
        //  

    end;
}
