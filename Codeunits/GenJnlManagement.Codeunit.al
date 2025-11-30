#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532080 GenJnlManagement230
{

    trigger OnRun()
    begin

        //  OBJECT Modification GenJnlManagement(Codeunit 230)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=07222016D;
        //      Time=124436T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target=GenJnlManagement(Codeunit 230);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CheckTemplateName(GenJnlLine.GETRANGEMAX("Journal Template Name"),CurrentJnlBatchName);
        //                                          GenJnlLine.FILTERGROUP := 2;
        //                                          GenJnlLine.SETRANGE("Journal Batch Name",CurrentJnlBatchName);
        //                                          GenJnlLine.FILTERGROUP := 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..4
        //  
        //                                          {
        //                                          GenJournalBatch.GET('GENERAL',CurrentJnlBatchName);
        //  
        //                                          CheckBiometrics(GenJournalBatch);
        //                                          }
        //                                        END;
        //  
        //                           Target=OpenJnl(PROCEDURE 2) }
        //      { Insertion         ;InsertAfter=CalcBalance(PROCEDURE 8);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CheckBiometrics@11(GenJournalBatch@1000 : Record "Gen. Journal Batch") : GUID;
        //                             VAR
        //                               FingerprintProcessingFn@1001 : Codeunit "Fingerprint Processing Fn";
        //                               i@1002 : Integer;
        //                               FingerPrintAuthentication@1003 : Record "FingerPrint Authentication";
        //                             BEGIN
        //                               GenJournalBatch.SystemGeneratedGuid := CREATEGUID;
        //                               GenJournalBatch.MODIFY;
        //                               COMMIT;
        //                               GenJournalBatch."FingerPrint Verified" := FALSE;
        //                               GenJournalBatch."FingerPrint Verified" :=
        //                               (FingerprintProcessingFn.VerifyFingerPrints('00001',GenJournalBatch.Name,'00001',GenJournalBatch.SystemGeneratedGuid));
        //                               //"No.",Name,"ID No.",'VER',SystemGeneratedGuid));
        //                               GenJournalBatch.MODIFY;
        //  
        //                               FOR i := 1 TO 10000000
        //                               DO BEGIN
        //                               FingerPrintAuthentication.RESET;
        //                               FingerPrintAuthentication.SETRANGE(FingerPrintAuthentication.Guid,GenJournalBatch.SystemGeneratedGuid);
        //                               IF FingerPrintAuthentication.FINDSET THEN
        //                               BEGIN
        //                                 IF FingerPrintAuthentication."Authentication Status" = 1 THEN
        //                                   //EXIT(GenJournalBatch.SystemGeneratedGuid)//
        //                                   MESSAGE('Fingerprint Authentication Successful')
        //                                 ELSE IF FingerPrintAuthentication."Authentication Status" = 0 THEN
        //                                   //exit(GenJournalBatch.SystemGeneratedGuid);//
        //                                   ERROR('Fingerprint Authentication Not Successful');
        //                               END;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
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
