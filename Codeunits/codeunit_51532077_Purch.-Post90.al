#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532077 "Purch.-Post90"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Purch.-Post"(Codeunit 90)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=01212017D;
        //      Time=174957T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Purch.-Post"(Codeunit 90);
        //    }
        //    CHANGES
        //    {
        //      { Insertion         ;Target=OnRun;
        //                           InsertAfter=SalesCommentLine(Variable 1018);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             SalesHeader@1041 : Record "Sales Header";
        //                           }
        //                            }
        //      { Insertion         ;Target=OnRun;
        //                           InsertAfter=RemQtyToInvoiceCurrLineBase(Variable 1012);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             BudgetControl@1016 : Codeunit "Budgetary Control";
        //                             Doc_Type@1015 : 'LPO,Requisition,Imprest,"Payment Voucher"';
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          OnBeforePostPurchaseDoc(Rec);
        //  
        //                                          ValidatePostingAndDocumentDate(Rec);
        //  
        //                                          IF PreviewMode THEN BEGIN
        //                                            CLEARALL;
        //                                            PreviewMode := TRUE;
        //                                          END ELSE
        //                                            CLEARALL;
        //  
        //                                          PurchHeader.COPY(Rec);
        //                                          WITH PurchHeader DO BEGIN
        //                                            CheckMandatoryHeaderFields(Rec);
        //                                            IF GenJnlCheckLine.DateNotAllowed("Posting Date") THEN
        //                                              FIELDERROR("Posting Date",Text045);
        //  
        //                                            CASE "Document Type" OF
        //                                              "Document Type"::Order:
        //                                                Ship := FALSE;
        //                                              "Document Type"::Invoice:
        //                                                BEGIN
        //                                                  Receive := TRUE;
        //                                                  Invoice := TRUE;
        //                                                  Ship := FALSE;
        //                                                END;
        //                                              "Document Type"::"Return Order":
        //                                                Receive := FALSE;
        //                                              "Document Type"::"Credit Memo":
        //                                                BEGIN
        //                                                  Receive := FALSE;
        //                                                  Invoice := TRUE;
        //                                                  Ship := TRUE;
        //                                                END;
        //                                            END;
        //  
        //                                            IF NOT (Receive OR Invoice OR Ship) THEN
        //                                              ERROR(
        //                                                Text025,
        //                                                FIELDCAPTION(Receive),FIELDCAPTION(Invoice),FIELDCAPTION(Ship));
        //  
        //                                            WhseReference := "Posting from Whse. Ref.";
        //                                            "Posting from Whse. Ref." := 0;
        //  
        //                                            IF Invoice THEN
        //                                              CreatePrepmtLines(PurchHeader,TempPrepmtPurchLine,TRUE);
        //  
        //                                            CheckDim;
        //  
        //                                            CheckPostRestrictions(PurchHeader);
        //  
        //                                            CheckICDocumentDuplicatePosting(PurchHeader);
        //  
        //                                            IF Invoice THEN BEGIN
        //                                              PurchLine.RESET;
        //                                              PurchLine.SETRANGE("Document Type","Document Type");
        //                                              PurchLine.SETRANGE("Document No.","No.");
        //                                              PurchLine.SETFILTER(Quantity,'<>0');
        //                                              IF "Document Type" IN ["Document Type"::Order,"Document Type"::"Return Order"] THEN
        //                                                PurchLine.SETFILTER("Qty. to Invoice",'<>0');
        //                                              Invoice := NOT PurchLine.ISEMPTY;
        //                                              IF Invoice AND (NOT Receive) AND
        //                                                 ("Document Type" = "Document Type"::Order)
        //                                              THEN BEGIN
        //                                                Invoice := FALSE;
        //                                                PurchLine.FINDSET;
        //                                                REPEAT
        //                                                  Invoice := (PurchLine."Quantity Received" - PurchLine."Quantity Invoiced") <> 0;
        //                                                UNTIL Invoice OR (PurchLine.NEXT = 0);
        //                                              END ELSE
        //                                                IF Invoice AND (NOT Ship) AND
        //                                                   ("Document Type" = "Document Type"::"Return Order")
        //                                                THEN BEGIN
        //                                                  Invoice := FALSE;
        //                                                  PurchLine.FINDSET;
        //                                                  REPEAT
        //                                                    Invoice := (PurchLine."Return Qty. Shipped" - PurchLine."Quantity Invoiced") <> 0;
        //                                                  UNTIL Invoice OR (PurchLine.NEXT = 0);
        //                                                END;
        //                                            END;
        //  
        //                                            IF Invoice THEN BEGIN
        //                                              CopyAndCheckItemCharge(PurchHeader);
        //                                              CheckDeferralPosting(PurchHeader);
        //                                            END;
        //  
        //                                            IF Invoice AND NOT ("Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"]) THEN
        //                                              TESTFIELD("Due Date");
        //  
        //                                            IF Receive THEN BEGIN
        //                                              PurchLine.RESET;
        //                                              PurchLine.SETRANGE("Document Type","Document Type");
        //                                              PurchLine.SETRANGE("Document No.","No.");
        //                                              PurchLine.SETFILTER(Quantity,'<>0');
        //                                              IF "Document Type" = "Document Type"::Order THEN
        //                                                PurchLine.SETFILTER("Qty. to Receive",'<>0');
        //                                              PurchLine.SETRANGE("Receipt No.",'');
        //                                              Receive := PurchLine.FINDFIRST;
        //                                              WhseReceive := TempWhseRcptHeader.FINDFIRST;
        //                                              WhseShip := TempWhseShptHeader.FINDFIRST;
        //                                              InvtPickPutaway := WhseReference <> 0;
        //                                              IF Receive THEN
        //                                                CheckTrackingSpecification(PurchLine);
        //                                              IF Receive AND NOT (WhseReceive OR WhseShip OR InvtPickPutaway) THEN
        //                                                CheckWarehouse(PurchLine);
        //                                            END;
        //  
        //                                            IF Ship THEN BEGIN
        //                                              PurchLine.RESET;
        //                                              PurchLine.SETRANGE("Document Type","Document Type");
        //                                              PurchLine.SETRANGE("Document No.","No.");
        //                                              PurchLine.SETFILTER(Quantity,'<>0');
        //                                              PurchLine.SETFILTER("Return Qty. to Ship",'<>0');
        //                                              PurchLine.SETRANGE("Return Shipment No.",'');
        //                                              Ship := PurchLine.FINDFIRST;
        //                                              WhseReceive := TempWhseRcptHeader.FINDFIRST;
        //                                              WhseShip := TempWhseShptHeader.FINDFIRST;
        //                                              InvtPickPutaway := WhseReference <> 0;
        //                                              IF Ship THEN
        //                                                CheckTrackingSpecification(PurchLine);
        //                                              IF Ship AND NOT (WhseShip OR WhseReceive OR InvtPickPutaway) THEN
        //                                                CheckWarehouse(PurchLine);
        //                                            END;
        //  
        //                                            IF NOT (Receive OR Invoice OR Ship) THEN
        //                                              IF NOT OnlyAssgntPosting THEN
        //                                                ERROR(Text001);
        //  
        //                                            IF Invoice THEN BEGIN
        //                                              PurchLine.RESET;
        //                                              PurchLine.SETRANGE("Document Type","Document Type");
        //                                              PurchLine.SETRANGE("Document No.","No.");
        //                                              PurchLine.SETFILTER("Sales Order Line No.",'<>0');
        //                                              IF PurchLine.FINDSET THEN
        //                                                REPEAT
        //                                                  SalesOrderLine.GET(
        //                                                    SalesOrderLine."Document Type"::Order,
        //                                                    PurchLine."Sales Order No.",PurchLine."Sales Order Line No.");
        //                                                  IF Receive AND
        //                                                     Invoice AND
        //                                                     (PurchLine."Qty. to Invoice" <> 0) AND
        //                                                     (PurchLine."Qty. to Receive" <> 0)
        //                                                  THEN
        //                                                    ERROR(Text002);
        //                                                  IF ABS(PurchLine."Quantity Received" - PurchLine."Quantity Invoiced") <
        //                                                     ABS(PurchLine."Qty. to Invoice")
        //                                                  THEN BEGIN
        //                                                    PurchLine."Qty. to Invoice" := PurchLine."Quantity Received" - PurchLine."Quantity Invoiced";
        //                                                    PurchLine."Qty. to Invoice (Base)" := PurchLine."Qty. Received (Base)" - PurchLine."Qty. Invoiced (Base)";
        //                                                  END;
        //                                                  IF ABS(PurchLine.Quantity - (PurchLine."Qty. to Invoice" + PurchLine."Quantity Invoiced")) <
        //                                                     ABS(SalesOrderLine.Quantity - SalesOrderLine."Quantity Invoiced")
        //                                                  THEN
        //                                                    ERROR(
        //                                                      Text003 +
        //                                                      Text004,
        //                                                      PurchLine."Sales Order No.");
        //                                                UNTIL PurchLine.NEXT = 0;
        //                                            END;
        //  
        //                                            InitProgressWindow(PurchHeader);
        //  
        //                                            GetGLSetup;
        //                                            PurchSetup.GET;
        //                                            GetCurrency;
        //  
        //                                            IF Invoice AND PurchSetup."Ext. Doc. No. Mandatory" THEN
        //                                              IF "Document Type" IN ["Document Type"::Order,"Document Type"::Invoice] THEN
        //                                                TESTFIELD("Vendor Invoice No.")
        //                                              ELSE
        //                                                TESTFIELD("Vendor Cr. Memo No.");
        //  
        //                                            IF Receive AND ("Receiving No." = '') THEN
        //                                              IF ("Document Type" = "Document Type"::Order) OR
        //                                                 (("Document Type" = "Document Type"::Invoice) AND PurchSetup."Receipt on Invoice")
        //                                              THEN BEGIN
        //                                                TESTFIELD("Receiving No. Series");
        //                                                "Receiving No." := NoSeriesMgt.GetNextNo("Receiving No. Series","Posting Date",TRUE);
        //                                                ModifyHeader := TRUE;
        //                                              END;
        //  
        //                                            IF Ship AND ("Return Shipment No." = '') THEN
        //                                              IF ("Document Type" = "Document Type"::"Return Order") OR
        //                                                 (("Document Type" = "Document Type"::"Credit Memo") AND PurchSetup."Return Shipment on Credit Memo")
        //                                              THEN BEGIN
        //                                                TESTFIELD("Return Shipment No. Series");
        //                                                "Return Shipment No." := NoSeriesMgt.GetNextNo("Return Shipment No. Series","Posting Date",TRUE);
        //                                                ModifyHeader := TRUE;
        //                                              END;
        //  
        //                                            IF Invoice AND ("Posting No." = '') THEN BEGIN
        //                                              IF ("No. Series" <> '') OR
        //                                                 ("Document Type" IN ["Document Type"::Order,"Document Type"::"Return Order"])
        //                                              THEN
        //                                                TESTFIELD("Posting No. Series");
        //                                              IF ("No. Series" <> "Posting No. Series") OR
        //                                                 ("Document Type" IN ["Document Type"::Order,"Document Type"::"Return Order"])
        //                                              THEN BEGIN
        //                                                IF NOT PreviewMode THEN BEGIN
        //                                                  "Posting No." := NoSeriesMgt.GetNextNo("Posting No. Series","Posting Date",TRUE);
        //                                                  ModifyHeader := TRUE;
        //                                                END ELSE
        //                                                  "Posting No." := '***';
        //                                              END;
        //                                            END;
        //  
        //                                            IF NOT ItemChargeAssgntOnly THEN BEGIN
        //                                              PurchLine.RESET;
        //                                              PurchLine.SETRANGE("Document Type","Document Type");
        //                                              PurchLine.SETRANGE("Document No.","No.");
        //                                              PurchLine.SETFILTER("Sales Order Line No.",'<>0');
        //                                              IF PurchLine.FINDSET THEN BEGIN
        //                                                DropShipOrder := TRUE;
        //                                                IF Receive THEN
        //                                                  REPEAT
        //                                                    IF SalesOrderHeader."No." <> PurchLine."Sales Order No." THEN BEGIN
        //                                                      SalesOrderHeader.GET(
        //                                                        SalesOrderHeader."Document Type"::Order,
        //                                                        PurchLine."Sales Order No.");
        //                                                      SalesOrderHeader.TESTFIELD("Bill-to Customer No.");
        //                                                      SalesOrderHeader.Ship := TRUE;
        //                                                      CODEUNIT.RUN(CODEUNIT::"Release Sales Document",SalesOrderHeader);
        //                                                      IF SalesOrderHeader."Shipping No." = '' THEN BEGIN
        //                                                        SalesOrderHeader.TESTFIELD("Shipping No. Series");
        //                                                        SalesOrderHeader."Shipping No." :=
        //                                                          NoSeriesMgt.GetNextNo(SalesOrderHeader."Shipping No. Series","Posting Date",TRUE);
        //                                                        SalesOrderHeader.MODIFY;
        //                                                        ModifyHeader := TRUE;
        //                                                      END;
        //                                                    END;
        //                                                  UNTIL PurchLine.NEXT = 0;
        //                                              END;
        //                                            END;
        //                                            OnBeforePostCommitPurchaseDoc(Rec,GenJnlPostLine,PreviewMode,ModifyHeader);
        //                                            IF NOT PreviewMode AND ModifyHeader THEN BEGIN
        //                                              MODIFY;
        //                                              COMMIT;
        //                                            END;
        //  
        //                                            IF PurchSetup."Calc. Inv. Discount" AND
        //                                               (Status <> Status::Open) AND
        //                                               NOT ItemChargeAssgntOnly
        //                                            THEN BEGIN
        //                                              PurchLine.RESET;
        //                                              PurchLine.SETRANGE("Document Type","Document Type");
        //                                              PurchLine.SETRANGE("Document No.","No.");
        //                                              PurchLine.FINDFIRST;
        //                                              TempInvoice := Invoice;
        //                                              TempRcpt := Receive;
        //                                              TempReturn := Ship;
        //                                              PurchCalcDisc.RUN(PurchLine);
        //                                              GET("Document Type","No.");
        //                                              Invoice := TempInvoice;
        //                                              Receive := TempRcpt;
        //                                              Ship := TempReturn;
        //                                              IF NOT PreviewMode THEN
        //                                                COMMIT;
        //                                            END;
        //  
        //                                            IF (Status = Status::Open) OR (Status = Status::"Pending Prepayment") THEN BEGIN
        //                                              TempInvoice := Invoice;
        //                                              TempRcpt := Receive;
        //                                              TempReturn := Ship;
        //                                              PrevStatus := Status;
        //                                              CODEUNIT.RUN(CODEUNIT::"Release Purchase Document",PurchHeader);
        //                                              TESTFIELD(Status,Status::Released);
        //                                              Status := PrevStatus;
        //                                              Invoice := TempInvoice;
        //                                              Receive := TempRcpt;
        //                                              Ship := TempReturn;
        //                                              IF PreviewMode AND ("Posting No." = '') THEN
        //                                                "Posting No." := '***';
        //                                              IF NOT PreviewMode THEN BEGIN
        //                                                MODIFY;
        //                                                COMMIT;
        //                                              END;
        //                                              Status := Status::Released;
        //                                            END;
        //  
        //                                            IF Receive OR Ship THEN
        //                                              ArchiveUnpostedOrder(PurchHeader);
        //  
        //                                            CheckICPartnerBlocked(PurchHeader);
        //                                            SendICDocument(PurchHeader,ModifyHeader);
        //                                            UpdateHandledICInboxTransaction(PurchHeader);
        //  
        //                                            LockTables;
        //  
        //                                            SourceCodeSetup.GET;
        //                                            SrcCode := SourceCodeSetup.Purchases;
        //  
        //                                            // Insert receipt header
        //                                            IF Receive THEN BEGIN
        //                                              IF ("Document Type" = "Document Type"::Order) OR
        //                                                 (("Document Type" = "Document Type"::Invoice) AND PurchSetup."Receipt on Invoice")
        //                                              THEN BEGIN
        //                                                IF DropShipOrder THEN BEGIN
        //                                                  PurchRcptHeader.LOCKTABLE;
        //                                                  PurchRcptLine.LOCKTABLE;
        //                                                  SalesShptHeader.LOCKTABLE;
        //                                                  SalesShptLine.LOCKTABLE;
        //                                                END;
        //                                                InsertReceiptHeader(PurchHeader,PurchRcptHeader);
        //                                              END;
        //                                              ServItemMgt.CopyReservation(PurchHeader);
        //                                            END;
        //                                            // Insert return shipment header
        //                                            IF Ship THEN
        //                                              IF ("Document Type" = "Document Type"::"Return Order") OR
        //                                                 (("Document Type" = "Document Type"::"Credit Memo") AND PurchSetup."Return Shipment on Credit Memo")
        //                                              THEN
        //                                                InsertReturnShipmentHeader(PurchHeader,ReturnShptHeader);
        //  
        //                                            // Insert invoice header or credit memo header
        //                                            IF Invoice THEN
        //                                              IF "Document Type" IN ["Document Type"::Order,"Document Type"::Invoice] THEN BEGIN
        //                                                InsertInvoiceHeader(PurchHeader,PurchInvHeader);
        //                                                GenJnlLineDocType := GenJnlLine."Document Type"::Invoice;
        //                                                GenJnlLineDocNo := PurchInvHeader."No.";
        //                                                GenJnlLineExtDocNo := "Vendor Invoice No.";
        //                                              END ELSE BEGIN // Credit Memo
        //                                                InsertCrMemoHeader(PurchHeader,PurchCrMemoHeader);
        //                                                GenJnlLineDocType := GenJnlLine."Document Type"::"Credit Memo";
        //                                                GenJnlLineDocNo := PurchCrMemoHeader."No.";
        //                                                GenJnlLineExtDocNo := "Vendor Cr. Memo No.";
        //                                              END;
        //  
        //                                            UpdateIncomingDocument("Incoming Document Entry No.","Posting Date",GenJnlLineDocNo);
        //  
        //                                            // Lines
        //                                            TempDeferralHeader.DELETEALL;
        //                                            TempDeferralLine.DELETEALL;
        //                                            InvPostingBuffer[1].DELETEALL;
        //                                            DropShptPostBuffer.DELETEALL;
        //                                            EverythingInvoiced := TRUE;
        //  
        //                                            PurchLine.RESET;
        //                                            PurchLine.SETRANGE("Document Type","Document Type");
        //                                            PurchLine.SETRANGE("Document No.","No.");
        //                                            LineCount := 0;
        //                                            RoundingLineInserted := FALSE;
        //                                            MergePurchLines(PurchHeader,PurchLine,TempPrepmtPurchLine,TempCombinedPurchLine);
        //                                            AdjustFinalInvWith100PctPrepmt(TempCombinedPurchLine);
        //  
        //                                            TempVATAmountLineRemainder.DELETEALL;
        //                                            PurchLine.CalcVATAmountLines(1,PurchHeader,TempCombinedPurchLine,TempVATAmountLine);
        //  
        //                                            PurchaseLinesProcessed := FALSE;
        //                                            IF PurchLine.FINDSET THEN
        //                                              REPEAT
        //                                                IF PurchLine.Type = PurchLine.Type::Item THEN
        //                                                  DummyTrackingSpecification.CheckItemTrackingQuantity(
        //                                                    DATABASE::"Purchase Line",PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.",
        //                                                    PurchLine."Qty. to Receive (Base)",PurchLine."Qty. to Invoice (Base)",Receive,Invoice);
        //                                                IF PurchLine."Job No." <> '' THEN
        //                                                  PurchLine.TESTFIELD("Job Task No.");
        //                                                ItemJnlRollRndg := FALSE;
        //                                                LineCount := LineCount + 1;
        //                                                IF GUIALLOWED THEN
        //                                                  Window.UPDATE(2,LineCount);
        //                                                IF PurchLine.Type = PurchLine.Type::"Charge (Item)" THEN BEGIN
        //                                                  PurchLine.TESTFIELD(Amount);
        //                                                  PurchLine.TESTFIELD("Job No.",'');
        //                                                END;
        //  
        //                                                IF PurchLine.Type = PurchLine.Type::Item THEN
        //                                                  CostBaseAmount := PurchLine."Line Amount";
        //                                                UpdateQtyPerUnitOfMeasure(PurchLine);
        //                                                IF PurchLine.Type = PurchLine.Type::"Fixed Asset" THEN BEGIN
        //                                                  PurchLine.TESTFIELD("Job No.",'');
        //                                                  PurchLine.TESTFIELD("Depreciation Book Code");
        //                                                  PurchLine.TESTFIELD("FA Posting Type");
        //                                                  FA.GET(PurchLine."No.");
        //                                                  DeprBook.GET(PurchLine."Depreciation Book Code");
        //                                                  FA.TESTFIELD("Budgeted Asset",FALSE);
        //                                                  IF PurchLine."Budgeted FA No." <> '' THEN BEGIN
        //                                                    FA.GET(PurchLine."Budgeted FA No.");
        //                                                    FA.TESTFIELD("Budgeted Asset",TRUE);
        //                                                  END;
        //                                                  IF PurchLine."FA Posting Type" = PurchLine."FA Posting Type"::Maintenance THEN BEGIN
        //                                                    PurchLine.TESTFIELD("Insurance No.",'');
        //                                                    PurchLine.TESTFIELD("Depr. until FA Posting Date",FALSE);
        //                                                    PurchLine.TESTFIELD("Depr. Acquisition Cost",FALSE);
        //                                                    DeprBook.TESTFIELD("G/L Integration - Maintenance",TRUE);
        //                                                  END;
        //                                                  IF PurchLine."FA Posting Type" = PurchLine."FA Posting Type"::"Acquisition Cost" THEN BEGIN
        //                                                    PurchLine.TESTFIELD("Maintenance Code",'');
        //                                                    DeprBook.TESTFIELD("G/L Integration - Acq. Cost",TRUE);
        //                                                  END;
        //                                                  IF PurchLine."Insurance No." <> '' THEN BEGIN
        //                                                    FASetup.GET;
        //                                                    FASetup.TESTFIELD("Insurance Depr. Book",PurchLine."Depreciation Book Code");
        //                                                  END;
        //                                                END ELSE BEGIN
        //                                                  PurchLine.TESTFIELD("Depreciation Book Code",'');
        //                                                  PurchLine.TESTFIELD("FA Posting Type",0);
        //                                                  PurchLine.TESTFIELD("Maintenance Code",'');
        //                                                  PurchLine.TESTFIELD("Insurance No.",'');
        //                                                  PurchLine.TESTFIELD("Depr. until FA Posting Date",FALSE);
        //                                                  PurchLine.TESTFIELD("Depr. Acquisition Cost",FALSE);
        //                                                  PurchLine.TESTFIELD("Budgeted FA No.",'');
        //                                                  PurchLine.TESTFIELD("FA Posting Date",0D);
        //                                                  PurchLine.TESTFIELD("Salvage Value",0);
        //                                                  PurchLine.TESTFIELD("Duplicate in Depreciation Book",'');
        //                                                  PurchLine.TESTFIELD("Use Duplication List",FALSE);
        //                                                END;
        //  
        //                                                CASE "Document Type" OF
        //                                                  "Document Type"::Order:
        //                                                    PurchLine.TESTFIELD("Return Qty. to Ship",0);
        //                                                  "Document Type"::Invoice:
        //                                                    BEGIN
        //                                                      IF PurchLine."Receipt No." = '' THEN
        //                                                        PurchLine.TESTFIELD("Qty. to Receive",PurchLine.Quantity);
        //                                                      PurchLine.TESTFIELD("Return Qty. to Ship",0);
        //                                                      PurchLine.TESTFIELD("Qty. to Invoice",PurchLine.Quantity);
        //                                                    END;
        //                                                  "Document Type"::"Return Order":
        //                                                    PurchLine.TESTFIELD("Qty. to Receive",0);
        //                                                  "Document Type"::"Credit Memo":
        //                                                    BEGIN
        //                                                      IF PurchLine."Return Shipment No." = '' THEN
        //                                                        PurchLine.TESTFIELD("Return Qty. to Ship",PurchLine.Quantity);
        //                                                      PurchLine.TESTFIELD("Qty. to Receive",0);
        //                                                      PurchLine.TESTFIELD("Qty. to Invoice",PurchLine.Quantity);
        //                                                    END;
        //                                                END;
        //  
        //                                                IF NOT (Receive OR RoundingLineInserted) THEN BEGIN
        //                                                  PurchLine."Qty. to Receive" := 0;
        //                                                  PurchLine."Qty. to Receive (Base)" := 0;
        //                                                END;
        //  
        //                                                IF NOT (Ship OR RoundingLineInserted) THEN BEGIN
        //                                                  PurchLine."Return Qty. to Ship" := 0;
        //                                                  PurchLine."Return Qty. to Ship (Base)" := 0;
        //                                                END;
        //  
        //                                                IF ("Document Type" = "Document Type"::Invoice) AND (PurchLine."Receipt No." <> '') THEN BEGIN
        //                                                  PurchLine."Quantity Received" := PurchLine.Quantity;
        //                                                  PurchLine."Qty. Received (Base)" := PurchLine."Quantity (Base)";
        //                                                  PurchLine."Qty. to Receive" := 0;
        //                                                  PurchLine."Qty. to Receive (Base)" := 0;
        //                                                END;
        //  
        //                                                IF ("Document Type" = "Document Type"::"Credit Memo") AND (PurchLine."Return Shipment No." <> '')
        //                                                THEN BEGIN
        //                                                  PurchLine."Return Qty. Shipped" := PurchLine.Quantity;
        //                                                  PurchLine."Return Qty. Shipped (Base)" := PurchLine."Quantity (Base)";
        //                                                  PurchLine."Return Qty. to Ship" := 0;
        //                                                  PurchLine."Return Qty. to Ship (Base)" := 0;
        //                                                END;
        //  
        //                                                IF Invoice THEN BEGIN
        //                                                  IF ABS(PurchLine."Qty. to Invoice") > ABS(PurchLine.MaxQtyToInvoice) THEN
        //                                                    PurchLine.InitQtyToInvoice;
        //                                                END ELSE BEGIN
        //                                                  PurchLine."Qty. to Invoice" := 0;
        //                                                  PurchLine."Qty. to Invoice (Base)" := 0;
        //                                                END;
        //  
        //                                                IF PurchLine."Qty. to Invoice" + PurchLine."Quantity Invoiced" <> PurchLine.Quantity THEN
        //                                                  EverythingInvoiced := FALSE;
        //  
        //                                                IF PurchLine.Quantity <> 0 THEN BEGIN
        //                                                  PurchLine.TESTFIELD("No.");
        //                                                  PurchLine.TESTFIELD(Type);
        //                                                  PurchLine.TESTFIELD("Gen. Bus. Posting Group");
        //                                                  PurchLine.TESTFIELD("Gen. Prod. Posting Group");
        //                                                  DivideAmount(1,PurchLine."Qty. to Invoice",TempVATAmountLine,TempVATAmountLineRemainder);
        //                                                END ELSE
        //                                                  PurchLine.TESTFIELD(Amount,0);
        //  
        //                                                CheckItemReservDisruption;
        //                                                RoundAmount(PurchLine."Qty. to Invoice");
        //  
        //                                                IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN BEGIN
        //                                                  ReverseAmount(PurchLine);
        //                                                  ReverseAmount(PurchLineACY);
        //                                                END;
        //  
        //                                                RemQtyToBeInvoiced := PurchLine."Qty. to Invoice";
        //                                                RemQtyToBeInvoicedBase := PurchLine."Qty. to Invoice (Base)";
        //  
        //                                                // Job Credit Memo Item Qty Check
        //                                                IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN
        //                                                  IF (PurchLine."Job No." <> '') AND (PurchLine.Type = PurchLine.Type::Item) AND
        //                                                     (PurchLine."Qty. to Invoice" <> 0)
        //                                                  THEN
        //                                                    JobPostLine.CheckItemQuantityPurchCredit(Rec,PurchLine);
        //  
        //                                                // Item Tracking:
        //                                                IF NOT PurchLine."Prepayment Line" THEN BEGIN
        //                                                  IF Invoice THEN
        //                                                    IF PurchLine."Qty. to Invoice" = 0 THEN
        //                                                      TrackingSpecificationExists := FALSE
        //                                                    ELSE
        //                                                      TrackingSpecificationExists :=
        //                                                        ReservePurchLine.RetrieveInvoiceSpecification(PurchLine,TempInvoicingSpecification);
        //                                                  EndLoop := FALSE;
        //  
        //                                                  IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN BEGIN
        //                                                    IF ABS(RemQtyToBeInvoiced) > ABS(PurchLine."Return Qty. to Ship") THEN BEGIN
        //                                                      ReturnShptLine.RESET;
        //                                                      CASE "Document Type" OF
        //                                                        "Document Type"::"Return Order":
        //                                                          BEGIN
        //                                                            ReturnShptLine.SETCURRENTKEY("Return Order No.","Return Order Line No.");
        //                                                            ReturnShptLine.SETRANGE("Return Order No.",PurchLine."Document No.");
        //                                                            ReturnShptLine.SETRANGE("Return Order Line No.",PurchLine."Line No.");
        //                                                          END;
        //                                                        "Document Type"::"Credit Memo":
        //                                                          BEGIN
        //                                                            ReturnShptLine.SETRANGE("Document No.",PurchLine."Return Shipment No.");
        //                                                            ReturnShptLine.SETRANGE("Line No.",PurchLine."Return Shipment Line No.");
        //                                                          END;
        //                                                      END;
        //                                                      ReturnShptLine.SETFILTER("Return Qty. Shipped Not Invd.",'<>0');
        //                                                      IF ReturnShptLine.FINDSET(TRUE,FALSE) THEN BEGIN
        //                                                        ItemJnlRollRndg := TRUE;
        //                                                        REPEAT
        //                                                          IF TrackingSpecificationExists THEN BEGIN  // Item Tracking
        //                                                            ItemEntryRelation.GET(TempInvoicingSpecification."Item Ledger Entry No.");
        //                                                            ReturnShptLine.GET(ItemEntryRelation."Source ID",ItemEntryRelation."Source Ref. No.");
        //                                                          END ELSE
        //                                                            ItemEntryRelation."Item Entry No." := ReturnShptLine."Item Shpt. Entry No.";
        //                                                          ReturnShptLine.TESTFIELD("Buy-from Vendor No.",PurchLine."Buy-from Vendor No.");
        //                                                          ReturnShptLine.TESTFIELD(Type,PurchLine.Type);
        //                                                          ReturnShptLine.TESTFIELD("No.",PurchLine."No.");
        //                                                          ReturnShptLine.TESTFIELD("Gen. Bus. Posting Group",PurchLine."Gen. Bus. Posting Group");
        //                                                          ReturnShptLine.TESTFIELD("Gen. Prod. Posting Group",PurchLine."Gen. Prod. Posting Group");
        //                                                          ReturnShptLine.TESTFIELD("Job No.",PurchLine."Job No.");
        //                                                          ReturnShptLine.TESTFIELD("Unit of Measure Code",PurchLine."Unit of Measure Code");
        //                                                          ReturnShptLine.TESTFIELD("Variant Code",PurchLine."Variant Code");
        //                                                          ReturnShptLine.TESTFIELD("Prod. Order No.",PurchLine."Prod. Order No.");
        //                                                          IF PurchLine."Qty. to Invoice" * ReturnShptLine.Quantity > 0 THEN
        //                                                            PurchLine.FIELDERROR("Qty. to Invoice",Text028);
        //                                                          IF TrackingSpecificationExists THEN BEGIN  // Item Tracking
        //                                                            QtyToBeInvoiced := TempInvoicingSpecification."Qty. to Invoice";
        //                                                            QtyToBeInvoicedBase := TempInvoicingSpecification."Qty. to Invoice (Base)";
        //                                                          END ELSE BEGIN
        //                                                            QtyToBeInvoiced := RemQtyToBeInvoiced - PurchLine."Return Qty. to Ship";
        //                                                            QtyToBeInvoicedBase := RemQtyToBeInvoicedBase - PurchLine."Return Qty. to Ship (Base)";
        //                                                          END;
        //                                                          IF ABS(QtyToBeInvoiced) >
        //                                                             ABS(ReturnShptLine.Quantity - ReturnShptLine."Quantity Invoiced")
        //                                                          THEN BEGIN
        //                                                            QtyToBeInvoiced := ReturnShptLine."Quantity Invoiced" - ReturnShptLine.Quantity;
        //                                                            QtyToBeInvoicedBase := ReturnShptLine."Qty. Invoiced (Base)" - ReturnShptLine."Quantity (Base)";
        //                                                          END;
        //  
        //                                                          IF TrackingSpecificationExists THEN
        //                                                            ItemTrackingMgt.AdjustQuantityRounding(
        //                                                              RemQtyToBeInvoiced,QtyToBeInvoiced,
        //                                                              RemQtyToBeInvoicedBase,QtyToBeInvoicedBase);
        //  
        //                                                          RemQtyToBeInvoiced := RemQtyToBeInvoiced - QtyToBeInvoiced;
        //                                                          RemQtyToBeInvoicedBase := RemQtyToBeInvoicedBase - QtyToBeInvoicedBase;
        //                                                          ReturnShptLine."Quantity Invoiced" :=
        //                                                            ReturnShptLine."Quantity Invoiced" - QtyToBeInvoiced;
        //                                                          ReturnShptLine."Qty. Invoiced (Base)" :=
        //                                                            ReturnShptLine."Qty. Invoiced (Base)" - QtyToBeInvoicedBase;
        //                                                          ReturnShptLine."Return Qty. Shipped Not Invd." :=
        //                                                            ReturnShptLine.Quantity - ReturnShptLine."Quantity Invoiced";
        //                                                          ReturnShptLine.MODIFY;
        //                                                          IF PurchLine.Type = PurchLine.Type::Item THEN
        //                                                            PostItemJnlLine(
        //                                                              PurchLine,
        //                                                              0,0,
        //                                                              QtyToBeInvoiced,QtyToBeInvoicedBase,
        //                                                              ItemEntryRelation."Item Entry No.",'',TempInvoicingSpecification);
        //                                                          IF TrackingSpecificationExists THEN
        //                                                            EndLoop := (TempInvoicingSpecification.NEXT = 0)
        //                                                          ELSE
        //                                                            EndLoop :=
        //                                                              (ReturnShptLine.NEXT = 0) OR (ABS(RemQtyToBeInvoiced) <= ABS(PurchLine."Return Qty. to Ship"));
        //                                                        UNTIL EndLoop;
        //                                                      END ELSE
        //                                                        ERROR(
        //                                                          Text029,
        //                                                          PurchLine."Return Shipment Line No.",PurchLine."Return Shipment No.");
        //                                                    END;
        //  
        //                                                    IF ABS(RemQtyToBeInvoiced) > ABS(PurchLine."Return Qty. to Ship") THEN BEGIN
        //                                                      IF "Document Type" = "Document Type"::"Credit Memo" THEN
        //                                                        ERROR(
        //                                                          Text039,
        //                                                          ReturnShptLine."Document No.");
        //                                                      ERROR(Text040);
        //                                                    END;
        //                                                  END ELSE BEGIN
        //                                                    IF ABS(RemQtyToBeInvoiced) > ABS(PurchLine."Qty. to Receive") THEN BEGIN
        //                                                      PurchRcptLine.RESET;
        //                                                      CASE "Document Type" OF
        //                                                        "Document Type"::Order:
        //                                                          BEGIN
        //                                                            PurchRcptLine.SETCURRENTKEY("Order No.","Order Line No.");
        //                                                            PurchRcptLine.SETRANGE("Order No.",PurchLine."Document No.");
        //                                                            PurchRcptLine.SETRANGE("Order Line No.",PurchLine."Line No.");
        //                                                          END;
        //                                                        "Document Type"::Invoice:
        //                                                          BEGIN
        //                                                            PurchRcptLine.SETRANGE("Document No.",PurchLine."Receipt No.");
        //                                                            PurchRcptLine.SETRANGE("Line No.",PurchLine."Receipt Line No.");
        //                                                          END;
        //                                                      END;
        //  
        //                                                      PurchRcptLine.SETFILTER("Qty. Rcd. Not Invoiced",'<>0');
        //                                                      IF PurchRcptLine.FINDSET(TRUE,FALSE) THEN BEGIN
        //                                                        ItemJnlRollRndg := TRUE;
        //                                                        REPEAT
        //                                                          IF TrackingSpecificationExists THEN BEGIN
        //                                                            ItemEntryRelation.GET(TempInvoicingSpecification."Item Ledger Entry No.");
        //                                                            PurchRcptLine.GET(ItemEntryRelation."Source ID",ItemEntryRelation."Source Ref. No.");
        //                                                          END ELSE
        //                                                            ItemEntryRelation."Item Entry No." := PurchRcptLine."Item Rcpt. Entry No.";
        //                                                          UpdateRemainingQtyToBeInvoiced(RemQtyToInvoiceCurrLine,RemQtyToInvoiceCurrLineBase,PurchRcptLine);
        //                                                          PurchRcptLine.TESTFIELD("Buy-from Vendor No.",PurchLine."Buy-from Vendor No.");
        //                                                          PurchRcptLine.TESTFIELD(Type,PurchLine.Type);
        //                                                          PurchRcptLine.TESTFIELD("No.",PurchLine."No.");
        //                                                          PurchRcptLine.TESTFIELD("Gen. Bus. Posting Group",PurchLine."Gen. Bus. Posting Group");
        //                                                          PurchRcptLine.TESTFIELD("Gen. Prod. Posting Group",PurchLine."Gen. Prod. Posting Group");
        //                                                          PurchRcptLine.TESTFIELD("Job No.",PurchLine."Job No.");
        //                                                          PurchRcptLine.TESTFIELD("Unit of Measure Code",PurchLine."Unit of Measure Code");
        //                                                          PurchRcptLine.TESTFIELD("Variant Code",PurchLine."Variant Code");
        //                                                          PurchRcptLine.TESTFIELD("Prod. Order No.",PurchLine."Prod. Order No.");
        //  
        //                                                          UpdateQtyToBeInvoiced(
        //                                                            QtyToBeInvoiced,QtyToBeInvoicedBase,
        //                                                            TrackingSpecificationExists,PurchLine,PurchRcptLine,
        //                                                            TempInvoicingSpecification);
        //  
        //                                                          IF TrackingSpecificationExists THEN
        //                                                            ItemTrackingMgt.AdjustQuantityRounding(
        //                                                              RemQtyToInvoiceCurrLine,QtyToBeInvoiced,
        //                                                              RemQtyToInvoiceCurrLineBase,QtyToBeInvoicedBase);
        //  
        //                                                          RemQtyToBeInvoiced := RemQtyToBeInvoiced - QtyToBeInvoiced;
        //                                                          RemQtyToBeInvoicedBase := RemQtyToBeInvoicedBase - QtyToBeInvoicedBase;
        //                                                          UpdateInvoicedQtyOnPurchRcptLine(PurchRcptLine,QtyToBeInvoiced,QtyToBeInvoicedBase);
        //                                                          IF PurchLine.Type = PurchLine.Type::Item THEN
        //                                                            PostItemJnlLine(
        //                                                              PurchLine,
        //                                                              0,0,
        //                                                              QtyToBeInvoiced,QtyToBeInvoicedBase,
        //                                                              ItemEntryRelation."Item Entry No.",'',TempInvoicingSpecification);
        //                                                          IF TrackingSpecificationExists THEN
        //                                                            EndLoop := (TempInvoicingSpecification.NEXT = 0)
        //                                                          ELSE
        //                                                            EndLoop :=
        //                                                              (PurchRcptLine.NEXT = 0) OR (ABS(RemQtyToBeInvoiced) <= ABS(PurchLine."Qty. to Receive"));
        //                                                        UNTIL EndLoop;
        //                                                      END ELSE
        //                                                        ERROR(
        //                                                          Text030,
        //                                                          PurchLine."Receipt Line No.",PurchLine."Receipt No.");
        //                                                    END;
        //  
        //                                                    IF ABS(RemQtyToBeInvoiced) > ABS(PurchLine."Qty. to Receive") THEN BEGIN
        //                                                      IF "Document Type" = "Document Type"::Invoice THEN
        //                                                        ERROR(
        //                                                          Text031,
        //                                                          PurchRcptLine."Document No.");
        //                                                      ERROR(Text014);
        //                                                    END;
        //                                                  END;
        //  
        //                                                  IF TrackingSpecificationExists THEN
        //                                                    SaveInvoiceSpecification(TempInvoicingSpecification);
        //                                                END;
        //  
        //                                                CASE PurchLine.Type OF
        //                                                  PurchLine.Type::"G/L Account":
        //                                                    IF (PurchLine."No." <> '') AND NOT PurchLine."System-Created Entry" THEN BEGIN
        //                                                      GLAcc.GET(PurchLine."No.");
        //                                                      GLAcc.TESTFIELD("Direct Posting");
        //                                                      IF (PurchLine."Job No." <> '') AND (PurchLine."Qty. to Invoice" <> 0) THEN BEGIN
        //                                                        CreateJobPurchLine(JobPurchLine,PurchLine,"Prices Including VAT");
        //                                                        JobPostLine.PostJobOnPurchaseLine(PurchHeader,PurchInvHeader,PurchCrMemoHeader,JobPurchLine,SrcCode);
        //                                                      END;
        //                                                      IF (PurchLine."IC Partner Code" <> '') AND Invoice THEN
        //                                                        InsertICGenJnlLine(TempPurchLine,ICGenJnlLineNo);
        //                                                    END;
        //                                                  PurchLine.Type::Item:
        //                                                    BEGIN
        //                                                      IF RemQtyToBeInvoiced <> 0 THEN
        //                                                        ItemLedgShptEntryNo :=
        //                                                          PostItemJnlLine(
        //                                                            PurchLine,
        //                                                            RemQtyToBeInvoiced,RemQtyToBeInvoicedBase,
        //                                                            RemQtyToBeInvoiced,RemQtyToBeInvoicedBase,
        //                                                            0,'',DummyTrackingSpecification);
        //                                                      IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN BEGIN
        //                                                        IF ABS(PurchLine."Return Qty. to Ship") > ABS(RemQtyToBeInvoiced) THEN
        //                                                          ItemLedgShptEntryNo :=
        //                                                            PostItemJnlLine(
        //                                                              PurchLine,
        //                                                              PurchLine."Return Qty. to Ship" - RemQtyToBeInvoiced,
        //                                                              PurchLine."Return Qty. to Ship (Base)" - RemQtyToBeInvoicedBase,
        //                                                              0,0,0,'',DummyTrackingSpecification);
        //                                                      END ELSE BEGIN
        //                                                        IF ABS(PurchLine."Qty. to Receive") > ABS(RemQtyToBeInvoiced) THEN
        //                                                          ItemLedgShptEntryNo :=
        //                                                            PostItemJnlLine(
        //                                                              PurchLine,
        //                                                              PurchLine."Qty. to Receive" - RemQtyToBeInvoiced,
        //                                                              PurchLine."Qty. to Receive (Base)" - RemQtyToBeInvoicedBase,
        //                                                              0,0,0,'',DummyTrackingSpecification);
        //                                                        IF (PurchLine."Qty. to Receive" <> 0) AND
        //                                                           (PurchLine."Sales Order Line No." <> 0)
        //                                                        THEN BEGIN
        //                                                          DropShptPostBuffer."Order No." := PurchLine."Sales Order No.";
        //                                                          DropShptPostBuffer."Order Line No." := PurchLine."Sales Order Line No.";
        //                                                          DropShptPostBuffer.Quantity := PurchLine."Qty. to Receive";
        //                                                          DropShptPostBuffer."Quantity (Base)" := PurchLine."Qty. to Receive (Base)";
        //                                                          DropShptPostBuffer."Item Shpt. Entry No." :=
        //                                                            PostAssocItemJnlLine(DropShptPostBuffer.Quantity,DropShptPostBuffer."Quantity (Base)");
        //                                                          DropShptPostBuffer.INSERT;
        //                                                        END;
        //                                                      END;
        //                                                    END;
        //                                                  3:
        //                                                    ERROR(Text015);
        //                                                  PurchLine.Type::"Charge (Item)":
        //                                                    IF (Invoice AND (PurchLine."Qty. to Invoice" <> 0)) OR ItemChargeAssgntOnly THEN BEGIN
        //                                                      ItemJnlRollRndg := TRUE;
        //                                                      PurchaseLineBackup.COPY(PurchLine);
        //                                                      IF FindTempItemChargeAssgntPurch(PurchaseLineBackup."Line No.") THEN
        //                                                        REPEAT
        //                                                          IF ItemChargeAssgntOnly AND (GenJnlLineDocNo = '') THEN
        //                                                            GenJnlLineDocNo := TempItemChargeAssgntPurch."Applies-to Doc. No.";
        //                                                          CASE TempItemChargeAssgntPurch."Applies-to Doc. Type" OF
        //                                                            TempItemChargeAssgntPurch."Applies-to Doc. Type"::Receipt:
        //                                                              BEGIN
        //                                                                PostItemChargePerRcpt(PurchaseLineBackup);
        //                                                                TempItemChargeAssgntPurch.MARK(TRUE);
        //                                                              END;
        //                                                            TempItemChargeAssgntPurch."Applies-to Doc. Type"::"Transfer Receipt":
        //                                                              BEGIN
        //                                                                PostItemChargePerTransfer(PurchaseLineBackup);
        //                                                                TempItemChargeAssgntPurch.MARK(TRUE);
        //                                                              END;
        //                                                            TempItemChargeAssgntPurch."Applies-to Doc. Type"::"Return Shipment":
        //                                                              BEGIN
        //                                                                PostItemChargePerRetShpt(PurchaseLineBackup);
        //                                                                TempItemChargeAssgntPurch.MARK(TRUE);
        //                                                              END;
        //                                                            TempItemChargeAssgntPurch."Applies-to Doc. Type"::"Sales Shipment":
        //                                                              BEGIN
        //                                                                PostItemChargePerSalesShpt(PurchaseLineBackup);
        //                                                                TempItemChargeAssgntPurch.MARK(TRUE);
        //                                                              END;
        //                                                            TempItemChargeAssgntPurch."Applies-to Doc. Type"::"Return Receipt":
        //                                                              BEGIN
        //                                                                PostItemChargePerRetRcpt(PurchaseLineBackup);
        //                                                                TempItemChargeAssgntPurch.MARK(TRUE);
        //                                                              END;
        //                                                            TempItemChargeAssgntPurch."Applies-to Doc. Type"::Order,
        //                                                            TempItemChargeAssgntPurch."Applies-to Doc. Type"::Invoice,
        //                                                            TempItemChargeAssgntPurch."Applies-to Doc. Type"::"Return Order",
        //                                                            TempItemChargeAssgntPurch."Applies-to Doc. Type"::"Credit Memo":
        //                                                              CheckItemCharge(TempItemChargeAssgntPurch);
        //                                                          END;
        //                                                        UNTIL TempItemChargeAssgntPurch.NEXT = 0;
        //                                                    END;
        //                                                END;
        //  
        //                                                IF (PurchLine.Type >= PurchLine.Type::"G/L Account") AND (PurchLine."Qty. to Invoice" <> 0) THEN BEGIN
        //                                                  AdjustPrepmtAmountLCY(PurchLine);
        //                                                  // Copy purchase to buffer
        //                                                  FillInvPostingBuffer(PurchLine,PurchLineACY);
        //                                                  InsertPrepmtAdjInvPostingBuf(PurchLine);
        //                                                END;
        //  
        //                                                IF (PurchRcptHeader."No." <> '') AND (PurchLine."Receipt No." = '') AND
        //                                                   NOT RoundingLineInserted AND NOT TempPurchLine."Prepayment Line"
        //                                                THEN BEGIN
        //                                                  // Insert receipt line
        //                                                  PurchRcptLine.InitFromPurchLine(PurchRcptHeader,TempPurchLine);
        //                                                  IF (PurchLine.Type = PurchLine.Type::Item) AND (TempPurchLine."Qty. to Receive" <> 0) THEN BEGIN
        //                                                    IF WhseReceive THEN BEGIN
        //                                                      WhseRcptLine.GetWhseRcptLine(
        //                                                        WhseRcptLine,WhseRcptHeader."No.",DATABASE::"Purchase Line",
        //                                                        PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.");
        //                                                      WhseRcptLine.TESTFIELD("Qty. to Receive",PurchRcptLine.Quantity);
        //                                                      SaveTempWhseSplitSpec(PurchLine);
        //                                                      WhsePostRcpt.CreatePostedRcptLine(
        //                                                        WhseRcptLine,PostedWhseRcptHeader,PostedWhseRcptLine,TempWhseSplitSpecification);
        //                                                    END;
        //                                                    IF WhseShip THEN BEGIN
        //                                                      WhseShptLine.GetWhseShptLine(
        //                                                        WhseShptLine,WhseShptHeader."No.",DATABASE::"Purchase Line",
        //                                                        PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.");
        //                                                      WhseShptLine.TESTFIELD("Qty. to Ship",-PurchRcptLine.Quantity);
        //                                                      SaveTempWhseSplitSpec(PurchLine);
        //                                                      WhsePostShpt.CreatePostedShptLine(
        //                                                        WhseShptLine,PostedWhseShptHeader,PostedWhseShptLine,TempWhseSplitSpecification);
        //                                                    END;
        //  
        //                                                    PurchRcptLine."Item Rcpt. Entry No." :=
        //                                                      InsertRcptEntryRelation(PurchRcptLine); // ItemLedgShptEntryNo
        //                                                    PurchRcptLine."Item Charge Base Amount" :=
        //                                                      ROUND(CostBaseAmount / PurchLine.Quantity * PurchRcptLine.Quantity);
        //                                                  END;
        //                                                  PurchRcptLine.INSERT;
        //                                                END;
        //  
        //                                                IF (ReturnShptHeader."No." <> '') AND (PurchLine."Return Shipment No." = '') AND
        //                                                   NOT RoundingLineInserted
        //                                                THEN BEGIN
        //                                                  // Insert return shipment line
        //                                                  ReturnShptLine.InitFromPurchLine(ReturnShptHeader,TempPurchLine);
        //                                                  IF (PurchLine.Type = PurchLine.Type::Item) AND (TempPurchLine."Return Qty. to Ship" <> 0) THEN BEGIN
        //                                                    IF WhseShip THEN BEGIN
        //                                                      WhseShptLine.GetWhseShptLine(
        //                                                        WhseShptLine,WhseShptHeader."No.",DATABASE::"Purchase Line",
        //                                                        PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.");
        //                                                      WhseShptLine.TESTFIELD("Qty. to Ship",ReturnShptLine.Quantity);
        //                                                      SaveTempWhseSplitSpec(PurchLine);
        //                                                      WhsePostShpt.CreatePostedShptLine(
        //                                                        WhseShptLine,PostedWhseShptHeader,PostedWhseShptLine,TempWhseSplitSpecification);
        //                                                    END;
        //                                                    IF WhseReceive THEN BEGIN
        //                                                      WhseRcptLine.GetWhseRcptLine(
        //                                                        WhseRcptLine,WhseRcptHeader."No.",DATABASE::"Purchase Line",
        //                                                        PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.");
        //                                                      WhseRcptLine.TESTFIELD("Qty. to Receive",-ReturnShptLine.Quantity);
        //                                                      SaveTempWhseSplitSpec(PurchLine);
        //                                                      WhsePostRcpt.CreatePostedRcptLine(
        //                                                        WhseRcptLine,PostedWhseRcptHeader,PostedWhseRcptLine,TempWhseSplitSpecification);
        //                                                    END;
        //  
        //                                                    ReturnShptLine."Item Shpt. Entry No." :=
        //                                                      InsertReturnEntryRelation(ReturnShptLine); // ItemLedgShptEntryNo;
        //                                                    ReturnShptLine."Item Charge Base Amount" :=
        //                                                      ROUND(CostBaseAmount / PurchLine.Quantity * ReturnShptLine.Quantity);
        //                                                  END;
        //                                                  ReturnShptLine.INSERT;
        //                                                  CheckCertificateOfSupplyStatus(ReturnShptHeader,ReturnShptLine);
        //                                                END;
        //  
        //                                                IF Invoice THEN
        //                                                  // Insert invoice line or credit memo line
        //                                                  IF "Document Type" IN ["Document Type"::Order,"Document Type"::Invoice] THEN BEGIN
        //                                                    PurchInvLine.InitFromPurchLine(PurchInvHeader,TempPurchLine);
        //                                                    PurchInvLine.INSERT;
        //                                                    ItemJnlPostLine.CollectValueEntryRelation(TempValueEntryRelation,COPYSTR(PurchInvLine.RowID1,1,100));
        //                                                    CreatePostedDeferralScheduleFromPurchDoc(TempPurchLine,PurchInvLine.GetDocumentType,
        //                                                      PurchInvHeader."No.",PurchInvLine."Line No.",PurchInvHeader."Posting Date");
        //                                                  END ELSE BEGIN // Credit Memo
        //                                                    PurchCrMemoLine.InitFromPurchLine(PurchCrMemoHeader,TempPurchLine);
        //                                                    PurchCrMemoLine.INSERT;
        //                                                    ItemJnlPostLine.CollectValueEntryRelation(TempValueEntryRelation,COPYSTR(PurchCrMemoLine.RowID1,1,100));
        //                                                    CreatePostedDeferralScheduleFromPurchDoc(TempPurchLine,PurchCrMemoLine.GetDocumentType,
        //                                                      PurchCrMemoHeader."No.",PurchCrMemoLine."Line No.",PurchCrMemoHeader."Posting Date");
        //                                                  END;
        //  
        //                                                IF NOT JobItem THEN
        //                                                  JobItem := (PurchLine.Type = PurchLine.Type::Item) AND (PurchLine."Job No." <> '');
        //  
        //                                                IF RoundingLineInserted THEN
        //                                                  LastLineRetrieved := TRUE
        //                                                ELSE BEGIN
        //                                                  BiggestLineNo := MAX(BiggestLineNo,PurchLine."Line No.");
        //                                                  LastLineRetrieved := GetNextPurchline(PurchLine);
        //                                                  IF LastLineRetrieved AND PurchSetup."Invoice Rounding" THEN
        //                                                    InvoiceRounding(FALSE,BiggestLineNo);
        //                                                END;
        //                                              UNTIL LastLineRetrieved;
        //  
        //                                            IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN BEGIN
        //                                              ReverseAmount(TotalPurchLine);
        //                                              ReverseAmount(TotalPurchLineLCY);
        //                                            END;
        //  
        //                                            // Post combine shipment of sales order
        //                                            PostCombineSalesOrderShipment(SalesSetup,PurchHeader,SalesCommentLine);
        //  
        //                                            IF Invoice THEN BEGIN
        //                                              // Post purchase and VAT to G/L entries from buffer
        //                                              LineCount := 0;
        //                                              IF InvPostingBuffer[1].FIND('+') THEN
        //                                                REPEAT
        //                                                  LineCount := LineCount + 1;
        //                                                  IF GUIALLOWED THEN
        //                                                    Window.UPDATE(3,LineCount);
        //  
        //                                                  CASE InvPostingBuffer[1]."VAT Calculation Type" OF
        //                                                    InvPostingBuffer[1]."VAT Calculation Type"::"Reverse Charge VAT":
        //                                                      BEGIN
        //                                                        VATPostingSetup.GET(
        //                                                          InvPostingBuffer[1]."VAT Bus. Posting Group",InvPostingBuffer[1]."VAT Prod. Posting Group");
        //                                                        InvPostingBuffer[1]."VAT Amount" :=
        //                                                          ROUND(
        //                                                            InvPostingBuffer[1]."VAT Base Amount" * (1 - "VAT Base Discount %" / 100) * VATPostingSetup."VAT %" / 100);
        //                                                        InvPostingBuffer[1]."VAT Amount (ACY)" :=
        //                                                          ROUND(
        //                                                            InvPostingBuffer[1]."VAT Base Amount (ACY)" * (1 - "VAT Base Discount %" / 100) *
        //                                                            VATPostingSetup."VAT %" / 100,Currency."Amount Rounding Precision");
        //                                                      END;
        //                                                    InvPostingBuffer[1]."VAT Calculation Type"::"Sales Tax":
        //                                                      IF InvPostingBuffer[1]."Use Tax" THEN BEGIN
        //                                                        InvPostingBuffer[1]."VAT Amount" :=
        //                                                          ROUND(
        //                                                            SalesTaxCalculate.CalculateTax(
        //                                                              InvPostingBuffer[1]."Tax Area Code",InvPostingBuffer[1]."Tax Group Code",
        //                                                              InvPostingBuffer[1]."Tax Liable","Posting Date",
        //                                                              InvPostingBuffer[1].Amount,
        //                                                              InvPostingBuffer[1].Quantity,0));
        //                                                        IF GLSetup."Additional Reporting Currency" <> '' THEN
        //                                                          InvPostingBuffer[1]."VAT Amount (ACY)" :=
        //                                                            CurrExchRate.ExchangeAmtLCYToFCY(
        //                                                              "Posting Date",GLSetup."Additional Reporting Currency",
        //                                                              InvPostingBuffer[1]."VAT Amount",0);
        //                                                      END;
        //                                                  END;
        //  
        //                                                  SetupGenJnlLine(PurchHeader);
        //  
        //                                                  GLEntryNo := RunGenJnlPostLine(GenJnlLine);
        //  
        //                                                  IF (InvPostingBuffer[1]."Job No." <> '') AND
        //                                                     (InvPostingBuffer[1].Type = InvPostingBuffer[1].Type::"G/L Account")
        //                                                  THEN
        //                                                    JobPostLine.PostPurchaseGLAccounts(InvPostingBuffer[1],GLEntryNo);
        //  
        //                                                UNTIL InvPostingBuffer[1].NEXT(-1) = 0;
        //  
        //                                              InvPostingBuffer[1].DELETEALL;
        //  
        //                                              // Check External Document number
        //                                              IF PurchSetup."Ext. Doc. No. Mandatory" OR
        //                                                 (GenJnlLineExtDocNo <> '')
        //                                              THEN
        //                                                CheckExternalDocumentNumber(VendLedgEntry,PurchHeader);
        //  
        //                                              // Post vendor entries
        //                                              IF GUIALLOWED THEN
        //                                                Window.UPDATE(4,1);
        //                                              PostVendorEntry(
        //                                                PurchHeader,TotalPurchLine,TotalPurchLineLCY,
        //                                                GenJnlLineDocType,GenJnlLineDocNo,GenJnlLineExtDocNo,SrcCode);
        //  
        //                                              UpdatePurchaseHeader(VendLedgEntry);
        //  
        //                                              // Balancing account
        //                                              IF "Bal. Account No." <> '' THEN BEGIN
        //                                                IF GUIALLOWED THEN
        //                                                  Window.UPDATE(5,1);
        //                                                VendLedgEntry.FINDLAST;
        //                                                GenJnlLine.INIT;
        //                                                GenJnlLine."Posting Date" := "Posting Date";
        //                                                GenJnlLine."Document Date" := "Document Date";
        //                                                GenJnlLine.Description := "Posting Description";
        //                                                GenJnlLine."Shortcut Dimension 1 Code" := "Shortcut Dimension 1 Code";
        //                                                GenJnlLine."Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
        //                                                GenJnlLine."Dimension Set ID" := "Dimension Set ID";
        //                                                GenJnlLine."Reason Code" := "Reason Code";
        //                                                GenJnlLine."Account Type" := GenJnlLine."Account Type"::Vendor;
        //                                                GenJnlLine."Account No." := "Pay-to Vendor No.";
        //                                                IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN
        //                                                  GenJnlLine."Document Type" := GenJnlLine."Document Type"::Refund
        //                                                ELSE
        //                                                  GenJnlLine."Document Type" := GenJnlLine."Document Type"::Payment;
        //                                                GenJnlLine."Document No." := GenJnlLineDocNo;
        //                                                GenJnlLine."External Document No." := GenJnlLineExtDocNo;
        //                                                IF "Bal. Account Type" = "Bal. Account Type"::"Bank Account" THEN
        //                                                  GenJnlLine."Bal. Account Type" := GenJnlLine."Bal. Account Type"::"Bank Account";
        //                                                GenJnlLine."Bal. Account No." := "Bal. Account No.";
        //                                                GenJnlLine."Currency Code" := "Currency Code";
        //                                                GenJnlLine.Amount := TotalPurchLine."Amount Including VAT" +
        //                                                  VendLedgEntry."Remaining Pmt. Disc. Possible";
        //                                                GenJnlLine.Correction := Correction;
        //                                                GenJnlLine."Source Currency Code" := "Currency Code";
        //                                                GenJnlLine."Source Currency Amount" := GenJnlLine.Amount;
        //                                                VendLedgEntry.CALCFIELDS(Amount);
        //                                                IF VendLedgEntry.Amount = 0 THEN
        //                                                  GenJnlLine."Amount (LCY)" := TotalPurchLineLCY."Amount Including VAT"
        //                                                ELSE
        //                                                  GenJnlLine."Amount (LCY)" :=
        //                                                    TotalPurchLineLCY."Amount Including VAT" +
        //                                                    ROUND(
        //                                                      VendLedgEntry."Remaining Pmt. Disc. Possible" /
        //                                                      VendLedgEntry."Adjusted Currency Factor");
        //                                                IF "Currency Code" = '' THEN
        //                                                  GenJnlLine."Currency Factor" := 1
        //                                                ELSE
        //                                                  GenJnlLine."Currency Factor" := "Currency Factor";
        //                                                GenJnlLine."Applies-to Doc. Type" := GenJnlLineDocType;
        //                                                GenJnlLine."Applies-to Doc. No." := GenJnlLineDocNo;
        //                                                GenJnlLine."Source Type" := GenJnlLine."Source Type"::Vendor;
        //                                                GenJnlLine."Source No." := "Pay-to Vendor No.";
        //                                                GenJnlLine."Source Code" := SrcCode;
        //                                                GenJnlLine."Posting No. Series" := "Posting No. Series";
        //                                                GenJnlLine."IC Partner Code" := "Pay-to IC Partner Code";
        //                                                GenJnlLine."Allow Zero-Amount Posting" := TRUE;
        //                                                GenJnlLine."Salespers./Purch. Code" := "Purchaser Code";
        //                                                GenJnlPostLine.RunWithCheck(GenJnlLine);
        //                                              END;
        //                                            END;
        //  
        //                                            IF ICGenJnlLineNo > 0 THEN
        //                                              PostICGenJnl;
        //  
        //                                            IF PreviewMode THEN BEGIN
        //                                              Window.CLOSE;
        //                                              GenJnlPostPreview.Finish;
        //                                              ERROR(GenJnlPostPreview.GetPreviewModeErrMessage);
        //                                            END;
        //  
        //                                            MakeInventoryAdjustment(JobItem);
        //  
        //                                            IF Receive THEN BEGIN
        //                                              "Last Receiving No." := "Receiving No.";
        //                                              "Receiving No." := '';
        //                                            END;
        //                                            IF Invoice THEN BEGIN
        //                                              "Last Posting No." := "Posting No.";
        //                                              "Posting No." := '';
        //                                            END;
        //                                            IF Ship THEN BEGIN
        //                                              "Last Return Shipment No." := "Return Shipment No.";
        //                                              "Return Shipment No." := '';
        //                                            END;
        //  
        //                                            IF ("Document Type" IN ["Document Type"::Order,"Document Type"::"Return Order"]) AND
        //                                               (NOT EverythingInvoiced)
        //                                            THEN BEGIN
        //                                              MODIFY;
        //                                              InsertTrackingSpecification;
        //  
        //                                              IF PurchLine.FINDSET THEN
        //                                                REPEAT
        //                                                  IF PurchLine.Quantity <> 0 THEN BEGIN
        //                                                    IF Receive THEN BEGIN
        //                                                      PurchLine."Quantity Received" := PurchLine."Quantity Received" + PurchLine."Qty. to Receive";
        //                                                      PurchLine."Qty. Received (Base)" := PurchLine."Qty. Received (Base)" + PurchLine."Qty. to Receive (Base)";
        //                                                    END;
        //                                                    IF Ship THEN BEGIN
        //                                                      PurchLine."Return Qty. Shipped" := PurchLine."Return Qty. Shipped" + PurchLine."Return Qty. to Ship";
        //                                                      PurchLine."Return Qty. Shipped (Base)" :=
        //                                                        PurchLine."Return Qty. Shipped (Base)" + PurchLine."Return Qty. to Ship (Base)";
        //                                                    END;
        //                                                    IF Invoice THEN BEGIN
        //                                                      IF "Document Type" = "Document Type"::Order THEN BEGIN
        //                                                        IF ABS(PurchLine."Quantity Invoiced" + PurchLine."Qty. to Invoice") >
        //                                                           ABS(PurchLine."Quantity Received")
        //                                                        THEN BEGIN
        //                                                          PurchLine.VALIDATE("Qty. to Invoice",
        //                                                            PurchLine."Quantity Received" - PurchLine."Quantity Invoiced");
        //                                                          PurchLine."Qty. to Invoice (Base)" :=
        //                                                            PurchLine."Qty. Received (Base)" - PurchLine."Qty. Invoiced (Base)";
        //                                                        END;
        //                                                      END ELSE
        //                                                        IF ABS(PurchLine."Quantity Invoiced" + PurchLine."Qty. to Invoice") >
        //                                                           ABS(PurchLine."Return Qty. Shipped")
        //                                                        THEN BEGIN
        //                                                          PurchLine.VALIDATE("Qty. to Invoice",
        //                                                            PurchLine."Return Qty. Shipped" - PurchLine."Quantity Invoiced");
        //                                                          PurchLine."Qty. to Invoice (Base)" :=
        //                                                            PurchLine."Return Qty. Shipped (Base)" - PurchLine."Qty. Invoiced (Base)";
        //                                                        END;
        //  
        //                                                      PurchLine."Quantity Invoiced" := PurchLine."Quantity Invoiced" + PurchLine."Qty. to Invoice";
        //                                                      PurchLine."Qty. Invoiced (Base)" := PurchLine."Qty. Invoiced (Base)" + PurchLine."Qty. to Invoice (Base)";
        //                                                      IF PurchLine."Qty. to Invoice" <> 0 THEN BEGIN
        //                                                        PurchLine."Prepmt Amt Deducted" :=
        //                                                          PurchLine."Prepmt Amt Deducted" + PurchLine."Prepmt Amt to Deduct";
        //                                                        PurchLine."Prepmt VAT Diff. Deducted" :=
        //                                                          PurchLine."Prepmt VAT Diff. Deducted" + PurchLine."Prepmt VAT Diff. to Deduct";
        //                                                        DecrementPrepmtAmtInvLCY(
        //                                                          PurchLine,PurchLine."Prepmt. Amount Inv. (LCY)",PurchLine."Prepmt. VAT Amount Inv. (LCY)");
        //                                                        PurchLine."Prepmt Amt to Deduct" :=
        //                                                          PurchLine."Prepmt. Amt. Inv." - PurchLine."Prepmt Amt Deducted";
        //                                                        PurchLine."Prepmt VAT Diff. to Deduct" := 0;
        //                                                      END;
        //                                                    END;
        //  
        //                                                    UpdateBlanketOrderLine(PurchLine,Receive,Ship,Invoice);
        //                                                    PurchLine.InitOutstanding;
        //  
        //                                                    IF WhseHandlingRequired OR
        //                                                       (PurchSetup."Default Qty. to Receive" = PurchSetup."Default Qty. to Receive"::Blank)
        //                                                    THEN BEGIN
        //                                                      IF "Document Type" = "Document Type"::"Return Order" THEN BEGIN
        //                                                        PurchLine."Return Qty. to Ship" := 0;
        //                                                        PurchLine."Return Qty. to Ship (Base)" := 0;
        //                                                      END ELSE BEGIN
        //                                                        PurchLine."Qty. to Receive" := 0;
        //                                                        PurchLine."Qty. to Receive (Base)" := 0;
        //                                                      END;
        //                                                      PurchLine.InitQtyToInvoice;
        //                                                    END ELSE BEGIN
        //                                                      IF "Document Type" = "Document Type"::"Return Order" THEN
        //                                                        PurchLine.InitQtyToShip
        //                                                      ELSE
        //                                                        PurchLine.InitQtyToReceive2;
        //                                                    END;
        //                                                    PurchLine.SetDefaultQuantity;
        //                                                    PurchLine.MODIFY;
        //                                                  END;
        //                                                UNTIL PurchLine.NEXT = 0;
        //  
        //                                              UpdateAssocOrder;
        //                                              IF WhseReceive THEN BEGIN
        //                                                WhsePostRcpt.PostUpdateWhseDocuments(WhseRcptHeader);
        //                                                TempWhseRcptHeader.DELETE;
        //                                              END;
        //                                              IF WhseShip THEN BEGIN
        //                                                WhsePostShpt.PostUpdateWhseDocuments(WhseShptHeader);
        //                                                TempWhseShptHeader.DELETE;
        //                                              END;
        //                                              WhsePurchRelease.Release(PurchHeader);
        //                                              UpdateItemChargeAssgnt;
        //                                            END ELSE BEGIN
        //                                              CASE "Document Type" OF
        //                                                "Document Type"::Invoice:
        //                                                  BEGIN
        //                                                    PurchLine.SETFILTER("Receipt No.",'<>%1','');
        //                                                    IF PurchLine.FINDSET THEN
        //                                                      REPEAT
        //                                                        IF PurchLine.Type <> PurchLine.Type::" " THEN BEGIN
        //                                                          PurchRcptLine.GET(PurchLine."Receipt No.",PurchLine."Receipt Line No.");
        //                                                          TempPurchLine.GET(
        //                                                            TempPurchLine."Document Type"::Order,
        //                                                            PurchRcptLine."Order No.",PurchRcptLine."Order Line No.");
        //                                                          IF PurchLine.Type = PurchLine.Type::"Charge (Item)" THEN
        //                                                            UpdatePurchOrderChargeAssgnt(PurchLine,TempPurchLine);
        //                                                          TempPurchLine."Quantity Invoiced" :=
        //                                                            TempPurchLine."Quantity Invoiced" + PurchLine."Qty. to Invoice";
        //                                                          TempPurchLine."Qty. Invoiced (Base)" :=
        //                                                            TempPurchLine."Qty. Invoiced (Base)" + PurchLine."Qty. to Invoice (Base)";
        //                                                          IF ABS(TempPurchLine."Quantity Invoiced") > ABS(TempPurchLine."Quantity Received") THEN
        //                                                            ERROR(
        //                                                              Text017,
        //                                                              TempPurchLine."Document No.");
        //                                                          IF TempPurchLine."Sales Order Line No." <> 0 THEN BEGIN // Drop Shipment
        //                                                            SalesOrderLine.GET(
        //                                                              SalesOrderLine."Document Type"::Order,
        //                                                              TempPurchLine."Sales Order No.",TempPurchLine."Sales Order Line No.");
        //                                                            IF ABS(TempPurchLine.Quantity - TempPurchLine."Quantity Invoiced") <
        //                                                               ABS(SalesOrderLine.Quantity - SalesOrderLine."Quantity Invoiced")
        //                                                            THEN
        //                                                              ERROR(
        //                                                                Text018 +
        //                                                                Text99000000,
        //                                                                TempPurchLine."Sales Order No.");
        //                                                          END;
        //                                                          TempPurchLine.InitQtyToInvoice;
        //                                                          IF TempPurchLine."Prepayment %" <> 0 THEN BEGIN
        //                                                            TempPurchLine."Prepmt Amt Deducted" := TempPurchLine."Prepmt Amt Deducted" + PurchLine."Prepmt Amt to Deduct";
        //                                                            TempPurchLine."Prepmt VAT Diff. Deducted" :=
        //                                                              TempPurchLine."Prepmt VAT Diff. Deducted" + PurchLine."Prepmt VAT Diff. to Deduct";
        //                                                            DecrementPrepmtAmtInvLCY(
        //                                                              PurchLine,TempPurchLine."Prepmt. Amount Inv. (LCY)",TempPurchLine."Prepmt. VAT Amount Inv. (LCY)");
        //                                                            TempPurchLine."Prepmt Amt to Deduct" :=
        //                                                              TempPurchLine."Prepmt. Amt. Inv." - TempPurchLine."Prepmt Amt Deducted";
        //                                                            TempPurchLine."Prepmt VAT Diff. to Deduct" := 0;
        //                                                          END;
        //                                                          TempPurchLine.InitOutstanding;
        //                                                          TempPurchLine.MODIFY;
        //                                                        END;
        //                                                      UNTIL PurchLine.NEXT = 0;
        //                                                    InsertTrackingSpecification;
        //  
        //                                                    PurchLine.SETRANGE("Receipt No.");
        //                                                  END;
        //                                                "Document Type"::"Credit Memo":
        //                                                  BEGIN
        //                                                    PurchLine.SETFILTER("Return Shipment No.",'<>%1','');
        //                                                    IF PurchLine.FINDSET THEN
        //                                                      REPEAT
        //                                                        IF PurchLine.Type <> PurchLine.Type::" " THEN BEGIN
        //                                                          ReturnShptLine.GET(PurchLine."Return Shipment No.",PurchLine."Return Shipment Line No.");
        //                                                          TempPurchLine.GET(
        //                                                            TempPurchLine."Document Type"::"Return Order",
        //                                                            ReturnShptLine."Return Order No.",ReturnShptLine."Return Order Line No.");
        //                                                          IF PurchLine.Type = PurchLine.Type::"Charge (Item)" THEN
        //                                                            UpdatePurchOrderChargeAssgnt(PurchLine,TempPurchLine);
        //                                                          TempPurchLine."Quantity Invoiced" :=
        //                                                            TempPurchLine."Quantity Invoiced" + PurchLine."Qty. to Invoice";
        //                                                          TempPurchLine."Qty. Invoiced (Base)" :=
        //                                                            TempPurchLine."Qty. Invoiced (Base)" + PurchLine."Qty. to Invoice (Base)";
        //                                                          IF ABS(TempPurchLine."Quantity Invoiced") > ABS(TempPurchLine."Return Qty. Shipped") THEN
        //                                                            ERROR(
        //                                                              Text041,
        //                                                              TempPurchLine."Document No.");
        //                                                          TempPurchLine.InitQtyToInvoice;
        //                                                          TempPurchLine.InitOutstanding;
        //                                                          TempPurchLine.MODIFY;
        //                                                        END;
        //                                                      UNTIL PurchLine.NEXT = 0;
        //                                                    InsertTrackingSpecification;
        //  
        //                                                    PurchLine.SETRANGE("Return Shipment No.");
        //                                                  END;
        //                                                ELSE
        //                                                  IF PurchLine.FINDSET THEN
        //                                                    REPEAT
        //                                                      IF PurchLine."Prepayment %" <> 0 THEN
        //                                                        DecrementPrepmtAmtInvLCY(
        //                                                          PurchLine,PurchLine."Prepmt. Amount Inv. (LCY)",PurchLine."Prepmt. VAT Amount Inv. (LCY)");
        //                                                    UNTIL PurchLine.NEXT = 0;
        //                                              END;
        //  
        //                                              PurchLine.SETFILTER("Blanket Order Line No.",'<>0');
        //                                              IF PurchLine.FINDSET THEN
        //                                                REPEAT
        //                                                  UpdateBlanketOrderLine(PurchLine,Receive,Ship,Invoice);
        //                                                UNTIL PurchLine.NEXT = 0;
        //                                              PurchLine.SETRANGE("Blanket Order Line No.");
        //  
        //                                              IF WhseReceive THEN BEGIN
        //                                                WhsePostRcpt.PostUpdateWhseDocuments(WhseRcptHeader);
        //                                                TempWhseRcptHeader.DELETE;
        //                                              END;
        //                                              IF WhseShip THEN BEGIN
        //                                                WhsePostShpt.PostUpdateWhseDocuments(WhseShptHeader);
        //                                                TempWhseShptHeader.DELETE;
        //                                              END;
        //  
        //                                              ApprovalsMgmt.DeleteApprovalEntry(DATABASE::"Purchase Header","Document Type","No.");
        //  
        //                                              IF HASLINKS THEN
        //                                                DELETELINKS;
        //                                              DELETE;
        //  
        //                                              ReservePurchLine.DeleteInvoiceSpecFromHeader(PurchHeader);
        //                                              IF PurchLine.FINDFIRST THEN
        //                                                REPEAT
        //                                                  IF PurchLine."Deferral Code" <> '' THEN
        //                                                    DeferralUtilities.RemoveOrSetDeferralSchedule(
        //                                                      '',DeferralUtilities.GetPurchDeferralDocType,'','',
        //                                                      PurchLine."Document Type",
        //                                                      PurchLine."Document No.",
        //                                                      PurchLine."Line No.",0,0D,
        //                                                      PurchLine.Description,
        //                                                      '',
        //                                                      TRUE);
        //                                                  IF PurchLine.HASLINKS THEN
        //                                                    PurchLine.DELETELINKS;
        //                                                UNTIL PurchLine.NEXT = 0;
        //                                              PurchLine.DELETEALL;
        //                                              DeleteItemChargeAssgnt;
        //  
        //                                              PurchCommentLine.SETRANGE("Document Type","Document Type");
        //                                              PurchCommentLine.SETRANGE("No.","No.");
        //                                              IF NOT PurchCommentLine.ISEMPTY THEN
        //                                                PurchCommentLine.DELETEALL;
        //                                              DeleteWhseRqst(PurchHeader);
        //                                            END;
        //  
        //                                            InsertValueEntryRelation;
        //                                            DeleteReservationEntryRelateJobNo(PurchLine."Document Type","No.",PurchLine."Line No.",PurchLine."Job No.");
        //  
        //                                            IF NOT InvtPickPutaway THEN
        //                                              COMMIT;
        //                                            ClearPostBuffers;
        //                                            IF GUIALLOWED THEN
        //                                              Window.CLOSE;
        //                                          END;
        //                                          Rec := PurchHeader;
        //  
        //                                          IF NOT InvtPickPutaway THEN BEGIN
        //                                            COMMIT;
        //                                            UpdateAnalysisView.UpdateAll(0,TRUE);
        //                                            UpdateItemAnalysisView.UpdateAll(0,TRUE);
        //                                          END;
        //  
        //                                          OnAfterPostPurchaseDoc(Rec,GenJnlPostLine,PurchRcptHeader."No.",ReturnShptHeader."No.",PurchInvHeader."No.",
        //                                            PurchCrMemoHeader."No.");
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..80
        //                                            IF Invoice THEN
        //                                              CopyAndCheckItemCharge(PurchHeader);
        //                                          #85..279
        //                                              ArchiveUnpostedOrder; // has a COMMIT;
        //                                          #281..303
        //                                              IF SalesHeader.GET("Document Type",PurchLine."Sales Order No.") THEN
        //                                                ServItemMgt.CopyReservationEntry(SalesHeader);
        //                                          #305..329
        //                                          #332..346
        //                                            SortLines(PurchLine);
        //                                          #347..466
        //                                                  //PurchLine.TESTFIELD("Gen. Bus. Posting Group");xxxx
        //                                                  //PurchLine.TESTFIELD("Gen. Prod. Posting Group");
        //                                          #469..474
        //                                                RoundDeferralHeaderAmount(DeferralHeader);
        //                                          #475..677
        //                                                        JobPostLine.InsertPurchLine(PurchHeader,PurchInvHeader,PurchCrMemoHeader,JobPurchLine,SrcCode);
        //                                          #679..723
        //                                                    IF Invoice OR ItemChargeAssgntOnly THEN BEGIN
        //                                          #725..846
        //                                          #849..852
        //                                          #855..893
        //                                                            InvPostingBuffer[1].Amount * (1 - "VAT Base Discount %" / 100) * VATPostingSetup."VAT %" / 100);
        //                                                        InvPostingBuffer[1]."VAT Amount (ACY)" :=
        //                                                          ROUND(
        //                                                            InvPostingBuffer[1]."Amount (ACY)" * (1 - "VAT Base Discount %" / 100) *
        //                                          #898..920
        //                                                  IF (InvPostingBuffer[1]."Job No." <> '') AND (InvPostingBuffer[1].Type = InvPostingBuffer[1].Type::"G/L Account") THEN
        //                                                    JobPostLine.SetGLEntryNoOnJobLedgerEntry(InvPostingBuffer[1],"Posting Date",GenJnlLineDocNo,GLEntryNo);
        //                                          #925..1005
        //                                          #1007..1229
        //                                          #1239..1248
        //                                              WhseRqst.SETCURRENTKEY("Source Type","Source Subtype","Source No.");
        //                                              WhseRqst.SETRANGE("Source Type",DATABASE::"Purchase Line");
        //                                              WhseRqst.SETRANGE("Source Subtype","Document Type");
        //                                              WhseRqst.SETRANGE("Source No.","No.");
        //                                              IF NOT WhseRqst.ISEMPTY THEN
        //                                                WhseRqst.DELETEALL;
        //                                          #1250..1268
        //                                          OnAfterPostPurchaseDoc(GenJnlPostLine,PurchRcptHeader."No.",ReturnShptHeader."No.",PurchInvHeader."No.",
        //                                            PurchCrMemoHeader."No.");
        //                                        END;
        //  
        //                           Target=OnRun }
        //      { Deletion          ;Target=PostItemJnlLine(PROCEDURE 2).TempTrackingSpecificationChargeAssmt(Variable 1019);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TempTrackingSpecificationChargeAssmt@1019 : TEMPORARY Record "Tracking Specification";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF NOT ItemJnlRollRndg THEN BEGIN
        //                                            RemAmt := 0;
        //                                            RemDiscAmt := 0;
        //                                          #4..222
        //  
        //                                            ItemJnlPostLine.RunWithCheck(ItemJnlLine);
        //  
        //                                            PostItemJnlLineTracking(
        //                                              PurchLine,TempWhseTrackingSpecification,TempTrackingSpecificationChargeAssmt,PostWhseJnlLine,QtyToBeInvoiced);
        //  
        //                                            IF "Job No." <> '' THEN
        //                                              IF NOT PostJobConsumptionBeforePurch THEN
        //                                          #231..239
        //                                              ItemTrackingMgt.SplitWhseJnlLine(TempWhseJnlLine,TempWhseJnlLine2,TempWhseTrackingSpecification,FALSE);
        //                                              IF TempWhseJnlLine2.FIND('-') THEN
        //                                                REPEAT
        //                                                  IF ("Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"]) AND (Quantity > 0) OR
        //                                                     ("Document Type" IN ["Document Type"::Order,"Document Type"::Invoice]) AND (Quantity < 0)
        //                                                  THEN
        //                                                    CreatePositiveEntry(TempWhseJnlLine2,"Job No.",PostJobConsumptionBeforePurch);
        //                                                  WhseJnlPostLine.RUN(TempWhseJnlLine2);
        //                                                  IF RevertWarehouseEntry(TempWhseJnlLine2,"Job No.",PostJobConsumptionBeforePurch) THEN
        //                                          #249..266
        //                                                     (ABS(ItemChargePurchLine."Qty. Assigned") < ABS(ItemChargePurchLine."Quantity Invoiced"))
        //                                                  THEN BEGIN
        //                                                    OriginalItemJnlLine."Item Shpt. Entry No." := ItemJnlLine."Item Shpt. Entry No.";
        //                                                    PostItemChargePerOrder(OriginalItemJnlLine,ItemChargePurchLine,TempTrackingSpecificationChargeAssmt);
        //                                                    TempItemChargeAssgntPurch.MARK(TRUE);
        //                                                  END;
        //                                                UNTIL TempItemChargeAssgntPurch.NEXT = 0;
        //                                            END;
        //                                          END;
        //  
        //                                          EXIT(ItemJnlLine."Item Shpt. Entry No.");
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..225
        //                                            IF ItemJnlPostLine.CollectTrackingSpecification(TempHandlingSpecification) THEN BEGIN
        //                                              IF ItemJnlLine.Subcontracting THEN
        //                                                TempHandlingSpecification.DELETEALL;
        //                                              IF TempHandlingSpecification.FIND('-') THEN
        //                                                REPEAT
        //                                                  TempTrackingSpecification := TempHandlingSpecification;
        //                                                  TempTrackingSpecification."Source Type" := DATABASE::"Purchase Line";
        //                                                  TempTrackingSpecification."Source Subtype" := "Document Type";
        //                                                  TempTrackingSpecification."Source ID" := "Document No.";
        //                                                  TempTrackingSpecification."Source Batch Name" := '';
        //                                                  TempTrackingSpecification."Source Prod. Order Line" := 0;
        //                                                  TempTrackingSpecification."Source Ref. No." := "Line No.";
        //                                                  IF TempTrackingSpecification.INSERT THEN;
        //                                                  IF QtyToBeInvoiced <> 0 THEN BEGIN
        //                                                    TempTrackingSpecificationInv := TempTrackingSpecification;
        //                                                    IF TempTrackingSpecificationInv.INSERT THEN;
        //                                                  END;
        //                                                  IF PostWhseJnlLine THEN BEGIN
        //                                                    TempWhseTrackingSpecification := TempTrackingSpecification;
        //                                                    IF TempWhseTrackingSpecification.INSERT THEN;
        //                                                  END;
        //                                                UNTIL TempHandlingSpecification.NEXT = 0;
        //                                            END;
        //                                          #228..242
        //                                                  IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN
        //                                          #246..269
        //                                                    PostItemChargePerOrder(OriginalItemJnlLine,ItemChargePurchLine);
        //                                          #271..277
        //                                        END;
        //  
        //                           Target=PostItemJnlLine(PROCEDURE 2) }
        //      { PropertyInsertion ;Target=PostItemJnlLineTracking(PROCEDURE 25).PurchaseLine(Parameter 1000);
        //                           Property=AsVar;
        //                           ModifiedValue=Yes }
        //      { Deletion          ;Target=PostItemJnlLineTracking(PROCEDURE 25).TempWhseTrackingSpecification(Parameter 1001);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1001;TempWhseTrackingSpecification;Record   ;Temporary=Yes;
        //                                                                            AsVar=Yes;
        //                                                                            Subtype="Tracking Specification" }
        //                           }
        //                            }
        //      { Deletion          ;Target=PostItemJnlLineTracking(PROCEDURE 25).TempTrackingSpecificationChargeAssmt(Parameter 1002);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1002;TempTrackingSpecificationChargeAssmt;Record;
        //                                                                            Temporary=Yes;
        //                                                                            AsVar=Yes;
        //                                                                            Subtype="Tracking Specification" }
        //                           }
        //                            }
        //      { Deletion          ;Target=PostItemJnlLineTracking(PROCEDURE 25).PostWhseJnlLine(Parameter 1003);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1003;PostWhseJnlLine          ;Boolean       }
        //                           }
        //                            }
        //      { Deletion          ;Target=PostItemJnlLineTracking(PROCEDURE 25).QtyToBeInvoiced(Parameter 1004);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1004;QtyToBeInvoiced          ;Decimal       }
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Target=PostItemJnlLineTracking(PROCEDURE 25);
        //                           Property=Name;
        //                           OriginalValue=PostItemJnlLineTracking;
        //                           ModifiedValue=SortLines }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PurchaseLine DO
        //                                            IF ItemJnlPostLine.CollectTrackingSpecification(TempHandlingSpecification) THEN BEGIN
        //                                              IF ItemJnlLine.Subcontracting THEN
        //                                                TempHandlingSpecification.DELETEALL;
        //                                              IF TempHandlingSpecification.FIND('-') THEN
        //                                                REPEAT
        //                                                  TempTrackingSpecification := TempHandlingSpecification;
        //                                                  TempTrackingSpecification."Source Type" := DATABASE::"Purchase Line";
        //                                                  TempTrackingSpecification."Source Subtype" := "Document Type";
        //                                                  TempTrackingSpecification."Source ID" := "Document No.";
        //                                                  TempTrackingSpecification."Source Batch Name" := '';
        //                                                  TempTrackingSpecification."Source Prod. Order Line" := 0;
        //                                                  TempTrackingSpecification."Source Ref. No." := "Line No.";
        //                                                  IF TempTrackingSpecification.INSERT THEN;
        //                                                  IF QtyToBeInvoiced <> 0 THEN BEGIN
        //                                                    TempTrackingSpecificationInv := TempTrackingSpecification;
        //                                                    IF TempTrackingSpecificationInv.INSERT THEN;
        //                                                  END;
        //                                                  IF PostWhseJnlLine THEN BEGIN
        //                                                    TempWhseTrackingSpecification := TempTrackingSpecification;
        //                                                    IF TempWhseTrackingSpecification.INSERT THEN;
        //                                                  END;
        //                                                  TempTrackingSpecificationChargeAssmt := TempTrackingSpecification;
        //                                                  TempTrackingSpecificationChargeAssmt.INSERT;
        //                                                UNTIL TempHandlingSpecification.NEXT = 0;
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          GetGLSetup;
        //                                          IF GLSetup.OptimGLEntLockForMultiuserEnv THEN
        //                                            PurchaseLine.SETCURRENTKEY("Document Type","Document No.",Type,"No.")
        //                                          ELSE
        //                                            PurchaseLine.SETCURRENTKEY("Document Type","Document No.","Line No.");
        //                                        END;
        //  
        //                           Target=PostItemJnlLineTracking(PROCEDURE 25) }
        //      { Deletion          ;Target=PostItemChargePerOrder(PROCEDURE 5801).TempTrackingSpecificationChargeAssmt(Parameter 1013);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1013;TempTrackingSpecificationChargeAssmt;Record;
        //                                                                            Temporary=Yes;
        //                                                                            AsVar=Yes;
        //                                                                            Subtype="Tracking Specification" }
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH TempItemChargeAssgntPurch DO BEGIN
        //                                            PurchLine.TESTFIELD("Allow Item Charge Assignment",TRUE);
        //                                            ItemJnlLine2."Document No." := GenJnlLineDocNo;
        //                                          #4..61
        //                                            ItemJnlLine2."Gen. Prod. Posting Group" := ItemChargePurchLine."Gen. Prod. Posting Group";
        //                                          END;
        //  
        //                                          WITH TempTrackingSpecificationChargeAssmt DO BEGIN
        //                                            RESET;
        //                                            SETRANGE("Source Type",DATABASE::"Purchase Line");
        //                                            SETRANGE("Source ID",TempItemChargeAssgntPurch."Applies-to Doc. No.");
        //                                          #69..125
        //                                              UNTIL NEXT = 0;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..64
        //                                          WITH TempTrackingSpecificationInv DO BEGIN
        //                                          #66..128
        //                                        END;
        //  
        //                           Target=PostItemChargePerOrder(PROCEDURE 5801) }
        //      { Deletion          ;Target=FillInvPostingBuffer(PROCEDURE 5804).TotalVATBase(Variable 1015);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TotalVATBase@1015 : Decimal;
        //                           }
        //                            }
        //      { Deletion          ;Target=FillInvPostingBuffer(PROCEDURE 5804).TotalVATBaseACY(Variable 1016);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TotalVATBaseACY@1016 : Decimal;
        //                           }
        //                            }
        //      { Insertion         ;Target=FillInvPostingBuffer(PROCEDURE 5804);
        //                           InsertAfter=GenPostingSetup(Variable 1007);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DeprBook@1006 : Record "Depreciation Book";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GenPostingSetup.GET(PurchLine."Gen. Bus. Posting Group",PurchLine."Gen. Prod. Posting Group");
        //                                          InvPostingBuffer[1].PreparePurchase(PurchLine);
        //                                          InitAmounts(PurchLine,TotalVAT,TotalVATACY,TotalAmount,TotalAmountACY,AmtToDefer,AmtToDeferACY,DeferralAccount);
        //  
        //                                          IF PurchSetup."Discount Posting" IN
        //                                             [PurchSetup."Discount Posting"::"Invoice Discounts",PurchSetup."Discount Posting"::"All Discounts"]
        //                                          THEN BEGIN
        //                                            CalcInvoiceDiscountPosting(PurchLine,PurchLineACY);
        //  
        //                                            IF PurchLine."VAT Calculation Type" = PurchLine."VAT Calculation Type"::"Sales Tax" THEN
        //                                              InvPostingBuffer[1].SetSalesTax(PurchLine);
        //  
        //                                            IF (InvPostingBuffer[1].Amount <> 0) OR
        //                                               (InvPostingBuffer[1]."Amount (ACY)" <> 0)
        //                                            THEN BEGIN
        //                                              GenPostingSetup.TESTFIELD("Purch. Inv. Disc. Account");
        //                                              IF InvPostingBuffer[1].Type = InvPostingBuffer[1].Type::"Fixed Asset" THEN BEGIN
        //                                                FillInvPostingBufferFADiscount(
        //                                                  GenPostingSetup,PurchLine."No.",TotalVAT,TotalVATACY,TotalAmount,TotalAmountACY);
        //                                                InvPostingBuffer[1].SetAccount(
        //                                                  GenPostingSetup."Purch. Inv. Disc. Account",
        //                                                  TotalVAT,
        //                                                  TotalVATACY,
        //                                                  TotalAmount,
        //                                                  TotalAmountACY);
        //                                                InvPostingBuffer[1].Type := InvPostingBuffer[1].Type::"G/L Account";
        //                                                UpdInvPostingBuffer;
        //                                                InvPostingBuffer[1].Type := InvPostingBuffer[1].Type::"Fixed Asset";
        //                                              END ELSE BEGIN;
        //                                                InvPostingBuffer[1].SetAccount(
        //                                                  GenPostingSetup."Purch. Inv. Disc. Account",
        //                                                  TotalVAT,
        //                                                  TotalVATACY,
        //                                                  TotalAmount,
        //                                                  TotalAmountACY);
        //                                                UpdInvPostingBuffer;
        //                                              END;
        //                                            END;
        //                                          END;
        //  
        //                                          IF PurchSetup."Discount Posting" IN
        //                                             [PurchSetup."Discount Posting"::"Line Discounts",PurchSetup."Discount Posting"::"All Discounts"]
        //                                          THEN BEGIN
        //                                            CalcLineDiscountPosting(PurchLine,PurchLineACY);
        //  
        //                                            IF PurchLine."VAT Calculation Type" = PurchLine."VAT Calculation Type"::"Sales Tax" THEN
        //                                              InvPostingBuffer[1].SetSalesTax(PurchLine);
        //  
        //                                            IF (InvPostingBuffer[1].Amount <> 0) OR
        //                                               (InvPostingBuffer[1]."Amount (ACY)" <> 0)
        //                                            THEN BEGIN
        //                                              GenPostingSetup.TESTFIELD("Purch. Line Disc. Account");
        //                                              IF InvPostingBuffer[1].Type = InvPostingBuffer[1].Type::"Fixed Asset" THEN BEGIN
        //                                                FillInvPostingBufferFADiscount(
        //                                                  GenPostingSetup,PurchLine."No.",TotalVAT,TotalVATACY,TotalAmount,TotalAmountACY);
        //                                                InvPostingBuffer[1].SetAccount(
        //                                                  GenPostingSetup."Purch. Line Disc. Account",
        //                                                  TotalVAT,
        //                                                  TotalVATACY,
        //                                                  TotalAmount,
        //                                                  TotalAmountACY);
        //                                                InvPostingBuffer[1].Type := InvPostingBuffer[1].Type::"G/L Account";
        //                                                UpdInvPostingBuffer;
        //                                                InvPostingBuffer[1].Type := InvPostingBuffer[1].Type::"Fixed Asset";
        //                                              END ELSE BEGIN;
        //                                                InvPostingBuffer[1].SetAccount(
        //                                                  GenPostingSetup."Purch. Line Disc. Account",
        //                                                  TotalVAT,
        //                                                  TotalVATACY,
        //                                                  TotalAmount,
        //                                                  TotalAmountACY);
        //                                                UpdInvPostingBuffer;
        //                                              END;
        //                                            END;
        //                                          END;
        //  
        //                                          // Don't adjust VAT Base Amounts when Deferrals are included
        //                                          TotalVATBase := TotalAmount;
        //                                          TotalVATBaseACY := TotalAmountACY;
        //                                          AdjustTotalAmountForDeferrals(PurchLine,AmtToDefer,AmtToDeferACY,TotalAmount,TotalAmountACY);
        //  
        //                                          IF PurchLine."VAT Calculation Type" = PurchLine."VAT Calculation Type"::"Reverse Charge VAT" THEN BEGIN
        //                                            IF PurchLine."Deferral Code" <> '' THEN
        //                                              InvPostingBuffer[1].SetAmounts(
        //                                                TotalVAT,
        //                                                TotalVATACY,
        //                                                TotalAmount,
        //                                                TotalAmountACY,
        //                                                PurchLine."VAT Difference",
        //                                                TotalVATBase,
        //                                                TotalVATBaseACY)
        //                                            ELSE
        //                                              InvPostingBuffer[1].SetAmountsNoVAT(
        //                                                TotalAmount,
        //                                                TotalAmountACY,
        //                                                PurchLine."VAT Difference")
        //                                          END ELSE
        //                                            IF (NOT PurchLine."Use Tax") OR (PurchLine."VAT Calculation Type" <> PurchLine."VAT Calculation Type"::"Sales Tax") THEN BEGIN
        //                                              InvPostingBuffer[1].SetAmounts(
        //                                                TotalVAT,
        //                                                TotalVATACY,
        //                                                TotalAmount,
        //                                                TotalAmountACY,
        //                                                PurchLine."VAT Difference",
        //                                                TotalVATBase,
        //                                                TotalVATBaseACY);
        //                                            END ELSE
        //                                              InvPostingBuffer[1].SetAmountsNoVAT(
        //                                                TotalAmount,
        //                                                TotalAmountACY,
        //                                                PurchLine."VAT Difference");
        //  
        //                                          IF PurchLine."VAT Calculation Type" = PurchLine."VAT Calculation Type"::"Sales Tax" THEN
        //                                            InvPostingBuffer[1].SetSalesTax(PurchLine);
        //  
        //                                          IF (PurchLine.Type = PurchLine.Type::"G/L Account") OR (PurchLine.Type = PurchLine.Type::"Fixed Asset") THEN BEGIN
        //                                            PurchAccount := PurchLine."No.";
        //                                            InvPostingBuffer[1].SetAccount(
        //                                              DefaultGLAccount(PurchLine."Deferral Code",AmtToDefer,PurchAccount,DeferralAccount),
        //                                              TotalVAT,
        //                                              TotalVATACY,
        //                                              TotalAmount,
        //                                              TotalAmountACY)
        //                                          END ELSE
        //                                            IF PurchLine."Document Type" IN [PurchLine."Document Type"::"Return Order",PurchLine."Document Type"::"Credit Memo"]
        //                                            THEN BEGIN
        //                                              GenPostingSetup.TESTFIELD("Purch. Credit Memo Account");
        //                                              PurchAccount := GenPostingSetup."Purch. Credit Memo Account";
        //                                              InvPostingBuffer[1].SetAccount(
        //                                                DefaultGLAccount(PurchLine."Deferral Code",AmtToDefer,PurchAccount,DeferralAccount),
        //                                                TotalVAT,
        //                                                TotalVATACY,
        //                                                TotalAmount,
        //                                                TotalAmountACY);
        //                                            END ELSE BEGIN
        //                                              GenPostingSetup.TESTFIELD("Purch. Account");
        //                                              PurchAccount := GenPostingSetup."Purch. Account";
        //                                              InvPostingBuffer[1].SetAccount(
        //                                                DefaultGLAccount(PurchLine."Deferral Code",AmtToDefer,PurchAccount,DeferralAccount),
        //                                                TotalVAT,
        //                                                TotalVATACY,
        //                                                TotalAmount,
        //                                                TotalAmountACY);
        //                                            END;
        //                                          UpdInvPostingBuffer;
        //                                          FillDeferralPostingBuffer(PurchLine,AmtToDefer,AmtToDeferACY,DeferralAccount,PurchAccount);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          //GenPostingSetup.GET(PurchLine."Gen. Bus. Posting Group",PurchLine."Gen. Prod. Posting Group");xxxxx
        //                                          InvPostingBuffer[1].PreparePurchase(PurchLine);
        //                                          InitAmounts(PurchHeader,PurchLine,TotalVAT,TotalVATACY,TotalAmount,TotalAmountACY,AmtToDefer,AmtToDeferACY,DeferralAccount);
        //                                          #4..17
        //                                                DeprBook.GET(InvPostingBuffer[1]."Depreciation Book Code");
        //                                                IF DeprBook."Subtract Disc. in Purch. Inv." THEN BEGIN
        //                                                  GenPostingSetup.TESTFIELD("Purch. FA Disc. Account");
        //                                                  InvPostingBuffer[1].SetAccount(
        //                                                    PurchLine."No.",
        //                                                    TotalVAT,
        //                                                    TotalVATACY,
        //                                                    TotalAmount,
        //                                                    TotalAmountACY);
        //                                                  UpdInvPostingBuffer;
        //                                                  InvPostingBuffer[1].ReverseAmounts;
        //                                                  InvPostingBuffer[1].SetAccount(
        //                                                    GenPostingSetup."Purch. FA Disc. Account",
        //                                                    TotalVAT,
        //                                                    TotalVATACY,
        //                                                    TotalAmount,
        //                                                    TotalAmountACY);
        //                                                  InvPostingBuffer[1].Type := InvPostingBuffer[1].Type::"G/L Account";
        //                                                  UpdInvPostingBuffer;
        //                                                  InvPostingBuffer[1].ReverseAmounts;
        //                                                END;
        //                                          #20..53
        //                                                DeprBook.GET(InvPostingBuffer[1]."Depreciation Book Code");
        //                                                IF DeprBook."Subtract Disc. in Purch. Inv." THEN BEGIN
        //                                                  GenPostingSetup.TESTFIELD("Purch. FA Disc. Account");
        //                                                  InvPostingBuffer[1].SetAccount(
        //                                                    PurchLine."No.",
        //                                                    TotalVAT,
        //                                                    TotalVATACY,
        //                                                    TotalAmount,
        //                                                    TotalAmountACY);
        //                                                  UpdInvPostingBuffer;
        //                                                  InvPostingBuffer[1].ReverseAmounts;
        //                                                  InvPostingBuffer[1].SetAccount(
        //                                                    GenPostingSetup."Purch. FA Disc. Account",
        //                                                    TotalVAT,
        //                                                    TotalVATACY,
        //                                                    TotalAmount,
        //                                                    TotalAmountACY);
        //                                                  InvPostingBuffer[1].Type := InvPostingBuffer[1].Type::"G/L Account";
        //                                                  UpdInvPostingBuffer;
        //                                                  InvPostingBuffer[1].ReverseAmounts;
        //                                                END;
        //                                          #56..75
        //                                          AdjustTotalAmountForDeferrals(PurchLine,AmtToDefer,AmtToDeferACY,TotalAmount,TotalAmountACY);
        //  
        //                                          IF PurchLine."VAT Calculation Type" = PurchLine."VAT Calculation Type"::"Reverse Charge VAT" THEN
        //                                            InvPostingBuffer[1].SetAmountsNoVAT(
        //                                              TotalAmount,
        //                                              TotalAmountACY,
        //                                              PurchLine."VAT Difference")
        //                                          ELSE
        //                                          #98..103
        //                                                PurchLine."VAT Difference");
        //                                          #107..146
        //                                        END;
        //  
        //                           Target=FillInvPostingBuffer(PROCEDURE 5804) }
        //      { Deletion          ;Target=FillInvPostingBufferFADiscount(PROCEDURE 121);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE FillInvPostingBufferFADiscount@121(GenPostingSetup@1005 : Record "General Posting Setup";AccountNo@1004 : Code[20];TotalVAT@1003 : Decimal;TotalVATACY@1002 : Decimal;TotalAmount@1001 : Decimal;TotalAmountACY@1000 : Decimal);
        //                             VAR
        //                               DeprBook@1008 : Record "Depreciation Book";
        //                             BEGIN
        //                               DeprBook.GET(InvPostingBuffer[1]."Depreciation Book Code");
        //                               IF DeprBook."Subtract Disc. in Purch. Inv." THEN BEGIN
        //                                 GenPostingSetup.TESTFIELD("Purch. FA Disc. Account");
        //                                 InvPostingBuffer[1].SetAccount(
        //                                   AccountNo,
        //                                   TotalVAT,
        //                                   TotalVATACY,
        //                                   TotalAmount,
        //                                   TotalAmountACY);
        //                                 UpdInvPostingBuffer;
        //                                 InvPostingBuffer[1].ReverseAmounts;
        //                                 InvPostingBuffer[1].SetAccount(
        //                                   GenPostingSetup."Purch. FA Disc. Account",
        //                                   TotalVAT,
        //                                   TotalVATACY,
        //                                   TotalAmount,
        //                                   TotalAmountACY);
        //                                 InvPostingBuffer[1].Type := InvPostingBuffer[1].Type::"G/L Account";
        //                                 UpdInvPostingBuffer;
        //                                 InvPostingBuffer[1].ReverseAmounts;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          InvPostingBuffer[1]."Dimension Set ID" := PurchLine."Dimension Set ID";
        //  
        //                                          DimMgt.UpdateGlobalDimFromDimSetID(InvPostingBuffer[1]."Dimension Set ID",
        //                                          #4..6
        //                                            FALineNo := FALineNo + 1;
        //                                            InvPostingBuffer[1]."Fixed Asset Line No." := FALineNo;
        //                                          END;
        //                                          InvPostingBuffer[2] := InvPostingBuffer[1];
        //                                          IF InvPostingBuffer[2].FIND THEN BEGIN
        //                                            InvPostingBuffer[2].Amount :=
        //                                          #13..37
        //                                            END;
        //                                            InvPostingBuffer[1].INSERT;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..9
        //                                          IF PurchLine."Line Discount %" = 100 THEN BEGIN
        //                                            InvPostingBuffer[1]."VAT Base Amount" := 0;
        //                                            InvPostingBuffer[1]."VAT Base Amount (ACY)" := 0;
        //                                            InvPostingBuffer[1]."VAT Amount" := 0;
        //                                            InvPostingBuffer[1]."VAT Amount (ACY)" := 0;
        //                                          END;
        //                                          #10..40
        //                                        END;
        //  
        //                           Target=UpdInvPostingBuffer(PROCEDURE 5) }
        //      { Deletion          ;Target=DivideAmount(PROCEDURE 8).OriginalDeferralAmount(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             OriginalDeferralAmount@1006 : Decimal;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF RoundingLineInserted AND (RoundingLineNo = PurchLine."Line No.") THEN
        //                                            EXIT;
        //                                          WITH PurchLine DO
        //                                          #4..8
        //                                              Amount := 0;
        //                                              "Amount Including VAT" := 0;
        //                                            END ELSE BEGIN
        //                                              OriginalDeferralAmount := GetDeferralAmount;
        //                                              TempVATAmountLine.GET(
        //                                                "VAT Identifier","VAT Calculation Type","Tax Group Code","Use Tax",
        //                                                "Line Amount" >= 0);
        //                                          #16..103
        //                                                END;
        //  
        //                                              TempVATAmountLineRemainder.MODIFY;
        //                                              IF "Deferral Code" <> '' THEN
        //                                                CalcDeferralAmounts(PurchHeader,PurchLine,OriginalDeferralAmount);
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..11
        //                                          #13..106
        //                                            END;
        //                                        END;
        //  
        //                           Target=DivideAmount(PROCEDURE 8) }
        //      { Deletion          ;Target=InvoiceRounding(PROCEDURE 12).TempPurchLineForCalc(Variable 1003);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TempPurchLineForCalc@1003 : TEMPORARY Record "Purchase Line";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          Currency.TESTFIELD("Invoice Rounding Precision");
        //                                          InvoiceRoundingAmount :=
        //                                            -ROUND(
        //                                          #4..16
        //                                              IF UseTempData THEN BEGIN
        //                                                "Line No." := 0;
        //                                                Type := Type::"G/L Account";
        //                                                TempPurchLineForCalc := PurchLine;
        //                                                TempPurchLineForCalc.VALIDATE("No.",VendPostingGr."Invoice Rounding Account");
        //                                                PurchLine := TempPurchLineForCalc;
        //                                              END ELSE BEGIN
        //                                                "Line No." := BiggestLineNo;
        //                                                VALIDATE(Type,Type::"G/L Account");
        //                                                VALIDATE("No.",VendPostingGr."Invoice Rounding Account");
        //                                              END;
        //                                              VALIDATE(Quantity,1);
        //                                              IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN
        //                                                VALIDATE("Return Qty. to Ship",Quantity)
        //                                          #31..45
        //                                              RoundingLineNo := "Line No.";
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..19
        //                                          #23..25
        //                                              END;
        //                                              VALIDATE("No.",VendPostingGr."Invoice Rounding Account");
        //                                          #28..48
        //                                        END;
        //  
        //                           Target=InvoiceRounding(PROCEDURE 12) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF (PurchLine."Blanket Order No." <> '') AND (PurchLine."Blanket Order Line No." <> 0) AND
        //                                             ((Receive AND (PurchLine."Qty. to Receive" <> 0)) OR
        //                                              (Ship AND (PurchLine."Return Qty. to Ship" <> 0)) OR
        //                                          #4..119
        //                                                BlanketOrderPurchLine.MODIFY;
        //                                              END;
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF PurchLine."Document Type" IN [PurchLine."Document Type"::"Return Order",PurchLine."Document Type"::"Credit Memo"] THEN
        //                                            EXIT;
        //                                          #1..122
        //                                        END;
        //  
        //                           Target=UpdateBlanketOrderLine(PROCEDURE 21) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PurchHeader2 DO BEGIN
        //                                            GenJnlLine2.INIT;
        //                                            GenJnlLine2."Posting Date" := "Posting Date";
        //                                          #4..44
        //                                            GenJnlLine2."Creditor No." := "Creditor No.";
        //                                            GenJnlLine2."Payment Reference" := "Payment Reference";
        //                                            GenJnlLine2."Payment Method Code" := "Payment Method Code";
        //                                            GenJnlLine2."Posting Group" := "Vendor Posting Group";
        //                                            GenJnlPostLine.RunWithCheck(GenJnlLine2);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..47
        //                                            GenJnlPostLine.RunWithCheck(GenJnlLine2);
        //                                          END;
        //                                        END;
        //  
        //                           Target=PostVendorEntry(PROCEDURE 68) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF PrepmtPurchLine."Prepayment Line" THEN BEGIN
        //                                            PrepmtVATPart :=
        //                                              (PrepmtPurchLine."Amount Including VAT" - PrepmtPurchLine.Amount) / PrepmtPurchLine."Direct Unit Cost";
        //                                          #4..22
        //  
        //                                                  "Prepmt. VAT Amount Inv. (LCY)" :=
        //                                                    -CalcRoundedAmount(PurchLine."Prepmt Amt to Deduct" * PrepmtVATPart,PrepmtVATAmtRemainder);
        //                                                  IF ("Prepayment %" <> 100) OR IsFinalInvoice OR ("Currency Code" <> '') THEN
        //                                                    CalcPrepmtRoundingAmounts(TempPrepmtDeductLCYPurchLine,PurchLine,DeductionFactor,TotalRoundingAmount);
        //                                                  MODIFY;
        //  
        //                                          #30..44
        //                                              PrepmtPurchLine,TotalRoundingAmount,TotalPrepmtAmount,
        //                                              FinalInvoice,PricesInclVATRoundingAmount);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..25
        //                                                  IF ("Prepayment %" <> 100) OR IsFinalInvoice THEN
        //                                          #27..47
        //                                        END;
        //  
        //                           Target=AdjustPrepmtAmountLCY(PROCEDURE 84) }
        //      { Deletion          ;Target=UpdatePrepmtPurchLineWithRounding(PROCEDURE 89).AmountRoundingPrecision(Variable 1007);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             AmountRoundingPrecision@1007 : Decimal;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PrepmtPurchLine DO BEGIN
        //                                            NewAmountIncludingVAT := TotalPrepmtAmount[1] + TotalPrepmtAmount[2] + TotalRoundingAmount[1] + TotalRoundingAmount[2];
        //                                            IF "Prepayment %" = 100 THEN
        //                                              TotalRoundingAmount[1] -= "Amount Including VAT" + NewAmountIncludingVAT;
        //                                            AmountRoundingPrecision := GetAmountRoundingPrecisionInLCY("Currency Code");
        //  
        //                                            IF ABS(TotalRoundingAmount[1]) <= AmountRoundingPrecision THEN BEGIN
        //                                              IF "Prepayment %" = 100 THEN
        //                                                Prepmt100PctVATRoundingAmt := TotalRoundingAmount[1];
        //                                              TotalRoundingAmount[1] := 0;
        //                                            END;
        //                                            "Prepmt. Amount Inv. (LCY)" := -TotalRoundingAmount[1];
        //                                            Amount := -(TotalPrepmtAmount[1] + TotalRoundingAmount[1]);
        //  
        //                                            IF (PricesInclVATRoundingAmount[1] <> 0) AND (TotalRoundingAmount[1] = 0) THEN BEGIN
        //                                              IF ("Prepayment %" = 100) AND FinalInvoice AND
        //                                                 (Amount - TotalPrepmtAmount[2] = "Amount Including VAT")
        //                                              THEN
        //                                                Prepmt100PctVATRoundingAmt := 0;
        //                                              PricesInclVATRoundingAmount[1] := 0;
        //                                            END;
        //  
        //                                            IF ((ABS(TotalRoundingAmount[2]) <= AmountRoundingPrecision) OR
        //                                                FinalInvoice) AND (TotalRoundingAmount[1] = 0)
        //                                            THEN BEGIN
        //                                              IF ("Prepayment %" = 100) AND ("Prepmt. Amount Inv. (LCY)" = 0) THEN
        //                                                Prepmt100PctVATRoundingAmt += TotalRoundingAmount[2];
        //                                              TotalRoundingAmount[2] := 0;
        //                                            END;
        //  
        //                                            IF (PricesInclVATRoundingAmount[2] <> 0) AND (TotalRoundingAmount[2] = 0) THEN BEGIN
        //                                              Prepmt100PctVATRoundingAmt := 0;
        //                                              PricesInclVATRoundingAmount[2] := 0;
        //                                            END;
        //  
        //                                            "Prepmt. VAT Amount Inv. (LCY)" := -(TotalRoundingAmount[2] + Prepmt100PctVATRoundingAmt);
        //                                            NewAmountIncludingVAT := Amount - (TotalPrepmtAmount[2] + TotalRoundingAmount[2]);
        //                                            IF (PricesInclVATRoundingAmount[1] = 0) AND (PricesInclVATRoundingAmount[2] = 0) OR
        //                                               ("Currency Code" <> '') AND FinalInvoice
        //                                            THEN
        //                                              Increment(
        //                                                TotalPurchLineLCY."Amount Including VAT",
        //                                                -("Amount Including VAT" - NewAmountIncludingVAT + Prepmt100PctVATRoundingAmt));
        //                                            IF "Currency Code" = '' THEN
        //                                              TotalPurchLine."Amount Including VAT" := TotalPurchLineLCY."Amount Including VAT";
        //                                            "Amount Including VAT" := NewAmountIncludingVAT;
        //  
        //                                            IF FinalInvoice AND (TotalPurchLine.Amount = 0) AND (TotalPurchLine."Amount Including VAT" <> 0) AND
        //                                               (ABS(TotalPurchLine."Amount Including VAT") <= Currency."Amount Rounding Precision")
        //                                            THEN BEGIN
        //                                              "Amount Including VAT" -= TotalPurchLineLCY."Amount Including VAT";
        //                                              TotalPurchLine."Amount Including VAT" := 0;
        //                                              TotalPurchLineLCY."Amount Including VAT" := 0;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          WITH PrepmtPurchLine DO BEGIN
        //                                            IF ABS(TotalRoundingAmount[1]) <= GLSetup."Amount Rounding Precision" THEN BEGIN
        //                                          #8..22
        //                                            IF ((ABS(TotalRoundingAmount[2]) <= GLSetup."Amount Rounding Precision") OR
        //                                          #24..46
        //                                          END;
        //                                        END;
        //  
        //                           Target=UpdatePrepmtPurchLineWithRounding(PROCEDURE 89) }
        //      { Deletion          ;Target=ArchiveUnpostedOrder(PROCEDURE 56).PurchHeader(Parameter 1001);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1001;PurchHeader              ;Record       ;Subtype="Purchase Header" }
        //                           }
        //                            }
        //      { PropertyInsertion ;Target=ArchiveUnpostedOrder(PROCEDURE 56);
        //                           Property=Local;
        //                           ModifiedValue=Yes }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          PurchSetup.GET;
        //                                          IF NOT PurchSetup."Archive Quotes and Orders" THEN
        //                                            EXIT;
        //                                          IF NOT (PurchHeader."Document Type" IN [PurchHeader."Document Type"::Order,PurchHeader."Document Type"::"Return Order"]) THEN
        //                                          #5..13
        //                                          IF NOT PurchLine.ISEMPTY AND NOT PreviewMode THEN BEGIN
        //                                            RoundDeferralsForArchive(PurchHeader,PurchLine);
        //                                            ArchiveManagement.ArchPurchDocumentNoConfirm(PurchHeader);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #2..16
        //                                            COMMIT;
        //                                          END;
        //                                        END;
        //  
        //                           Target=ArchiveUnpostedOrder(PROCEDURE 56) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PurchLine DO
        //                                            IF "Job No." <> '' THEN BEGIN
        //                                              ItemJnlLine2."Entry Type" := ItemJnlLine2."Entry Type"::"Negative Adjmt.";
        //                                          #4..52
        //  
        //                                              IF QtyToBeInvoiced <> 0 THEN BEGIN
        //                                                "Qty. to Invoice" := QtyToBeInvoiced;
        //                                                JobPostLine.PostJobOnPurchaseLine(PurchHeader,PurchInvHeader,PurchCrMemoHeader,PurchLine,SrcCode);
        //                                              END;
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..55
        //                                                JobPostLine.InsertPurchLine(PurchHeader,PurchInvHeader,PurchCrMemoHeader,PurchLine,SrcCode);
        //                                              END;
        //                                            END;
        //                                        END;
        //  
        //                           Target=PostItemJrnlLineJobConsumption(PROCEDURE 59) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PurchHeader DO BEGIN
        //                                            SalesSetup.GET;
        //                                            IF DropShptPostBuffer.FINDSET THEN
        //                                              REPEAT
        //                                                SalesOrderHeader.GET(
        //                                                  SalesOrderHeader."Document Type"::Order,
        //                                                  DropShptPostBuffer."Order No.");
        //                                                SalesPost.ArchiveUnpostedOrder(SalesOrderHeader);
        //                                                SalesShptHeader.INIT;
        //                                                SalesShptHeader.TRANSFERFIELDS(SalesOrderHeader);
        //                                                SalesShptHeader."No." := SalesOrderHeader."Shipping No.";
        //                                          #12..20
        //                                                  CopySalesCommentLines(
        //                                                    SalesOrderHeader."Document Type",SalesCommentLine."Document Type"::Shipment,
        //                                                    SalesOrderHeader."No.",SalesShptHeader."No.");
        //                                                  RecordLinkManagement.CopyLinks(SalesOrderHeader,SalesShptHeader);
        //                                                END;
        //                                                DropShptPostBuffer.SETRANGE("Order No.",DropShptPostBuffer."Order No.");
        //                                                REPEAT
        //                                          #28..69
        //                                                DropShptPostBuffer.SETRANGE("Order No.");
        //                                              UNTIL DropShptPostBuffer.NEXT = 0;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..7
        //                                          #9..23
        //                                                  RecordLinkManagement.CopyLinks(PurchHeader,SalesShptHeader);
        //                                          #25..72
        //                                        END;
        //  
        //                           Target=PostCombineSalesOrderShipment(PROCEDURE 76) }
        //      { Insertion         ;Target=FillDeferralPostingBuffer(PROCEDURE 123);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DeferralHeader@1005 : Record "Deferral Header";
        //                             DeferralLine@1006 : Record "Deferral Line";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF PurchLine."Deferral Code" <> '' THEN BEGIN
        //                                            DeferralTemplate.GET(PurchLine."Deferral Code");
        //  
        //                                            IF TempDeferralHeader.GET(DeferralUtilities.GetPurchDeferralDocType,'','',
        //                                                 PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.")
        //                                            THEN BEGIN
        //                                              IF TempDeferralHeader."Amount to Defer" <> 0 THEN BEGIN
        //                                                TempDeferralLine.SETRANGE("Deferral Doc. Type",DeferralUtilities.GetPurchDeferralDocType);
        //                                                TempDeferralLine.SETRANGE("Gen. Jnl. Template Name",'');
        //                                                TempDeferralLine.SETRANGE("Gen. Jnl. Batch Name",'');
        //                                                TempDeferralLine.SETRANGE("Document Type",PurchLine."Document Type");
        //                                                TempDeferralLine.SETRANGE("Document No.",PurchLine."Document No.");
        //                                                TempDeferralLine.SETRANGE("Line No.",PurchLine."Line No.");
        //  
        //                                                // The remaining amounts only need to be adjusted into the deferral account and are always reversed
        //                                                IF (RemainAmtToDefer <> 0) OR (RemainAmtToDeferACY <> 0) THEN BEGIN
        //                                                  DeferralPostBuffer[1].PreparePurch(PurchLine,GenJnlLineDocNo);
        //                                                  DeferralPostBuffer[1]."Amount (LCY)" := -RemainAmtToDefer;
        //                                                  DeferralPostBuffer[1].Amount := -RemainAmtToDeferACY;
        //                                                  DeferralPostBuffer[1]."Sales/Purch Amount (LCY)" := 0;
        //                                                  DeferralPostBuffer[1]."Sales/Purch Amount" := 0;
        //                                                  // DeferralPostBuffer[1].ReverseAmounts;
        //                                                  DeferralPostBuffer[1]."G/L Account" := PurchAccount;
        //                                                  DeferralPostBuffer[1]."Deferral Account" := DeferralAccount;
        //                                                  // Remainder always goes to the Posting Date
        //                                                  DeferralPostBuffer[1]."Posting Date" := PurchHeader."Posting Date";
        //                                                  DeferralPostBuffer[1].Description := DeferralTemplate.Description;
        //                                                  DeferralPostBuffer[1]."Period Description" := DeferralTemplate."Period Description";
        //                                                  DeferralPostBuffer[1]."Deferral Line No." := InvDefLineNo;
        //                                                  UpdDeferralPostBuffer;
        //                                                END;
        //  
        //                                                // Add the deferral lines for each period to the deferral posting buffer merging when they are the same
        //                                                IF TempDeferralLine.FINDSET THEN
        //                                                  REPEAT
        //                                                    IF (TempDeferralLine."Amount (LCY)" <> 0) OR (TempDeferralLine.Amount <> 0) THEN BEGIN
        //                                                      DeferralPostBuffer[1].PreparePurch(PurchLine,GenJnlLineDocNo);
        //                                                      DeferralPostBuffer[1]."Amount (LCY)" := TempDeferralLine."Amount (LCY)";
        //                                                      DeferralPostBuffer[1].Amount := TempDeferralLine.Amount;
        //                                                      DeferralPostBuffer[1]."Sales/Purch Amount (LCY)" := TempDeferralLine."Amount (LCY)";
        //                                                      DeferralPostBuffer[1]."Sales/Purch Amount" := TempDeferralLine.Amount;
        //                                                      IF PurchLine.IsCreditDocType THEN
        //                                                        DeferralPostBuffer[1].ReverseAmounts;
        //                                                      DeferralPostBuffer[1]."G/L Account" := PurchAccount;
        //                                                      DeferralPostBuffer[1]."Deferral Account" := DeferralAccount;
        //                                                      DeferralPostBuffer[1]."Posting Date" := TempDeferralLine."Posting Date";
        //                                                      DeferralPostBuffer[1].Description := TempDeferralLine.Description;
        //                                                      DeferralPostBuffer[1]."Period Description" := DeferralTemplate."Period Description";
        //                                                      DeferralPostBuffer[1]."Deferral Line No." := InvDefLineNo;
        //                                                      UpdDeferralPostBuffer;
        //                                                    END ELSE
        //                                                      ERROR(ZeroDeferralAmtErr,PurchLine."No.",PurchLine."Deferral Code");
        //  
        //                                                  UNTIL TempDeferralLine.NEXT = 0
        //  
        //                                                ELSE
        //                                                  ERROR(NoDeferralScheduleErr,PurchLine."No.",PurchLine."Deferral Code");
        //                                              END ELSE
        //                                                ERROR(NoDeferralScheduleErr,PurchLine."No.",PurchLine."Deferral Code")
        //                                            END ELSE
        //                                              ERROR(NoDeferralScheduleErr,PurchLine."No.",PurchLine."Deferral Code")
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                            IF DeferralHeader.GET(DeferralUtilities.GetPurchDeferralDocType,'','',
        //                                                 PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.")
        //                                            THEN BEGIN
        //                                              IF DeferralHeader."Amount to Defer" <> 0 THEN BEGIN
        //                                                DeferralLine.SETRANGE("Deferral Doc. Type",DeferralUtilities.GetPurchDeferralDocType);
        //                                                DeferralLine.SETRANGE("Gen. Jnl. Template Name",'');
        //                                                DeferralLine.SETRANGE("Gen. Jnl. Batch Name",'');
        //                                                DeferralLine.SETRANGE("Document Type",PurchLine."Document Type");
        //                                                DeferralLine.SETRANGE("Document No.",PurchLine."Document No.");
        //                                                DeferralLine.SETRANGE("Line No.",PurchLine."Line No.");
        //                                          #14..33
        //                                                IF DeferralLine.FINDSET THEN
        //                                                  REPEAT
        //                                                    IF (DeferralLine."Amount (LCY)" <> 0) OR (DeferralLine.Amount <> 0) THEN BEGIN
        //                                                      DeferralPostBuffer[1].PreparePurch(PurchLine,GenJnlLineDocNo);
        //                                                      DeferralPostBuffer[1]."Amount (LCY)" := DeferralLine."Amount (LCY)";
        //                                                      DeferralPostBuffer[1].Amount := DeferralLine.Amount;
        //                                                      DeferralPostBuffer[1]."Sales/Purch Amount (LCY)" := DeferralLine."Amount (LCY)";
        //                                                      DeferralPostBuffer[1]."Sales/Purch Amount" := DeferralLine.Amount;
        //                                          #42..45
        //                                                      DeferralPostBuffer[1]."Posting Date" := DeferralLine."Posting Date";
        //                                                      DeferralPostBuffer[1].Description := DeferralLine.Description;
        //                                          #48..53
        //                                                  UNTIL DeferralLine.NEXT = 0
        //                                          #55..62
        //                                        END;
        //  
        //                           Target=FillDeferralPostingBuffer(PROCEDURE 123) }
        //      { Insertion         ;Target=AdjustAmountsForDeferral(PROCEDURE 127);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1000;PurchHeader              ;Record       ;Subtype="Purchase Header" }
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Target=GetAmountsForDeferral(PROCEDURE 127);
        //                           Property=Name;
        //                           OriginalValue=GetAmountsForDeferral;
        //                           ModifiedValue=AdjustAmountsForDeferral }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF PurchLine."Deferral Code" <> '' THEN BEGIN
        //                                            DeferralTemplate.GET(PurchLine."Deferral Code");
        //                                            DeferralTemplate.TESTFIELD("Deferral Account");
        //                                            DeferralAccount := DeferralTemplate."Deferral Account";
        //  
        //                                            IF TempDeferralHeader.GET(DeferralUtilities.GetPurchDeferralDocType,'','',
        //                                                 PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.")
        //                                            THEN BEGIN
        //                                              AmtToDeferACY := TempDeferralHeader."Amount to Defer";
        //                                              AmtToDefer := TempDeferralHeader."Amount to Defer (LCY)";
        //                                            END;
        //  
        //                                            IF PurchLine.IsCreditDocType THEN BEGIN
        //                                              AmtToDefer := -AmtToDefer;
        //                                              AmtToDeferACY := -AmtToDeferACY;
        //                                          #16..18
        //                                            AmtToDeferACY := 0;
        //                                            DeferralAccount := '';
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..5
        //                                            RunRoundDeferralAmount(PurchHeader,PurchLine,AmtToDefer,AmtToDeferACY);
        //                                          #13..21
        //                                        END;
        //  
        //                           Target=GetAmountsForDeferral(PROCEDURE 127) }
        //      { Insertion         ;Target=InitAmounts(PROCEDURE 109);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1000;PurchHeader              ;Record       ;Subtype="Purchase Header" }
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          InitVATAmounts(PurchLine,TotalVAT,TotalVATACY,TotalAmount,TotalAmountACY);
        //                                          GetAmountsForDeferral(PurchLine,AmtToDefer,AmtToDeferACY,DeferralAccount);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          InitVATAmounts(PurchLine,TotalVAT,TotalVATACY,TotalAmount,TotalAmountACY);
        //                                          AdjustAmountsForDeferral(PurchHeader,PurchLine,AmtToDefer,AmtToDeferACY,DeferralAccount);
        //                                        END;
        //  
        //                           Target=InitAmounts(PROCEDURE 109) }
        //      { PropertyInsertion ;Target=OnAfterPostPurchaseDoc(PROCEDURE 116);
        //                           Property=Local;
        //                           ModifiedValue=Yes }
        //      { Deletion          ;Target=CheckDeferralPosting(PROCEDURE 157);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CheckDeferralPosting@157(PurchaseHeader@1000 : Record "Purchase Header");
        //                             VAR
        //                               PurchaseLine@1001 : Record "Purchase Line";
        //                             BEGIN
        //                               PurchaseLine.SETRANGE("Document Type",PurchaseHeader."Document Type");
        //                               PurchaseLine.SETRANGE("Document No.",PurchaseHeader."No.");
        //                               PurchaseLine.SETFILTER("Qty. to Invoice",'<>%1',0);
        //                               PurchaseLine.SETFILTER("Deferral Code",'<>%1','');
        //                               IF PurchaseLine.FINDSET THEN
        //                                 REPEAT
        //                                   IF PurchaseLine."Line Discount Amount" <> 0 THEN
        //                                     ERROR(
        //                                       STRSUBSTNO(
        //                                         CannotPostDiscountDeferralErr,
        //                                         PurchaseLine."Line No.",PurchaseLine.FIELDCAPTION("Line Discount Amount")));
        //                                   IF PurchaseLine."Inv. Discount Amount" <> 0 THEN
        //                                     ERROR(
        //                                       STRSUBSTNO(
        //                                         CannotPostDiscountDeferralErr,
        //                                         PurchaseLine."Line No.",
        //                                         PurchaseLine.FIELDCAPTION("Inv. Discount Amount")));
        //                                 UNTIL PurchaseLine.NEXT = 0;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=CreatePostedDeferralScheduleFromPurchDoc(PROCEDURE 169);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CreatePostedDeferralScheduleFromPurchDoc@169(PurchLine@1008 : Record "Purchase Line";NewDocumentType@1007 : Integer;NewDocumentNo@1003 : Code[20];NewLineNo@1002 : Integer;PostingDate@1000 : Date);
        //                             VAR
        //                               PostedDeferralHeader@1006 : Record "Posted Deferral Header";
        //                               PostedDeferralLine@1005 : Record "Posted Deferral Line";
        //                               DeferralTemplate@1004 : Record "Deferral Template";
        //                               DeferralAccount@1001 : Code[20];
        //                             BEGIN
        //                               IF DeferralTemplate.GET(PurchLine."Deferral Code") THEN
        //                                 DeferralAccount := DeferralTemplate."Deferral Account";
        //  
        //                               IF TempDeferralHeader.GET(
        //                                    DeferralUtilities.GetPurchDeferralDocType,'','',PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.")
        //                               THEN BEGIN
        //                                 PostedDeferralHeader.InitFromDeferralHeader(TempDeferralHeader,'','',NewDocumentType,
        //                                   NewDocumentNo,NewLineNo,DeferralAccount,PurchLine."Buy-from Vendor No.",PostingDate);
        //                                 WITH TempDeferralLine DO BEGIN
        //                                   SETRANGE("Deferral Doc. Type",DeferralUtilities.GetPurchDeferralDocType);
        //                                   SETRANGE("Gen. Jnl. Template Name",'');
        //                                   SETRANGE("Gen. Jnl. Batch Name",'');
        //                                   SETRANGE("Document Type",PurchLine."Document Type");
        //                                   SETRANGE("Document No.",PurchLine."Document No.");
        //                                   SETRANGE("Line No.",PurchLine."Line No.");
        //                                   IF FINDSET THEN BEGIN
        //                                     REPEAT
        //                                       PostedDeferralLine.InitFromDeferralLine(
        //                                         TempDeferralLine,'','',NewDocumentType,NewDocumentNo,NewLineNo,DeferralAccount);
        //                                     UNTIL NEXT = 0;
        //                                   END;
        //                                 END;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=CalcDeferralAmounts(PROCEDURE 173);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CalcDeferralAmounts@173(PurchHeader@1000 : Record "Purchase Header";PurchLine@1003 : Record "Purchase Line";OriginalDeferralAmount@1002 : Decimal);
        //                             VAR
        //                               DeferralHeader@1004 : Record "Deferral Header";
        //                               DeferralLine@1005 : Record "Deferral Line";
        //                               CurrExchRate@1006 : Record "Currency Exchange Rate";
        //                               TotalAmountLCY@1009 : Decimal;
        //                               TotalAmount@1010 : Decimal;
        //                               TotalDeferralCount@1007 : Integer;
        //                               DeferralCount@1008 : Integer;
        //                               UseDate@1001 : Date;
        //                             BEGIN
        //                               // Populate temp and calculate the LCY amounts for posting
        //                               IF PurchHeader."Posting Date" = 0D THEN
        //                                 UseDate := WORKDATE
        //                               ELSE
        //                                 UseDate := PurchHeader."Posting Date";
        //  
        //                               IF DeferralHeader.GET(
        //                                    DeferralUtilities.GetPurchDeferralDocType,'','',PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.")
        //                               THEN BEGIN
        //                                 TempDeferralHeader := DeferralHeader;
        //                                 IF PurchLine.Quantity <> PurchLine."Qty. to Invoice" THEN
        //                                   TempDeferralHeader."Amount to Defer" :=
        //                                     ROUND(TempDeferralHeader."Amount to Defer" *
        //                                       PurchLine.GetDeferralAmount / OriginalDeferralAmount,Currency."Amount Rounding Precision");
        //                                 TempDeferralHeader."Amount to Defer (LCY)" :=
        //                                   ROUND(
        //                                     CurrExchRate.ExchangeAmtFCYToLCY(
        //                                       UseDate,PurchHeader."Currency Code",
        //                                       TempDeferralHeader."Amount to Defer",PurchHeader."Currency Factor"));
        //                                 TempDeferralHeader.INSERT;
        //  
        //                                 WITH DeferralLine DO BEGIN
        //                                   SETRANGE("Deferral Doc. Type",DeferralUtilities.GetPurchDeferralDocType);
        //                                   SETRANGE("Gen. Jnl. Template Name",'');
        //                                   SETRANGE("Gen. Jnl. Batch Name",'');
        //                                   SETRANGE("Document Type",PurchLine."Document Type");
        //                                   SETRANGE("Document No.",PurchLine."Document No.");
        //                                   SETRANGE("Line No.",PurchLine."Line No.");
        //                                   IF FINDSET THEN BEGIN
        //                                     TotalDeferralCount := COUNT;
        //                                     REPEAT
        //                                       TempDeferralLine.INIT;
        //                                       TempDeferralLine := DeferralLine;
        //                                       DeferralCount := DeferralCount + 1;
        //  
        //                                       IF DeferralCount = TotalDeferralCount THEN BEGIN
        //                                         TempDeferralLine.Amount := TempDeferralHeader."Amount to Defer" - TotalAmount;
        //                                         TempDeferralLine."Amount (LCY)" := TempDeferralHeader."Amount to Defer (LCY)" - TotalAmountLCY;
        //                                       END ELSE BEGIN
        //                                         IF PurchLine.Quantity <> PurchLine."Qty. to Invoice" THEN
        //                                           TempDeferralLine.Amount :=
        //                                             ROUND(TempDeferralLine.Amount *
        //                                               PurchLine.GetDeferralAmount / OriginalDeferralAmount,Currency."Amount Rounding Precision");
        //  
        //                                         TempDeferralLine."Amount (LCY)" :=
        //                                           ROUND(
        //                                             CurrExchRate.ExchangeAmtFCYToLCY(
        //                                               UseDate,PurchHeader."Currency Code",
        //                                               TempDeferralLine.Amount,PurchHeader."Currency Factor"));
        //                                         TotalAmount := TotalAmount + TempDeferralLine.Amount;
        //                                         TotalAmountLCY := TotalAmountLCY + TempDeferralLine."Amount (LCY)";
        //                                       END;
        //                                       TempDeferralLine.INSERT;
        //                                     UNTIL NEXT = 0;
        //                                   END;
        //                                 END;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=DeleteWhseRqst(PROCEDURE 120);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE DeleteWhseRqst@120(PurchaseHeader@1001 : Record "Purchase Header");
        //                             VAR
        //                               WarehouseRequest@1000 : Record "Warehouse Request";
        //                             BEGIN
        //                               WarehouseRequest.SETCURRENTKEY("Source Type","Source Subtype","Source No.");
        //                               WarehouseRequest.SETRANGE("Source Type",DATABASE::"Purchase Line");
        //                               WarehouseRequest.SETRANGE("Source Subtype",PurchaseHeader."Document Type");
        //                               WarehouseRequest.SETRANGE("Source No.",PurchaseHeader."No.");
        //                               IF NOT WarehouseRequest.ISEMPTY THEN
        //                                 WarehouseRequest.DELETEALL;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 118);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE GetAmountRoundingPrecisionInLCY@118(CurrencyCode@1000 : Code[10]) : Decimal;
        //                             BEGIN
        //                               IF CurrencyCode = '' THEN
        //                                 EXIT(GLSetup."Amount Rounding Precision");
        //                               EXIT(Currency."Amount Rounding Precision" / PurchHeader."Currency Factor");
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=UpdateInvoicedQtyOnPurchRcptLine(PROCEDURE 107);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE RunRoundDeferralAmount@122(PurchHeader@1000 : Record "Purchase Header";PurchLine@1004 : Record "Purchase Line";VAR AmtToDefer@1002 : Decimal;VAR AmtToDeferACY@1003 : Decimal);
        //                             VAR
        //                               DeferralHeader@1001 : Record "Deferral Header";
        //                             BEGIN
        //                               IF DeferralHeader.GET(DeferralUtilities.GetPurchDeferralDocType,'','',
        //                                    PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.")
        //                               THEN
        //                                 DeferralUtilities.RoundDeferralAmount(
        //                                   DeferralHeader,PurchHeader."Currency Code",
        //                                   PurchHeader."Currency Factor",PurchHeader."Posting Date",
        //                                   AmtToDeferACY,AmtToDefer);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=CalcLineDiscountPosting(PROCEDURE 110);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE RoundDeferralHeaderAmount@131(VAR DeferralHeader@1001 : Record "Deferral Header");
        //                             VAR
        //                               CurrExchRate@1002 : Record "Currency Exchange Rate";
        //                               UseDate@1000 : Date;
        //                             BEGIN
        //                               IF PurchLine."Deferral Code" <> '' THEN
        //                                 IF DeferralHeader.GET(DeferralUtilities.GetPurchDeferralDocType,'','',
        //                                      PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.")
        //                                 THEN
        //                                   WITH DeferralHeader DO BEGIN
        //                                     Increment(TotalDeferralHeader."Amount to Defer","Amount to Defer");
        //                                     IF PurchHeader."Currency Code" <> '' THEN BEGIN
        //                                       IF PurchHeader."Posting Date" = 0D THEN
        //                                         UseDate := WORKDATE
        //                                       ELSE
        //                                         UseDate := PurchHeader."Posting Date";
        //  
        //                                       "Amount to Defer (LCY)" :=
        //                                         ROUND(
        //                                           CurrExchRate.ExchangeAmtFCYToLCY(
        //                                             UseDate,PurchHeader."Currency Code",
        //                                             TotalDeferralHeader."Amount to Defer",PurchHeader."Currency Factor")) -
        //                                         TotalDeferralHeader."Amount to Defer (LCY)"
        //                                     END ELSE
        //                                       "Amount to Defer (LCY)" := "Amount to Defer";
        //                                     Increment(TotalDeferralHeader."Amount to Defer (LCY)","Amount to Defer (LCY)");
        //                                   END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Move              ;Target=PostItemChargePerOrder(PROCEDURE 5801);
        //                           InsertAfter=PostItemJnlLine(PROCEDURE 2);
        //                           IncludeSiblings=PostItemChargePerRcpt(PROCEDURE 5807),PostItemChargePerRetShpt(PROCEDURE 5811),PostItemChargePerTransfer(PROCEDURE 23),PostItemChargePerITTransfer(PROCEDURE 43),PostItemChargePerSalesShpt(PROCEDURE 41),PostItemChargePerRetRcpt(PROCEDURE 37),PostAssocItemJnlLine(PROCEDURE 3),UpdateAssocOrder(PROCEDURE 4),FillInvPostingBuffer(PROCEDURE 5804),UpdInvPostingBuffer(PROCEDURE 5),InsertPrepmtAdjInvPostingBuf(PROCEDURE 79),FillPrepmtAdjInvPostingBuffer(PROCEDURE 81),GetCurrency(PROCEDURE 17),DivideAmount(PROCEDURE 8),RoundAmount(PROCEDURE 9),ReverseAmount(PROCEDURE 10),InvoiceRounding(PROCEDURE 12),IncrAmount(PROCEDURE 13),Increment(PROCEDURE 14),GetPurchLines(PROCEDURE 16),SumPurchLines(PROCEDURE 15),SumPurchLinesTemp(PROCEDURE 24),SumPurchLines2(PROCEDURE 11),TestDeleteHeader(PROCEDURE 19),DeleteHeader(PROCEDURE 18),UpdateBlanketOrderLine(PROCEDURE 21),UpdatePurchaseHeader(PROCEDURE 163),PostVendorEntry(PROCEDURE 68),FindVendorLedgerEntry(PROCEDURE 64),CopyCommentLines(PROCEDURE 6),RunGenJnlPostLine(PROCEDURE 52),CheckPostRestrictions(PROCEDURE 108),CheckDim(PROCEDURE 34),CheckDimComb(PROCEDURE 30),CheckDimValuePosting(PROCEDURE 28),DeleteItemChargeAssgnt(PROCEDURE 5803),UpdateItemChargeAssgnt(PROCEDURE 5808),UpdatePurchOrderChargeAssgnt(PROCEDURE 5814),UpdatePurchChargeAssgntLines(PROCEDURE 5813),InsertAssocOrderCharge(PROCEDURE 48),CopyAndCheckItemCharge(PROCEDURE 5806),ClearItemChargeAssgntFilter(PROCEDURE 27),GetItemChargeLine(PROCEDURE 5809),OnlyAssgntPosting(PROCEDURE 36),CalcQtyToInvoice(PROCEDURE 5810),GetGLSetup(PROCEDURE 20),CheckWarehouse(PROCEDURE 7301),CreateWhseJnlLine(PROCEDURE 7302),WhseHandlingRequired(PROCEDURE 7307),GetLocation(PROCEDURE 7300),InsertRcptEntryRelation(PROCEDURE 38),InsertReturnEntryRelation(PROCEDURE 39),CheckTrackingSpecification(PROCEDURE 46),GetTrackingQuantities(PROCEDURE 47),SaveInvoiceSpecification(PROCEDURE 33),InsertTrackingSpecification(PROCEDURE 35),CalcBaseQty(PROCEDURE 29),InsertValueEntryRelation(PROCEDURE 40),PostItemCharge(PROCEDURE 42),SaveTempWhseSplitSpec(PROCEDURE 45),TransferReservToItemJnlLine(PROCEDURE 32),SetWhseRcptHeader(PROCEDURE 26),SetWhseShptHeader(PROCEDURE 44),CopySalesCommentLines(PROCEDURE 649),GetNextPurchline(PROCEDURE 54),CreatePrepmtLines(PROCEDURE 51),InsertedPrepmtVATBaseToDeduct(PROCEDURE 82),DividePrepmtAmountLCY(PROCEDURE 83),UpdatePrepmtAmountInvBuf(PROCEDURE 78),AdjustPrepmtAmountLCY(PROCEDURE 84),CalcPrepmtAmtToDeduct(PROCEDURE 53),GetQtyToInvoice(PROCEDURE 94),GetLineDataFromOrder(PROCEDURE 95),CalcPrepmtRoundingAmounts(PROCEDURE 58),UpdatePrepmtPurchLineWithRounding(PROCEDURE 89),CalcRoundedAmount(PROCEDURE 91),GetPurchOrderLine(PROCEDURE 85),DecrementPrepmtAmtInvLCY(PROCEDURE 86),AdjustFinalInvWith100PctPrepmt(PROCEDURE 97),GetPrepmtDiffToLineAmount(PROCEDURE 98),MergePurchLines(PROCEDURE 50),InsertICGenJnlLine(PROCEDURE 150),PostICGenJnl(PROCEDURE 151),TestGetRcptPPmtAmtToDeduct(PROCEDURE 57),AdjustInvLineWith100PctPrepmt(PROCEDURE 99),ArchiveUnpostedOrder(PROCEDURE 56),PostItemJrnlLineJobConsumption(PROCEDURE 59),GetNextItemLedgEntryNo(PROCEDURE 80),ItemLedgerEntryExist(PROCEDURE 7),LockTables(PROCEDURE 60),MAX(PROCEDURE 31) }
        //      { Deletion          ;Target=TempDeferralHeader(Variable 1203);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TempDeferralHeader@1203 : TEMPORARY Record "Deferral Header";
        //                           }
        //                            }
        //      { Deletion          ;Target=TempDeferralLine(Variable 1235);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TempDeferralLine@1235 : TEMPORARY Record "Deferral Line";
        //                           }
        //                            }
        //      { Deletion          ;Target=CannotPostDiscountDeferralErr(Variable 1076);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             CannotPostDiscountDeferralErr@1076 : TextConst '@@@=@1 - Line No., %2 - Line/Inv. Discount Amount field name.;ENU=You cannot post line %1 because it contains a deferral code and a %2.';
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=VendLedgEntry(Variable 1075);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             WhseRqst@1082 : Record "Warehouse Request";
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=TempSKU(Variable 1081);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DeferralHeader@1072 : Record "Deferral Header";
        //                             TotalDeferralHeader@1071 : Record "Deferral Header";
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.47042;
        //                           ModifiedValue=NAVW19.00 }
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
