#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532083 "Item Jnl.-Post241"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Item Jnl.-Post"(Codeunit 241)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=02032016D;
        //      Time=180524T;
        //      Modified=Yes;
        //      Version List=NAVW17.00 FundsV1.1;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Item Jnl.-Post"(Codeunit 241);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH ItemJnlLine DO BEGIN
        //                                            ItemJnlTemplate.GET("Journal Template Name");
        //                                            ItemJnlTemplate.TESTFIELD("Force Posting Report",FALSE);
        //                                            IF ItemJnlTemplate.Recurring AND (GETFILTER("Posting Date") <> '') THEN
        //                                              FIELDERROR("Posting Date",Text000);
        //  
        //                                            IF NOT CONFIRM(Text001,FALSE) THEN
        //                                              EXIT;
        //  
        //                                            TempJnlBatchName := "Journal Batch Name";
        //  
        //                                          #12..14
        //                                              MESSAGE(Text002)
        //                                            ELSE
        //                                              IF TempJnlBatchName = "Journal Batch Name" THEN
        //                                                MESSAGE(Text003)
        //                                              ELSE
        //                                                MESSAGE(
        //                                                  Text004 +
        //                                                  Text005,
        //                                                  "Journal Batch Name");
        //  
        //                                            IF NOT FIND('=><') OR (TempJnlBatchName <> "Journal Batch Name") THEN BEGIN
        //                                              RESET;
        //                                              FILTERGROUP(2);
        //                                          #28..30
        //                                              "Line No." := 1;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..7
        //                                              BEGIN
        //                                                //Posting Not Successful
        //                                                PostIfSuccessful(2);
        //                                                COMMIT;
        //                                                EXIT;
        //                                              END;
        //                                          #9..17
        //                                                BEGIN
        //                                                  MESSAGE(Text003);
        //                                                  // Posting Successfull
        //                                                  PostIfSuccessful(1);
        //                                                  COMMIT;
        //                                                END
        //                                              ELSE
        //                                                BEGIN
        //                                                  MESSAGE(
        //                                                    Text004 +
        //                                                    Text005,
        //                                                    "Journal Batch Name");
        //                                                 // Posting Successfull
        //                                                  PostIfSuccessful(1);
        //                                                  COMMIT;
        //                                                END;
        //                                          #25..33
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
