#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532092 "Change Log Management423"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Change Log Management"(Codeunit 423)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=10192017D;
        //      Time=120654T;
        //      Modified=Yes;
        //      Version List=NAVW17.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Change Log Management"(Codeunit 423);
        //    }
        //    CHANGES
        //    {
        //      { Deletion          ;Target=InsertLogEntry(PROCEDURE 8).IsReadable(Parameter 1008);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1008;IsReadable               ;Boolean       }
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          ChangeLogEntry.INIT;
        //                                          ChangeLogEntry."Date and Time" := CURRENTDATETIME;
        //                                          ChangeLogEntry.Time := DT2TIME(ChangeLogEntry."Date and Time");
        //                                          #4..11
        //                                            ChangeLogEntry."New Value" := '*';
        //                                          END ELSE BEGIN
        //                                            IF TypeOfChange <> TypeOfChange::Insertion THEN
        //                                              IF IsReadable THEN
        //                                                ChangeLogEntry."Old Value" := FORMAT(xFldRef.VALUE,0,9)
        //                                              ELSE
        //                                                ChangeLogEntry."Old Value" := '';
        //                                            IF TypeOfChange <> TypeOfChange::Deletion THEN
        //                                              ChangeLogEntry."New Value" := FORMAT(FldRef.VALUE,0,9);
        //                                          END;
        //                                          #22..45
        //                                            END;
        //                                          END;
        //                                          ChangeLogEntry.INSERT;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..14
        //                                              ChangeLogEntry."Old Value" := FORMAT(xFldRef.VALUE,0,9);
        //                                          #19..48
        //                                        END;
        //  
        //                           Target=InsertLogEntry(PROCEDURE 8) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF RecRef.ISTEMPORARY THEN
        //                                            EXIT;
        //  
        //                                          #4..7
        //                                            IF HasValue(FldRef) THEN
        //                                              IF IsNormalField(RecRef.NUMBER,FldRef.NUMBER) THEN
        //                                                IF IsLogActive(RecRef.NUMBER,FldRef.NUMBER,0) THEN
        //                                                  InsertLogEntry(FldRef,FldRef,RecRef,0,TRUE);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..10
        //                                                  InsertLogEntry(FldRef,FldRef,RecRef,0);
        //                                          END;
        //                                        END;
        //  
        //                           Target=LogInsertion(PROCEDURE 1) }
        //      { Deletion          ;Target=LogModification(PROCEDURE 3).IsReadable(Variable 1005);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             IsReadable@1005 : Boolean;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF RecRef.ISTEMPORARY THEN
        //                                            EXIT;
        //  
        //                                          IF NOT IsLogActive(RecRef.NUMBER,0,1) THEN
        //                                            EXIT;
        //  
        //                                          xRecRef.OPEN(RecRef.NUMBER);
        //                                          IF xRecRef.READPERMISSION THEN BEGIN
        //                                            IsReadable := TRUE;
        //                                            IF NOT xRecRef.GET(RecRef.RECORDID) THEN
        //                                              EXIT;
        //                                          END;
        //  
        //                                          FOR i := 1 TO RecRef.FIELDCOUNT DO BEGIN
        //                                            FldRef := RecRef.FIELDINDEX(i);
        //                                            xFldRef := xRecRef.FIELDINDEX(i);
        //                                            IF IsNormalField(RecRef.NUMBER,FldRef.NUMBER) THEN
        //                                              IF FORMAT(FldRef.VALUE) <> FORMAT(xFldRef.VALUE) THEN
        //                                                IF IsLogActive(RecRef.NUMBER,FldRef.NUMBER,1) THEN
        //                                                  InsertLogEntry(FldRef,xFldRef,RecRef,1,IsReadable);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..6
        //                                          IF  NOT xRecRef.GET(RecRef.RECORDID) THEN
        //                                            EXIT;
        //                                          #13..19
        //                                                  InsertLogEntry(FldRef,xFldRef,RecRef,1);
        //                                          END;
        //                                        END;
        //  
        //                           Target=LogModification(PROCEDURE 3) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF RecRef.ISTEMPORARY THEN
        //                                            EXIT;
        //  
        //                                          #4..9
        //                                            IF IsNormalField(RecRef.NUMBER,FldRef.NUMBER) THEN
        //                                              IF FORMAT(FldRef.VALUE) <> FORMAT(xFldRef.VALUE) THEN
        //                                                IF IsLogActive(RecRef.NUMBER,FldRef.NUMBER,1) THEN
        //                                                  InsertLogEntry(FldRef,xFldRef,RecRef,1,TRUE);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..12
        //                                                  InsertLogEntry(FldRef,xFldRef,RecRef,1);
        //                                          END;
        //                                        END;
        //  
        //                           Target=LogRename(PROCEDURE 9) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF RecRef.ISTEMPORARY THEN
        //                                            EXIT;
        //  
        //                                          #4..7
        //                                            IF HasValue(FldRef) THEN
        //                                              IF IsNormalField(RecRef.NUMBER,FldRef.NUMBER) THEN
        //                                                IF IsLogActive(RecRef.NUMBER,FldRef.NUMBER,2) THEN
        //                                                  InsertLogEntry(FldRef,FldRef,RecRef,2,TRUE);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..10
        //                                                  InsertLogEntry(FldRef,FldRef,RecRef,2);
        //                                          END;
        //                                        END;
        //  
        //                           Target=LogDeletion(PROCEDURE 4) }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.44974;
        //                           ModifiedValue=NAVW17.00 }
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
