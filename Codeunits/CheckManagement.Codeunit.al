#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532084 CheckManagement367
{

    trigger OnRun()
    begin

        //  OBJECT Modification CheckManagement(Codeunit 367)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=12082015D;
        //      Time=105148T;
        //      Modified=Yes;
        //      Version List=NAVW19.00 BKRecon2016;
        //    }
        //    PROPERTIES
        //    {
        //      Target=CheckManagement(Codeunit 367);
        //    }
        //    CHANGES
        //    {
        //      { Deletion          ;Target=InsertCheck(PROCEDURE 3).RecordIdToPrint(Parameter 1001);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1001;RecordIdToPrint          ;RecordID      }
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF NextCheckEntryNo = 0 THEN BEGIN
        //                                            CheckLedgEntry2.LOCKTABLE;
        //                                            CheckLedgEntry2.RESET;
        //                                          #4..21
        //                                          CheckLedgEntry.Open := CheckLedgEntry.Amount <> 0;
        //                                          CheckLedgEntry."User ID" := USERID;
        //                                          CheckLedgEntry."Entry No." := NextCheckEntryNo;
        //                                          CheckLedgEntry."Record ID to Print" := RecordIdToPrint;
        //                                          CheckLedgEntry.INSERT;
        //                                          NextCheckEntryNo := NextCheckEntryNo + 1;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..24
        //                                          CheckLedgEntry.INSERT;
        //                                          NextCheckEntryNo := NextCheckEntryNo + 1;
        //                                        END;
        //  
        //                           Target=InsertCheck(PROCEDURE 3) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GenJnlLine.TESTFIELD("Bank Payment Type",GenJnlLine2."Bank Payment Type"::"Computer Check");
        //                                          GenJnlLine.TESTFIELD("Check Printed",TRUE);
        //                                          GenJnlLine.TESTFIELD("Document No.");
        //                                          #4..16
        //                                          GenJnlLine2.SETRANGE("Journal Batch Name",GenJnlLine."Journal Batch Name");
        //                                          GenJnlLine2.SETRANGE("Posting Date",GenJnlLine."Posting Date");
        //                                          GenJnlLine2.SETRANGE("Document No.",GenJnlLine."Document No.");
        //                                          IF GenJnlLine2.FIND('-') THEN
        //                                            REPEAT
        //                                              IF (GenJnlLine2."Line No." > GenJnlLine."Line No.") AND
        //                                          #23..54
        //                                            CheckLedgEntry2.SETRANGE("Bank Account No.",GenJnlLine."Bal. Account No.");
        //                                          CheckLedgEntry2.SETRANGE("Entry Status",CheckLedgEntry2."Entry Status"::Printed);
        //                                          CheckLedgEntry2.SETRANGE("Check No.",GenJnlLine."Document No.");
        //                                          CheckLedgEntry2.FINDFIRST;
        //                                          CheckLedgEntry2."Original Entry Status" := CheckLedgEntry2."Entry Status";
        //                                          CheckLedgEntry2."Entry Status" := CheckLedgEntry2."Entry Status"::Voided;
        //                                          CheckLedgEntry2."Positive Pay Exported" := FALSE;
        //                                          CheckLedgEntry2.Open := FALSE;
        //                                          CheckLedgEntry2.MODIFY;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..19
        //                                           //GenJnlLine2.SETRANGE("Document No.",GenJnlLine."Document No.");
        //                                          GenJnlLine2.SETRANGE("Document No.",GenJnlLine."External Document No.");
        //  
        //                                          #20..57
        //                                           //CheckLedgEntry2.SETRANGE("Check No.",GenJnlLine."Document No.");
        //                                          CheckLedgEntry2.SETRANGE("Check No.",GenJnlLine."External Document No.");
        //                                          #58..60
        //                                          CheckLedgEntry2.Open := FALSE;
        //                                          CheckLedgEntry2.MODIFY;
        //                                        END;
        //  
        //                           Target=VoidCheck(PROCEDURE 4) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH RelatedCheckEntry DO BEGIN
        //                                            RESET;
        //                                            SETCURRENTKEY("Bank Account No.","Entry Status","Check No.");
        //                                          #4..11
        //                                                RelatedCheckEntry2 := RelatedCheckEntry;
        //                                                RelatedCheckEntry2."Original Entry Status" := "Entry Status";
        //                                                RelatedCheckEntry2."Entry Status" := "Entry Status"::"Financially Voided";
        //                                                RelatedCheckEntry2."Positive Pay Exported" := FALSE;
        //                                                IF VoidDate = OriginalCheckEntry."Check Date" THEN BEGIN
        //                                                  RelatedCheckEntry2.Open := FALSE;
        //                                                  RelatedCheckEntry2."Statement Status" := RelatedCheckEntry2."Statement Status"::Closed;
        //                                          #19..23
        //                                          WITH OriginalCheckEntry DO BEGIN
        //                                            "Original Entry Status" := "Entry Status";
        //                                            "Entry Status" := "Entry Status"::"Financially Voided";
        //                                            "Positive Pay Exported" := FALSE;
        //                                            IF VoidDate = "Check Date" THEN BEGIN
        //                                              Open := FALSE;
        //                                              "Statement Status" := "Statement Status"::Closed;
        //                                            END;
        //                                            MODIFY;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..14
        //                                          #16..26
        //                                          #28..33
        //                                        END;
        //  
        //                           Target=MarkCheckEntriesVoid(PROCEDURE 8) }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00;
        //                           ModifiedValue=NAVW19.00 BKRecon2016 }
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
