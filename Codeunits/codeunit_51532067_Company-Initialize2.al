#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532067 "Company-Initialize2"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Company-Initialize"(Codeunit 2)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=03032017D;
        //      Time=000318T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Company-Initialize"(Codeunit 2);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          Window.OPEN(Text000);
        //  
        //                                          InitSetupTables;
        //                                          #4..15
        //                                          ApplicationLaunchMgt.InsertStyleSheets;
        //                                          InsertClientAddIns;
        //                                          InitVATRegNrValidationSetup;
        //                                          WorkflowSetup.InitWorkflow;
        //                                          TransformationRule.CreateDefaultTransformations;
        //                                          InitElectronicFormats;
        //  
        //                                          #23..25
        //                                            EXIT;
        //  
        //                                          COMMIT;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..18
        //                                          //WorkflowSetup.InitWorkflow;
        //                                          #20..28
        //                                        END;
        //  
        //                           Target=OnRun }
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
