#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532082 "Gen. Jnl.-Post+Print232"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Gen. Jnl.-Post+Print"(Codeunit 232)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=11232016D;
        //      Time=171852T;
        //      Modified=Yes;
        //      Version List=NAVW17.00 FundsV1.1;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Gen. Jnl.-Post+Print"(Codeunit 232);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            GenJnlTemplate.GET("Journal Template Name");
        //                                            IF GenJnlTemplate."Force Posting Report" OR
        //                                          #4..7
        //                                              FIELDERROR("Posting Date",Text000);
        //  
        //                                            IF NOT CONFIRM(Text001,FALSE) THEN
        //                                              EXIT;
        //  
        //                                            TempJnlBatchName := "Journal Batch Name";
        //  
        //                                          #15..32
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
        //                                          #1..10
        //                                            BEGIN
        //                                              //Posting Not Successful
        //                                              PostIfSuccessful(2);
        //                                              COMMIT;
        //                                              EXIT;
        //                                            END;
        //                                          #12..35
        //                                                BEGIN
        //                                                MESSAGE(Text003);
        //                                               // Posting Successfull
        //                                                PostIfSuccessful(1);
        //                                                COMMIT;
        //                                                END
        //                                              ELSE
        //                                                BEGIN
        //                                          #38..40
        //                                                 //Posting Successful
        //                                                 PostIfSuccessful(1);
        //                                                 COMMIT;
        //                                                END;
        //                                          #41..50
        //                                        END;
        //  
        //                           Target=Code(PROCEDURE 1) }
        //      { Insertion         ;InsertAfter=Code(PROCEDURE 1);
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
        //                           OriginalValue=NAVW17.00;
        //                           ModifiedValue=NAVW17.00 FundsV1.1 }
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
