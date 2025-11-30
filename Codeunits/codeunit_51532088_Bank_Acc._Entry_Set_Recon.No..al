#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532088 "Bank Acc. Entry Set Recon.No."
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Bank Acc. Entry Set Recon.-No."(Codeunit 375)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=03102023D;
        //      Time=160852T;
        //      Modified=Yes;
        //      Version List=BREC2;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Bank Acc. Entry Set Recon.-No."(Codeunit 375);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          BankAccLedgEntry.LOCKTABLE;
        //                                          CheckLedgEntry.LOCKTABLE;
        //                                          BankAccReconLine.LOCKTABLE;
        //                                          BankAccReconLine.FIND;
        //  
        //                                          IF BankAccLedgEntry.IsApplied THEN
        //                                            EXIT(FALSE);
        //  
        //                                          IF (Relation = Relation::"One-to-One") AND (BankAccReconLine."Applied Entries" > 0) THEN
        //                                            EXIT(FALSE);
        //  
        //                                          BankAccReconLine.TESTFIELD(Type,BankAccReconLine.Type::"Bank Account Ledger Entry");
        //                                          BankAccReconLine."Ready for Application" := TRUE;
        //                                          SetReconNo(BankAccLedgEntry,BankAccReconLine);
        //                                          BankAccReconLine."Applied Amount" += BankAccLedgEntry."Remaining Amount";
        //                                          BankAccReconLine."Applied Entries" := BankAccReconLine."Applied Entries" + 1;
        //                                          BankAccReconLine.VALIDATE("Statement Amount");
        //                                          BankAccReconLine.MODIFY;
        //                                          EXIT(TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..5
        //                                          //IF BankAccLedgEntry.IsApplied THEN //**Coretec
        //                                          //  EXIT(FALSE);
        //                                          #8..10
        //                                          BankAccReconLine.TESTFIELD(Type,BankAccReconLine.Type::"Bank Account Ledger Entry");
        //                                          BankAccReconLine."Ready for Application" := TRUE;
        //                                          IF (BankAccReconLine.Difference <0) AND (BankAccLedgEntry."Statement Difference" < 0) THEN
        //                                           BEGIN
        //                                            IF BankAccReconLine.Difference > BankAccLedgEntry."Statement Difference" THEN
        //                                            //BankAccReconLine."Applied Amount" += BankAccReconLine.Difference
        //                                            BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                            ELSE
        //                                             BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference";
        //                                           END
        //                                          ELSE IF (BankAccReconLine.Difference < 0) AND (BankAccLedgEntry."Statement Difference" > 0) THEN
        //                                          BEGIN
        //                                            IF -(BankAccReconLine.Difference) > BankAccLedgEntry."Statement Difference" THEN
        //                                             BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                            ELSE IF -(BankAccReconLine.Difference) < BankAccLedgEntry."Statement Difference" THEN
        //                                             //BankAccReconLine."Applied Amount" += BankAccReconLine.Difference
        //                                              BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                            ELSE IF -(BankAccReconLine.Difference) = BankAccLedgEntry."Statement Difference" THEN
        //                                             //BankAccReconLine."Applied Amount" -= BankAccReconLine.Difference;
        //                                              BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                          END
        //                                          ELSE IF (BankAccReconLine.Difference >0) AND (BankAccLedgEntry."Statement Difference" < 0) THEN
        //                                          BEGIN
        //                                            IF BankAccReconLine.Difference < -(BankAccLedgEntry."Statement Difference") THEN
        //                                             //BankAccReconLine."Applied Amount" += BankAccReconLine.Difference
        //                                             BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                            ELSE IF BankAccReconLine.Difference > -(BankAccLedgEntry."Statement Difference") THEN
        //                                             BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                            ELSE IF BankAccReconLine.Difference = -(BankAccLedgEntry."Statement Difference") THEN
        //                                             BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference";
        //                                          END
        //                                          ELSE IF (BankAccReconLine.Difference >0) AND (BankAccLedgEntry."Statement Difference" > 0) THEN
        //                                          BEGIN
        //                                            IF BankAccReconLine.Difference < BankAccLedgEntry."Statement Difference" THEN
        //                                             //BankAccReconLine."Applied Amount" += BankAccReconLine.Difference
        //                                             BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                            ELSE
        //                                             BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference";
        //                                          END;
        //  
        //                                          BankAccReconLine."Applied Entries" := BankAccReconLine."Applied Entries" + 1;
        //                                          SetReconNo(BankAccLedgEntry,BankAccReconLine);
        //                                          BankAccReconLine.VALIDATE("Statement Amount");
        //                                          BankAccReconLine.MODIFY;
        //                                          {
        //                                          AppliedStatementEntry.INIT;
        //                                          AppliedStatementEntry."Entry No." := 0;
        //                                          AppliedStatementEntry."Bank Account No." := BankAccReconLine."Bank Account No.";
        //                                          AppliedStatementEntry."Statement No." := BankAccReconLine."Statement No.";
        //                                          AppliedStatementEntry."Statement Line No." := BankAccReconLine."Statement Line No.";
        //                                          AppliedStatementEntry."Ledger Entry No." := BankAccLedgEntry."Entry No.";
        //                                          AppliedStatementEntry.Amount := BankAccReconLine."Applied Amount";
        //                                          AppliedStatementEntry.INSERT(TRUE);
        //                                          }
        //                                          EXIT(TRUE);
        //                                        END;
        //  
        //                           Target=ApplyEntries(PROCEDURE 1) }
        //      { PropertyModification;
        //                           Target=RemoveApplication(PROCEDURE 4).BankAccReconLine(Variable 1000);
        //                           Property=Id;
        //                           OriginalValue=1000;
        //                           ModifiedValue=1010 }
        //      { Insertion         ;Target=RemoveApplication(PROCEDURE 4);
        //                           InsertAfter=BankAccReconLine(Variable 1000);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             BankAccReconLine1@1009 : Record "Bank Acc. Reconciliation Line";
        //                             AppliedStatementEntry@1008 : Record "Account Closure Line";
        //                             BankAccLedgEntryStatementNo@1007 : Code[20];
        //                             BankAccLedgEntryEntryNo@1006 : Integer;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          BankAccLedgEntry.LOCKTABLE;
        //                                          CheckLedgEntry.LOCKTABLE;
        //                                          BankAccReconLine.LOCKTABLE;
        //  
        //                                          IF NOT BankAccReconLine.GET(
        //                                               BankAccReconLine."Statement Type"::"Bank Reconciliation",
        //                                               BankAccLedgEntry."Bank Account No.",
        //                                               BankAccLedgEntry."Statement No.",BankAccLedgEntry."Statement Line No.")
        //                                          THEN
        //                                            EXIT;
        //  
        //                                          BankAccReconLine.TESTFIELD("Statement Type",BankAccReconLine."Statement Type"::"Bank Reconciliation");
        //                                          BankAccReconLine.TESTFIELD(Type,BankAccReconLine.Type::"Bank Account Ledger Entry");
        //                                          RemoveReconNo(BankAccLedgEntry,BankAccReconLine,TRUE);
        //  
        //                                          BankAccReconLine."Applied Amount" -= BankAccLedgEntry."Remaining Amount";
        //                                          BankAccReconLine."Applied Entries" := BankAccReconLine."Applied Entries" - 1;
        //                                          BankAccReconLine.VALIDATE("Statement Amount");
        //                                          BankAccReconLine.MODIFY;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..10
        //                                          BankAccReconLine.TESTFIELD("Statement Type",BankAccReconLine."Statement Type"::"Bank Reconciliation");
        //                                          BankAccReconLine.TESTFIELD(Type,BankAccReconLine.Type::"Bank Account Ledger Entry");
        //                                          BankAccLedgEntryStatementNo := BankAccLedgEntry."Statement No.";
        //                                          BankAccLedgEntryEntryNo := BankAccLedgEntry."Entry No.";
        //                                          RemoveReconNo(BankAccLedgEntry,BankAccReconLine,TRUE);
        //  
        //                                           BankAccReconLine."Applied Amount" -= BankAccReconLine."Applied Amount";
        //                                           //BankAccReconLine."Applied Amount" -= BankAccLedgEntry."Remaining Amount";
        //                                           BankAccReconLine."Applied Entries" := BankAccReconLine."Applied Entries" - 1;
        //                                           BankAccReconLine.VALIDATE("Statement Amount");
        //                                           BankAccReconLine.MODIFY;
        //  
        //  
        //                                          AppliedStatementEntry.RESET;
        //                                          AppliedStatementEntry.SETRANGE("Account No.",BankAccLedgEntry."Bank Account No.");
        //                                          AppliedStatementEntry.SETRANGE(Name,BankAccLedgEntryStatementNo);
        //                                          AppliedStatementEntry.SETRANGE(Balance,BankAccLedgEntryEntryNo);
        //                                          IF AppliedStatementEntry.FINDSET THEN
        //                                          REPEAT
        //                                          IF BankAccReconLine1.GET(
        //                                             BankAccReconLine1."Statement Type"::"Bank Reconciliation",
        //                                             AppliedStatementEntry."Account No.",
        //                                             AppliedStatementEntry.Name,AppliedStatementEntry."Product Type")
        //                                          THEN
        //                                          BEGIN
        //                                           BankAccReconLine1."Applied Amount" -= BankAccReconLine1."Applied Amount";
        //                                           //BankAccReconLine."Applied Amount" -= BankAccLedgEntry."Remaining Amount";
        //                                           BankAccReconLine1."Applied Entries" := BankAccReconLine1."Applied Entries" - 1;
        //                                           BankAccReconLine1.VALIDATE("Statement Amount");
        //                                           BankAccReconLine1.MODIFY;
        //                                          END;
        //                                          UNTIL AppliedStatementEntry.NEXT = 0;
        //  
        //                                          AppliedStatementEntry.RESET;
        //                                          AppliedStatementEntry.SETRANGE("Account No.",BankAccLedgEntry."Bank Account No.");
        //                                          AppliedStatementEntry.SETRANGE(Name,BankAccLedgEntryStatementNo);
        //                                          AppliedStatementEntry.SETRANGE(Balance,BankAccLedgEntryEntryNo);
        //                                          IF AppliedStatementEntry.FINDSET THEN
        //                                           AppliedStatementEntry.DELETEALL;
        //                                        END;
        //  
        //                           Target=RemoveApplication(PROCEDURE 4) }
        //      { Insertion         ;Target=SetReconNo(PROCEDURE 2);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             AppliedStatementEntry@1002 : Record "Applied Bank Account Ledger2";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          BankAccLedgEntry.TESTFIELD(Open,TRUE);
        //                                          BankAccLedgEntry.TESTFIELD("Statement Status",BankAccLedgEntry."Statement Status"::Open);
        //                                          BankAccLedgEntry.TESTFIELD("Statement No.",'');
        //                                          BankAccLedgEntry.TESTFIELD("Statement Line No.",0);
        //                                          BankAccLedgEntry.TESTFIELD("Bank Account No.",BankAccReconLine."Bank Account No.");
        //                                          BankAccLedgEntry."Statement Status" :=
        //                                            BankAccLedgEntry."Statement Status"::"Bank Acc. Entry Applied";
        //                                          BankAccLedgEntry."Statement No." := BankAccReconLine."Statement No.";
        //                                          BankAccLedgEntry."Statement Line No." := BankAccReconLine."Statement Line No.";
        //                                          BankAccLedgEntry.MODIFY;
        //  
        //                                          CheckLedgEntry.RESET;
        //                                          CheckLedgEntry.SETCURRENTKEY("Bank Account Ledger Entry No.");
        //                                          #14..23
        //                                              CheckLedgEntry."Statement Line No." := 0;
        //                                              CheckLedgEntry.MODIFY;
        //                                            UNTIL CheckLedgEntry.NEXT = 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          BankAccLedgEntry.TESTFIELD(Open,TRUE);
        //                                          //BankAccLedgEntry.TESTFIELD("Statement Status",BankAccLedgEntry."Statement Status"::Open);
        //                                          //BankAccLedgEntry.TESTFIELD("Statement No.",'');
        //                                          //BankAccLedgEntry.TESTFIELD("Statement Line No.",0);
        //                                          #5..9
        //                                          IF (BankAccLedgEntry."Statement Difference" < 0) AND (BankAccReconLine.Difference < 0) THEN
        //                                           BEGIN
        //                                            IF BankAccLedgEntry."Statement Difference" >= BankAccReconLine.Difference THEN
        //                                             BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                            ELSE
        //                                             //BankAccLedgEntry."Statement Difference" -= BankAccReconLine.Difference;
        //                                              BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                           END
        //                                          ELSE IF (BankAccLedgEntry."Statement Difference" > 0) AND (BankAccReconLine.Difference > 0) THEN
        //                                           BEGIN
        //                                            IF BankAccLedgEntry."Statement Difference" <= BankAccReconLine.Difference THEN
        //                                             BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                            ELSE
        //                                             //BankAccLedgEntry."Statement Difference" -= BankAccReconLine.Difference;
        //                                             BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                           END
        //                                          ELSE IF (BankAccLedgEntry."Statement Difference" > 0) AND (BankAccReconLine.Difference < 0) THEN
        //                                           BEGIN
        //                                            IF BankAccLedgEntry."Statement Difference" > -(BankAccReconLine.Difference) THEN
        //                                             //BankAccLedgEntry."Statement Difference" -= BankAccReconLine.Difference
        //                                              BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                            ELSE
        //                                             BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference";
        //                                           END
        //                                          ELSE IF (BankAccLedgEntry."Statement Difference" < 0) AND (BankAccReconLine.Difference > 0) THEN
        //                                           BEGIN
        //                                            IF -(BankAccLedgEntry."Statement Difference") > BankAccReconLine.Difference THEN
        //                                             //BankAccLedgEntry."Statement Difference" -= BankAccReconLine.Difference
        //                                             BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                            ELSE IF -(BankAccLedgEntry."Statement Difference") < BankAccReconLine.Difference THEN
        //                                             BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                            ELSE IF -(BankAccLedgEntry."Statement Difference") = BankAccReconLine.Difference THEN
        //                                             BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference";
        //                                           END;
        //  
        //                                          BankAccLedgEntry.MODIFY;
        //  
        //  
        //                                          AppliedStatementEntry.INIT;
        //                                          AppliedStatementEntry."Entry No." := 0;
        //                                          AppliedStatementEntry."Bank Account No." := BankAccReconLine."Bank Account No.";
        //                                          AppliedStatementEntry."Statement No." := BankAccReconLine."Statement No.";
        //                                          AppliedStatementEntry."Statement Line No." := BankAccReconLine."Statement Line No.";
        //                                          AppliedStatementEntry."Ledger Entry No." := BankAccLedgEntry."Entry No.";
        //                                          AppliedStatementEntry.Amount := BankAccReconLine."Applied Amount";
        //                                          AppliedStatementEntry.INSERT(TRUE);
        //                                          #11..26
        //                                        END;
        //  
        //                           Target=SetReconNo(PROCEDURE 2) }
        //      { Insertion         ;Target=RemoveReconNo(PROCEDURE 3);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             AppliedStatementEntry@1003 : Record "Account Closure Line";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          BankAccLedgEntry.TESTFIELD(Open,TRUE);
        //                                          IF Test THEN BEGIN
        //                                            BankAccLedgEntry.TESTFIELD(
        //                                              "Statement Status",BankAccLedgEntry."Statement Status"::"Bank Acc. Entry Applied");
        //                                            BankAccLedgEntry.TESTFIELD("Statement No.",BankAccReconLine."Statement No.");
        //                                            BankAccLedgEntry.TESTFIELD("Statement Line No.",BankAccReconLine."Statement Line No.");
        //                                          END;
        //                                          BankAccLedgEntry.TESTFIELD("Bank Account No.",BankAccReconLine."Bank Account No.");
        //                                          BankAccLedgEntry."Statement Status" := BankAccLedgEntry."Statement Status"::Open;
        //                                          BankAccLedgEntry."Statement No." := '';
        //                                          BankAccLedgEntry."Statement Line No." := 0;
        //                                          #12..27
        //                                              CheckLedgEntry."Statement Line No." := 0;
        //                                              CheckLedgEntry.MODIFY;
        //                                            UNTIL CheckLedgEntry.NEXT = 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..8
        //                                          {
        //                                          IF BankAccLedgEntry.Amount < 0 THEN
        //                                          BEGIN
        //                                           IF BankAccLedgEntry.Amount >= BankAccReconLine."Statement Amount" THEN
        //                                            BankAccLedgEntry."Statement Difference" += BankAccLedgEntry.Amount
        //                                           ELSE
        //                                            BankAccLedgEntry."Statement Difference" += BankAccReconLine."Statement Amount"
        //                                          END
        //                                          ELSE
        //                                          BEGIN
        //                                           IF BankAccLedgEntry.Amount >= BankAccReconLine."Statement Amount" THEN
        //                                            BankAccLedgEntry."Statement Difference" := BankAccLedgEntry."Statement Difference" + BankAccReconLine."Statement Amount"
        //                                           ELSE
        //                                            BankAccLedgEntry."Statement Difference" := BankAccLedgEntry."Statement Difference" + BankAccLedgEntry.Amount;
        //                                          END;
        //                                          }
        //                                          BankAccLedgEntry."Statement Difference" := BankAccLedgEntry.Amount;
        //                                          #9..30
        //                                        END;
        //  
        //                           Target=RemoveReconNo(PROCEDURE 3) }
        //      { Insertion         ;InsertAfter=RemoveReconNo(PROCEDURE 3);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             PROCEDURE ApplyEntries2@1000000001(VAR BankAccReconLine@1000 : Record "Bank Acc. Reconciliation Line";VAR BankAccLedgEntry@1001 : Record "Bank Account Ledger Entry";Relation@1002 : '"One-to-One","One-to-Many"') : Boolean;
        //                             VAR
        //                               AppliedStatementEntry@1003 : Record "Account Closure Line";
        //                             BEGIN
        //                               BankAccLedgEntry.LOCKTABLE;
        //                               CheckLedgEntry.LOCKTABLE;
        //                               BankAccReconLine.LOCKTABLE;
        //                               BankAccReconLine.FIND;
        //  
        //                               //IF BankAccLedgEntry.IsApplied THEN
        //                               //  EXIT(FALSE);
        //  
        //                               IF (Relation = Relation::"One-to-One") AND (BankAccReconLine."Applied Entries" > 0) THEN
        //                                 EXIT(FALSE);
        //  
        //                               BankAccReconLine.TESTFIELD(Type,BankAccReconLine.Type::"Bank Account Ledger Entry");
        //                               BankAccReconLine."Ready for Application" := TRUE;
        //                               IF (BankAccReconLine.Difference <0) AND (BankAccLedgEntry."Statement Difference" < 0) THEN
        //                                BEGIN
        //                                 IF BankAccReconLine.Difference > BankAccLedgEntry."Statement Difference" THEN
        //                                 BankAccReconLine."Applied Amount" += BankAccReconLine.Difference
        //                                 //BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                 ELSE
        //                                  BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference";
        //                                END
        //                               ELSE IF (BankAccReconLine.Difference < 0) AND (BankAccLedgEntry."Statement Difference" > 0) THEN
        //                               BEGIN
        //                                 IF -(BankAccReconLine.Difference) > BankAccLedgEntry."Statement Difference" THEN
        //                                  BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                 ELSE IF -(BankAccReconLine.Difference) < BankAccLedgEntry."Statement Difference" THEN
        //                                   BankAccReconLine."Applied Amount" += BankAccReconLine.Difference
        //                                   //BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                 ELSE IF -(BankAccReconLine.Difference) = BankAccLedgEntry."Statement Difference" THEN
        //                                   BankAccReconLine."Applied Amount" -= BankAccReconLine.Difference;
        //                                   //BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                               END
        //                               ELSE IF (BankAccReconLine.Difference >0) AND (BankAccLedgEntry."Statement Difference" < 0) THEN
        //                               BEGIN
        //                                 IF BankAccReconLine.Difference < -(BankAccLedgEntry."Statement Difference") THEN
        //                                  BankAccReconLine."Applied Amount" += BankAccReconLine.Difference
        //                                  //BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                 ELSE IF BankAccReconLine.Difference > -(BankAccLedgEntry."Statement Difference") THEN
        //                                  BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                 ELSE IF BankAccReconLine.Difference = -(BankAccLedgEntry."Statement Difference") THEN
        //                                  BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference";
        //                               END
        //                               ELSE IF (BankAccReconLine.Difference >0) AND (BankAccLedgEntry."Statement Difference" > 0) THEN
        //                               BEGIN
        //                                 IF BankAccReconLine.Difference < BankAccLedgEntry."Statement Difference" THEN
        //                                  BankAccReconLine."Applied Amount" += BankAccReconLine.Difference
        //                                  //BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference"
        //                                 ELSE
        //                                  BankAccReconLine."Applied Amount" += BankAccLedgEntry."Statement Difference";
        //                               END;
        //  
        //                               BankAccReconLine."Applied Entries" := BankAccReconLine."Applied Entries" + 1;
        //                               SetReconNo2(BankAccLedgEntry,BankAccReconLine);
        //                               BankAccReconLine.VALIDATE("Statement Amount");
        //                               BankAccReconLine.MODIFY;
        //                               {
        //                               AppliedStatementEntry.INIT;
        //                               AppliedStatementEntry."Entry No." := 0;
        //                               AppliedStatementEntry."Bank Account No." := BankAccReconLine."Bank Account No.";
        //                               AppliedStatementEntry."Statement No." := BankAccReconLine."Statement No.";
        //                               AppliedStatementEntry."Statement Line No." := BankAccReconLine."Statement Line No.";
        //                               AppliedStatementEntry."Ledger Entry No." := BankAccLedgEntry."Entry No.";
        //                               AppliedStatementEntry.Amount := BankAccReconLine."Applied Amount";
        //                               AppliedStatementEntry.INSERT(TRUE);
        //                               }
        //                               EXIT(TRUE);
        //                             END;
        //  
        //                             PROCEDURE SetReconNo2@1000000000(VAR BankAccLedgEntry@1000 : Record "Bank Account Ledger Entry";VAR BankAccReconLine@1001 : Record "Bank Acc. Reconciliation Line");
        //                             VAR
        //                               AppliedStatementEntry@1002 : Record "Applied Bank Account Ledger2";
        //                             BEGIN
        //                               BankAccLedgEntry.TESTFIELD(Open,TRUE);
        //                               //BankAccLedgEntry.TESTFIELD("Statement Status",BankAccLedgEntry."Statement Status"::Open);
        //                               //BankAccLedgEntry.TESTFIELD("Statement No.",'');
        //                               //BankAccLedgEntry.TESTFIELD("Statement Line No.",0);
        //                               BankAccLedgEntry.TESTFIELD("Bank Account No.",BankAccReconLine."Bank Account No.");
        //                               BankAccLedgEntry."Statement Status" :=
        //                                 BankAccLedgEntry."Statement Status"::"Bank Acc. Entry Applied";
        //                               BankAccLedgEntry."Statement No." := BankAccReconLine."Statement No.";
        //                               BankAccLedgEntry."Statement Line No." := BankAccReconLine."Statement Line No.";
        //                               IF (BankAccLedgEntry."Statement Difference" < 0) AND (BankAccReconLine.Difference < 0) THEN
        //                                BEGIN
        //                                 IF BankAccLedgEntry."Statement Difference" >= BankAccReconLine.Difference THEN
        //                                  BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                 ELSE
        //                                   BankAccLedgEntry."Statement Difference" -= BankAccReconLine.Difference;
        //                                   //BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                END
        //                               ELSE IF (BankAccLedgEntry."Statement Difference" > 0) AND (BankAccReconLine.Difference > 0) THEN
        //                                BEGIN
        //                                 IF BankAccLedgEntry."Statement Difference" <= BankAccReconLine.Difference THEN
        //                                  BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                 ELSE
        //                                  BankAccLedgEntry."Statement Difference" -= BankAccReconLine.Difference;
        //                                  //BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                END
        //                               ELSE IF (BankAccLedgEntry."Statement Difference" > 0) AND (BankAccReconLine.Difference < 0) THEN
        //                                BEGIN
        //                                 IF BankAccLedgEntry."Statement Difference" > -(BankAccReconLine.Difference) THEN
        //                                   BankAccLedgEntry."Statement Difference" -= BankAccReconLine.Difference
        //                                   //BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                 ELSE
        //                                  BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference";
        //                                END
        //                               ELSE IF (BankAccLedgEntry."Statement Difference" < 0) AND (BankAccReconLine.Difference > 0) THEN
        //                                BEGIN
        //                                 IF -(BankAccLedgEntry."Statement Difference") > BankAccReconLine.Difference THEN
        //                                  BankAccLedgEntry."Statement Difference" -= BankAccReconLine.Difference
        //                                  //BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                 ELSE IF -(BankAccLedgEntry."Statement Difference") < BankAccReconLine.Difference THEN
        //                                  BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference"
        //                                 ELSE IF -(BankAccLedgEntry."Statement Difference") = BankAccReconLine.Difference THEN
        //                                  BankAccLedgEntry."Statement Difference" -= BankAccLedgEntry."Statement Difference";
        //                                END;
        //  
        //                               BankAccLedgEntry.MODIFY;
        //  
        //  
        //                               AppliedStatementEntry.INIT;
        //                               AppliedStatementEntry."Entry No." := 0;
        //                               AppliedStatementEntry."Bank Account No." := BankAccReconLine."Bank Account No.";
        //                               AppliedStatementEntry."Statement No." := BankAccReconLine."Statement No.";
        //                               AppliedStatementEntry."Statement Line No." := BankAccReconLine."Statement Line No.";
        //                               AppliedStatementEntry."Ledger Entry No." := BankAccLedgEntry."Entry No.";
        //                               AppliedStatementEntry.Amount := BankAccReconLine."Applied Amount";
        //                               AppliedStatementEntry.INSERT(TRUE);;
        //  
        //                               CheckLedgEntry.RESET;
        //                               CheckLedgEntry.SETCURRENTKEY("Bank Account Ledger Entry No.");
        //                               CheckLedgEntry.SETRANGE("Bank Account Ledger Entry No.",BankAccLedgEntry."Entry No.");
        //                               CheckLedgEntry.SETRANGE(Open,TRUE);
        //                               IF CheckLedgEntry.FIND('-') THEN
        //                                 REPEAT
        //                                   CheckLedgEntry.TESTFIELD("Statement Status",CheckLedgEntry."Statement Status"::Open);
        //                                   CheckLedgEntry.TESTFIELD("Statement No.",'');
        //                                   CheckLedgEntry.TESTFIELD("Statement Line No.",0);
        //                                   CheckLedgEntry."Statement Status" :=
        //                                     CheckLedgEntry."Statement Status"::"Bank Acc. Entry Applied";
        //                                   CheckLedgEntry."Statement No." := '';
        //                                   CheckLedgEntry."Statement Line No." := 0;
        //                                   CheckLedgEntry.MODIFY;
        //                                 UNTIL CheckLedgEntry.NEXT = 0;
        //                             END;
        //  
        //                             PROCEDURE UpdateBankACLedger@1000000002();
        //                             VAR
        //                               BankLedger@1000000000 : Record "Bank Account Ledger Entry";
        //                             BEGIN
        //                               {
        //                               BankLedger.RESET;
        //                               BankLedger.SETRANGE("Bank Account No.",'44');
        //                               BankLedger.SETRANGE("Statement Status",BankLedger."Statement Status"::"Bank Acc. Entry Applied");
        //                               BankLedger.SETRANGE("Statement No.",'0619');
        //                               //BankLedger.SETRANGE("Entry No.",53707);
        //                               IF BankLedger.FIND('-') THEN
        //                               BEGIN
        //                                   REPEAT
        //                                       CLEAR(BankLedger."Statement No.");
        //                                       CLEAR(BankLedger."Statement Line No.");
        //                                       CLEAR(BankLedger."Statement Status");
        //  
        //                                       BankLedger."Modified Check":=TRUE;
        //                                       BankLedger.MODIFY;
        //                                   UNTIL BankLedger.NEXT = 0;
        //  
        //                               END;
        //                               }
        //                             END;
        //  
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW18.00;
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
