#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532096 "Match Bank Rec. Lines1252"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Match Bank Rec. Lines"(Codeunit 1252)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=03102023D;
        //      Time=161010T;
        //      Modified=Yes;
        //      Version List=BREC2;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Match Bank Rec. Lines"(Codeunit 1252);
        //    }
        //    CHANGES
        //    {
        //      { Insertion         ;Target=MatchManually(PROCEDURE 1);
        //                           InsertAfter=SelectedBankAccountLedgerEntry(Parameter 1003);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1001;MatchingRelationship     ;Option       ;OptionString="One-To-Many","Many-To-One" }
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF SelectedBankAccReconciliationLine.FINDFIRST THEN BEGIN
        //                                            BankAccReconciliationLine.GET(
        //                                              SelectedBankAccReconciliationLine."Statement Type",
        //                                          #4..9
        //                                            IF SelectedBankAccountLedgerEntry.FINDSET THEN BEGIN
        //                                              REPEAT
        //                                                BankAccountLedgerEntry.GET(SelectedBankAccountLedgerEntry."Entry No.");
        //                                                BankAccEntrySetReconNo.RemoveApplication(BankAccountLedgerEntry);
        //                                                BankAccEntrySetReconNo.ApplyEntries(BankAccReconciliationLine,BankAccountLedgerEntry,Relation::"One-to-Many");
        //                                              UNTIL SelectedBankAccountLedgerEntry.NEXT = 0;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //  
        //                                          #1..12
        //                                                //BankAccEntrySetReconNo.RemoveApplication(BankAccountLedgerEntry);
        //                                                IF MatchingRelationship = MatchingRelationship::"One-To-Many" THEN
        //                                                 BankAccEntrySetReconNo.ApplyEntries(BankAccReconciliationLine,BankAccountLedgerEntry,Relation::"One-to-Many")
        //                                                ELSE
        //                                                 BankAccEntrySetReconNo.ApplyEntries2(BankAccReconciliationLine,BankAccountLedgerEntry,Relation::"One-to-Many");
        //                                          #15..17
        //                                        END;
        //  
        //                           Target=MatchManually(PROCEDURE 1) }
        //      { PropertyModification;
        //                           Target=MatchSingle(PROCEDURE 5).BankAccReconciliation(Parameter 1003);
        //                           Property=Name;
        //                           OriginalValue=BankAccReconciliation;
        //                           ModifiedValue=BankRec }
        //      { Deletion          ;Target=MatchSingle(PROCEDURE 5).BankRecMatchCandidates(Variable 1001);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             BankRecMatchCandidates@1001 : Query "Bank Rec. Match Candidates";
        //                           }
        //                            }
        //      { Insertion         ;Target=MatchSingle(PROCEDURE 5);
        //                           InsertAfter=TempBankStatementMatchingBuffer(Variable 1000);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             Q_BankRec@1001 : Query "Bank Rec. Match Candidates";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          TempBankStatementMatchingBuffer.DELETEALL;
        //  
        //                                          Window.OPEN(ProgressBarMsg);
        //                                          SetMatchLengthTreshold(4);
        //                                          SetNormalizingFactor(10);
        //                                          BankRecMatchCandidates.SETRANGE(Rec_Line_Bank_Account_No,BankAccReconciliation."Bank Account No.");
        //                                          BankRecMatchCandidates.SETRANGE(Rec_Line_Statement_No,BankAccReconciliation."Statement No.");
        //                                          IF BankRecMatchCandidates.OPEN THEN
        //                                            WHILE BankRecMatchCandidates.READ DO BEGIN
        //                                              Score := 0;
        //  
        //                                              IF BankRecMatchCandidates.Rec_Line_Difference = BankRecMatchCandidates.Remaining_Amount THEN
        //                                                Score += 13;
        //  
        //                                              Score += GetDescriptionMatchScore(BankRecMatchCandidates.Rec_Line_Description,BankRecMatchCandidates.Description,
        //                                                  BankRecMatchCandidates.Document_No,BankRecMatchCandidates.External_Document_No);
        //  
        //                                              Score += GetDescriptionMatchScore(BankRecMatchCandidates.Rec_Line_RltdPty_Name,BankRecMatchCandidates.Description,
        //                                                  BankRecMatchCandidates.Document_No,BankRecMatchCandidates.External_Document_No);
        //  
        //                                              Score += GetDescriptionMatchScore(BankRecMatchCandidates.Rec_Line_Transaction_Info,BankRecMatchCandidates.Description,
        //                                                  BankRecMatchCandidates.Document_No,BankRecMatchCandidates.External_Document_No);
        //  
        //                                              IF BankRecMatchCandidates.Rec_Line_Transaction_Date <> 0D THEN
        //                                                CASE TRUE OF
        //                                                  BankRecMatchCandidates.Rec_Line_Transaction_Date = BankRecMatchCandidates.Posting_Date:
        //                                                    Score += 1;
        //                                                  ABS(BankRecMatchCandidates.Rec_Line_Transaction_Date - BankRecMatchCandidates.Posting_Date) > DateRange:
        //                                                    Score := 0;
        //                                                END;
        //  
        //                                              IF Score > 2 THEN
        //                                                TempBankStatementMatchingBuffer.AddMatchCandidate(BankRecMatchCandidates.Rec_Line_Statement_Line_No,
        //                                                  BankRecMatchCandidates.Entry_No,Score,0,'');
        //                                            END;
        //  
        //                                          SaveOneToOneMatching(TempBankStatementMatchingBuffer,BankAccReconciliation."Bank Account No.",
        //                                            BankAccReconciliation."Statement No.");
        //  
        //                                          Window.CLOSE;
        //                                          ShowMatchSummary(BankAccReconciliation);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //  
        //                                          #1..3
        //  
        //                                          SetMatchLengthTreshold(4);
        //                                          SetNormalizingFactor(10);
        //  
        //                                          Q_BankRec.SETRANGE(Stat_BankAccNo,BankRec."Bank Account No.");
        //                                          Q_BankRec.SETRANGE(Stat_StatNo,BankRec."Statement No.");
        //                                          Q_BankRec.SETFILTER(Bank_PostingDate,'%1..%2',0D,BankRec."Statement Date");
        //                                          //Q_BankRec.SETRANGE(Bank_Reversed,FALSE);
        //                                          IF Q_BankRec.OPEN THEN
        //                                            WHILE Q_BankRec.READ DO
        //                                            BEGIN
        //                                                  Score := 0;
        //  
        //                                                  //1st Check: Amount
        //                                                  IF Q_BankRec.Stat_Difference = Q_BankRec.Bank_RemainingAmnt THEN
        //                                                  BEGIN
        //                                                      Score += 13;
        //                                                  END;
        //  
        //                                                  //2nd Check: Check_No
        //                                                  IF BankRec."Reconciliation Based On"= BankRec."Reconciliation Based On"::"Cheque No" THEN
        //                                                  BEGIN
        //                                                      IF Q_BankRec.Stat_CheckNo <> '' THEN
        //                                                      BEGIN
        //                                                          IF Q_BankRec.Stat_CheckNo = Q_BankRec.Bank_ExtDocNo THEN
        //                                                          BEGIN
        //                                                              Score += 12;
        //                                                          END ELSE
        //                                                          BEGIN
        //                                                              Score:=0;
        //                                                          END;
        //                                                      END;
        //                                                    END;
        //  
        //                                                  //2nd Check: Compare Document No.
        //                                                  IF BankRec."Reconciliation Based On"= BankRec."Reconciliation Based On"::"Document No" THEN
        //                                                  BEGIN
        //                                                      IF Q_BankRec.Stat_DocNo <> '' THEN
        //                                                      BEGIN
        //                                                          IF Q_BankRec.Stat_DocNo = Q_BankRec.Bank_DocNo THEN
        //                                                          BEGIN
        //                                                              Score += 12;
        //                                                          END ELSE
        //                                                          BEGIN
        //                                                              Score:=0;
        //                                                          END;
        //                                                      END;
        //                                                  END;
        //  
        //                                                  //3rd Check: Dates
        //                                                  IF Q_BankRec.Stat_TransDate <> 0D THEN
        //                                                    CASE TRUE OF
        //                                                        Q_BankRec.Stat_TransDate = Q_BankRec.Bank_PostingDate:
        //                                                        BEGIN
        //                                                            Score += 1;
        //                                                        END;
        //  
        //                                                        ABS(Q_BankRec.Stat_TransDate - Q_BankRec.Bank_PostingDate) > DateRange:
        //                                                        BEGIN
        //                                                            Score := 0;
        //                                                        END;
        //                                                    END;
        //  
        //                                                    //4th Check: If Check No or Document No is Same but Amounts Different
        //                                                    IF Q_BankRec.Stat_Difference <> Q_BankRec.Bank_RemainingAmnt THEN Score := 0;
        //  
        //                                                    //Final Update
        //                                                    IF Score > 2 THEN
        //                                                    BEGIN
        //                                                      TempBankStatementMatchingBuffer.AddMatchCandidate(Q_BankRec.Stat_StatLineNo,Q_BankRec.Bank_EntryNo,Score,0,'');
        //                                                    END;
        //                                          END;
        //  
        //                                          SaveOneToOneMatching(TempBankStatementMatchingBuffer,BankRec."Bank Account No.",
        //                                            BankRec."Statement No.");
        //  
        //                                          Window.CLOSE;
        //                                          ShowMatchSummary(BankRec);
        //                                        END;
        //  
        //                           Target=MatchSingle(PROCEDURE 5) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          BankRecDescription := RecordMatchMgt.Trim(BankRecDescription);
        //                                          BankEntryDescription := RecordMatchMgt.Trim(BankEntryDescription);
        //  
        //                                          #4..13
        //                                              MatchLengthTreshold,NormalizingFactor);
        //                                          IF Nearness = NormalizingFactor THEN
        //                                            Score += Nearness;
        //  
        //                                          Nearness := RecordMatchMgt.CalculateStringNearness(BankRecDescription,BankEntryDescription,
        //                                              MatchLengthTreshold,NormalizingFactor);
        //                                          IF Nearness >= 0.8 * NormalizingFactor THEN
        //                                            Score += Nearness;
        //  
        //                                          EXIT(Score);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..16
        //                                          {
        //                                          //remove description
        //                                          #18..21
        //                                          }
        //                                          EXIT(Score);
        //                                        END;
        //  
        //                           Target=GetDescriptionMatchScore(PROCEDURE 3) }
        //      { PropertyDeletion  ;Target=GetMatchLengthTreshold(PROCEDURE 1062);
        //                           Property=Local;
        //                           OriginalValue=Yes }
        //      { PropertyDeletion  ;Target=GetNormalizingFactor(PROCEDURE 1063);
        //                           Property=Local;
        //                           OriginalValue=Yes }
        //      { Insertion         ;InsertAfter=GetNormalizingFactor(PROCEDURE 1063);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             PROCEDURE MatchSingle2@1000000000(BankAccReconciliation@1003 : Record "Bank Acc. Reconciliation";DateRange@1008 : Integer);
        //                             VAR
        //                               TempBankStatementMatchingBuffer@1000 : TEMPORARY Record "Bank Statement Matching Buffer";
        //                               BankRecMatchCandidates@1001 : Query "Bank Rec. Match Candidates";
        //                               Window@1004 : Dialog;
        //                               Score@1002 : Integer;
        //                               BankRecMatchCandidatesCheck@1000000000 : Query "Bank Rec. Match Candidates Che";
        //                             BEGIN
        //  
        //                               TempBankStatementMatchingBuffer.DELETEALL;
        //  
        //                               Window.OPEN(ProgressBarMsg);
        //                               SetMatchLengthTreshold(4);
        //                               SetNormalizingFactor(10);
        //                               IF BankAccReconciliation."Reconciliation Based On"= BankAccReconciliation."Reconciliation Based On"::"Document No" THEN
        //                               BEGIN
        //                               BankRecMatchCandidates.SETFILTER(Stat_DocNo,'<>%1','');
        //                               BankRecMatchCandidates.SETRANGE(Stat_BankAccNo,BankAccReconciliation."Bank Account No.");
        //                               BankRecMatchCandidates.SETRANGE(Stat_StatNo,BankAccReconciliation."Statement No.");
        //                               IF BankRecMatchCandidates.OPEN THEN
        //                                 WHILE BankRecMatchCandidates.READ DO BEGIN
        //                                   Score := 0;
        //                                   IF (BankRecMatchCandidates.Stat_Difference = BankRecMatchCandidates.Bank_RemainingAmnt)
        //                                   AND(BankRecMatchCandidates.Stat_DocNo = BankRecMatchCandidates.Bank_DocNo)
        //                                   AND(BankRecMatchCandidates.Stat_DocNo <> '')
        //                                   THEN
        //                                     Score += 13;
        //                                   {
        //                                   IF BankRecMatchCandidates.Rec_Line_Transaction_Date <> 0D THEN
        //                                     CASE TRUE OF
        //                                       BankRecMatchCandidates.Rec_Line_Transaction_Date = BankRecMatchCandidates.Posting_Date:
        //                                         Score += 1;
        //                                       ABS(BankRecMatchCandidates.Rec_Line_Transaction_Date - BankRecMatchCandidates.Posting_Date) > DateRange:
        //                                         Score := 0;
        //                                     END;
        //                                   }
        //                                   IF Score > 2 THEN
        //                                     TempBankStatementMatchingBuffer.AddMatchCandidate(BankRecMatchCandidates.Stat_StatLineNo,
        //                                       BankRecMatchCandidates.Bank_EntryNo,Score,0,'');
        //                                 END;
        //                               END
        //                               ELSE IF BankAccReconciliation."Reconciliation Based On"= BankAccReconciliation."Reconciliation Based On"::"Cheque No" THEN
        //                               BEGIN
        //                               BankRecMatchCandidates.SETFILTER(Stat_CheckNo,'<>%1','');
        //                               BankRecMatchCandidates.SETRANGE(Stat_BankAccNo,BankAccReconciliation."Bank Account No.");
        //                               BankRecMatchCandidates.SETRANGE(Stat_StatNo,BankAccReconciliation."Statement No.");
        //                               IF BankRecMatchCandidates.OPEN THEN
        //                                 WHILE BankRecMatchCandidates.READ DO BEGIN
        //                                   Score := 0;
        //                                     IF (BankRecMatchCandidates.Stat_Difference = BankRecMatchCandidates.Bank_RemainingAmnt)
        //                                     AND(BankRecMatchCandidates.Stat_CheckNo = BankRecMatchCandidates.Bank_ExtDocNo)
        //                                     AND(BankRecMatchCandidates.Stat_CheckNo <> '')
        //                                     THEN
        //                                       Score += 13;
        //                                   {
        //                                   IF BankRecMatchCandidates.Rec_Line_Transaction_Date <> 0D THEN
        //                                     CASE TRUE OF
        //                                       BankRecMatchCandidates.Rec_Line_Transaction_Date = BankRecMatchCandidates.Posting_Date:
        //                                         Score += 1;
        //                                       ABS(BankRecMatchCandidates.Rec_Line_Transaction_Date - BankRecMatchCandidates.Posting_Date) > DateRange:
        //                                         Score := 0;
        //                                     END;
        //                                   }
        //                                   IF Score > 2 THEN
        //                                     TempBankStatementMatchingBuffer.AddMatchCandidate(BankRecMatchCandidates.Stat_StatLineNo,
        //                                       BankRecMatchCandidates.Bank_EntryNo,Score,0,'');
        //                                 END;
        //                               END;
        //                               SaveOneToOneMatching(TempBankStatementMatchingBuffer,BankAccReconciliation."Bank Account No.",
        //                                 BankAccReconciliation."Statement No.");
        //  
        //                               Window.CLOSE;
        //                               ShowMatchSummary(BankAccReconciliation);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Move              ;Target=MatchSingle(PROCEDURE 5) }
        //      { PropertyModification;
        //                           Target=Relation(Variable 1003);
        //                           Property=OptionString;
        //                           OriginalValue="One-to-One","One-to-Many";
        //                           ModifiedValue="One-to-One","One-to-Many","Many-to-One" }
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
