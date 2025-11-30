#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532070 "Gen. Jnl.-Post Line12"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Gen. Jnl.-Post Line"(Codeunit 12)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=09072022D;
        //      Time=132221T;
        //      Modified=Yes;
        //      Version List=NAVW19.00 FundsV1.1;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Gen. Jnl.-Post Line"(Codeunit 12);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GetGLSourceCode;
        //  
        //                                          WITH GenJnlLine DO BEGIN
        //                                          #4..39
        //                                                 (NOT "System-Created Entry") AND
        //                                                 ("Account Type" IN
        //                                                  ["Account Type"::Customer,
        //                                                   "Account Type"::Vendor,
        //                                                   "Account Type"::"Fixed Asset"])
        //                                              THEN BEGIN
        //                                          #46..58
        //  
        //                                            IF "Account No." <> '' THEN
        //                                              IF "Account Type" IN
        //                                                 ["Account Type"::"G/L Account","Account Type"::Customer,"Account Type"::Vendor,"Account Type"::"Bank Account"]
        //                                              THEN
        //                                                IF ("Deferral Code" <> '') AND ("Source Code" = GLSourceCode) THEN BEGIN
        //                                                  // Once posting has completed, move the deferral schedule over to Posted Deferral Schedule
        //                                          #66..69
        //  
        //                                            FinishPosting;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..42
        //                                                  "Account Type"::Savings,
        //                                                  "Account Type"::Credit,
        //                                          #43..61
        //                                                 ["Account Type"::"G/L Account","Account Type"::Customer,"Account Type"::Savings,"Account Type"::Credit,"Account Type"::Vendor,"Account Type"::"Bank Account"]
        //                                          #63..72
        //                                        END;
        //  
        //                           Target=Code(PROCEDURE 9) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO
        //                                            CASE "Account Type" OF
        //                                              "Account Type"::"G/L Account":
        //                                          #4..11
        //                                                PostFixedAsset(GenJnlLine);
        //                                              "Account Type"::"IC Partner":
        //                                                PostICPartner(GenJnlLine);
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..14
        //                                              //Bett
        //                                              "Account Type"::Savings:
        //                                               PostSavings(GenJnlLine,Balancing);
        //                                              "Account Type"::Credit:
        //                                              PostCredit(GenJnlLine,Balancing);
        //                                              //Bett
        //                                            END;
        //                                        END;
        //  
        //                           Target=PostGenJnlLine(PROCEDURE 47) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            IF "Currency Code" = '' THEN BEGIN
        //                                              Currency.InitRoundingPrecision;
        //                                              "Amount (LCY)" := Amount;
        //                                              "VAT Amount (LCY)" := "VAT Amount";
        //                                              "VAT Base Amount (LCY)" := "VAT Base Amount";
        //                                            END ELSE BEGIN
        //                                              Currency.GET("Currency Code");
        //                                              Currency.TESTFIELD("Amount Rounding Precision");
        //                                          #10..25
        //                                            END;
        //                                            EXIT(Currency."Amount Rounding Precision");
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..5
        //                                              IF "Deferral Code" = '' THEN
        //                                                "VAT Base Amount (LCY)" := "VAT Base Amount";
        //                                          #7..28
        //                                        END;
        //  
        //                           Target=InitAmounts(PROCEDURE 186) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            // Post VAT
        //                                            // VAT for VAT entry
        //                                          #4..131
        //                                                  CASE VATPostingSetup."VAT Calculation Type" OF
        //                                                    VATPostingSetup."VAT Calculation Type"::"Normal VAT",
        //                                                    VATPostingSetup."VAT Calculation Type"::"Full VAT":
        //                                                      CreateGLEntry(GenJnlLine,VATPostingSetup.GetPurchAccount(UnrealizedVAT),
        //                                                        GLEntryVATAmount,SrcCurrGLEntryVATAmt,TRUE);
        //                                                    VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT":
        //                                                      BEGIN
        //                                                        CreateGLEntry(GenJnlLine,VATPostingSetup.GetPurchAccount(UnrealizedVAT),
        //                                          #140..164
        //                                                  END;
        //                                              END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..134
        //                                                      IF NOT VATPostingSetup."Post To Expense Account" THEN
        //                                                        CreateGLEntry(GenJnlLine,VATPostingSetup.GetPurchAccount(UnrealizedVAT),
        //                                                        GLEntryVATAmount,SrcCurrGLEntryVATAmt,TRUE)      //**changes to have VAT post to expense account
        //                                                      ELSE
        //                                                        CreateGLEntry(GenJnlLine,GenJnlLine."Account No.",
        //                                                          GLEntryVATAmount,SrcCurrGLEntryVATAmt,TRUE);
        //                                          #137..167
        //                                        END;
        //  
        //                           Target=InsertVAT(PROCEDURE 30) }
        //      { Insertion         ;Target=PostBankAcc(PROCEDURE 14);
        //                           InsertAfter=BankAccPostingGr(Variable 1001);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             BA@1008 : Record "Bank Account";
        //                             Bal@1007 : Decimal;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            BankAcc.GET("Account No.");
        //                                            BankAcc.TESTFIELD(Blocked,FALSE);
        //                                          #4..9
        //                                            BankAcc.TESTFIELD("Bank Acc. Posting Group");
        //                                            BankAccPostingGr.GET(BankAcc."Bank Acc. Posting Group");
        //  
        //                                            BankAccLedgEntry.LOCKTABLE;
        //  
        //                                            InitBankAccLedgEntry(GenJnlLine,BankAccLedgEntry);
        //  
        //                                            BankAccLedgEntry."Bank Acc. Posting Group" := BankAcc."Bank Acc. Posting Group";
        //                                            BankAccLedgEntry."Currency Code" := BankAcc."Currency Code";
        //                                            IF BankAcc."Currency Code" <> '' THEN
        //                                              BankAccLedgEntry.Amount := Amount
        //                                          #21..91
        //                                            DeferralPosting("Deferral Code","Source Code",BankAccPostingGr."G/L Bank Account No.",GenJnlLine,Balancing);
        //                                            OnMoveGenJournalLine(BankAccLedgEntry.RECORDID);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          //AIM:Prevent ppl from posting on different dates and posting transactions that will result in negative balances
        //                                          BA.RESET;
        //                                          IF BA.GET(GenJnlLine."Account No."  )OR BA.GET(GenJnlLine."Bal. Account No."  )   THEN
        //                                            BEGIN
        //                                              IF BA."Bank Type"=BA."Bank Type"::Cash THEN
        //                                                BEGIN
        //                                                  //GenJnlLine.TESTFIELD(GenJnlLine."Posting Date",WORKDATE);
        //                                                  BA.CALCFIELDS(BA.Balance );
        //                                                  Bal:=BA.Balance ;
        //                                                  //MESSAGE(FORMAT(Bal));
        //                                                    IF GenJnlLine.Amount<0 THEN
        //                                                    BEGIN
        //                                                      IF (Bal-ABS(GenJnlLine.Amount ))<0 THEN
        //                                                        BEGIN
        //                                                          ERROR('The transaction will result in a negative balance in a cash account.');
        //                                                        END;
        //                                                    END;
        //                                                END;
        //                                            END;
        //                                          //end of addition
        //  
        //                                          #1..12
        //                                           //This is to stop double posting of documents
        //                                           BankAccLedgEntry.SETCURRENTKEY("Bank Account No.","Document No.");
        //                                           BankAccLedgEntry.SETRANGE("Bank Account No.","Account No.");
        //                                            BankAccLedgEntry.SETRANGE("Document No.","Document No.");
        //                                            IF BankAccLedgEntry.FINDFIRST THEN
        //                                             //ERROR(DocExistsBankErr,"Document No.");
        //                                             //
        //  
        //                                          #13..17
        //                                            //Added for Central DB
        //                                            BankAccLedgEntry."Bank Type":=BankAcc."Bank Type";
        //                                          #18..94
        //                                        END;
        //  
        //                           Target=PostBankAcc(PROCEDURE 14) }
        //      { Insertion         ;Target=PostFixedAsset(PROCEDURE 29);
        //                           InsertAfter=VATPostingSetup(Variable 1012);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             GLReg@1014 : Record "G/L Register";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            InitGLEntry(GenJnlLine,GLEntry,'',"Amount (LCY)","Source Currency Amount",TRUE,"System-Created Entry");
        //                                            GLEntry."Gen. Posting Type" := "Gen. Posting Type";
        //                                            GLEntry."Bal. Account Type" := "Bal. Account Type";
        //                                            GLEntry."Bal. Account No." := "Bal. Account No.";
        //                                            InitVAT(GenJnlLine,GLEntry,VATPostingSetup);
        //                                            GLEntry2 := GLEntry;
        //                                            FAJnlPostLine.GenJnlPostLine(
        //                                              GenJnlLine,GLEntry2.Amount,GLEntry2."VAT Amount",NextTransactionNo,NextEntryNo,GLReg."No.");
        //                                            ShortcutDim1Code := "Shortcut Dimension 1 Code";
        //                                            ShortcutDim2Code := "Shortcut Dimension 2 Code";
        //                                            DimensionSetID := "Dimension Set ID";
        //                                          #13..53
        //                                          GenJnlLine."Dimension Set ID" := DimensionSetID;
        //                                          GenJnlLine.Correction := Correction2;
        //                                          GLEntry := GLEntry2;
        //                                          TempGLEntryBuf."Entry No." := GLEntry."Entry No."; // Used later in InsertVAT(): GLEntryVATEntryLink.InsertLink(TempGLEntryBuf."Entry No.",VATEntry."Entry No.")
        //                                          PostVAT(GenJnlLine,GLEntry,VATPostingSetup);
        //  
        //                                          FAJnlPostLine.UpdateRegNo(GLReg."No.");
        //                                          GenJnlLine.OnMoveGenJournalLine(GLEntry.RECORDID);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..8
        //                                              GenJnlLine,GLEntry2.Amount,GLEntry2."VAT Amount",NextTransactionNo,NextEntryNo);
        //                                          #10..56
        //                                          PostVAT(GenJnlLine,GLEntry,VATPostingSetup);
        //  
        //                                          GetGLReg(GLReg);
        //                                          FAJnlPostLine.UpdateRegNo(GLReg."No.");
        //                                          GenJnlLine.OnMoveGenJournalLine(GLEntry.RECORDID);
        //                                        END;
        //  
        //                           Target=PostFixedAsset(PROCEDURE 29) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF TempGLEntryBuf.FINDSET THEN BEGIN
        //                                            REPEAT
        //                                              GlobalGLEntry := TempGLEntryBuf;
        //                                          #4..10
        //                                              OnAfterInsertGlobalGLEntry(GlobalGLEntry);
        //                                            UNTIL TempGLEntryBuf.NEXT = 0;
        //  
        //                                            GLReg."To VAT Entry No." := NextVATEntryNo - 1;
        //                                            IF GLReg."To Entry No." = 0 THEN BEGIN
        //                                              GLReg."To Entry No." := GlobalGLEntry."Entry No.";
        //                                              GLReg.INSERT;
        //                                            END ELSE BEGIN
        //                                              GLReg."To Entry No." := GlobalGLEntry."Entry No.";
        //                                              GLReg.MODIFY;
        //                                            END;
        //                                          END;
        //                                          GlobalGLEntry.CONSISTENT(
        //                                          #24..28
        //                                              TransferGlEntriesToCA.GetGLEntries;
        //  
        //                                          FirstEntryNo := 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..13
        //                                            IF NOT GenJnlPostPreview.IsStarted THEN BEGIN
        //                                              GLReg."To VAT Entry No." := NextVATEntryNo - 1;
        //                                              IF GLReg."To Entry No." = 0 THEN BEGIN
        //                                                GLReg."To Entry No." := GlobalGLEntry."Entry No.";
        //                                                GLReg.INSERT;
        //                                              END ELSE BEGIN
        //                                                GLReg."To Entry No." := GlobalGLEntry."Entry No.";
        //                                                GLReg.MODIFY;
        //                                              END;
        //                                          #21..31
        //                                        END;
        //  
        //                           Target=FinishPosting(PROCEDURE 25) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF (DtldCVLedgEntryBuf."Amount (LCY)" = 0) AND
        //                                             (DtldCVLedgEntryBuf."VAT Amount (LCY)" = 0) AND
        //                                             ((AddCurrencyCode = '') OR (DtldCVLedgEntryBuf."Additional-Currency Amount" = 0))
        //                                          THEN
        //                                            EXIT;
        //  
        //                                          AccNo := GetDtldCustLedgEntryAccNo(GenJnlLine,DtldCVLedgEntryBuf,CustPostingGr,OriginalTransactionNo,TRUE);
        //                                          DtldCVLedgEntryBuf."Gen. Posting Type" := DtldCVLedgEntryBuf."Gen. Posting Type"::Sale;
        //                                          PostDtldCVLedgEntry(GenJnlLine,DtldCVLedgEntryBuf,AccNo,AdjAmount,TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF (DtldCVLedgEntryBuf."Amount (LCY)" = 0) AND
        //                                          #3..7
        //                                          PostDtldCVLedgEntry(GenJnlLine,DtldCVLedgEntryBuf,AccNo,AdjAmount,TRUE);
        //                                        END;
        //  
        //                           Target=PostDtldCustLedgEntryUnapply(PROCEDURE 114) }
        //      { Insertion         ;Target=GetDtldCustLedgEntryAccNo(PROCEDURE 147);
        //                           InsertAfter=AmountCondition(Variable 1002);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             VATAmountCondition@1011 : Boolean;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH DtldCVLedgEntryBuf DO BEGIN
        //                                            AmountCondition := IsDebitAmount(DtldCVLedgEntryBuf,Unapply);
        //                                            CASE "Entry Type" OF
        //                                              "Entry Type"::"Initial Entry":
        //                                                ;
        //                                          #6..19
        //                                                BEGIN
        //                                                  TESTFIELD("Gen. Prod. Posting Group");
        //                                                  GenPostingSetup.GET("Gen. Bus. Posting Group","Gen. Prod. Posting Group");
        //                                                  EXIT(GenPostingSetup.GetSalesPmtDiscountAccount(AmountCondition));
        //                                                END;
        //                                              "Entry Type"::"Appln. Rounding":
        //                                                EXIT(CustPostingGr.GetApplRoundingAccount(AmountCondition));
        //                                          #27..45
        //                                                  GenPostingSetup.GET("Gen. Bus. Posting Group","Gen. Prod. Posting Group");
        //                                                  CASE GLSetup."Payment Tolerance Posting" OF
        //                                                    GLSetup."Payment Tolerance Posting"::"Payment Tolerance Accounts":
        //                                                      EXIT(GenPostingSetup.GetSalesPmtToleranceAccount(AmountCondition));
        //                                                    GLSetup."Payment Tolerance Posting"::"Payment Discount Accounts":
        //                                                      EXIT(GenPostingSetup.GetSalesPmtDiscountAccount(AmountCondition));
        //                                                  END;
        //                                                END;
        //                                              "Entry Type"::"Payment Discount Tolerance (VAT Excl.)":
        //                                                BEGIN
        //                                                  GenPostingSetup.GET("Gen. Bus. Posting Group","Gen. Prod. Posting Group");
        //                                                  CASE GLSetup."Pmt. Disc. Tolerance Posting" OF
        //                                                    GLSetup."Pmt. Disc. Tolerance Posting"::"Payment Tolerance Accounts":
        //                                                      EXIT(GenPostingSetup.GetSalesPmtToleranceAccount(AmountCondition));
        //                                                    GLSetup."Pmt. Disc. Tolerance Posting"::"Payment Discount Accounts":
        //                                                      EXIT(GenPostingSetup.GetSalesPmtDiscountAccount(AmountCondition));
        //                                                  END;
        //                                                END;
        //                                              "Entry Type"::"Payment Discount (VAT Adjustment)",
        //                                          #65..69
        //                                                FIELDERROR("Entry Type");
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          WITH DtldCVLedgEntryBuf DO BEGIN
        //                                            IF Unapply THEN BEGIN
        //                                              AmountCondition := "Amount (LCY)" > 0;
        //                                              VATAmountCondition := "VAT Amount (LCY)" > 0;
        //                                            END ELSE BEGIN
        //                                              AmountCondition := "Amount (LCY)" <= 0;
        //                                              VATAmountCondition := "VAT Amount (LCY)" <= 0;
        //                                            END;
        //                                          #3..22
        //                                                  EXIT(GenPostingSetup.GetSalesPmtDiscountAccount(AmountCondition AND VATAmountCondition));
        //                                          #24..48
        //                                                      EXIT(GenPostingSetup.GetSalesPmtToleranceAccount(AmountCondition AND VATAmountCondition));
        //                                                    GLSetup."Payment Tolerance Posting"::"Payment Discount Accounts":
        //                                                      EXIT(GenPostingSetup.GetSalesPmtDiscountAccount(AmountCondition AND VATAmountCondition));
        //                                          #52..58
        //                                                      EXIT(GenPostingSetup.GetSalesPmtToleranceAccount(AmountCondition AND VATAmountCondition));
        //                                                    GLSetup."Pmt. Disc. Tolerance Posting"::"Payment Discount Accounts":
        //                                                      EXIT(GenPostingSetup.GetSalesPmtDiscountAccount(AmountCondition AND VATAmountCondition));
        //                                          #62..72
        //                                        END;
        //  
        //                           Target=GetDtldCustLedgEntryAccNo(PROCEDURE 147) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF (DtldCVLedgEntryBuf."Amount (LCY)" = 0) AND
        //                                             (DtldCVLedgEntryBuf."VAT Amount (LCY)" = 0) AND
        //                                             ((AddCurrencyCode = '') OR (DtldCVLedgEntryBuf."Additional-Currency Amount" = 0))
        //                                          THEN
        //                                            EXIT;
        //  
        //                                          AccNo := GetDtldVendLedgEntryAccNo(GenJnlLine,DtldCVLedgEntryBuf,VendPostingGr,OriginalTransactionNo,TRUE);
        //                                          DtldCVLedgEntryBuf."Gen. Posting Type" := DtldCVLedgEntryBuf."Gen. Posting Type"::Purchase;
        //                                          PostDtldCVLedgEntry(GenJnlLine,DtldCVLedgEntryBuf,AccNo,AdjAmount,TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF (DtldCVLedgEntryBuf."Amount (LCY)" = 0) AND
        //                                          #3..7
        //                                          PostDtldCVLedgEntry(GenJnlLine,DtldCVLedgEntryBuf,AccNo,AdjAmount,TRUE);
        //                                        END;
        //  
        //                           Target=PostDtldVendLedgEntryUnapply(PROCEDURE 69) }
        //      { Insertion         ;Target=GetDtldVendLedgEntryAccNo(PROCEDURE 56);
        //                           InsertAfter=AmountCondition(Variable 1004);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             VATAmountCondition@1005 : Boolean;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH DtldCVLedgEntryBuf DO BEGIN
        //                                            AmountCondition := IsDebitAmount(DtldCVLedgEntryBuf,Unapply);
        //                                            CASE "Entry Type" OF
        //                                              "Entry Type"::"Initial Entry":
        //                                                ;
        //                                          #6..18
        //                                              "Entry Type"::"Payment Discount (VAT Excl.)":
        //                                                BEGIN
        //                                                  GenPostingSetup.GET("Gen. Bus. Posting Group","Gen. Prod. Posting Group");
        //                                                  EXIT(GenPostingSetup.GetPurchPmtDiscountAccount(AmountCondition));
        //                                                END;
        //                                              "Entry Type"::"Appln. Rounding":
        //                                                EXIT(VendPostingGr.GetApplRoundingAccount(AmountCondition));
        //                                          #26..43
        //                                                  GenPostingSetup.GET("Gen. Bus. Posting Group","Gen. Prod. Posting Group");
        //                                                  CASE GLSetup."Payment Tolerance Posting" OF
        //                                                    GLSetup."Payment Tolerance Posting"::"Payment Tolerance Accounts":
        //                                                      EXIT(GenPostingSetup.GetPurchPmtToleranceAccount(AmountCondition));
        //                                                    GLSetup."Payment Tolerance Posting"::"Payment Discount Accounts":
        //                                                      EXIT(GenPostingSetup.GetPurchPmtDiscountAccount(AmountCondition));
        //                                                  END;
        //                                                END;
        //                                              "Entry Type"::"Payment Discount Tolerance (VAT Excl.)":
        //                                                BEGIN
        //                                                  GenPostingSetup.GET("Gen. Bus. Posting Group","Gen. Prod. Posting Group");
        //                                                  CASE GLSetup."Pmt. Disc. Tolerance Posting" OF
        //                                                    GLSetup."Pmt. Disc. Tolerance Posting"::"Payment Tolerance Accounts":
        //                                                      EXIT(GenPostingSetup.GetPurchPmtToleranceAccount(AmountCondition));
        //                                                    GLSetup."Pmt. Disc. Tolerance Posting"::"Payment Discount Accounts":
        //                                                      EXIT(GenPostingSetup.GetPurchPmtDiscountAccount(AmountCondition));
        //                                                  END;
        //                                                END;
        //                                              "Entry Type"::"Payment Discount (VAT Adjustment)",
        //                                          #63..67
        //                                                FIELDERROR("Entry Type");
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          WITH DtldCVLedgEntryBuf DO BEGIN
        //                                            IF Unapply THEN BEGIN
        //                                              AmountCondition := "Amount (LCY)" > 0;
        //                                              VATAmountCondition := "VAT Amount (LCY)" > 0;
        //                                            END ELSE BEGIN
        //                                              AmountCondition := "Amount (LCY)" <= 0;
        //                                              VATAmountCondition := "VAT Amount (LCY)" <= 0;
        //                                            END;
        //                                          #3..21
        //                                                  EXIT(GenPostingSetup.GetPurchPmtDiscountAccount(AmountCondition AND VATAmountCondition));
        //                                          #23..46
        //                                                      EXIT(GenPostingSetup.GetPurchPmtToleranceAccount(AmountCondition AND VATAmountCondition));
        //                                                    GLSetup."Payment Tolerance Posting"::"Payment Discount Accounts":
        //                                                      EXIT(GenPostingSetup.GetPurchPmtDiscountAccount(AmountCondition AND VATAmountCondition));
        //                                          #50..56
        //                                                      EXIT(GenPostingSetup.GetPurchPmtToleranceAccount(AmountCondition AND VATAmountCondition));
        //                                                    GLSetup."Pmt. Disc. Tolerance Posting"::"Payment Discount Accounts":
        //                                                      EXIT(GenPostingSetup.GetPurchPmtDiscountAccount(AmountCondition AND VATAmountCondition));
        //                                          #60..70
        //                                        END;
        //  
        //                           Target=GetDtldVendLedgEntryAccNo(PROCEDURE 56) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GenJnlLine.TRANSFERFIELDS(GenJnlLine2);
        //                                          IF GenJnlLine."Document Date" = 0D THEN
        //                                            GenJnlLine."Document Date" := GenJnlLine."Posting Date";
        //                                          #4..49
        //                                              DtldCVLedgEntryBuf.INIT;
        //                                              DtldCVLedgEntryBuf.TRANSFERFIELDS(DtldCustLedgEntry2);
        //                                              ProcessTempVATEntry(DtldCVLedgEntryBuf,TempVATEntry);
        //                                            UNTIL DtldCustLedgEntry2.NEXT = 0;
        //                                          END;
        //  
        //                                          #56..60
        //                                            DimMgt.UpdateGenJnlLineDimFromCustLedgEntry(GenJnlLine,DtldCustLedgEntry2);
        //                                            InsertDtldCustLedgEntryUnapply(GenJnlLine,NewDtldCustLedgEntry,DtldCustLedgEntry2,NextDtldLedgEntryNo);
        //  
        //                                            DtldCVLedgEntryBuf.INIT;
        //                                            DtldCVLedgEntryBuf.TRANSFERFIELDS(NewDtldCustLedgEntry);
        //                                            SetAddCurrForUnapplication(DtldCVLedgEntryBuf);
        //                                            CurrencyLCY.InitRoundingPrecision;
        //                                          #68..124
        //                                            DtldCustLedgEntry.SetZeroTransNo(NextTransactionNo);
        //                                          CheckPostUnrealizedVAT(GenJnlLine,TRUE);
        //                                          FinishPosting;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..52
        //                                              DtldCVLedgEntryBuf.CopyPostingGroupsFromVATEntry(TempVATEntry);
        //                                          #53..63
        //                                          #65..127
        //                                        END;
        //  
        //                           Target=UnapplyCustLedgEntry(PROCEDURE 109) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GenJnlLine.TRANSFERFIELDS(GenJnlLine2);
        //                                          IF GenJnlLine."Document Date" = 0D THEN
        //                                            GenJnlLine."Document Date" := GenJnlLine."Posting Date";
        //                                          #4..60
        //                                            DimMgt.UpdateGenJnlLineDimFromVendLedgEntry(GenJnlLine,DtldVendLedgEntry2);
        //                                            InsertDtldVendLedgEntryUnapply(GenJnlLine,NewDtldVendLedgEntry,DtldVendLedgEntry2,NextDtldLedgEntryNo);
        //  
        //                                            DtldCVLedgEntryBuf.INIT;
        //                                            DtldCVLedgEntryBuf.TRANSFERFIELDS(NewDtldVendLedgEntry);
        //                                            SetAddCurrForUnapplication(DtldCVLedgEntryBuf);
        //                                            CurrencyLCY.InitRoundingPrecision;
        //                                          #68..124
        //                                            DtldVendLedgEntry.SetZeroTransNo(NextTransactionNo);
        //                                          CheckPostUnrealizedVAT(GenJnlLine,TRUE);
        //                                          FinishPosting;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..63
        //                                          #65..127
        //                                        END;
        //  
        //                           Target=UnapplyVendLedgEntry(PROCEDURE 108) }
        //      { Insertion         ;Target=PostUnrealVATByUnapply(PROCEDURE 106);
        //                           InsertAfter=VATEntry2(Variable 1003);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             UnrealVATAccNo@1000 : Code[20];
        //                             VATAccNo@1001 : Code[20];
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          AmountAddCurr := CalcAddCurrForUnapplication(VATEntry."Posting Date",VATEntry.Amount);
        //                                          CreateGLEntry(
        //                                            GenJnlLine,GetPostingAccountNo(VATPostingSetup,VATEntry,TRUE),VATEntry.Amount,AmountAddCurr,FALSE);
        //                                          CreateGLEntryFromVATEntry(
        //                                            GenJnlLine,GetPostingAccountNo(VATPostingSetup,VATEntry,FALSE),-VATEntry.Amount,-AmountAddCurr,VATEntry);
        //  
        //                                          WITH VATEntry2 DO BEGIN
        //                                            GET(VATEntry."Unrealized VAT Entry No.");
        //                                          #9..13
        //                                              "Add.-Curr. Rem. Unreal. Base" - NewVATEntry."Additional-Currency Base";
        //                                            MODIFY;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          CASE VATEntry.Type OF
        //                                            VATEntry.Type::Sale:
        //                                              BEGIN
        //                                                UnrealVATAccNo := VATPostingSetup.GetSalesAccount(TRUE);
        //                                                VATAccNo := VATPostingSetup.GetSalesAccount(FALSE);
        //                                              END;
        //                                            VATEntry.Type::Purchase:
        //                                              BEGIN
        //                                                UnrealVATAccNo := VATPostingSetup.GetPurchAccount(TRUE);
        //                                                VATAccNo := VATPostingSetup.GetPurchAccount(FALSE);
        //                                              END;
        //                                          END;
        //  
        //                                          AmountAddCurr := CalcAddCurrForUnapplication(VATEntry."Posting Date",VATEntry.Amount);
        //                                          CreateGLEntry(
        //                                            GenJnlLine,UnrealVATAccNo,VATEntry.Amount,AmountAddCurr,FALSE);
        //                                          CreateGLEntryFromVATEntry(
        //                                            GenJnlLine,VATAccNo,-VATEntry.Amount,-AmountAddCurr,VATEntry);
        //                                          #6..16
        //                                        END;
        //  
        //                           Target=PostUnrealVATByUnapply(PROCEDURE 106) }
        //      { Insertion         ;Target=PostUnapply(PROCEDURE 101);
        //                           InsertAfter=VATPostingSetup(Variable 1000);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TaxJurisdiction@1008 : Record "Tax Jurisdiction";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          TempVATEntryNo := 1;
        //                                          VATEntry.SETCURRENTKEY(Type,"Bill-to/Pay-to No.","Transaction No.");
        //                                          VATEntry.SETRANGE(Type,VATEntryType);
        //                                          #4..27
        //                                                      CreateGLEntry(
        //                                                        GenJnlLine,VATPostingSetup.GetRevChargeAccount(FALSE),
        //                                                        VATEntry.Amount,CalcAddCurrForUnapplication(VATEntry."Posting Date",VATEntry.Amount),FALSE);
        //                                                    END ELSE
        //                                                      PostUnrealVATByUnapply(GenJnlLine,VATPostingSetup,VATEntry,TempVATEntry);
        //                                                  VATEntry2 := TempVATEntry;
        //                                                  VATEntry2."Entry No." := NextVATEntryNo;
        //                                                  VATEntry2.INSERT;
        //                                          #36..54
        //                                              END;
        //                                            UNTIL VATEntry.NEXT = 0;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..30
        //                                                    END ELSE BEGIN
        //                                                      VATEntry.TESTFIELD("Tax Jurisdiction Code");
        //                                                      TaxJurisdiction.GET(VATEntry."Tax Jurisdiction Code");
        //                                                      PostUnrealVATByUnapply(GenJnlLine,VATPostingSetup,VATEntry,TempVATEntry);
        //                                                    END;
        //                                          #33..57
        //                                        END;
        //  
        //                           Target=PostUnapply(PROCEDURE 101) }
        //      { Deletion          ;Target=ProcessTempVATEntry(PROCEDURE 87).DeductedVATBase(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DeductedVATBase@1006 : Decimal;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF NOT (DtldCVLedgEntryBuf."Entry Type" IN
        //                                                  [DtldCVLedgEntryBuf."Entry Type"::"Payment Discount (VAT Excl.)",
        //                                                   DtldCVLedgEntryBuf."Entry Type"::"Payment Tolerance (VAT Excl.)",
        //                                                   DtldCVLedgEntryBuf."Entry Type"::"Payment Discount Tolerance (VAT Excl.)"])
        //                                          THEN
        //                                            EXIT;
        //  
        //                                          DeductedVATBase := 0;
        //                                          TempVATEntry.RESET;
        //                                          TempVATEntry.SETRANGE("Entry No.",0,999999);
        //                                          TempVATEntry.SETRANGE("Gen. Bus. Posting Group",DtldCVLedgEntryBuf."Gen. Bus. Posting Group");
        //                                          #12..14
        //                                          IF TempVATEntry.FINDSET THEN
        //                                            REPEAT
        //                                              CASE TRUE OF
        //                                                VATBaseSum[3] + TempVATEntry.Base = DtldCVLedgEntryBuf."Amount (LCY)" - DeductedVATBase:
        //                                                  i := 4;
        //                                                VATBaseSum[2] + TempVATEntry.Base = DtldCVLedgEntryBuf."Amount (LCY)" - DeductedVATBase:
        //                                                  i := 3;
        //                                                VATBaseSum[1] + TempVATEntry.Base = DtldCVLedgEntryBuf."Amount (LCY)" - DeductedVATBase:
        //                                                  i := 2;
        //                                                TempVATEntry.Base = DtldCVLedgEntryBuf."Amount (LCY)" - DeductedVATBase:
        //                                                  i := 1;
        //                                                ELSE
        //                                                  i := 0;
        //                                          #28..44
        //                                                      TempVATEntry.RENAME(TempVATEntry."Entry No." + 1000000);
        //                                                  END;
        //                                                  TempVATEntry := VATEntrySaved;
        //                                                  DeductedVATBase += TempVATEntry.Base;
        //                                                UNTIL TempVATEntry.NEXT = 0;
        //                                                FOR i := 1 TO 3 DO BEGIN
        //                                                  VATBaseSum[i] := 0;
        //                                          #52..61
        //                                                EntryNoBegin[1] := TempVATEntry."Entry No.";
        //                                              END;
        //                                            UNTIL TempVATEntry.NEXT = 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..7
        //                                          #9..17
        //                                                VATBaseSum[3] + TempVATEntry.Base = DtldCVLedgEntryBuf."Amount (LCY)":
        //                                                  i := 4;
        //                                                VATBaseSum[2] + TempVATEntry.Base = DtldCVLedgEntryBuf."Amount (LCY)":
        //                                                  i := 3;
        //                                                VATBaseSum[1] + TempVATEntry.Base = DtldCVLedgEntryBuf."Amount (LCY)":
        //                                                  i := 2;
        //                                                TempVATEntry.Base = DtldCVLedgEntryBuf."Amount (LCY)":
        //                                          #25..47
        //                                          #49..64
        //                                        END;
        //  
        //                           Target=ProcessTempVATEntry(PROCEDURE 87) }
        //      { Deletion          ;Target=InsertVATEntriesFromTemp(PROCEDURE 83).FirstEntryNo(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             FirstEntryNo@1006 : Integer;
        //                           }
        //                            }
        //      { Deletion          ;Target=InsertVATEntriesFromTemp(PROCEDURE 83).LastEntryNo(Variable 1004);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             LastEntryNo@1004 : Integer;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          TempVATEntry.RESET;
        //                                          TempVATEntry.SETRANGE("Gen. Bus. Posting Group",GLEntry."Gen. Bus. Posting Group");
        //                                          TempVATEntry.SETRANGE("Gen. Prod. Posting Group",GLEntry."Gen. Prod. Posting Group");
        //                                          TempVATEntry.SETRANGE("VAT Bus. Posting Group",GLEntry."VAT Bus. Posting Group");
        //                                          TempVATEntry.SETRANGE("VAT Prod. Posting Group",GLEntry."VAT Prod. Posting Group");
        //                                          CASE DtldCVLedgEntryBuf."Entry Type" OF
        //                                            DtldCVLedgEntryBuf."Entry Type"::"Payment Discount (VAT Excl.)":
        //                                              BEGIN
        //                                                FirstEntryNo := 0;
        //                                                LastEntryNo := 999999;
        //                                              END;
        //                                            DtldCVLedgEntryBuf."Entry Type"::"Payment Discount Tolerance (VAT Excl.)":
        //                                              BEGIN
        //                                                FirstEntryNo := 1000000;
        //                                                LastEntryNo := 1999999;
        //                                              END;
        //                                            DtldCVLedgEntryBuf."Entry Type"::"Payment Tolerance (VAT Excl.)":
        //                                              BEGIN
        //                                                FirstEntryNo := 2000000;
        //                                                LastEntryNo := 2999999;
        //                                              END;
        //                                          END;
        //                                          TempVATEntry.SETRANGE("Entry No.",FirstEntryNo,LastEntryNo);
        //                                          IF TempVATEntry.FINDSET THEN
        //                                            REPEAT
        //                                              VATEntry := TempVATEntry;
        //                                              VATEntry."Entry No." := NextVATEntryNo;
        //                                              VATEntry.INSERT(TRUE);
        //                                              NextVATEntryNo := NextVATEntryNo + 1;
        //                                              IF VATEntry."Unrealized VAT Entry No." = 0 THEN
        //                                                GLEntryVATEntryLink.InsertLink(GLEntry."Entry No.",VATEntry."Entry No.");
        //                                              IF VATEntry."VAT Calculation Type" = VATEntry."VAT Calculation Type"::"Full VAT" THEN BEGIN
        //                                                LinkedAmount += VATEntry.Amount;
        //                                                Complete := LinkedAmount = -DtldCVLedgEntryBuf."VAT Amount (LCY)";
        //                                              END ELSE BEGIN
        //                                                LinkedAmount += VATEntry.Base;
        //                                                Complete := LinkedAmount = -DtldCVLedgEntryBuf."Amount (LCY)";
        //                                              END;
        //                                              LastEntryNo := TempVATEntry."Entry No.";
        //                                            UNTIL Complete OR (TempVATEntry.NEXT = 0);
        //  
        //                                          TempVATEntry.SETRANGE("Entry No.",FirstEntryNo,LastEntryNo);
        //                                          TempVATEntry.DELETEALL;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..7
        //                                              TempVATEntry.SETRANGE("Entry No.",0,999999);
        //                                            DtldCVLedgEntryBuf."Entry Type"::"Payment Discount Tolerance (VAT Excl.)":
        //                                              TempVATEntry.SETRANGE("Entry No.",1000000,1999999);
        //                                            DtldCVLedgEntryBuf."Entry Type"::"Payment Tolerance (VAT Excl.)":
        //                                              TempVATEntry.SETRANGE("Entry No.",2000000,2999999)
        //                                          END;
        //                                          #24..31
        //                                              LinkedAmount := LinkedAmount + VATEntry.Base;
        //                                              Complete := LinkedAmount = -DtldCVLedgEntryBuf."Amount (LCY)";
        //                                            UNTIL Complete OR (TempVATEntry.NEXT = 0);
        //  
        //                                          TempVATEntry.DELETEALL;
        //                                        END;
        //  
        //                           Target=InsertVATEntriesFromTemp(PROCEDURE 83) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF (GenJnlLine.Amount = 0) AND (GenJnlLine."Amount (LCY)" = 0) THEN
        //                                            EXIT;
        //  
        //                                          TableID[1] := DATABASE::"G/L Account";
        //                                          AccNo[1] := GLAccNo;
        //                                          IF DimMgt.CheckDimValuePosting(TableID,AccNo,GenJnlLine."Dimension Set ID") THEN
        //                                          #7..13
        //                                              DimMgt.GetDimValuePostingErr);
        //  
        //                                          ERROR(DimMgt.GetDimValuePostingErr);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #4..16
        //                                        END;
        //  
        //                           Target=CheckGLAccDimError(PROCEDURE 97) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF (((NewCVLedgEntryBuf."Document Type" = NewCVLedgEntryBuf."Document Type"::Payment) AND
        //                                               (OldCVLedgEntryBuf."Document Type" = OldCVLedgEntryBuf."Document Type"::"Credit Memo")) OR
        //                                              ((NewCVLedgEntryBuf."Document Type" = NewCVLedgEntryBuf."Document Type"::Refund) AND
        //                                               (OldCVLedgEntryBuf."Document Type" = OldCVLedgEntryBuf."Document Type"::Invoice))) AND
        //                                             (ABS(NewCVLedgEntryBuf."Remaining Amount") < ABS(OldCVLedgEntryBuf."Amount to Apply"))
        //                                          THEN
        //                                            EXIT(ABSMax(NewCVLedgEntryBuf."Remaining Amount",-OldCVLedgEntryBuf."Amount to Apply"));
        //                                          EXIT(ABSMin(NewCVLedgEntryBuf."Remaining Amount",-OldCVLedgEntryBuf."Amount to Apply"));
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF ((NewCVLedgEntryBuf."Document Type" = NewCVLedgEntryBuf."Document Type"::Payment) AND
        //                                              (OldCVLedgEntryBuf."Document Type" = OldCVLedgEntryBuf."Document Type"::"Credit Memo")) OR
        //                                             ((NewCVLedgEntryBuf."Document Type" = NewCVLedgEntryBuf."Document Type"::Refund) AND
        //                                              (OldCVLedgEntryBuf."Document Type" = OldCVLedgEntryBuf."Document Type"::Invoice)) AND
        //                                          #5..8
        //                                        END;
        //  
        //                           Target=GetAppliedAmountFromBuffers(PROCEDURE 123) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH GenJournalLine DO BEGIN
        //                                            IF "Source Type" = "Source Type"::Customer THEN
        //                                              DeferralDocType := DeferralDocType::Sales
        //                                          #4..21
        //                                                    TRUE,TRUE);
        //                                                  GLEntry."Posting Date" := PostDate;
        //                                                  GLEntry.Description := DeferralPostBuffer.Description;
        //                                                  GLEntry.CopyFromDeferralPostBuffer(DeferralPostBuffer);
        //                                                  CASE DeferralDocType OF
        //                                                    DeferralDocType::Sales:
        //                                                      GLEntry."Gen. Posting Type" := GLEntry."Gen. Posting Type"::Sale;
        //                                                    DeferralDocType::Purchase:
        //                                                      GLEntry."Gen. Posting Type" := GLEntry."Gen. Posting Type"::Purchase;
        //                                                  END;
        //                                                  InsertGLEntry(GenJournalLine,GLEntry,TRUE);
        //                                                END;
        //  
        //                                          #35..43
        //                                              DeferralPostBuffer.DELETEALL;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..24
        //                                          #32..46
        //                                        END;
        //  
        //                           Target=PostDeferralPostBuffer(PROCEDURE 127) }
        //      { Deletion          ;Target=GetPostingAccountNo(PROCEDURE 225);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE GetPostingAccountNo@225(VATPostingSetup@1002 : Record "VAT Posting Setup";VATEntry@1001 : Record "VAT Entry";UnrealizedVAT@1000 : Boolean) : Code[20];
        //                             VAR
        //                               TaxJurisdiction@1003 : Record "Tax Jurisdiction";
        //                             BEGIN
        //                               IF VATPostingSetup."VAT Calculation Type" = VATPostingSetup."VAT Calculation Type"::"Sales Tax" THEN BEGIN
        //                                 VATEntry.TESTFIELD("Tax Jurisdiction Code");
        //                                 TaxJurisdiction.GET(VATEntry."Tax Jurisdiction Code");
        //                                 CASE VATEntry.Type OF
        //                                   VATEntry.Type::Sale:
        //                                     EXIT(TaxJurisdiction.GetSalesAccount(UnrealizedVAT));
        //                                   VATEntry.Type::Purchase:
        //                                     EXIT(TaxJurisdiction.GetPurchAccount(UnrealizedVAT));
        //                                 END;
        //                               END;
        //  
        //                               CASE VATEntry.Type OF
        //                                 VATEntry.Type::Sale:
        //                                   EXIT(VATPostingSetup.GetSalesAccount(UnrealizedVAT));
        //                                 VATEntry.Type::Purchase:
        //                                   EXIT(VATPostingSetup.GetPurchAccount(UnrealizedVAT));
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=IsDebitAmount(PROCEDURE 137).DtldCVLedgEntryBuf(Parameter 1000);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1000;DtldCVLedgEntryBuf       ;Record       ;Subtype="Detailed CV Ledg. Entry Buffer" }
        //                           }
        //                            }
        //      { Deletion          ;Target=IsDebitAmount(PROCEDURE 137).Unapply(Parameter 1001);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1001;Unapply                  ;Boolean       }
        //                           }
        //                            }
        //      { Insertion         ;Target=PostCredit(PROCEDURE 137);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1007;GenJnlLine               ;Record       ;AsVar=Yes;
        //                                                                            Subtype="Gen. Journal Line" }
        //                             { 1010;Balancing                ;Boolean       }
        //                           }
        //                            }
        //      { Deletion          ;Target=IsDebitAmount(PROCEDURE 137).ReturnValue;
        //                           ChangedElements=ReturnValueCollection
        //                           {
        //                              : Boolean;
        //                           }
        //                            }
        //      { Deletion          ;Target=IsDebitAmount(PROCEDURE 137).VATPostingSetup(Variable 1002);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             VATPostingSetup@1002 : Record "VAT Posting Setup";
        //                           }
        //                            }
        //      { Deletion          ;Target=IsDebitAmount(PROCEDURE 137).VATAmountCondition(Variable 1003);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             VATAmountCondition@1003 : Boolean;
        //                           }
        //                            }
        //      { Deletion          ;Target=IsDebitAmount(PROCEDURE 137).EntryAmount(Variable 1004);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             EntryAmount@1004 : Decimal;
        //                           }
        //                            }
        //      { Insertion         ;Target=PostCredit(PROCEDURE 137);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             LineFeeNoteOnReportHist@1008 : Record "Line Fee Note on Report Hist.";
        //                             Cust@1005 : Record "Credit Accounts";
        //                             CustPostingGr@1006 : Record "Customer Posting Group";
        //                             CustLedgEntry@1000 : Record "Credit Ledger Entry";
        //                             CVLedgEntryBuf@1002 : Record "CV Ledger Entry Buffer";
        //                             TempDtldCVLedgEntryBuf@1003 : TEMPORARY Record "Detailed CV Ledg. Entry Buffer";
        //                             DtldCustLedgEntry@1004 : Record "Detailed Cust. Ledg. Entry";
        //                             ReceivablesAccount@1009 : Code[20];
        //                             DtldLedgEntryInserted@1001 : Boolean;
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Target=IsDebitAmount(PROCEDURE 137);
        //                           Property=Name;
        //                           OriginalValue=IsDebitAmount;
        //                           ModifiedValue=PostCredit }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH DtldCVLedgEntryBuf DO BEGIN
        //                                            VATAmountCondition :=
        //                                              "Entry Type" IN ["Entry Type"::"Payment Discount (VAT Excl.)","Entry Type"::"Payment Tolerance (VAT Excl.)",
        //                                                               "Entry Type"::"Payment Discount Tolerance (VAT Excl.)"];
        //                                            IF VATAmountCondition THEN BEGIN
        //                                              VATPostingSetup.GET("VAT Bus. Posting Group","VAT Prod. Posting Group");
        //                                              VATAmountCondition := VATPostingSetup."VAT Calculation Type" = VATPostingSetup."VAT Calculation Type"::"Full VAT";
        //                                            END;
        //                                            IF VATAmountCondition THEN
        //                                              EntryAmount := "VAT Amount (LCY)"
        //                                            ELSE
        //                                              EntryAmount := "Amount (LCY)";
        //                                            IF Unapply THEN
        //                                              EXIT(EntryAmount > 0);
        //                                            EXIT(EntryAmount <= 0);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          WITH GenJnlLine DO BEGIN
        //                                            Cust.GET("Account No.");
        //                                            Cust.CheckBlockedCustOnJnls(Cust,"Document Type",TRUE);
        //  
        //                                            IF "Posting Group" = '' THEN BEGIN
        //                                              Cust.TESTFIELD("Customer Posting Group");
        //                                              "Posting Group" := Cust."Customer Posting Group";
        //                                            END;
        //                                            CustPostingGr.GET("Posting Group");
        //  
        //                                          //Get proper Account
        //                                            //ReceivablesAccount := CustPostingGr.GetReceivablesAccount;
        //                                            //MESSAGE('Loan Type %1 Trans Type %2 Loan No %3',LoanApp."Loan Product Type",GenJnlLine."Transaction Type",GenJnlLine."Loan No");
        //                                            LoanApp.RESET;
        //                                            LoanApp.SETRANGE(LoanApp."Loan No.",GenJnlLine."Loan No");
        //                                            IF LoanApp.FIND('-') THEN
        //                                             ReceivablesAccount :=LoanTypes.GetReceivablesAccount(LoanApp."Loan Product Type",GenJnlLine."Transaction Type");
        //                                            LoanApp.CALCFIELDS("Loans Category-SASRA");
        //  
        //                                            IF ReceivablesAccount='' THEN
        //                                            ERROR('Transaction Type blocked for %1.',GenJnlLine."Account No.");
        //  
        //  
        //                                            //DtldCustLedgEntry.LOCKTABLE;
        //                                            CustLedgEntry.LOCKTABLE;
        //  
        //                                            InitCreditLedgEntry(GenJnlLine,CustLedgEntry);
        //  
        //                                            CustLedgEntry."Transaction Type":="Transaction Type";
        //                                            CustLedgEntry."Loan No":="Loan No";
        //                                            CustLedgEntry."SASRA Loan Status":=LoanApp."Loans Category-SASRA";
        //                                            CustLedgEntry."Customer Posting Group":="Posting Group";
        //                                            CustLedgEntry."Member No.":="Member No.";
        //                                            CustLedgEntry."Loan Span":="Loan Span";
        //                                            CustLedgEntry."Currency Code" := Cust."Currency Code";
        //                                            IF Cust."Currency Code" <> '' THEN
        //                                              CustLedgEntry.Amount := Amount
        //                                            ELSE
        //                                              CustLedgEntry.Amount := "Amount (LCY)";
        //                                            CustLedgEntry."Amount (LCY)" := "Amount (LCY)";
        //                                            CustLedgEntry.Open := Amount <> 0;
        //                                            CustLedgEntry."Remaining Amount" := CustLedgEntry.Amount;
        //                                            CustLedgEntry.Positive := Amount > 0;
        //                                            CustLedgEntry.UpdateDebitCredit(Correction);
        //                                            CustLedgEntry."Global Dimension 1 Code":= LoanApp."Global Dimension 1 Code";
        //                                            CustLedgEntry."Global Dimension 2 Code":= LoanApp."Global Dimension 2 Code";
        //                                            CustLedgEntry.INSERT(TRUE);
        //                                            CreateGLEntryBalAcc(
        //                                              GenJnlLine,ReceivablesAccount,"Amount (LCY)","Source Currency Amount",
        //                                              "Bal. Account Type","Bal. Account No.");
        //                                            DeferralPosting("Deferral Code","Source Code",ReceivablesAccount,GenJnlLine,Balancing);
        //                                            OnMoveGenJournalLine(CustLedgEntry.RECORDID);
        //  
        //                                          END;
        //                                            {
        //                                            TempDtldCVLedgEntryBuf.DELETEALL;
        //                                            TempDtldCVLedgEntryBuf.INIT;
        //                                            TempDtldCVLedgEntryBuf.CopyFromGenJnlLine(GenJnlLine);
        //                                            TempDtldCVLedgEntryBuf."CV Ledger Entry No." := CustLedgEntry."Entry No.";
        //                                            CVLedgEntryBuf.CopyFromCreditLedgEntry(CustLedgEntry);
        //                                            TempDtldCVLedgEntryBuf.InsertDtldCVLedgEntry(TempDtldCVLedgEntryBuf,CVLedgEntryBuf,TRUE);
        //                                            CVLedgEntryBuf.Open := CVLedgEntryBuf."Remaining Amount" <> 0;
        //                                            CVLedgEntryBuf.Positive := CVLedgEntryBuf."Remaining Amount" > 0;
        //  
        //                                            CalcPmtDiscPossible(GenJnlLine,CVLedgEntryBuf);
        //  
        //                                            IF "Currency Code" <> '' THEN BEGIN
        //                                              TESTFIELD("Currency Factor");
        //                                              CVLedgEntryBuf."Original Currency Factor" := "Currency Factor"
        //                                            END ELSE
        //                                              CVLedgEntryBuf."Original Currency Factor" := 1;
        //                                            CVLedgEntryBuf."Adjusted Currency Factor" := CVLedgEntryBuf."Original Currency Factor";
        //  
        //                                            // Check the document no.
        //                                            IF "Recurring Method" = 0 THEN
        //                                              IF IsNotPayment("Document Type") THEN BEGIN
        //                                                GenJnlCheckLine.CheckSalesDocNoIsNotUsed("Document Type","Document No.");
        //                                                CheckSalesExtDocNo(GenJnlLine);
        //                                              END;
        //  
        //                                            // Post application
        //                                            //ApplyCustLedgEntry(CVLedgEntryBuf,TempDtldCVLedgEntryBuf,GenJnlLine,Cust);---Todo
        //  
        //                                            // Post customer entry
        //                                            CVLedgEntryBuf.CopyToCreditLedgEntry(CustLedgEntry);
        //                                            CustLedgEntry."Amount to Apply" := 0;
        //                                            CustLedgEntry."Applies-to Doc. No." := '';
        //                                            CustLedgEntry.INSERT(TRUE);
        //  
        //                                            // Post detailed customer entries
        //                                            DtldLedgEntryInserted := PostDtldCustLedgEntries(GenJnlLine,TempDtldCVLedgEntryBuf,CustPostingGr,TRUE);
        //  
        //                                            // Post Reminder Terms - Note About Line Fee on Report
        //                                            ///LineFeeNoteOnReportHist.Save(CustLedgEntry);
        //  
        //                                            IF DtldLedgEntryInserted THEN
        //                                              IF IsTempGLEntryBufEmpty THEN
        //                                                DtldCustLedgEntry.SetZeroTransNo(NextTransactionNo);
        //  
        //                                            UpdateDOPaymentTransactEntry(GenJnlLine,CustLedgEntry."Entry No.");
        //                                            DeferralPosting("Deferral Code","Source Code",ReceivablesAccount,GenJnlLine,Balancing);
        //                                            OnMoveGenJournalLine(CustLedgEntry.RECORDID);
        //                                          END;
        //                                          }
        //                                        END;
        //  
        //                           Target=IsDebitAmount(PROCEDURE 137) }
        //      { Insertion         ;InsertAfter=OnBeforeInsertGLEntryBuffer(PROCEDURE 146);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE PostSavings@134(VAR GenJnlLine@1007 : Record "Gen. Journal Line";Balancing@1010 : Boolean);
        //                             VAR
        //                               LineFeeNoteOnReportHist@1008 : Record "Line Fee Note on Report Hist.";
        //                               Cust@1005 : Record "Savings Accounts";
        //                               CustPostingGr@1006 : Record "Customer Posting Group";
        //                               CustLedgEntry@1000 : Record "Savings Ledger Entry";
        //                               CVLedgEntryBuf@1002 : Record "CV Ledger Entry Buffer";
        //                               TempDtldCVLedgEntryBuf@1003 : TEMPORARY Record "Detailed CV Ledg. Entry Buffer";
        //                               DtldCustLedgEntry@1004 : Record "Detailed Cust. Ledg. Entry";
        //                               ReceivablesAccount@1009 : Code[20];
        //                               DtldLedgEntryInserted@1001 : Boolean;
        //                               Members@1011 : Record Members;
        //                             BEGIN
        //                               WITH GenJnlLine DO BEGIN
        //                                 Cust.GET("Account No.");
        //                                 Cust.CheckBlockedCustOnJnls(Cust,"Document Type",TRUE);
        //  
        //                                 IF "Posting Group" = '' THEN BEGIN
        //                                   Cust.TESTFIELD("Customer Posting Group");
        //                                   "Posting Group" := Cust."Customer Posting Group";
        //                                 END;
        //                                 CustPostingGr.GET("Posting Group");
        //                                 ReceivablesAccount := CustPostingGr.GetReceivablesAccount;
        //  
        //                                 //DtldCustLedgEntry.LOCKTABLE;
        //                                 CustLedgEntry.LOCKTABLE;
        //  
        //                               //MESSAGE('%1 %2',ReceivablesAccount, "Posting Group");
        //  
        //                                 InitSavingsLedgEntry(GenJnlLine,CustLedgEntry);
        //  
        //  
        //                                 CustLedgEntry."Customer Posting Group":="Posting Group";
        //  
        //                                 CustLedgEntry."Member No.":="Member No.";
        //                                 //CustLedgEntry."Member Name":=
        //                                 CustLedgEntry."Currency Code." := Cust."Currency Code";
        //                                 IF Cust."Currency Code" <> '' THEN
        //                                   CustLedgEntry.Amount := Amount
        //                                 ELSE
        //                                   CustLedgEntry.Amount := "Amount (LCY)";
        //                                 CustLedgEntry."Amount (LCY)" := "Amount (LCY)";
        //                                 CustLedgEntry.Open := Amount <> 0;
        //                                 CustLedgEntry."Remaining Amount" := CustLedgEntry.Amount;
        //                                 CustLedgEntry.Positive := Amount > 0;
        //                                 CustLedgEntry.UpdateDebitCredit(Correction);
        //                                 CustLedgEntry.INSERT(TRUE);
        //                                 CreateGLEntryBalAcc(
        //                                   GenJnlLine,ReceivablesAccount,"Amount (LCY)","Source Currency Amount",
        //                                   "Bal. Account Type","Bal. Account No.");
        //                                 DeferralPosting("Deferral Code","Source Code",ReceivablesAccount,GenJnlLine,Balancing);
        //                                 OnMoveGenJournalLine(CustLedgEntry.RECORDID);
        //  
        //                               END;
        //                                {
        //                                 TempDtldCVLedgEntryBuf.DELETEALL;
        //                                 TempDtldCVLedgEntryBuf.INIT;
        //                                 TempDtldCVLedgEntryBuf.CopyFromGenJnlLine(GenJnlLine);
        //                                 TempDtldCVLedgEntryBuf."CV Ledger Entry No." := CustLedgEntry."Entry No.";
        //                                 CVLedgEntryBuf.CopyFromSavingsLedgEntry(CustLedgEntry);
        //                                 TempDtldCVLedgEntryBuf.InsertDtldCVLedgEntry(TempDtldCVLedgEntryBuf,CVLedgEntryBuf,TRUE);
        //                                 CVLedgEntryBuf.Open := CVLedgEntryBuf."Remaining Amount" <> 0;
        //                                 CVLedgEntryBuf.Positive := CVLedgEntryBuf."Remaining Amount" > 0;
        //  
        //                                 CalcPmtDiscPossible(GenJnlLine,CVLedgEntryBuf);
        //  
        //                                 IF "Currency Code" <> '' THEN BEGIN
        //                                   TESTFIELD("Currency Factor");
        //                                   CVLedgEntryBuf."Original Currency Factor" := "Currency Factor"
        //                                 END ELSE
        //                                   CVLedgEntryBuf."Original Currency Factor" := 1;
        //                                 CVLedgEntryBuf."Adjusted Currency Factor" := CVLedgEntryBuf."Original Currency Factor";
        //  
        //                                 // Check the document no.
        //                                 IF "Recurring Method" = 0 THEN
        //                                   IF IsNotPayment("Document Type") THEN BEGIN
        //                                     GenJnlCheckLine.CheckSalesDocNoIsNotUsed("Document Type","Document No.");
        //                                     CheckSalesExtDocNo(GenJnlLine);
        //                                   END;
        //  
        //                                 // Post application
        //                                         //ApplyCustLedgEntry(CVLedgEntryBuf,TempDtldCVLedgEntryBuf,GenJnlLine,Cust);----TO DO
        //  
        //                                 // Post customer entry
        //                                 CVLedgEntryBuf.CopyToSavingsLedgEntry(CustLedgEntry);
        //                                 CustLedgEntry."Amount to Apply" := 0;
        //                                 CustLedgEntry."Applies-to Doc. No." := '';
        //                                 CustLedgEntry.INSERT(TRUE);
        //  
        //                                 // Post detailed customer entries
        //                                 //DtldLedgEntryInserted := PostDtldCustLedgEntries(GenJnlLine,TempDtldCVLedgEntryBuf,CustPostingGr,TRUE);
        //  
        //                                 // Post Reminder Terms - Note About Line Fee on Report
        //                                 //LineFeeNoteOnReportHist.Save(CustLedgEntry);
        //  
        //                                 //IF DtldLedgEntryInserted THEN
        //                                  // IF IsTempGLEntryBufEmpty THEN
        //                                    // DtldCustLedgEntry.SetZeroTransNo(NextTransactionNo);
        //  
        //                                 UpdateDOPaymentTransactEntry(GenJnlLine,CustLedgEntry."Entry No.");
        //                                 DeferralPosting("Deferral Code","Source Code",ReceivablesAccount,GenJnlLine,Balancing);
        //                                 OnMoveGenJournalLine(CustLedgEntry.RECORDID);
        //                               END;
        //                               }
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=IsDebitAmount(PROCEDURE 137);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE InitSavingsLedgEntry@138(GenJnlLine@1000 : Record "Gen. Journal Line";VAR CustLedgEntry@1001 : Record "Savings Ledger Entry");
        //                             BEGIN
        //                               CustLedgEntry.INIT;
        //                               CustLedgEntry.CopyFromGenJnlLine(GenJnlLine);
        //                               CustLedgEntry."Entry No." := NextEntryNo;
        //                               CustLedgEntry."Transaction No." := NextTransactionNo;
        //                             END;
        //  
        //                             LOCAL PROCEDURE InitCreditLedgEntry@140(GenJnlLine@1000 : Record "Gen. Journal Line";VAR CustLedgEntry@1001 : Record "Credit Ledger Entry");
        //                             BEGIN
        //                               CustLedgEntry.INIT;
        //                               CustLedgEntry.CopyFromGenJnlLine(GenJnlLine);
        //                               CustLedgEntry."Entry No." := NextEntryNo;
        //                               CustLedgEntry."Transaction No." := NextTransactionNo;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Move              ;Target=OnBeforePostGenJnlLine(PROCEDURE 133);
        //                           InsertAfter=DeferralPosting(PROCEDURE 131);
        //                           IncludeSiblings=OnAfterInitGLRegister(PROCEDURE 139),OnAfterInsertGlobalGLEntry(PROCEDURE 142),OnBeforeInsertGLEntryBuffer(PROCEDURE 146) }
        //      { Insertion         ;InsertAfter=ZeroDeferralAmtErr(Variable 1041);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             LoanApp@1043 : Record Loans;
        //                             LoanTypes@1044 : Record "Product Factory";
        //                             Found@1045 : Boolean;
        //                             ProductCode@1047 : Code[20];
        //                             DocExistsBankErr@1048 : TextConst 'ENU=Document %1 already exists for this Bank Account.';
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.45834;
        //                           ModifiedValue=NAVW19.00 FundsV1.1 }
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
