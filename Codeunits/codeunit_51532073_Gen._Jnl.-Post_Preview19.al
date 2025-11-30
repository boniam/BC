#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532073 "Gen. Jnl.-Post Preview19"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Gen. Jnl.-Post Preview"(Codeunit 19)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=09022016D;
        //      Time=151107T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Gen. Jnl.-Post Preview"(Codeunit 19);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          TempDocumentEntry.DELETEALL;
        //                                          InsertDocEntry(DATABASE::"G/L Entry",TempGLEntry.TABLECAPTION,TempGLEntry.COUNT);
        //                                          InsertDocEntry(DATABASE::"VAT Entry",TempVATEntry.TABLECAPTION,TempVATEntry.COUNT);
        //                                          #4..13
        //                                          InsertDocEntry(DATABASE::"Warranty Ledger Entry",TempWarrantyLedgerEntry.TABLECAPTION,TempWarrantyLedgerEntry.COUNT);
        //                                          InsertDocEntry(DATABASE::"Maintenance Ledger Entry",TempMaintenanceLedgerEntry.TABLECAPTION,TempMaintenanceLedgerEntry.COUNT);
        //                                          InsertDocEntry(DATABASE::"Job Ledger Entry",TempJobLedgerEntry.TABLECAPTION,TempJobLedgerEntry.COUNT);
        //  
        //                                          Started := FALSE;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..16
        //                                          //Savings ledger
        //                                          InsertDocEntry(DATABASE::"Savings Ledger Entry",TempSavingsEntry.TABLECAPTION,TempSavingsEntry.COUNT);
        //                                          //Credit Ledger
        //                                          InsertDocEntry(DATABASE::"Credit Ledger Entry",TempCreditEntry.TABLECAPTION,TempCreditEntry.COUNT);
        //  
        //  
        //  
        //                                          Started := FALSE;
        //                                        END;
        //  
        //                           Target=Finish(PROCEDURE 2) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CASE TableNo OF
        //                                            DATABASE::"G/L Entry":
        //                                              PAGE.RUN(PAGE::"G/L Entries Preview",TempGLEntry);
        //                                          #4..40
        //                                              PAGE.RUN(PAGE::"Maint. Ledg. Entries Preview",TempMaintenanceLedgerEntry);
        //                                            DATABASE::"Job Ledger Entry":
        //                                              PAGE.RUN(PAGE::"Job Ledger Entries Preview",TempJobLedgerEntry);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..43
        //  
        //  
        //                                            //Savings
        //                                             DATABASE::"Savings Ledger Entry":
        //                                              PAGE.RUN(PAGE::"Savings  Ledg. Entr. Preview",TempSavingsEntry);
        //  
        //                                            //Credit
        //                                            DATABASE::"Credit Ledger Entry":
        //                                              PAGE.RUN(PAGE::"Credit Ledg. Entr. Preview",TempCreditEntry);
        //  
        //                                          END;
        //                                        END;
        //  
        //                           Target=ShowEntries(PROCEDURE 3) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          TempGLEntry.DELETEALL;
        //                                          TempVATEntry.DELETEALL;
        //                                          TempValueEntry.DELETEALL;
        //                                          #4..12
        //                                          TempWarrantyLedgerEntry.DELETEALL;
        //                                          TempMaintenanceLedgerEntry.DELETEALL;
        //                                          TempJobLedgerEntry.DELETEALL;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..15
        //  
        //                                          //bett
        //                                          TempSavingsEntry.DELETEALL;
        //                                          TempCreditEntry.DELETEALL;
        //                                        END;
        //  
        //                           Target=DeleteAllTempTables(PROCEDURE 18) }
        //      { Insertion         ;InsertAfter=SaveJobLedgEntry(PROCEDURE 27);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             PROCEDURE SaveSavingsLedEntry@17(SavingsLedEntry@1000 : Record "Savings Ledger Entry");
        //                             BEGIN
        //                               IF Started THEN BEGIN
        //                                 TempSavingsEntry := SavingsLedEntry;
        //                                 TempSavingsEntry."Document No." := '***';
        //                                 IF TempSavingsEntry.INSERT THEN;
        //                               END;
        //                             END;
        //  
        //                             PROCEDURE SaveCreditsLedEntry@21(CreditLedEntry@1000 : Record "Credit Ledger Entry");
        //                             BEGIN
        //                               IF Started THEN BEGIN
        //                                 TempCreditEntry := CreditLedEntry;
        //                                 TempCreditEntry."Document No." := '***';
        //                                 IF TempCreditEntry.INSERT THEN;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=PreviewModeErr(Variable 1002);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TempSavingsEntry@1001 : TEMPORARY Record "Savings Ledger Entry";
        //                             TempCreditEntry@1014 : TEMPORARY Record "Credit Ledger Entry";
        //                             SavingsLedgerPreview@1026 : Page "Savings  Ledg. Entr. Preview";
        //                             CreditLedgerPreview@1027 : Page "Credit Ledg. Entr. Preview";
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
