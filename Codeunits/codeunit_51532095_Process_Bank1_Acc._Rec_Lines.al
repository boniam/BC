#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532095 "Process Bank1 Acc. Rec Lines"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Process Bank Acc. Rec Lines"(Codeunit 1248)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=03102023D;
        //      Time=160859T;
        //      Modified=Yes;
        //      Version List=BREC2;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Process Bank Acc. Rec Lines"(Codeunit 1248);
        //    }
        //    CHANGES
        //    {
        //      { Deletion          ;Target=OnRun.DataExch(Variable 1001);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DataExch@1001 : Record "Data Exch.";
        //                           }
        //                            }
        //      { Deletion          ;Target=OnRun.ProcessDataExch(Variable 1002);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             ProcessDataExch@1002 : Codeunit "Process Data Exch.";
        //                           }
        //                            }
        //      { Insertion         ;Target=OnRun;
        //                           ChangedElements=VariableCollection
        //                           {
        //                             PostingExch@1001 : Record "Data Exch.";
        //                             ProcessPostingExch@1002 : Codeunit "Process Data Exch.";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          DataExch.GET("Data Exch. Entry No.");
        //                                          RecRef.GETTABLE(Rec);
        //                                          ProcessDataExch.ProcessAllLinesColumnMapping(DataExch,RecRef);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          PostingExch.GET("Posting Exch. Entry No.");
        //                                          RecRef.GETTABLE(Rec);
        //                                          ProcessPostingExch.ProcessAllLinesColumnMapping(PostingExch,RecRef);
        //                                        END;
        //  
        //                           Target=OnRun }
        //      { PropertyModification;
        //                           Target=ImportBankStatement(PROCEDURE 6).DataExch(Parameter 1003);
        //                           Property=Name;
        //                           OriginalValue=DataExch;
        //                           ModifiedValue=PostingExch }
        //      { Deletion          ;Target=ImportBankStatement(PROCEDURE 6).DataExchDef(Variable 1001);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DataExchDef@1001 : Record "Data Exch. Def";
        //                           }
        //                            }
        //      { Deletion          ;Target=ImportBankStatement(PROCEDURE 6).DataExchMapping(Variable 1002);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DataExchMapping@1002 : Record "Data Exch. Mapping";
        //                           }
        //                            }
        //      { Deletion          ;Target=ImportBankStatement(PROCEDURE 6).DataExchLineDef(Variable 1005);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DataExchLineDef@1005 : Record "Data Exch. Line Def";
        //                           }
        //                            }
        //      { Insertion         ;Target=ImportBankStatement(PROCEDURE 6);
        //                           InsertAfter=BankAcc(Variable 1000);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             PostExchDef@1001 : Record "Data Exch. Def";
        //                             PostExchMapping@1002 : Record "Data Exch. Mapping";
        //                             PostExchLineDef@1005 : Record "Data Exch. Line Def";
        //                           }
        //                            }
        //      { Insertion         ;Target=ImportBankStatement(PROCEDURE 6);
        //                           InsertAfter=ProgressWindow(Variable 1008);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             StartTime@1000000002 : Time;
        //                             EndTime@1000000001 : Time;
        //                             TimeTaken@1000000000 : Duration;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          BankAcc.GET(BankAccRecon."Bank Account No.");
        //                                          BankAcc.GetDataExchDef(DataExchDef);
        //  
        //                                          IF NOT DataExch.ImportToDataExch(DataExchDef)THEN
        //                                            EXIT(FALSE);
        //  
        //                                          ProgressWindow.OPEN(ProgressWindowMsg);
        //  
        //                                          CreateBankAccRecLineTemplate(BankAccReconLine,BankAccRecon,DataExch);
        //                                          DataExchLineDef.SETRANGE("Data Exch. Def Code",DataExchDef.Code);
        //                                          DataExchLineDef.FINDFIRST;
        //  
        //                                          DataExchMapping.GET(DataExchDef.Code,DataExchLineDef.Code,DATABASE::"Bank Acc. Reconciliation Line");
        //  
        //                                          IF DataExchMapping."Pre-Mapping Codeunit" <> 0 THEN
        //                                            CODEUNIT.RUN(DataExchMapping."Pre-Mapping Codeunit",BankAccReconLine);
        //  
        //                                          DataExchMapping.TESTFIELD("Mapping Codeunit");
        //                                          CODEUNIT.RUN(DataExchMapping."Mapping Codeunit",BankAccReconLine);
        //  
        //                                          IF DataExchMapping."Post-Mapping Codeunit" <> 0 THEN
        //                                            CODEUNIT.RUN(DataExchMapping."Post-Mapping Codeunit",BankAccReconLine);
        //  
        //                                          ProgressWindow.CLOSE;
        //                                          EXIT(TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          //Added
        //                                          StartTime:=TIME;
        //  
        //  
        //                                          BankAcc.GET(BankAccRecon."Bank Account No.");
        //                                          BankAcc.GetDataExchDef(PostExchDef);
        //  
        //                                          IF NOT PostingExch.ImportToDataExch(PostExchDef)THEN
        //                                          #5..8
        //                                          CreateBankAccRecLineTemplate(BankAccReconLine,BankAccRecon,PostingExch);
        //                                          PostExchLineDef.SETRANGE("Data Exch. Def Code",PostExchDef.Code);
        //                                          PostExchLineDef.FINDFIRST;
        //  
        //                                          PostExchMapping.GET(PostExchDef.Code,PostExchLineDef.Code,DATABASE::"Bank Acc. Reconciliation Line");
        //  
        //                                          IF PostExchMapping."Pre-Mapping Codeunit" <> 0 THEN
        //                                            CODEUNIT.RUN(PostExchMapping."Pre-Mapping Codeunit",BankAccReconLine);
        //  
        //                                          PostExchMapping.TESTFIELD("Mapping Codeunit");
        //                                          CODEUNIT.RUN(PostExchMapping."Mapping Codeunit",BankAccReconLine);
        //  
        //                                          IF PostExchMapping."Post-Mapping Codeunit" <> 0 THEN
        //                                            CODEUNIT.RUN(PostExchMapping."Post-Mapping Codeunit",BankAccReconLine);
        //  
        //                                          //Added
        //                                          TimeTaken:=TIME - StartTime;
        //  
        //                                          MESSAGE('Time Taken is %1',TimeTaken);
        //                                          #23..25
        //                                        END;
        //  
        //                           Target=ImportBankStatement(PROCEDURE 6) }
        //      { PropertyModification;
        //                           Target=CreateBankAccRecLineTemplate(PROCEDURE 9).DataExch(Parameter 1001);
        //                           Property=Name;
        //                           OriginalValue=DataExch;
        //                           ModifiedValue=PostExch }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          BankAccReconLine.INIT;
        //                                          BankAccReconLine."Statement Type" := BankAccRecon."Statement Type";
        //                                          BankAccReconLine."Statement No." := BankAccRecon."Statement No.";
        //                                          BankAccReconLine."Bank Account No." := BankAccRecon."Bank Account No.";
        //                                          BankAccReconLine."Data Exch. Entry No." := DataExch."Entry No.";
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..4
        //                                          BankAccReconLine."Posting Exch. Entry No." := PostExch."Entry No.";
        //                                          BankAccReconLine.Imported := TRUE; //**Coretec
        //                                        END;
        //  
        //                           Target=CreateBankAccRecLineTemplate(PROCEDURE 9) }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00;
        //                           ModifiedValue=BREC2 }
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
