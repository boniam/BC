#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532075 "Purch.-Get Receipt74"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Purch.-Get Receipt"(Codeunit 74)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=02022017D;
        //      Time=172851T;
        //      Modified=Yes;
        //      Version List=NAVW18.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Purch.-Get Receipt"(Codeunit 74);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PurchRcptLine2 DO BEGIN
        //                                            SETFILTER("Qty. Rcd. Not Invoiced",'<>0');
        //                                            IF FIND('-') THEN BEGIN
        //                                              PurchLine.LOCKTABLE;
        //                                              PurchLine.SETRANGE("Document Type",PurchHeader."Document Type");
        //                                              PurchLine.SETRANGE("Document No.",PurchHeader."No.");
        //                                              PurchLine."Document Type" := PurchHeader."Document Type";
        //                                              PurchLine."Document No." := PurchHeader."No.";
        //  
        //                                              REPEAT
        //                                                IF PurchRcptHeader."No." <> "Document No." THEN BEGIN
        //                                          #12..35
        //                                                    GetItemChargeAssgnt(PurchRcptLine2,PurchLine."Qty. to Invoice");
        //                                                END;
        //                                              UNTIL NEXT = 0;
        //  
        //                                              CalcInvoiceDiscount(PurchLine);
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..8
        //                                              PurchLine."Order No." := PurchRcptLine."Order No.";
        //                                          #9..38
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           Target=CreateInvLines(PROCEDURE 1) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH ItemChargeAssgntPurch DO BEGIN
        //                                            SETRANGE("Document Type","Document Type");
        //                                            SETRANGE("Document No.","Document No.");
        //                                            SETRANGE("Document Line No.","Document Line No.");
        //                                            SETRANGE("Applies-to Doc. Type","Applies-to Doc. Type");
        //                                            SETRANGE("Applies-to Doc. No.","Applies-to Doc. No.");
        //                                            SETRANGE("Applies-to Doc. Line No.","Applies-to Doc. Line No.");
        //                                            CALCSUMS("Qty. to Assign");
        //                                            EXIT("Qty. to Assign");
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                          #5..10
        //                                        END;
        //  
        //                           Target=GetQtyAssignedInNewLine(PROCEDURE 4) }
        //      { Deletion          ;Target=CalcInvoiceDiscount(PROCEDURE 14);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CalcInvoiceDiscount@14(VAR PurchLine@1001 : Record "Purchase Line");
        //                             VAR
        //                               PurchSetup@1000 : Record "Purchases & Payables Setup";
        //                               PurchCalcDiscount@1002 : Codeunit "Purch.-Calc.Discount";
        //                             BEGIN
        //                               PurchSetup.GET;
        //                               IF PurchSetup."Calc. Inv. Discount" THEN
        //                                 PurchCalcDiscount.CalculateInvoiceDiscountOnLine(PurchLine);
        //                             END;
        //  
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.45243;
        //                           ModifiedValue=NAVW18.00 }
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
