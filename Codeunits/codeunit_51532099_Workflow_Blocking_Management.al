#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532099 "Workflow Blocking Management"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Workflow Blocking Management"(Codeunit 1504)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=01192017D;
        //      Time=112341T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Workflow Blocking Management"(Codeunit 1504);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF IsBlocked THEN
        //                                            EXIT;
        //                                          IsBlocked := TRUE;
        //                                          TableId := TableNo;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF IsBlocked THEN
        //                                           EXIT;
        //  
        //                                          IsBlocked := TRUE;
        //                                          TableId := TableNo;
        //                                        END;
        //  
        //                           Target=BlockEngineFor(PROCEDURE 1) }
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
