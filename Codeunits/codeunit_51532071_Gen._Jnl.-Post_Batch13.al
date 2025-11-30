#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532071 "Gen. Jnl.-Post Batch13"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Gen. Jnl.-Post Batch"(Codeunit 13)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=09072022D;
        //      Time=132228T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Gen. Jnl.-Post Batch"(Codeunit 13);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            SETRANGE("Journal Template Name","Journal Template Name");
        //                                            SETRANGE("Journal Batch Name","Journal Batch Name");
        //                                          #4..248
        //                                            // Post reversing lines
        //                                            PostReversingLines(TempGenJnlLine4);
        //  
        //                                            IF PreviewMode THEN
        //                                              ERROR(GenJnlPostPreview.GetPreviewModeErrMessage);
        //  
        //                                            // Copy register no. and current journal batch name to general journal
        //                                            IF NOT GLReg.FINDLAST OR (GLReg."No." <> GLRegNo) THEN
        //                                              GLRegNo := 0;
        //                                          #258..272
        //                                            IF GLSetupFound THEN
        //                                              GLSetup.MODIFY;
        //  
        //                                            COMMIT;
        //                                            CLEAR(GenJnlCheckLine);
        //                                            CLEAR(GenJnlPostLine);
        //                                            CLEARMARKS;
        //                                          END;
        //                                          UpdateAnalysisView.UpdateAll(0,TRUE);
        //                                          GenJnlBatch.OnMoveGenJournalBatch(GLReg.RECORDID);
        //                                          COMMIT;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..251
        //                                          #255..275
        //                                          #252..254
        //                                          #276..283
        //                                        END;
        //  
        //                           Target=Code(PROCEDURE 7) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GenJnlLine6.SETCURRENTKEY("Journal Template Name","Journal Batch Name","Posting Date","Document No.");
        //                                          GenJnlLine4.FILTERGROUP(2);
        //                                          GenJnlLine4.COPY(GenJnlLine);
        //                                          #4..6
        //                                          GenJnlLine6.FILTERGROUP(0);
        //                                          GenJnlLine6.SETRANGE("Bill-to/Pay-to No.",'');
        //                                          GenJnlLine4.SETFILTER(
        //                                            "Account Type",'%1|%2',GenJnlLine4."Account Type"::Customer,GenJnlLine4."Account Type"::Vendor);
        //                                          GenJnlLine4.SETRANGE("Bal. Account No.",'');
        //                                          CheckAndCopyBalancingData(GenJnlLine4,GenJnlLine6,TempGenJnlLine,FALSE);
        //  
        //                                          GenJnlLine4.SETRANGE("Account Type");
        //                                          GenJnlLine4.SETRANGE("Bal. Account No.");
        //                                          GenJnlLine4.SETFILTER(
        //                                            "Bal. Account Type",'%1|%2',GenJnlLine4."Bal. Account Type"::Customer,GenJnlLine4."Bal. Account Type"::Vendor);
        //                                          GenJnlLine4.SETRANGE("Account No.",'');
        //                                          CheckAndCopyBalancingData(GenJnlLine4,GenJnlLine6,TempGenJnlLine,TRUE);
        //  
        //                                          #21..27
        //                                              CopyGenJnlLineBalancingData(GenJnlLine4,TempGenJnlLine);
        //                                              GenJnlLine4.MODIFY;
        //                                            UNTIL TempGenJnlLine.NEXT = 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..9
        //                                            "Account Type",'%1|%2|%3|%4',GenJnlLine4."Account Type"::Customer,GenJnlLine4."Account Type"::Vendor,GenJnlLine4."Account Type"::Savings,GenJnlLine4."Account Type"::Credit);
        //                                          #11..16
        //                                            "Bal. Account Type",'%1|%2|%3|%4',GenJnlLine4."Bal. Account Type"::Customer,GenJnlLine4."Bal. Account Type"::Vendor,GenJnlLine4."Account Type"::Savings,GenJnlLine4."Account Type"::Credit);
        //                                          #18..30
        //                                        END;
        //  
        //                           Target=CopyFields(PROCEDURE 12) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJournalLine DO BEGIN
        //                                            IF NOT FIND THEN
        //                                              FINDSET;
        //                                            StartLineNo := "Line No.";
        //                                            REPEAT
        //                                              IF ("Expiration Date" = 0D) OR ("Expiration Date" >= "Posting Date") THEN
        //                                          #7..9
        //                                            UNTIL "Line No." = StartLineNo;
        //                                            MARKEDONLY(TRUE);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          WITH GenJournalLine DO BEGIN
        //                                          #4..12
        //                                        END;
        //  
        //                           Target=CheckExpiredLine(PROCEDURE 36) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          ClearDataExchEntries(GenJnlLine);
        //                                          IF GenJnlTemplate.Recurring THEN BEGIN
        //                                            // Recurring journal
        //                                            LineCount := 0;
        //                                          #5..29
        //                                            GenJnlLine2.SETFILTER("Account No.",'<>%1','');
        //                                            IF GenJnlLine2.FINDLAST THEN; // Remember the last line
        //                                            GenJnlLine3.COPY(GenJnlLine);
        //                                            GenJnlLine3.SETCURRENTKEY("Journal Template Name","Journal Batch Name","Line No.");
        //                                            GenJnlLine3.DELETEALL;
        //                                            GenJnlLine3.RESET;
        //                                            GenJnlLine3.SETRANGE("Journal Template Name",GenJnlLine."Journal Template Name");
        //                                          #37..57
        //                                              GenJnlLine3.MODIFY;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          GenJnlBatch.ClearDataExchEntries;
        //                                          #2..32
        //                                          #34..60
        //                                        END;
        //  
        //                           Target=UpdateAndDeleteLines(PROCEDURE 31) }
        //      { Deletion          ;Target=ClearDataExchEntries(PROCEDURE 37);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE ClearDataExchEntries@37(VAR PassedGenJnlLine@1000 : Record "Gen. Journal Line");
        //                             VAR
        //                               GenJnlLine@1001 : Record "Gen. Journal Line";
        //                             BEGIN
        //                               GenJnlLine.COPY(PassedGenJnlLine);
        //                               IF GenJnlLine.FINDSET THEN
        //                                 REPEAT
        //                                   GenJnlLine.ClearDataExchangeEntries(TRUE);
        //                                 UNTIL GenJnlLine.NEXT = 0;
        //                             END;
        //  
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.46045;
        //                           ModifiedValue=NAVW19.00 }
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
