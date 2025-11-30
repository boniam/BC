#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532072 "Gen. Jnl.-Post Reverse17"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Gen. Jnl.-Post Reverse"(Codeunit 17)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=11182016D;
        //      Time=122643T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Gen. Jnl.-Post Reverse"(Codeunit 17);
        //    }
        //    CHANGES
        //    {
        //      { Insertion         ;Target=Reverse(PROCEDURE 72);
        //                           InsertAfter=NextDtldVendLedgEntryEntryNo(Variable 1013);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             MemberLedgEntry@1022 : Record "Savings Ledger Entry";
        //                             TempMemberLedgEntry@1025 : TEMPORARY Record "Savings Ledger Entry";
        //                             CreditLedEntry@1026 : Record "Credit Ledger Entry";
        //                             TempCreditLedEntry@1027 : TEMPORARY Record "Credit Ledger Entry";
        //                             Iman@1028 : Boolean;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          SourceCodeSetup.GET;
        //                                          IF ReversalEntry2."Reversal Type" = ReversalEntry2."Reversal Type"::Register THEN
        //                                            GLReg2."No." := ReversalEntry2."G/L Register No.";
        //  
        //                                          ReversalEntry.CopyReverseFilters(
        //                                            GLEntry2,CustLedgEntry,VendLedgEntry,BankAccLedgEntry,VATEntry,FALedgEntry,MaintenanceLedgEntry);
        //  
        //                                          IF ReversalEntry2."Reversal Type" = ReversalEntry2."Reversal Type"::Transaction THEN BEGIN
        //                                            IF ReversalEntry2.FINDSET(FALSE,FALSE) THEN
        //                                          #10..25
        //                                          CopyCustLedgEntry(CustLedgEntry,TempCustLedgEntry);
        //                                          CopyVendLedgEntry(VendLedgEntry,TempVendLedgEntry);
        //                                          CopyBankAccLedgEntry(BankAccLedgEntry,TempBankAccLedgEntry);
        //  
        //                                          IF TempRevertTransactionNo.FINDSET THEN;
        //                                          REPEAT
        //                                          #32..105
        //                                                        ReverseBankAccLedgEntry(TempBankAccLedgEntry,GLEntry."Entry No.",GenJnlLine."Source Code",ReversalEntry2);
        //                                                        TempBankAccLedgEntry.DELETE;
        //                                                      END;
        //                                                  END;
        //                                                UNTIL NEXT(-1) = 0;
        //                                          UNTIL TempRevertTransactionNo.NEXT = 0;
        //                                          #112..127
        //                                            ERROR(ReversalMismatchErr,VendLedgEntry.TABLECAPTION);
        //                                          IF NOT TempBankAccLedgEntry.ISEMPTY THEN
        //                                            ERROR(ReversalMismatchErr,BankAccLedgEntry.TABLECAPTION);
        //  
        //                                          IF ReversalEntry2."Reversal Type" = ReversalEntry2."Reversal Type"::Transaction THEN BEGIN
        //                                            TempRevertTransactionNo.FINDSET;
        //                                          #134..146
        //                                            END;
        //  
        //                                          UpdateAnalysisView.UpdateAll(0,TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..5
        //                                            GLEntry2,CustLedgEntry,VendLedgEntry,BankAccLedgEntry,VATEntry,FALedgEntry,MaintenanceLedgEntry,MemberLedgEntry,CreditLedEntry);
        //                                          #7..28
        //                                          //Bett
        //                                          CopyMemberLedgEntry(MemberLedgEntry,TempMemberLedgEntry);
        //                                          CopyCreditLedgEntry(CreditLedEntry,TempCreditLedEntry);
        //                                          //Bett
        //                                          #29..108
        //  
        //                                                      //Bett
        //                                                    TempMemberLedgEntry.GET("Entry No."):
        //                                                      BEGIN
        //                                                        CheckDimComb("Entry No.","Dimension Set ID",
        //                                                          DATABASE::"Savings Accounts",TempMemberLedgEntry."Customer No.",0,'');
        //                                                          ReverseMemberLedgEntry(TempMemberLedgEntry,GLEntry."Entry No.",GenJnlLine."Source Code",ReversalEntry2);
        //                                                        TempMemberLedgEntry.DELETE;
        //                                                      END;
        //  
        //                                                      //Bett
        //                                                    TempCreditLedEntry.GET("Entry No."):
        //                                                      BEGIN
        //                                                        CheckDimComb("Entry No.","Dimension Set ID",
        //                                                          DATABASE::"Credit Accounts",TempCreditLedEntry."Customer No.",0,'');
        //                                                          ReverseCreditLedgEntry(TempCreditLedEntry,GLEntry."Entry No.",GenJnlLine."Source Code",ReversalEntry2);
        //                                                        TempCreditLedEntry.DELETE;
        //                                                      END;
        //  
        //                                          #109..130
        //                                          //Bett
        //                                          IF NOT TempMemberLedgEntry.ISEMPTY THEN
        //                                            ERROR(ReversalMismatchErr,MemberLedgEntry.TABLECAPTION);
        //  
        //                                          //IF NOT TempCreditLedEntry.ISEMPTY THEN
        //                                           // ERROR(ReversalMismatchErr,CreditLedEntry.TABLECAPTION);
        //  
        //                                          //Bett
        //  
        //  
        //  
        //                                          #131..149
        //                                        END;
        //  
        //                           Target=Reverse(PROCEDURE 72) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF VATEntry.FINDSET THEN
        //                                            REPEAT
        //                                              IF VATEntry."Reversed by Entry No." <> 0 THEN
        //                                          #4..38
        //                                                GLEntryVATEntryLink.SETRANGE("VAT Entry No.",VATEntry."Entry No.");
        //                                                IF GLEntryVATEntryLink.FINDSET THEN
        //                                                  REPEAT
        //                                                    TempReversedGLEntry.SETRANGE("Reversed Entry No.",GLEntryVATEntryLink."G/L Entry No.");
        //                                                    IF TempReversedGLEntry.FINDFIRST THEN
        //                                                      GLEntryVATEntryLink.InsertLink(TempReversedGLEntry."Entry No.","Entry No.");
        //                                                  UNTIL GLEntryVATEntryLink.NEXT = 0;
        //                                                GenJnlPostLine.IncrNextVATEntryNo;
        //                                              END;
        //                                            UNTIL VATEntry.NEXT = 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..41
        //                                                    IF TempReversedGLEntry.GET(GLEntryVATEntryLink."G/L Entry No.") THEN
        //                                          #44..48
        //                                        END;
        //  
        //                           Target=ReverseVAT(PROCEDURE 67) }
        //      { Insertion         ;InsertAfter=ReverseBankAccLedgEntry(PROCEDURE 68);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE ReverseMemberLedgEntry@2(MemberLedgEntry@1000 : Record "Savings Ledger Entry";NewEntryNo@1001 : Integer;SourceCode@1005 : Code[10];VAR ReversalEntry@1003 : Record "Reversal Entry");
        //                             VAR
        //                               NewMemberLedgEntry@1002 : Record "Savings Ledger Entry";
        //                               ReversedMemberLedgEntry@1004 : Record "Savings Ledger Entry";
        //                             BEGIN
        //                               //bett
        //                               WITH NewMemberLedgEntry DO BEGIN
        //                                 NewMemberLedgEntry := MemberLedgEntry;
        //                                 Amount := -Amount;
        //                                 "Remaining Amount" := -"Remaining Amount";
        //                                 "Amount (LCY)" := -"Amount (LCY)";
        //                                 "Debit Amount" := -"Debit Amount";
        //                                 "Credit Amount" := -"Credit Amount";
        //                                 "Debit Amount (LCY)" := -"Debit Amount (LCY)";
        //                                 "Credit Amount (LCY)" := -"Credit Amount (LCY)";
        //                                 Positive := NOT Positive;
        //                                 "User ID" := USERID;
        //                                 "Entry No." := NewEntryNo;
        //                                 "Transaction No." := GenJnlPostLine.GetNextTransactionNo;
        //                                 "Journal Batch Name" := '';
        //                                 "Source Code" := SourceCode;
        //                                 SetReversalDescription(
        //                                   ReversalEntry."Entry Type"::"Bank Account",MemberLedgEntry."Entry No.",ReversalEntry,Description);
        //                                 "Reversed Entry No." := MemberLedgEntry."Entry No.";
        //                                 Reversed := TRUE;
        //                                 // Reversal of Reversal
        //                                 IF MemberLedgEntry."Reversed Entry No." <> 0 THEN BEGIN
        //                                   ReversedMemberLedgEntry.GET(MemberLedgEntry."Reversed Entry No.");
        //                                   ReversedMemberLedgEntry."Reversed by Entry No." := 0;
        //                                   ReversedMemberLedgEntry.Reversed := FALSE;
        //                                   ReversedMemberLedgEntry.MODIFY;
        //                                   MemberLedgEntry."Reversed Entry No." := "Entry No.";
        //                                   "Reversed by Entry No." := MemberLedgEntry."Entry No.";
        //                                 END;
        //                                 MemberLedgEntry."Reversed by Entry No." := "Entry No.";
        //                                 MemberLedgEntry.Reversed := TRUE;
        //                                 MemberLedgEntry.MODIFY;
        //                                 INSERT;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=CopyBankAccLedgEntry(PROCEDURE 4);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CopyMemberLedgEntry@5(VAR MemberLedgEntry@1000 : Record "Savings Ledger Entry";VAR TempMemberLedgEntry@1001 : TEMPORARY Record "Savings Ledger Entry");
        //                             BEGIN
        //                               IF MemberLedgEntry.FINDSET THEN
        //                                 REPEAT
        //                                   IF MemberLedgEntry."Reversed by Entry No." <> 0 THEN
        //                                     ERROR(CannotReverseErr);
        //                                   TempMemberLedgEntry := MemberLedgEntry;
        //                                   TempMemberLedgEntry.INSERT;
        //                                 UNTIL MemberLedgEntry.NEXT = 0;
        //                             END;
        //  
        //                             LOCAL PROCEDURE ReverseCreditLedgEntry@7(CreditLedgEntry@1000 : Record "Credit Ledger Entry";NewEntryNo@1001 : Integer;SourceCode@1005 : Code[10];VAR ReversalEntry@1003 : Record "Reversal Entry");
        //                             VAR
        //                               NewCreditLedgEntry@1002 : Record "Credit Ledger Entry";
        //                               ReversedCreditLedgEntry@1004 : Record "Credit Ledger Entry";
        //                             BEGIN
        //  
        //                               WITH NewCreditLedgEntry DO BEGIN
        //                                 NewCreditLedgEntry := CreditLedgEntry;
        //                                 Amount := -Amount;
        //                                 "Remaining Amount" := -"Remaining Amount";
        //                                 "Amount (LCY)" := -"Amount (LCY)";
        //                                 "Debit Amount" := -"Debit Amount";
        //                                 "Credit Amount" := -"Credit Amount";
        //                                 "Debit Amount (LCY)" := -"Debit Amount (LCY)";
        //                                 "Credit Amount (LCY)" := -"Credit Amount (LCY)";
        //                                 Positive := NOT Positive;
        //                                 "User ID" := USERID;
        //                                 "Entry No." := NewEntryNo;
        //                                 "Transaction No." := GenJnlPostLine.GetNextTransactionNo;
        //                                 "Journal Batch Name" := '';
        //                                 "Source Code" := SourceCode;
        //                                 SetReversalDescription(
        //                                   ReversalEntry."Entry Type"::"Bank Account",CreditLedgEntry."Entry No.",ReversalEntry,Description);
        //                                 "Reversed Entry No." := CreditLedgEntry."Entry No.";
        //                                 Reversed := TRUE;
        //                                 // Reversal of Reversal
        //                                 IF CreditLedgEntry."Reversed Entry No." <> 0 THEN BEGIN
        //                                   ReversedCreditLedgEntry.GET(CreditLedgEntry."Reversed Entry No.");
        //                                   ReversedCreditLedgEntry."Reversed by Entry No." := 0;
        //                                   ReversedCreditLedgEntry.Reversed := FALSE;
        //                                   ReversedCreditLedgEntry.MODIFY;
        //                                   ReversedCreditLedgEntry."Reversed Entry No." := "Entry No.";
        //                                   "Reversed by Entry No." := CreditLedgEntry."Entry No.";
        //                                 END;
        //                                 CreditLedgEntry."Reversed by Entry No." := "Entry No.";
        //                                 CreditLedgEntry.Reversed := TRUE;
        //                                 CreditLedgEntry.MODIFY;
        //                                 INSERT;
        //                               END;
        //                             END;
        //  
        //                             LOCAL PROCEDURE CopyCreditLedgEntry@6(VAR CreditLedgEntry@1000 : Record "Credit Ledger Entry";VAR TempCreditLedgEntry@1001 : TEMPORARY Record "Credit Ledger Entry");
        //                             BEGIN
        //                               IF CreditLedgEntry.FINDSET THEN
        //                                 REPEAT
        //                                   IF CreditLedgEntry."Reversed by Entry No." <> 0 THEN
        //                                     ERROR(CannotReverseErr);
        //                                    TempCreditLedgEntry := CreditLedgEntry;
        //                                    TempCreditLedgEntry .INSERT;
        //                                 UNTIL CreditLedgEntry.NEXT = 0;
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
