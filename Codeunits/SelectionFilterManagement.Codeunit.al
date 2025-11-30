#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532074 SelectionFilterManagement46
{

    trigger OnRun()
    begin

        //  OBJECT Modification SelectionFilterManagement(Codeunit 46)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=03312016D;
        //      Time=171830T;
        //      Modified=Yes;
        //      Version List=W/P;
        //    }
        //    PROPERTIES
        //    {
        //      Target=SelectionFilterManagement(Codeunit 46);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF TempRecRef.ISTEMPORARY THEN BEGIN
        //                                            RecRef := TempRecRef.DUPLICATE;
        //                                            RecRef.RESET;
        //                                          END ELSE
        //                                            RecRef.OPEN(TempRecRef.NUMBER);
        //  
        //                                          TempRecRefCount := TempRecRef.COUNT;
        //                                          IF TempRecRefCount > 0 THEN BEGIN
        //                                            TempRecRef.ASCENDING(TRUE);
        //                                            TempRecRef.FIND('-');
        //                                            WHILE TempRecRefCount > 0 DO BEGIN
        //                                              TempRecRefCount := TempRecRefCount - 1;
        //                                          #13..43
        //                                            END;
        //                                            EXIT(SelectionFilter);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..8
        //                                          #10..46
        //                                        END;
        //  
        //                           Target=GetSelectionFilter(PROCEDURE 1) }
        //      { Insertion         ;InsertAfter=GetSelectionFilterForWorkflowBuffer(PROCEDURE 28);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             PROCEDURE GetSelectionFilterForWorkPlanName@1000000001(VAR GLBudgetName@1000 : Record Workplan) : Text;
        //                             VAR
        //                               RecRef@1001 : RecordRef;
        //                             BEGIN
        //                               RecRef.GETTABLE(GLBudgetName);
        //                               EXIT(GetSelectionFilter(RecRef,GLBudgetName.FIELDNO("Workplan Code")));
        //                             END;
        //  
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.46290;
        //                           ModifiedValue=W/P }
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
