#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532085 "Bak Acc. Reconciliation Post"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Bank Acc. Reconciliation Post"(Codeunit 370)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=03102023D;
        //      Time=161128T;
        //      Modified=Yes;
        //      Version List=BREC2;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Bank Acc. Reconciliation Post"(Codeunit 370);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          Window.OPEN(
        //                                            '#1#################################\\' +
        //                                            Text000);
        //                                          #4..9
        //                                          Window.CLOSE;
        //  
        //                                          COMMIT;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //  
        //                                          //AAAA
        //  
        //  
        //                                          //Added to check if recon is complete     //kenpipe
        //                                          CheckBankRecIsComplete(Rec);
        //  
        //                                          //Test if user setup
        //                                          IF UserSetup.GET(USERID) THEN BEGIN
        //                                              UserSetup.TESTFIELD("Post Bank Rec");
        //                                          END;
        //                                           //End addition
        //                                          #1..12
        //  
        //  
        //                                          //AAAA
        //  
        //  
        //                                          Update;
        //                                        END;
        //  
        //                           Target=OnRun }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH BankAccRecon DO BEGIN
        //                                            // Run through lines
        //                                            BankAccReconLine.FilterBankRecLines(BankAccRecon);
        //                                            TotalAmount := 0;
        //                                            TotalAppliedAmount := 0;
        //                                            TotalDiff := 0;
        //                                            Lines := 0;
        //                                            IF BankAccReconLine.ISEMPTY THEN
        //                                              ERROR(Text002);
        //                                            BankAccLedgEntry.LOCKTABLE;
        //                                          #11..29
        //                                                  "Statement Type"::"Payment Application":
        //                                                    PostPaymentApplications(BankAccReconLine,AppliedAmount);
        //                                                END;
        //                                                BankAccReconLine.TESTFIELD("Applied Amount",AppliedAmount);
        //                                                TotalAmount += BankAccReconLine."Statement Amount";
        //                                                TotalAppliedAmount += AppliedAmount;
        //                                              UNTIL BankAccReconLine.NEXT = 0;
        //  
        //                                            // Test amount
        //                                            IF "Statement Type" = "Statement Type"::"Bank Reconciliation" THEN BEGIN
        //                                              IF TotalAmount <> TotalAppliedAmount + TotalDiff THEN
        //                                          #41..43
        //                                              IF Difference <> TotalDiff THEN
        //                                                ERROR(Text004,Difference,TotalDiff);
        //                                            END;
        //  
        //                                            // Get bank
        //                                            CASE "Statement Type" OF
        //                                              "Statement Type"::"Bank Reconciliation":
        //                                          #51..55
        //                                                TransferToPostPmtAppln(BankAccRecon);
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                            BankAccReconLine.SETFILTER("Statement Amount",'<>%1',0);
        //                                            BankAcc.GET(BankAccRecon."Bank Account No.");
        //                                            IF BankAcc."Teller Type" = BankAcc."Teller Type"::Agent THEN // added to take care of manual recon
        //                                              BankAccReconLine.SETRANGE(Reconciled,TRUE);
        //  
        //                                          #4..7
        //                                            IF BankAcc."Teller Type" <> BankAcc."Teller Type"::Agent THEN // added to take care of manual recon
        //                                          #8..32
        //                                          //      BankAccReconLine.TESTFIELD("Applied Amount",AppliedAmount); **changes
        //                                          #34..37
        //                                          {
        //                                          #38..46
        //                                          }
        //                                          #48..58
        //                                        END;
        //  
        //                           Target=Post(PROCEDURE 3) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH BankAccRecon DO BEGIN
        //                                            // Delete statement
        //                                            IF BankAccReconLine.LinesExist(BankAccRecon) THEN
        //                                              REPEAT
        //                                                AppliedPmtEntry.FilterAppliedPmtEntry(BankAccReconLine);
        //                                                AppliedPmtEntry.DELETEALL;
        //  
        //                                                BankAccReconLine.DELETE;
        //                                                BankAccReconLine.ClearDataExchEntries;
        //                                              UNTIL BankAccReconLine.NEXT = 0;
        //  
        //                                            DELETE;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..8
        //                                                //BankAccReconLine.ClearPostExchEntries; **changes No need to clear for reference
        //                                          #10..13
        //                                        END;
        //  
        //                           Target=FinalizePost(PROCEDURE 4) }
        //      { Insertion         ;Target=CheckLinesMatchEndingBalance(PROCEDURE 1);
        //                           InsertAfter=BankAccReconLine(Variable 1001);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             BankAccLedger@1003 : Record "Bank Account Ledger Entry";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH BankAccReconLine DO BEGIN
        //                                            LinesExist(BankAccRecon);
        //                                            CALCSUMS("Statement Amount",Difference);
        //  
        //                                            IF "Statement Amount" <>
        //                                               BankAccRecon."Statement Ending Balance" - BankAccRecon."Balance Last Statement"
        //                                            THEN
        //                                              ERROR(Text001,BankAccRecon.FIELDCAPTION("Statement Ending Balance"));
        //                                          END;
        //                                          Difference := BankAccReconLine.Difference;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                          {
        //                                          #5..8
        //                                          }
        //                                          END;
        //                                          Difference := BankAccReconLine.Difference;
        //                                          {
        //                                          BankAccLedger.RESET;
        //                                          BankAccLedger.SETRANGE("Bank Account No.",BankAccRecon."Bank Account No.");
        //                                          BankAccLedger.SETRANGE("Statement Status",BankAccLedger."Statement Status"::"Bank Acc. Entry Applied");
        //                                          BankAccLedger.SETRANGE("Statement No.",BankAccRecon."Statement No.");
        //                                          BankAccLedger.SETFILTER("Statement Difference",'<>%1',0);
        //                                          IF BankAccLedger.FINDSET THEN
        //                                          REPEAT
        //                                            IF BankAccLedger."Statement Difference" <> BankAccLedger.Amount THEN
        //                                            ERROR('Statement difference %1 exist for document %2',BankAccLedger."Statement Difference",BankAccLedger."Document No.");
        //                                          UNTIL BankAccLedger.NEXT = 0;
        //                                          }
        //                                        END;
        //  
        //                           Target=CheckLinesMatchEndingBalance(PROCEDURE 1) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          BankAccLedgEntry.RESET;
        //                                          BankAccLedgEntry.SETCURRENTKEY("Bank Account No.",Open);
        //                                          BankAccLedgEntry.SETRANGE("Bank Account No.",BankAccReconLine."Bank Account No.");
        //                                          BankAccLedgEntry.SETRANGE(Open,TRUE);
        //                                          BankAccLedgEntry.SETRANGE(
        //                                            "Statement Status",BankAccLedgEntry."Statement Status"::"Bank Acc. Entry Applied");
        //                                          BankAccLedgEntry.SETRANGE("Statement No.",BankAccReconLine."Statement No.");
        //                                          BankAccLedgEntry.SETRANGE("Statement Line No.",BankAccReconLine."Statement Line No.");
        //                                          IF BankAccLedgEntry.FIND('-') THEN
        //                                            REPEAT
        //                                              AppliedAmount += BankAccLedgEntry."Remaining Amount";
        //                                          #12..31
        //                                                  CheckLedgEntry.MODIFY;
        //                                                UNTIL CheckLedgEntry.NEXT = 0;
        //                                            UNTIL BankAccLedgEntry.NEXT = 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..8
        //                                          BankAcc.GET(BankAccReconLine."Bank Account No.");
        //                                          IF BankAcc."Teller Type" <> BankAcc."Teller Type"::Agent THEN // added to take care of manual recon
        //                                          BankAccLedgEntry.SETRANGE("Statement Difference",0); //*coretec added to reconcile only reconciled items in bank ledger
        //                                          #9..34
        //                                        END;
        //  
        //                           Target=CloseBankAccLedgEntry(PROCEDURE 7) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            BankAccReconLine.TESTFIELD("Account No.");
        //                                            BankAcc.GET(BankAccReconLine."Bank Account No.");
        //                                            INIT;
        //                                            "Document Type" := "Document Type"::Payment;
        //  
        //                                            IF IsRefund(BankAccReconLine) THEN
        //                                              "Document Type" := "Document Type"::Refund;
        //  
        //                                            "Account Type" := BankAccReconLine."Account Type";
        //                                            VALIDATE("Account No.",BankAccReconLine."Account No.");
        //  
        //                                            "Posting Date" := BankAccReconLine."Transaction Date";
        //                                            Description := BankAccReconLine.Description;
        //                                            "Shortcut Dimension 1 Code" := BankAccReconLine."Shortcut Dimension 1 Code";
        //                                            "Shortcut Dimension 2 Code" := BankAccReconLine."Shortcut Dimension 2 Code";
        //                                            "Dimension Set ID" := BankAccReconLine."Dimension Set ID";
        //  
        //                                            "Document No." := BankAccReconLine."Statement No.";
        //                                            "Bal. Account Type" := "Bal. Account Type"::"Bank Account";
        //                                            "Bal. Account No." := BankAcc."No.";
        //                                          #22..45
        //                                              UNTIL NEXT = 0;
        //  
        //                                          GenJnlPostLine.RunWithCheck(GenJnlLine);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..4
        //                                          #13..18
        //                                            "Account Type" := BankAccReconLine."Account Type";
        //                                            "Account No." := BankAccReconLine."Account No.";
        //  
        //                                            IF "Account Type" = "Account Type"::Customer THEN BEGIN
        //                                              IF BankAccReconLine."Statement Amount" > 0 THEN
        //                                                "Document Type" := "Document Type"::Payment
        //                                              ELSE
        //                                                "Document Type" := "Document Type"::Refund
        //                                            END ELSE BEGIN
        //                                              IF BankAccReconLine."Statement Amount" > 0 THEN
        //                                                "Document Type" := "Document Type"::Refund
        //                                              ELSE
        //                                                "Document Type" := "Document Type"::Payment
        //                                            END;
        //  
        //                                          #19..48
        //                                        END;
        //  
        //                           Target=PostPaymentApplications(PROCEDURE 21) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH BankAcc DO BEGIN
        //                                            LOCKTABLE;
        //                                            GET(BankAccRecon."Bank Account No.");
        //                                            TESTFIELD(Blocked,FALSE);
        //                                            "Last Statement No." := BankAccRecon."Statement No.";
        //                                            "Balance Last Statement" := BankAccRecon."Balance Last Statement" + Amt;
        //                                            MODIFY;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..5
        //                                            "Previous Statement No." := BankAccRecon."Statement No.";;
        //                                            "Balance Last Statement" := BankAccRecon."Statement Ending Balance";//"Balance Last Statement" + Amt;//**Changes
        //                                            MODIFY;
        //                                          END;
        //                                        END;
        //  
        //                           Target=UpdateBank(PROCEDURE 17) }
        //      { Insertion         ;Target=TransferToBankStmt(PROCEDURE 25);
        //                           InsertAfter=BankAccReconLine(Variable 1003);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             LineNo@1004 : Integer;
        //                             PostedBankAccReconLine@1000000000 : Record "Posted Bank Acc. Recon Line2";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF BankAccReconLine.LinesExist(BankAccRecon) THEN
        //                                            REPEAT
        //                                              BankAccStmtLine.TRANSFERFIELDS(BankAccReconLine);
        //                                              BankAccStmtLine.INSERT;
        //                                              BankAccReconLine.ClearDataExchEntries;
        //                                            UNTIL BankAccReconLine.NEXT = 0;
        //  
        //                                          BankAccStmt.TRANSFERFIELDS(BankAccRecon);
        //                                          BankAccStmt.INSERT;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF BankAccReconLine.LinesExist(BankAccRecon) THEN
        //                                            REPEAT
        //                                              {
        //                                              BankAccStmtLine.TRANSFERFIELDS(BankAccReconLine);
        //                                              BankAccStmtLine.INSERT;
        //                                              //BankAccReconLine.ClearPostExchEntries; **changes No need to clear for reference
        //                                              }
        //                                              PostedBankAccReconLine.TRANSFERFIELDS(BankAccReconLine);
        //                                              PostedBankAccReconLine.INSERT;
        //                                            UNTIL BankAccReconLine.NEXT = 0;
        //                                            //**Changes Anthony to add the unreconciled bank acc. ledger entries as per reconciliation date to the statement lines as unreconciled, for future reference
        //  
        //                                            BankAccStmtLine.RESET;
        //                                            BankAccStmtLine.SETRANGE("Bank Account No.",BankAccRecon."Bank Account No.");
        //                                            BankAccStmtLine.SETRANGE("Statement No.",BankAccRecon."Statement No.");
        //                                            IF BankAccStmtLine.FINDLAST THEN
        //                                            LineNo := BankAccStmtLine."Statement Line No.";
        //  
        //                                            BankAccLedgEntry.RESET;
        //                                            BankAccLedgEntry.SETRANGE("Bank Account No.",BankAccReconLine."Bank Account No.");
        //                                            BankAccLedgEntry.SETRANGE(Open,FALSE);
        //                                            BankAccLedgEntry.SETRANGE(Reversed,FALSE);
        //                                            BankAccLedgEntry.SETRANGE("Statement Status",BankAccLedgEntry."Statement Status"::Closed);
        //                                            BankAccLedgEntry.SETRANGE("Statement No.",BankAccRecon."Statement No.");
        //                                            BankAccLedgEntry.SETFILTER("Posting Date",'<=%1',BankAccRecon."Statement Date");
        //                                            IF BankAccLedgEntry.FIND('-') THEN
        //                                              REPEAT
        //                                                LineNo += 1000;
        //                                                BankAccStmtLine.INIT;
        //                                                BankAccStmtLine."Bank Account No." := BankAccRecon."Bank Account No.";
        //                                                BankAccStmtLine."Statement No." := BankAccRecon."Statement No.";
        //                                                BankAccStmtLine."Statement Line No." := LineNo;
        //                                                BankAccStmtLine."Document No." := BankAccLedgEntry."Document No.";
        //                                                BankAccStmtLine."Transaction Date" := BankAccLedgEntry."Posting Date";
        //                                                BankAccStmtLine.Description := BankAccLedgEntry.Description;
        //                                                BankAccStmtLine."Statement Amount" := BankAccLedgEntry.Amount;
        //                                                BankAccStmtLine.Difference := BankAccLedgEntry.Amount;
        //                                                BankAccStmtLine."Applied Amount" := 0;
        //                                                BankAccStmtLine.Type := BankAccStmtLine.Type::"Bank Account Ledger Entry";
        //                                                BankAccStmtLine."Applied Entries" := 0;
        //                                                BankAccStmtLine.Reconciled := TRUE;
        //                                                BankAccStmtLine.INSERT;
        //                                              UNTIL BankAccLedgEntry.NEXT = 0;
        //  
        //                                            BankAccLedgEntry.RESET;
        //                                            BankAccLedgEntry.SETCURRENTKEY("Bank Account No.",Open);
        //                                            BankAccLedgEntry.SETRANGE("Bank Account No.",BankAccReconLine."Bank Account No.");
        //                                            BankAccLedgEntry.SETRANGE(Open,TRUE);
        //                                            BankAccLedgEntry.SETRANGE(Reversed,FALSE);
        //                                            BankAccLedgEntry.SETFILTER("Posting Date",'<=%1',BankAccRecon."Statement Date");
        //                                            IF BankAccLedgEntry.FIND('-') THEN
        //                                              REPEAT
        //                                                LineNo += 1000;
        //                                                BankAccStmtLine.INIT;
        //                                                BankAccStmtLine."Bank Account No." := BankAccRecon."Bank Account No.";
        //                                                BankAccStmtLine."Statement No." := BankAccRecon."Statement No.";
        //                                                BankAccStmtLine."Statement Line No." := LineNo;
        //                                                BankAccStmtLine."Document No." := BankAccLedgEntry."Document No.";
        //                                                BankAccStmtLine."Transaction Date" := BankAccLedgEntry."Posting Date";
        //                                                BankAccStmtLine.Description := BankAccLedgEntry.Description;
        //                                                BankAccStmtLine."Statement Amount" := BankAccLedgEntry.Amount;
        //                                                BankAccStmtLine.Difference := BankAccLedgEntry.Amount;
        //                                                BankAccStmtLine."Applied Amount" := 0;
        //                                                BankAccStmtLine.Type := BankAccStmtLine.Type::"Bank Account Ledger Entry";
        //                                                BankAccStmtLine."Applied Entries" := 0;
        //                                                BankAccStmtLine.Reconciled := FALSE;
        //                                                BankAccStmtLine.INSERT;
        //                                              UNTIL BankAccLedgEntry.NEXT = 0;
        //                                            //**end of changes
        //  
        //                                          BankAccStmt.TRANSFERFIELDS(BankAccRecon);
        //                                          //added by coretec
        //                                          IF BankAcc.GET(BankAccRecon."Bank Account No.") THEN
        //                                           BEGIN
        //                                            BankAcc.SETRANGE("Date Filter",0D,BankAccRecon."Statement Date");
        //                                            BankAcc.CALCFIELDS(BankAcc."Balance at Date");
        //                                            BankAccStmt."Cash Book Balance":=BankAcc."Balance at Date";
        //                                           END;
        //                                          //end of addtion
        //                                          BankAccStmt.INSERT;
        //                                        END;
        //  
        //                           Target=TransferToBankStmt(PROCEDURE 25) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF BankAccReconLine.LinesExist(BankAccRecon) THEN
        //                                            REPEAT
        //                                              PostedPmtReconLine.TRANSFERFIELDS(BankAccReconLine);
        //                                          #4..10
        //                                              PostedPmtReconLine."Applied Entry No." := COPYSTR(BankAccReconLine.GetAppliedToEntryNo,1,FieldLength);
        //  
        //                                              PostedPmtReconLine.INSERT;
        //                                              BankAccReconLine.ClearDataExchEntries;
        //                                            UNTIL BankAccReconLine.NEXT = 0;
        //  
        //                                          PostedPmtReconHdr.TRANSFERFIELDS(BankAccRecon);
        //                                          PostedPmtReconHdr.INSERT;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..13
        //                                              //BankAccReconLine.ClearPostExchEntries; **changes No need to clear for reference
        //                                          #15..18
        //                                        END;
        //  
        //                           Target=TransferToPostPmtAppln(PROCEDURE 5) }
        //      { Deletion          ;Target=IsRefund(PROCEDURE 6).BankAccReconLine(Parameter 1000);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1000;BankAccReconLine         ;Record       ;Subtype="Bank Acc. Reconciliation Line" }
        //                           }
        //                            }
        //      { Deletion          ;Target=IsRefund(PROCEDURE 6).ReturnValue;
        //                           ChangedElements=ReturnValueCollection
        //                           {
        //                              : Boolean;
        //                           }
        //                            }
        //      { PropertyDeletion  ;Target=IsRefund(PROCEDURE 6);
        //                           Property=Local;
        //                           OriginalValue=Yes }
        //      { PropertyModification;
        //                           Target=IsRefund(PROCEDURE 6);
        //                           Property=Name;
        //                           OriginalValue=IsRefund;
        //                           ModifiedValue=Update }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH BankAccReconLine DO
        //                                            IF ("Account Type" = "Account Type"::Customer) AND ("Statement Amount" < 0) OR
        //                                               ("Account Type" = "Account Type"::Vendor) AND ("Statement Amount" > 0)
        //                                            THEN
        //                                              EXIT(TRUE);
        //                                          EXIT(FALSE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          {
        //                                          BankAccLedgEntry.RESET;
        //                                          BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Bank Account No.",'BANK013');
        //                                          BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Posting Date",'04/18/2017..06/03/2018');
        //                                          IF BankAccLedgEntry.FIND('-') THEN BEGIN
        //                                              REPEAT
        //                                                  //MESSAGE('%1',BankAccLedgEntry.COUNT);
        //                                                  BankAccLedgEntry.Open:=FALSE;
        //                                                  BankAccLedgEntry.MODIFY;
        //                                              UNTIL BankAccLedgEntry.NEXT = 0;
        //                                              MESSAGE('done');
        //                                          END;
        //                                          }
        //  
        //  
        //                                          {
        //                                          //BankAccLedgEntry.RESET;
        //                                          //BankAccLedgEntry.SETFILTER("Entry No.",'%1|%2',3067229,3115523);
        //                                          //BankAccLedgEntry.SETFILTER("Entry No.",'%1|%2|%3|%4|%5|%6|%7',173527,173525,186487,1279396,1279390,1349668,1349662);
        //                                          //BankAccLedgEntry.SETFILTER("Entry No.",'%1|%2',377431,3761194);
        //                                          //BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Bank Account No.",'BNK00010');
        //                                          //BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Posting Date",'03/07/2015..31/12/2017');
        //  
        //  
        //                                          BankAccLedgEntry.FIND('-');
        //                                          REPEAT
        //                                              //MESSAGE('%1',BankAccLedgEntry.COUNT);
        //                                              BankAccLedgEntry.Open:=TRUE;
        //                                              BankAccLedgEntry.MODIFY;
        //                                          UNTIL BankAccLedgEntry.NEXT = 0;
        //                                           MESSAGE('done');
        //                                           }
        //  
        //  
        //                                          {
        //                                          //remaining amount to be same as statement difference
        //  
        //                                          BankAccLedgEntry.RESET;
        //                                          BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Bank Account No.",'BNK00010');
        //                                          //BankAccLedgEntry.SETFILTER("Entry No.",'%1|%2',730201,420506920);
        //                                          BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Posting Date",'01/01/2018..07/05/2018');
        //                                          IF BankAccLedgEntry.FIND('-') THEN BEGIN
        //                                              REPEAT
        //                                                  //BankAccLedgEntry."Statement Difference":=BankAccLedgEntry."Remaining Amount";
        //                                                  BankAccLedgEntry."Statement Difference":=BankAccLedgEntry."Remaining Amount";
        //                                                  BankAccLedgEntry.MODIFY;
        //                                              UNTIL BankAccLedgEntry.NEXT = 0;
        //                                              MESSAGE('done');
        //                                          END;
        //                                          }
        //  
        //                                          {
        //                                           // STATEMENT STATUS FROM CLOSED TO OPEN
        //  
        //                                          BankAccLedgEntry.RESET;
        //                                          BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Bank Account No.",'BANK026');
        //                                          //BankAccLedgEntry.SETFILTER("Entry No.",'%1|%2',730201,420506920);
        //                                          BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Posting Date",'27/07/2015..25/04/2018');
        //                                          IF BankAccLedgEntry.FIND('-') THEN BEGIN
        //                                              REPEAT
        //                                                  BankAccLedgEntry."Statement Status":=BankAccLedgEntry."Statement Status"::Open;
        //                                                  BankAccLedgEntry.MODIFY;
        //                                              UNTIL BankAccLedgEntry.NEXT = 0;
        //                                              MESSAGE('done');
        //                                          END;
        //                                           }
        //  
        //                                          {
        //                                          //Done by Tony
        //                                          BankAccLedgEntry.RESET;
        //                                          BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Bank Account No.",'BANK026');
        //                                          BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Posting Date",'12/31/2017');
        //                                          //BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Entry No.",'%1|%2|%3',2176609,2176610,123654);
        //                                          //BankAccLedgEntry.SETFILTER(BankAccLedgEntry."Entry No.",'%1',730201);
        //                                          IF BankAccLedgEntry.FIND('-') THEN BEGIN
        //                                              REPEAT
        //                                                 // BankAccLedgEntry."Statement Status":=BankAccLedgEntry."Statement Status"::Open;
        //                                                 // BankAccLedgEntry."Statement No.":='0';
        //                                                 // BankAccLedgEntry."Statement Line No.":=0;
        //                                                 // BankAccLedgEntry."Remaining Amount":=BankAccLedgEntry.Amount;
        //                                                  // BankAccLedgEntry."Statement Difference":=BankAccLedgEntry.Amount;
        //                                                 // BankAccLedgEntry."Remaining Amount":=0;
        //                                                 // BankAccLedgEntry."Statement Difference":=0;
        //                                                 // BankAccLedgEntry."Statement Status":=BankAccLedgEntry."Statement Status"::Closed;
        //                                                  BankAccLedgEntry.Open:=FALSE;
        //                                                  BankAccLedgEntry.MODIFY;
        //                                              UNTIL BankAccLedgEntry.NEXT = 0;
        //                                              MESSAGE('done');
        //                                          END;
        //                                           }
        //                                        END;
        //  
        //                           Target=IsRefund(PROCEDURE 6) }
        //      { Insertion         ;InsertAfter=ApplyVendLedgEntry(PROCEDURE 14);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             PROCEDURE CheckBankRecIsComplete@1000000000(Rec@1000000000 : Record "Bank Acc. Reconciliation");
        //                             VAR
        //                               BankAccountBalanceasperCashBook@1000000001 : Decimal;
        //                               BankAccountLedgerEntry2@1000000002 : Record "Bank Account Ledger Entry";
        //                               BankAccReconciliationLine@1000000003 : Record "Bank Acc. Reconciliation Line";
        //                               BankAccReconciliationLine2@1000000004 : Record "Bank Acc. Reconciliation Line";
        //                               Bank@1000000005 : Record "Bank Account";
        //                               UnpresentedChequesTotal@1000000006 : Decimal;
        //                               UncreditedBanking@1000000007 : Decimal;
        //                               DifferencesBW@1000000008 : Decimal;
        //                               DifferencesInBankTotal@1000000009 : Decimal;
        //                               BankRecPresented@1000000010 : Record "Bank Acc. Reconciliation Line";
        //                               TotalDifference@1000000011 : Decimal;
        //                               BankRecUnPresented@1000000012 : Record "Bank Acc. Reconciliation Line";
        //                               TotalUnPresented@1000000013 : Decimal;
        //                               BankStatementLine@1000000014 : Record "Bank Acc. Reconciliation Line";
        //                               RecCashBkBal@1000000015 : Decimal;
        //                               BankStatBalance@1000000016 : Decimal;
        //                             BEGIN
        //                               {
        //                               BankAccountLedgerEntry2.RESET;
        //                               BankAccountLedgerEntry2.SETRANGE("Bank Account No.",Rec."Bank Account No.");
        //                               BankAccountLedgerEntry2.SETRANGE(Open,TRUE);
        //                               BankAccountLedgerEntry2.SETRANGE(Reversed,FALSE);
        //                               BankAccountLedgerEntry2.SETFILTER("Posting Date",'<=%1',Rec."Statement Date");
        //                               BankAccountLedgerEntry2.SETFILTER("Statement Difference",'<>%1',0);
        //                               IF BankAccountLedgerEntry2.FIND('-') THEN REPEAT
        //                               IF BankAccountLedgerEntry2."Statement Difference"<0 THEN
        //                                 UnpresentedChequesTotal:=UnpresentedChequesTotal+BankAccountLedgerEntry2."Statement Difference"
        //                               ELSE IF BankAccountLedgerEntry2."Statement Difference">0 THEN
        //                                 UncreditedBanking:=UncreditedBanking+BankAccountLedgerEntry2."Statement Difference";
        //                               UNTIL BankAccountLedgerEntry2.NEXT=0;
        //  
        //                               DifferencesInBankTotal := 0;
        //                               BankAccReconciliationLine2.RESET;
        //                               BankAccReconciliationLine2.SETRANGE(BankAccReconciliationLine2."Bank Account No.",Rec."Bank Account No.");
        //                               BankAccReconciliationLine2.SETRANGE(BankAccReconciliationLine2."Statement No.",Rec."Statement No.");
        //                               BankAccReconciliationLine2.SETFILTER("Statement Amount",'<>%1',0);
        //                               BankAccReconciliationLine2.SETRANGE(Suggested,FALSE);
        //                               BankAccReconciliationLine2.SETRANGE(Reconciled,FALSE);
        //                               IF BankAccReconciliationLine2.FINDSET THEN
        //                               BEGIN
        //                                 BankAccReconciliationLine2.CALCSUMS("Statement Amount");
        //                                 DifferencesInBankTotal := BankAccReconciliationLine2."Statement Amount";
        //                               END;
        //  
        //                               IF BankAcc.GET(Rec."Bank Account No.")THEN;
        //                               IF BankAcc."Reconciliation Type" = BankAcc."Reconciliation Type"::Manual THEN BEGIN
        //                               UnpresentedChequesTotal := 0;
        //                               BankAccReconciliationLine2.RESET;
        //                               BankAccReconciliationLine2.SETRANGE(BankAccReconciliationLine2."Bank Account No.",Rec."Bank Account No.");
        //                               BankAccReconciliationLine2.SETRANGE(BankAccReconciliationLine2."Statement No.",Rec."Statement No.");
        //                               BankAccReconciliationLine2.SETFILTER("Statement Amount",'<%1',0);
        //                               BankAccReconciliationLine2.SETRANGE(Suggested,TRUE);
        //                               BankAccReconciliationLine2.SETRANGE(Reconciled,FALSE);
        //                               IF BankAccReconciliationLine2.FINDSET THEN
        //                               BEGIN
        //                                 BankAccReconciliationLine2.CALCSUMS("Statement Amount");
        //                                 UnpresentedChequesTotal := BankAccReconciliationLine2."Statement Amount";
        //                               END;
        //  
        //                               UncreditedBanking := 0;
        //                               BankAccReconciliationLine2.RESET;
        //                               BankAccReconciliationLine2.SETRANGE(BankAccReconciliationLine2."Bank Account No.",Rec."Bank Account No.");
        //                               BankAccReconciliationLine2.SETRANGE(BankAccReconciliationLine2."Statement No.",Rec."Statement No.");
        //                               BankAccReconciliationLine2.SETFILTER("Statement Amount",'>%1',0);
        //                               BankAccReconciliationLine2.SETRANGE(Suggested,TRUE);
        //                               BankAccReconciliationLine2.SETRANGE(Reconciled,FALSE);
        //                               IF BankAccReconciliationLine2.FINDSET THEN
        //                               BEGIN
        //                                 BankAccReconciliationLine2.CALCSUMS("Statement Amount");
        //                                 UncreditedBanking := BankAccReconciliationLine2."Statement Amount";
        //                               END;
        //                               END;
        //  
        //                               Bank.RESET;
        //                               Bank.SETRANGE(Bank."No.",Rec."Bank Account No.");
        //                               IF Bank.FIND('-') THEN BEGIN
        //                                 Bank.SETRANGE(Bank."Date Filter",0D,Rec."Statement Date");
        //                                 Bank.CALCFIELDS(Bank."Net Change");
        //                                 BankAccountBalanceasperCashBook:=Bank."Net Change";
        //                               END;
        //  
        //                               //MESSAGE('%1+%2-%3+%4-%5 <>%6',BankAccountBalanceasperCashBook,(UnpresentedChequesTotal*-1),UncreditedBanking,TotalDifference,DifferencesBW
        //                               //,Rec."Statement Ending Balance");
        //                               //MESSAGE('%1 vs %2',(BankAccountBalanceasperCashBook + UnpresentedChequesTotal - UncreditedBanking + DifferencesInBankTotal),Rec."Statement Ending Balance");
        //                               //IF (BankAccountBalanceasperCashBook + UnpresentedChequesTotal - UncreditedBanking + DifferencesInBankTotal)
        //                               //  <> Rec."Statement Ending Balance" THEN ERROR(BankRecIncompleteTxt);
        //                               ERROR('%1 vs %2',(BankAccountBalanceasperCashBook+(UnpresentedChequesTotal*-1)-UncreditedBanking+DifferencesInBankTotal),Rec."Statement Ending Balance");
        //                               IF (BankAccountBalanceasperCashBook+(UnpresentedChequesTotal*-1)-UncreditedBanking+DifferencesInBankTotal)
        //                                   <> Rec."Statement Ending Balance" THEN ERROR(BankRecIncompleteTxt);
        //                               }
        //  
        //                               //New validation
        //                               IF BankAcc.GET(Rec."Bank Account No.") THEN
        //                               BEGIN
        //                                   BankAcc.SETRANGE(BankAcc."Date Filter",0D,Rec."Statement Date");
        //                                   BankAcc.CALCFIELDS(BankAcc."Balance at Date");
        //                                   CashBkBal:=BankAcc."Balance at Date";
        //                               END;
        //  
        //                               BankRecUnPresented.RESET;
        //                               BankRecUnPresented.SETRANGE(BankRecUnPresented."Bank Account No.",Rec."Bank Account No.");
        //                               BankRecUnPresented.SETRANGE(BankRecUnPresented."Statement No.",Rec."Statement No.");
        //                               BankRecUnPresented.SETRANGE(BankRecUnPresented.Reconciled,FALSE);
        //                               IF BankRecUnPresented.FIND('-') THEN
        //                               BEGIN
        //                                   REPEAT
        //                                       TotalUnPresented:=TotalUnPresented+BankRecUnPresented."Statement Amount";
        //                                   UNTIL BankRecUnPresented.NEXT=0;
        //                               END;
        //                               //ERROR('%1 vs %2',TotalUnPresented,(CashBkBal-Rec."Statement Ending Balance"));
        //                               IF BankAcc."Teller Type" = BankAcc."Teller Type"::Agent THEN BEGIN
        //                                 IF (TotalUnPresented) <> (CashBkBal-Rec."Statement Ending Balance") THEN ERROR(BankRecIncompleteTxt);
        //                               END
        //                               ELSE IF BankAcc."Teller Type" = BankAcc."Teller Type"::Cashier THEN
        //                               BEGIN
        //                               BankAccountBalanceasperCashBook:=0;
        //                               UnpresentedChequesTotal:=0;
        //                               UncreditedBanking:=0;
        //  
        //  
        //                               BankRecPresented.RESET;
        //                               BankRecPresented.SETRANGE(BankRecPresented."Bank Account No.",Rec."Bank Account No.");
        //                               BankRecPresented.SETRANGE(BankRecPresented."Statement No.",Rec."Statement No.");
        //                               //BankRecPresented.SETRANGE(BankRecPresented.Reconciled,TRUE);
        //                               IF BankRecPresented.FIND('-') THEN
        //                               REPEAT
        //                               TotalDifference:=TotalDifference+BankRecPresented.Difference;
        //                               UNTIL BankRecPresented.NEXT=0;
        //  
        //                               Bank.RESET;
        //                               Bank.SETRANGE(Bank."No.",Rec."Bank Account No.");
        //                               IF Bank.FIND('-') THEN BEGIN
        //                                 Bank.SETRANGE(Bank."Date Filter",0D,Rec."Statement Date");
        //                                 Bank.CALCFIELDS(Bank."Net Change");
        //                                 BankAccountBalanceasperCashBook:=Bank."Net Change";
        //  
        //                                 BankStatementLine.RESET;
        //                                 BankStatementLine.SETRANGE(BankStatementLine."Bank Account No.",Bank."No.");
        //                                 BankStatementLine.SETRANGE(BankStatementLine."Statement No.",Rec."Statement No.");
        //                               //BankStatementLine.SETRANGE(BankStatementLine.Reconciled,FALSE);
        //                                 IF BankStatementLine.FIND('-') THEN REPEAT
        //                                   RecCashBkBal += BankStatementLine."Applied Amount";
        //                                 UNTIL BankStatementLine.NEXT=0;
        //  
        //                                 BankAccountLedgerEntry2.RESET;
        //                                 BankAccountLedgerEntry2.SETRANGE("Bank Account No.",Bank."No.");
        //                                 BankAccountLedgerEntry2.SETRANGE(Open,TRUE);
        //                                 BankAccountLedgerEntry2.SETRANGE(Reversed,FALSE);
        //                                 BankAccountLedgerEntry2.SETFILTER("Posting Date",'<=%1',Rec."Statement Date");
        //                                 BankAccountLedgerEntry2.SETFILTER("Statement Difference",'<>%1',0);
        //                                 IF BankAccountLedgerEntry2.FIND('-') THEN REPEAT
        //                                   IF BankAccountLedgerEntry2."Statement Difference"<0 THEN
        //                                    UnpresentedChequesTotal:=UnpresentedChequesTotal+BankAccountLedgerEntry2."Statement Difference"
        //                                   ELSE IF BankAccountLedgerEntry2."Statement Difference">0 THEN
        //                                    UncreditedBanking:=UncreditedBanking+BankAccountLedgerEntry2."Statement Difference";
        //                                 UNTIL BankAccountLedgerEntry2.NEXT=0;
        //  
        //                                  UnpresentedChequesTotal:=UnpresentedChequesTotal*-1;
        //  
        //                                BankStatBalance:=Rec."Statement Ending Balance";
        //  
        //                               DifferencesBW := 0;
        //                               DifferencesInBankTotal := 0;
        //                               BankAccReconciliationLine2.RESET;
        //                               BankAccReconciliationLine2.SETRANGE(BankAccReconciliationLine2."Bank Account No.",Rec."Bank Account No.");
        //                               BankAccReconciliationLine2.SETRANGE(BankAccReconciliationLine2."Statement No.",Rec."Statement No.");
        //                               BankAccReconciliationLine2.SETFILTER(Difference,'<>%1',0);
        //                               IF BankAccReconciliationLine2.FINDSET THEN
        //                               BEGIN
        //                                 BankAccReconciliationLine2.CALCSUMS(Difference);
        //                                 DifferencesInBankTotal := BankAccReconciliationLine2.Difference;
        //                               END;
        //  
        //                               //kenpipe autorecon aziz<>mod
        //                               IF ((BankAccountBalanceasperCashBook + UnpresentedChequesTotal - UncreditedBanking) + TotalDifference - DifferencesBW <> Rec."Statement Ending Balance" ) THEN
        //                                ERROR('Reconciliation is incomplete please go through it again');
        //                               END;
        //                               END
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=Difference(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             BankRecIncompleteTxt@1000000000 : TextConst 'ENU=Reconciliation is incomplete please go through it again';
        //                             UserSetup@1000000001 : Record "User Setup";
        //                             CashBkBal@1000000002 : Decimal;
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.46773;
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
