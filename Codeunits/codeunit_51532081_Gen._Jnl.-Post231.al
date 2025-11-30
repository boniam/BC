#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532081 "Gen. Jnl.-Post231"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Gen. Jnl.-Post"(Codeunit 231)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=01202017D;
        //      Time=090230T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Gen. Jnl.-Post"(Codeunit 231);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            GenJnlTemplate.GET("Journal Template Name");
        //                                            IF GenJnlTemplate.Type = GenJnlTemplate.Type::Jobs THEN BEGIN
        //                                          #4..9
        //                                            IF GenJnlTemplate.Recurring AND (GETFILTER("Posting Date") <> '') THEN
        //                                              FIELDERROR("Posting Date",Text000);
        //  
        //                                            IF NOT PreviewMode THEN
        //                                              IF NOT CONFIRM(Text001,FALSE) THEN
        //                                                EXIT;
        //  
        //                                            IF "Account Type" = "Account Type"::"Fixed Asset" THEN BEGIN
        //                                              FALedgEntry.SETRANGE("FA No.","Account No.");
        //                                          #19..28
        //                                            IF PreviewMode THEN
        //                                              EXIT;
        //  
        //                                            IF "Line No." = 0 THEN
        //                                              MESSAGE(Text002)
        //                                            ELSE
        //                                              IF TempJnlBatchName = "Journal Batch Name" THEN
        //                                                MESSAGE(Text003)
        //                                              ELSE
        //                                                MESSAGE(
        //                                                  Text004,
        //                                                  "Journal Batch Name");
        //  
        //                                            IF NOT FIND('=><') OR (TempJnlBatchName <> "Journal Batch Name") THEN BEGIN
        //                                              RESET;
        //                                          #44..47
        //                                              "Line No." := 1;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..12
        //  
        //                                            IF NOT PreviewMode THEN
        //                                              IF NOT CONFIRM(Text001,FALSE) THEN
        //                                                BEGIN
        //                                                  //Posting Not Successful
        //                                                  PostIfSuccessful(2);
        //                                                  COMMIT;
        //                                                  EXIT;
        //                                                END;
        //  
        //                                          #16..31
        //  
        //                                          #32..35
        //                                               BEGIN
        //                                                MESSAGE(Text003);
        //                                                // Posting Successfull
        //                                                PostIfSuccessful(1);
        //                                                COMMIT;
        //                                               END
        //                                              ELSE
        //                                               BEGIN
        //                                          #38..40
        //                                                 //Posting Successful
        //                                                 PostIfSuccessful(1);
        //                                                 COMMIT;
        //                                               END;
        //  
        //                                          #41..50
        //                                        END;
        //  
        //                           Target=Code(PROCEDURE 1) }
        //      { PropertyDeletion  ;Target=Preview(PROCEDURE 2).GenJournalLine(Parameter 1000);
        //                           Property=AsVar;
        //                           OriginalValue=Yes }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          PreviewMode := TRUE;
        //                                          GenJnlPostBatch.SetPreviewMode(TRUE);
        //                                          GenJnlLine.COPY(GenJournalLine);
        //                                          GenJnlPostPreview.Start;
        //                                          IF NOT Code THEN BEGIN
        //                                            GenJnlPostPreview.Finish;
        //                                            IF GETLASTERRORTEXT <> GenJnlPostPreview.GetPreviewModeErrMessage THEN
        //                                              ERROR(GETLASTERRORTEXT);
        //                                            GenJnlPostPreview.ShowAllEntries;
        //                                            ERROR('');
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..5
        //                                            IF GETLASTERRORTEXT <> GenJnlPostPreview.GetPreviewModeErrMessage THEN
        //                                              ERROR(GETLASTERRORTEXT);
        //                                            GenJnlPostPreview.Finish;
        //                                          #9..11
        //                                        END;
        //  
        //                           Target=Preview(PROCEDURE 2) }
        //      { Insertion         ;InsertAfter=Preview(PROCEDURE 2);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             PROCEDURE PostIfSuccessful@1102755000(ValuePosting@1102755000 : Integer);
        //                             VAR
        //                               ValPost@1102755001 : Record "Value Posting";
        //                             BEGIN
        //                                ValPost.SETRANGE(ValPost.UserID,USERID);
        //                                IF ValPost.FIND('-') THEN BEGIN
        //                                ValPost."Value Posting":=ValuePosting;
        //                                ValPost.MODIFY;
        //                                END
        //                                ELSE BEGIN
        //                                ValPost.INIT;
        //                                ValPost.UserID:=USERID;
        //                                ValPost."Value Posting":=ValuePosting;
        //                                ValPost.INSERT;
        //                                END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.44974;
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
