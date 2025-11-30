#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532079 "Purch.-Post + Print92"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Purch.-Post + Print"(Codeunit 92)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=09232016D;
        //      Time=205159T;
        //      Modified=Yes;
        //      Version List=NAVW17.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Purch.-Post + Print"(Codeunit 92);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PurchHeader DO BEGIN
        //                                            CASE "Document Type" OF
        //                                              "Document Type"::Order:
        //                                                BEGIN
        //                                                  Selection := STRMENU(Text000,3);
        //                                                  IF Selection = 0 THEN
        //                                                    EXIT;
        //                                                  Receive := Selection IN [1,3];
        //                                          #9..33
        //                                              GetReport(PurchHeader);
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..4
        //                                                  IF PurchSetup."Item Reorder Notific Email" THEN  //**Coretec
        //                                                    Selection := STRMENU(Text000,3)
        //                                                  ELSE
        //                                                    Selection := STRMENU(Text003,1);  //**Coretec
        //                                          #6..36
        //                                        END;
        //  
        //                           Target=Code(PROCEDURE 2) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PurchHeader DO
        //                                            CASE "Document Type" OF
        //                                              "Document Type"::Order:
        //                                          #4..6
        //                                                    PurchRcptHeader.SETRECFILTER;
        //                                                    PrintReport(ReportSelection.Usage::"P.Receipt");
        //                                                  END;
        //                                                  IF IsPrintingBothDocumentsForNonWindowsClient(Receive AND Invoice) THEN
        //                                                    IF NOT CONFIRM(DownloadInvoiceAlsoQst,TRUE) THEN
        //                                                      EXIT;
        //                                                  IF Invoice THEN BEGIN
        //                                                    PurchInvHeader."No." := "Last Posting No.";
        //                                                    PurchInvHeader.SETRECFILTER;
        //                                          #16..31
        //                                                    PurchShptHeader.SETRECFILTER;
        //                                                    PrintReport(ReportSelection.Usage::"P.Ret.Shpt.");
        //                                                  END;
        //                                                  IF IsPrintingBothDocumentsForNonWindowsClient(Ship AND Invoice) THEN
        //                                                    IF NOT CONFIRM(DownloadCrMemoAlsoQst,TRUE) THEN
        //                                                      EXIT;
        //                                                  IF Invoice THEN BEGIN
        //                                                    PurchCrMemoHeader."No." := "Last Posting No.";
        //                                                    PurchCrMemoHeader.SETRECFILTER;
        //                                          #41..50
        //                                                  PrintReport(ReportSelection.Usage::"P.Cr.Memo");
        //                                                END;
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..9
        //                                          #13..34
        //                                          #38..53
        //                                        END;
        //  
        //                           Target=GetReport(PROCEDURE 3) }
        //      { Deletion          ;Target=IsPrintingBothDocumentsForNonWindowsClient(PROCEDURE 5);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE IsPrintingBothDocumentsForNonWindowsClient@5(PrintBothDocuments@1000 : Boolean) : Boolean;
        //                             BEGIN
        //                               EXIT(PrintBothDocuments AND (CURRENTCLIENTTYPE <> CLIENTTYPE::Windows));
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=DownloadInvoiceAlsoQst(Variable 1011);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DownloadInvoiceAlsoQst@1011 : TextConst 'ENU=You can also download the Purchase - Invoice document now. Alternatively, you can access it from the Posted Purchase Invoices window later.\\Do you want to download the Purchase - Invoice document now?';
        //                           }
        //                            }
        //      { Deletion          ;Target=DownloadCrMemoAlsoQst(Variable 1009);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DownloadCrMemoAlsoQst@1009 : TextConst 'ENU=You can also download the Purchase - Credit Memo document now. Alternatively, you can access it from the Posted Purchase Credit Memos window later.\\Do you want to download the Purchase - Credit Memo document now?';
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=Selection(Variable 1010);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             Text003@1009 : TextConst 'ENU=&Receive';
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.46621;
        //                           ModifiedValue=NAVW17.00 }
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
