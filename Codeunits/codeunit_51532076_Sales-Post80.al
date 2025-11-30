#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532076 "Sales-Post80"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Sales-Post"(Codeunit 80)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=01232017D;
        //      Time=000233T;
        //      Modified=Yes;
        //      Version List=NAVW19.00;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Sales-Post"(Codeunit 80);
        //    }
        //    CHANGES
        //    {
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          OnBeforePostSalesDoc(Rec);
        //  
        //                                          IF PostingDateExists AND (ReplacePostingDate OR ("Posting Date" = 0D)) THEN BEGIN
        //                                            "Posting Date" := PostingDate;
        //                                            VALIDATE("Currency Code");
        //                                          END;
        //  
        //                                          IF PostingDateExists AND (ReplaceDocumentDate OR ("Document Date" = 0D)) THEN
        //                                            VALIDATE("Document Date",PostingDate);
        //  
        //                                          IF PreviewMode THEN BEGIN
        //                                            CLEARALL;
        //                                            PreviewMode := TRUE;
        //                                            GenJnlPostPreview.Start;
        //                                          END ELSE
        //                                            CLEARALL;
        //  
        //                                          SalesHeader := Rec;
        //                                          TempServiceItem2.DELETEALL;
        //                                          TempServiceItemComp2.DELETEALL;
        //                                          WITH SalesHeader DO BEGIN
        //                                            CheckMandatoryHeaderFields(Rec);
        //                                            IF GenJnlCheckLine.DateNotAllowed("Posting Date") THEN
        //                                              FIELDERROR("Posting Date",Text045);
        //  
        //                                            SetShipInvoiceReceiveFlags(SalesHeader);
        //  
        //                                            IF NOT (Ship OR Invoice OR Receive) THEN
        //                                              ERROR(
        //                                                Text020,
        //                                                FIELDCAPTION(Ship),FIELDCAPTION(Invoice),FIELDCAPTION(Receive));
        //  
        //                                            WhseReference := "Posting from Whse. Ref.";
        //                                            "Posting from Whse. Ref." := 0;
        //  
        //                                            IF Invoice THEN
        //                                              CreatePrepaymentLines(SalesHeader,TempPrepaymentSalesLine,TRUE);
        //  
        //                                            CheckDim;
        //  
        //                                            SalesSetup.GET;
        //  
        //                                            CheckPostRestrictions(SalesHeader);
        //  
        //                                            IF Invoice THEN BEGIN
        //                                              SalesLine.RESET;
        //                                              SalesLine.SETRANGE("Document Type","Document Type");
        //                                              SalesLine.SETRANGE("Document No.","No.");
        //                                              SalesLine.SETFILTER(Quantity,'<>0');
        //                                              IF "Document Type" IN ["Document Type"::Order,"Document Type"::"Return Order"] THEN
        //                                                SalesLine.SETFILTER("Qty. to Invoice",'<>0');
        //                                              Invoice := NOT SalesLine.ISEMPTY;
        //                                              IF Invoice AND (NOT Ship) AND ("Document Type" = "Document Type"::Order) THEN BEGIN
        //                                                SalesLine.FINDSET;
        //                                                Invoice := FALSE;
        //                                                REPEAT
        //                                                  Invoice := SalesLine."Quantity Shipped" - SalesLine."Quantity Invoiced" <> 0;
        //                                                UNTIL Invoice OR (SalesLine.NEXT = 0);
        //                                              END ELSE
        //                                                IF Invoice AND (NOT Receive) AND ("Document Type" = "Document Type"::"Return Order") THEN BEGIN
        //                                                  SalesLine.FINDSET;
        //                                                  Invoice := FALSE;
        //                                                  REPEAT
        //                                                    Invoice := SalesLine."Return Qty. Received" - SalesLine."Quantity Invoiced" <> 0;
        //                                                  UNTIL Invoice OR (SalesLine.NEXT = 0);
        //                                                END;
        //                                            END;
        //                                            IF Invoice THEN BEGIN
        //                                              CopyAndCheckItemCharge(SalesHeader);
        //                                              CheckDeferralPosting(SalesHeader);
        //                                            END;
        //  
        //                                            IF Invoice AND NOT ("Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"]) THEN
        //                                              TESTFIELD("Due Date");
        //  
        //                                            IF Ship THEN
        //                                              CheckTrackingAndWarehouseForShip("Document Type","No.",WhseReference,Ship);
        //  
        //                                            IF Receive THEN
        //                                              CheckTrackingAndWarehouseForReceive("Document Type","No.",WhseReference,Receive);
        //  
        //                                            IF NOT (Ship OR Invoice OR Receive) THEN
        //                                              IF NOT OnlyAssgntPosting THEN
        //                                                ERROR(Text001);
        //  
        //                                            IF ("Shipping Advice" = "Shipping Advice"::Complete) AND Ship THEN
        //                                              CheckShippingAdvice;
        //  
        //                                            InitProgressWindow(SalesHeader);
        //  
        //                                            GetGLSetup;
        //                                            GetCurrency;
        //  
        //                                            IF "Posting No." = FakeDocNoTxt THEN
        //                                              "Posting No." := '';
        //  
        //                                            IF Ship AND ("Shipping No." = '') THEN
        //                                              IF ("Document Type" = "Document Type"::Order) OR
        //                                                 (("Document Type" = "Document Type"::Invoice) AND SalesSetup."Shipment on Invoice")
        //                                              THEN BEGIN
        //                                                TESTFIELD("Shipping No. Series");
        //                                                "Shipping No." := NoSeriesMgt.GetNextNo("Shipping No. Series","Posting Date",TRUE);
        //                                                ModifyHeader := TRUE;
        //                                              END;
        //  
        //                                            IF Receive AND ("Return Receipt No." = '') THEN
        //                                              IF ("Document Type" = "Document Type"::"Return Order") OR
        //                                                 (("Document Type" = "Document Type"::"Credit Memo") AND SalesSetup."Return Receipt on Credit Memo")
        //                                              THEN BEGIN
        //                                                TESTFIELD("Return Receipt No. Series");
        //                                                "Return Receipt No." := NoSeriesMgt.GetNextNo("Return Receipt No. Series","Posting Date",TRUE);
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
        //                                                  "Posting No." := FakeDocNoTxt;
        //                                              END;
        //                                            END;
        //  
        //                                            IF NOT ItemChargeAssgntOnly THEN BEGIN
        //                                              SalesLine.RESET;
        //                                              SalesLine.SETRANGE("Document Type","Document Type");
        //                                              SalesLine.SETRANGE("Document No.","No.");
        //                                              SalesLine.SETFILTER("Purch. Order Line No.",'<>0');
        //                                              IF NOT SalesLine.ISEMPTY THEN BEGIN
        //                                                DropShipOrder := TRUE;
        //                                                IF Ship THEN BEGIN
        //                                                  SalesLine.FINDSET;
        //                                                  REPEAT
        //                                                    IF PurchOrderHeader."No." <> SalesLine."Purchase Order No." THEN BEGIN
        //                                                      PurchOrderHeader.GET(
        //                                                        PurchOrderHeader."Document Type"::Order,
        //                                                        SalesLine."Purchase Order No.");
        //                                                      PurchOrderHeader.TESTFIELD("Pay-to Vendor No.");
        //                                                      PurchOrderHeader.Receive := TRUE;
        //                                                      CODEUNIT.RUN(CODEUNIT::"Release Purchase Document",PurchOrderHeader);
        //                                                      IF PurchOrderHeader."Receiving No." = '' THEN BEGIN
        //                                                        PurchOrderHeader.TESTFIELD("Receiving No. Series");
        //                                                        PurchOrderHeader."Receiving No." :=
        //                                                          NoSeriesMgt.GetNextNo(PurchOrderHeader."Receiving No. Series","Posting Date",TRUE);
        //                                                        PurchOrderHeader.MODIFY;
        //                                                        ModifyHeader := TRUE;
        //                                                      END;
        //                                                    END;
        //                                                  UNTIL SalesLine.NEXT = 0;
        //                                                END;
        //                                              END;
        //                                            END;
        //                                            OnBeforePostCommitSalesDoc(Rec,GenJnlPostLine,PreviewMode,ModifyHeader);
        //                                            IF NOT PreviewMode AND ModifyHeader THEN BEGIN
        //                                              MODIFY;
        //                                              COMMIT;
        //                                            END;
        //  
        //                                            IF SalesSetup."Calc. Inv. Discount" AND
        //                                               (Status <> Status::Open) AND
        //                                               NOT ItemChargeAssgntOnly
        //                                            THEN BEGIN
        //                                              SalesLine.RESET;
        //                                              SalesLine.SETRANGE("Document Type","Document Type");
        //                                              SalesLine.SETRANGE("Document No.","No.");
        //                                              SalesLine.FINDFIRST;
        //                                              TempInvoice := Invoice;
        //                                              TempShpt := Ship;
        //                                              TempReturn := Receive;
        //                                              CODEUNIT.RUN(CODEUNIT::"Sales-Calc. Discount",SalesLine);
        //                                              GET("Document Type","No.");
        //                                              Invoice := TempInvoice;
        //                                              Ship := TempShpt;
        //                                              Receive := TempReturn;
        //                                              IF NOT PreviewMode THEN
        //                                                COMMIT;
        //                                            END;
        //  
        //                                            IF (Status = Status::Open) OR (Status = Status::"Pending Prepayment") THEN BEGIN
        //                                              TempInvoice := Invoice;
        //                                              TempShpt := Ship;
        //                                              TempReturn := Receive;
        //                                              SavedStatus := Status;
        //                                              GetOpenLinkedATOs(TempAsmHeader);
        //                                              CODEUNIT.RUN(CODEUNIT::"Release Sales Document",SalesHeader);
        //                                              TESTFIELD(Status,Status::Released);
        //                                              Status := SavedStatus;
        //                                              Invoice := TempInvoice;
        //                                              Ship := TempShpt;
        //                                              Receive := TempReturn;
        //                                              ReopenAsmOrders(TempAsmHeader);
        //                                              IF PreviewMode AND ("Posting No." = '') THEN
        //                                                "Posting No." := FakeDocNoTxt;
        //                                              IF NOT PreviewMode THEN BEGIN
        //                                                MODIFY;
        //                                                COMMIT;
        //                                              END;
        //                                              Status := Status::Released;
        //                                            END;
        //  
        //                                            TransactionLogEntryNo := AuthorizeCreditCard("Authorization Required");
        //  
        //                                            IF Ship OR Receive THEN
        //                                              ArchiveUnpostedOrder(SalesHeader);
        //  
        //                                            CheckICPartnerBlocked(SalesHeader);
        //                                            SendICDocument(SalesHeader,ModifyHeader);
        //                                            UpdateHandledICInboxTransaction(SalesHeader);
        //  
        //                                            LockTables;
        //  
        //                                            SourceCodeSetup.GET;
        //                                            SrcCode := SourceCodeSetup.Sales;
        //  
        //                                            // Insert shipment header
        //                                            IF Ship THEN BEGIN
        //                                              IF ("Document Type" = "Document Type"::Order) OR
        //                                                 (("Document Type" = "Document Type"::Invoice) AND SalesSetup."Shipment on Invoice")
        //                                              THEN BEGIN
        //                                                IF DropShipOrder THEN BEGIN
        //                                                  PurchRcptHeader.LOCKTABLE;
        //                                                  PurchRcptLine.LOCKTABLE;
        //                                                  SalesShptHeader.LOCKTABLE;
        //                                                  SalesShptLine.LOCKTABLE;
        //                                                END;
        //                                                InsertShipmentHeader(SalesHeader,SalesShptHeader);
        //                                              END;
        //  
        //                                              ServItemMgt.CopyReservationEntry(SalesHeader);
        //                                              IF ("Document Type" = "Document Type"::Invoice) AND
        //                                                 (NOT SalesSetup."Shipment on Invoice")
        //                                              THEN
        //                                                ServItemMgt.CreateServItemOnSalesInvoice(SalesHeader);
        //                                            END;
        //  
        //                                            ServItemMgt.DeleteServItemOnSaleCreditMemo(SalesHeader);
        //  
        //                                            // Insert return receipt header
        //                                            IF Receive THEN
        //                                              IF ("Document Type" = "Document Type"::"Return Order") OR
        //                                                 (("Document Type" = "Document Type"::"Credit Memo") AND SalesSetup."Return Receipt on Credit Memo")
        //                                              THEN
        //                                                InsertReturnReceiptHeader(SalesHeader,ReturnRcptHeader);
        //  
        //                                            // Insert invoice header or credit memo header
        //                                            IF Invoice THEN
        //                                              IF "Document Type" IN ["Document Type"::Order,"Document Type"::Invoice] THEN BEGIN
        //                                                InsertInvoiceHeader(SalesHeader,SalesInvHeader);
        //                                                GenJnlLineDocType := GenJnlLine."Document Type"::Invoice;
        //                                                GenJnlLineDocNo := SalesInvHeader."No.";
        //                                                GenJnlLineExtDocNo := SalesInvHeader."External Document No.";
        //                                              END ELSE BEGIN // Credit Memo
        //                                                InsertCrMemoHeader(SalesHeader,SalesCrMemoHeader);
        //                                                GenJnlLineDocType := GenJnlLine."Document Type"::"Credit Memo";
        //                                                GenJnlLineDocNo := SalesCrMemoHeader."No.";
        //                                                GenJnlLineExtDocNo := SalesCrMemoHeader."External Document No.";
        //                                              END;
        //  
        //                                            UpdateIncomingDocument("Incoming Document Entry No.","Posting Date",GenJnlLineDocNo);
        //  
        //                                            // Lines
        //                                            TempDeferralHeader.DELETEALL;
        //                                            TempDeferralLine.DELETEALL;
        //                                            InvPostingBuffer[1].DELETEALL;
        //                                            DropShipPostBuffer.DELETEALL;
        //                                            EverythingInvoiced := TRUE;
        //  
        //                                            SalesLine.RESET;
        //                                            SalesLine.SETRANGE("Document Type","Document Type");
        //                                            SalesLine.SETRANGE("Document No.","No.");
        //                                            LineCount := 0;
        //                                            RoundingLineInserted := FALSE;
        //                                            MergeSaleslines(SalesHeader,SalesLine,TempPrepaymentSalesLine,TempCombinedSalesLine);
        //                                            AdjustFinalInvWith100PctPrepmt(TempCombinedSalesLine);
        //  
        //                                            TempVATAmountLineRemainder.DELETEALL;
        //                                            SalesLine.CalcVATAmountLines(1,SalesHeader,TempCombinedSalesLine,TempVATAmountLine);
        //  
        //                                            SalesLinesProcessed := FALSE;
        //                                            IF SalesLine.FINDSET THEN
        //                                              REPEAT
        //                                                IF SalesLine.Type = SalesLine.Type::Item THEN
        //                                                  DummyTrackingSpecification.CheckItemTrackingQuantity(
        //                                                    DATABASE::"Sales Line",SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.",
        //                                                    SalesLine."Qty. to Ship (Base)",SalesLine."Qty. to Invoice (Base)",Ship,Invoice);
        //                                                ItemJnlRollRndg := FALSE;
        //                                                LineCount := LineCount + 1;
        //                                                Window.UPDATE(2,LineCount);
        //                                                IF SalesLine.Type = SalesLine.Type::"Charge (Item)" THEN BEGIN
        //                                                  SalesLine.TESTFIELD(Amount);
        //                                                  SalesLine.TESTFIELD("Job No.",'');
        //                                                  SalesLine.TESTFIELD("Job Contract Entry No.",0);
        //                                                END;
        //                                                IF SalesLine.Type = SalesLine.Type::Item THEN
        //                                                  CostBaseAmount := SalesLine."Line Amount";
        //                                                IF SalesLine."Qty. per Unit of Measure" = 0 THEN
        //                                                  SalesLine."Qty. per Unit of Measure" := 1;
        //                                                CASE "Document Type" OF
        //                                                  "Document Type"::Order:
        //                                                    SalesLine.TESTFIELD("Return Qty. to Receive",0);
        //                                                  "Document Type"::Invoice:
        //                                                    BEGIN
        //                                                      IF SalesLine."Shipment No." = '' THEN
        //                                                        SalesLine.TESTFIELD("Qty. to Ship",SalesLine.Quantity);
        //                                                      SalesLine.TESTFIELD("Return Qty. to Receive",0);
        //                                                      SalesLine.TESTFIELD("Qty. to Invoice",SalesLine.Quantity);
        //                                                    END;
        //                                                  "Document Type"::"Return Order":
        //                                                    SalesLine.TESTFIELD("Qty. to Ship",0);
        //                                                  "Document Type"::"Credit Memo":
        //                                                    BEGIN
        //                                                      IF SalesLine."Return Receipt No." = '' THEN
        //                                                        SalesLine.TESTFIELD("Return Qty. to Receive",SalesLine.Quantity);
        //                                                      SalesLine.TESTFIELD("Qty. to Ship",0);
        //                                                      SalesLine.TESTFIELD("Qty. to Invoice",SalesLine.Quantity);
        //                                                    END;
        //                                                END;
        //  
        //                                                TempPostedATOLink.RESET;
        //                                                TempPostedATOLink.DELETEALL;
        //                                                IF Ship THEN
        //                                                  PostATO(SalesLine,TempPostedATOLink);
        //  
        //                                                IF NOT (Ship OR RoundingLineInserted) THEN BEGIN
        //                                                  SalesLine."Qty. to Ship" := 0;
        //                                                  SalesLine."Qty. to Ship (Base)" := 0;
        //                                                END;
        //                                                IF NOT (Receive OR RoundingLineInserted) THEN BEGIN
        //                                                  SalesLine."Return Qty. to Receive" := 0;
        //                                                  SalesLine."Return Qty. to Receive (Base)" := 0;
        //                                                END;
        //  
        //                                                JobContractLine := FALSE;
        //                                                IF (SalesLine.Type = SalesLine.Type::Item) OR
        //                                                   (SalesLine.Type = SalesLine.Type::"G/L Account") OR
        //                                                   (SalesLine.Type = SalesLine.Type::" ")
        //                                                THEN
        //                                                  IF SalesLine."Job Contract Entry No." > 0 THEN
        //                                                    PostJobContractLine(SalesLine);
        //                                                IF SalesLine.Type = SalesLine.Type::Resource THEN
        //                                                  JobTaskSalesLine := SalesLine;
        //  
        //                                                IF SalesLine.Type = SalesLine.Type::"Fixed Asset" THEN BEGIN
        //                                                  SalesLine.TESTFIELD("Job No.",'');
        //                                                  SalesLine.TESTFIELD("Depreciation Book Code");
        //                                                  DeprBook.GET(SalesLine."Depreciation Book Code");
        //                                                  DeprBook.TESTFIELD("G/L Integration - Disposal",TRUE);
        //                                                  FA.GET(SalesLine."No.");
        //                                                  FA.TESTFIELD("Budgeted Asset",FALSE);
        //                                                END ELSE BEGIN
        //                                                  SalesLine.TESTFIELD("Depreciation Book Code",'');
        //                                                  SalesLine.TESTFIELD("Depr. until FA Posting Date",FALSE);
        //                                                  SalesLine.TESTFIELD("FA Posting Date",0D);
        //                                                  SalesLine.TESTFIELD("Duplicate in Depreciation Book",'');
        //                                                  SalesLine.TESTFIELD("Use Duplication List",FALSE);
        //                                                END;
        //  
        //                                                IF ("Document Type" = "Document Type"::Invoice) AND (SalesLine."Shipment No." <> '') THEN BEGIN
        //                                                  SalesLine."Quantity Shipped" := SalesLine.Quantity;
        //                                                  SalesLine."Qty. Shipped (Base)" := SalesLine."Quantity (Base)";
        //                                                  SalesLine."Qty. to Ship" := 0;
        //                                                  SalesLine."Qty. to Ship (Base)" := 0;
        //                                                END;
        //  
        //                                                IF ("Document Type" = "Document Type"::"Credit Memo") AND (SalesLine."Return Receipt No." <> '') THEN BEGIN
        //                                                  SalesLine."Return Qty. Received" := SalesLine.Quantity;
        //                                                  SalesLine."Return Qty. Received (Base)" := SalesLine."Quantity (Base)";
        //                                                  SalesLine."Return Qty. to Receive" := 0;
        //                                                  SalesLine."Return Qty. to Receive (Base)" := 0;
        //                                                END;
        //  
        //                                                IF Invoice THEN BEGIN
        //                                                  IF ABS(SalesLine."Qty. to Invoice") > ABS(SalesLine.MaxQtyToInvoice) THEN
        //                                                    SalesLine.InitQtyToInvoice;
        //                                                END ELSE BEGIN
        //                                                  SalesLine."Qty. to Invoice" := 0;
        //                                                  SalesLine."Qty. to Invoice (Base)" := 0;
        //                                                END;
        //  
        //                                                IF (SalesLine.Type = SalesLine.Type::Item) AND (SalesLine."No." <> '') THEN BEGIN
        //                                                  GetItem(SalesLine);
        //                                                  IF (Item."Costing Method" = Item."Costing Method"::Standard) AND NOT SalesLine.IsShipment THEN
        //                                                    SalesLine.GetUnitCost;
        //                                                END;
        //  
        //                                                IF SalesLine."Qty. to Invoice" + SalesLine."Quantity Invoiced" <> SalesLine.Quantity THEN
        //                                                  EverythingInvoiced := FALSE;
        //  
        //                                                IF SalesLine.Quantity = 0 THEN
        //                                                  SalesLine.TESTFIELD(Amount,0)
        //                                                ELSE BEGIN
        //                                                  SalesLine.TESTFIELD("No.");
        //                                                  SalesLine.TESTFIELD(Type);
        //                                                  SalesLine.TESTFIELD("Gen. Bus. Posting Group");
        //                                                  SalesLine.TESTFIELD("Gen. Prod. Posting Group");
        //                                                  DivideAmount(1,SalesLine."Qty. to Invoice",TempVATAmountLine,TempVATAmountLineRemainder);
        //                                                END;
        //  
        //                                                IF SalesLine."Drop Shipment" THEN BEGIN
        //                                                  IF SalesLine.Type <> SalesLine.Type::Item THEN
        //                                                    SalesLine.TESTFIELD("Drop Shipment",FALSE);
        //                                                  IF (SalesLine."Qty. to Ship" <> 0) AND (SalesLine."Purch. Order Line No." = 0) THEN
        //                                                    ERROR(
        //                                                      Text009 +
        //                                                      Text010,
        //                                                      SalesLine."Line No.");
        //                                                END;
        //  
        //                                                CheckItemReservDisruption;
        //                                                RoundAmount(SalesLine."Qty. to Invoice");
        //  
        //                                                IF NOT SalesLine.IsCreditDocType THEN BEGIN
        //                                                  ReverseAmount(SalesLine);
        //                                                  ReverseAmount(SalesLineACY);
        //                                                END;
        //  
        //                                                RemQtyToBeInvoiced := SalesLine."Qty. to Invoice";
        //                                                RemQtyToBeInvoicedBase := SalesLine."Qty. to Invoice (Base)";
        //  
        //                                                // Item Tracking:
        //                                                IF NOT SalesLine."Prepayment Line" THEN BEGIN
        //                                                  IF Invoice THEN
        //                                                    IF SalesLine."Qty. to Invoice" = 0 THEN
        //                                                      TrackingSpecificationExists := FALSE
        //                                                    ELSE
        //                                                      TrackingSpecificationExists :=
        //                                                        ReserveSalesLine.RetrieveInvoiceSpecification(SalesLine,TempInvoicingSpecification);
        //                                                  EndLoop := FALSE;
        //  
        //                                                  IF SalesLine.IsCreditDocType THEN BEGIN
        //                                                    IF ABS(RemQtyToBeInvoiced) > ABS(SalesLine."Return Qty. to Receive") THEN BEGIN
        //                                                      ReturnRcptLine.RESET;
        //                                                      CASE "Document Type" OF
        //                                                        "Document Type"::"Return Order":
        //                                                          BEGIN
        //                                                            ReturnRcptLine.SETCURRENTKEY("Return Order No.","Return Order Line No.");
        //                                                            ReturnRcptLine.SETRANGE("Return Order No.",SalesLine."Document No.");
        //                                                            ReturnRcptLine.SETRANGE("Return Order Line No.",SalesLine."Line No.");
        //                                                          END;
        //                                                        "Document Type"::"Credit Memo":
        //                                                          BEGIN
        //                                                            ReturnRcptLine.SETRANGE("Document No.",SalesLine."Return Receipt No.");
        //                                                            ReturnRcptLine.SETRANGE("Line No.",SalesLine."Return Receipt Line No.");
        //                                                          END;
        //                                                      END;
        //                                                      ReturnRcptLine.SETFILTER("Return Qty. Rcd. Not Invd.",'<>0');
        //                                                      IF ReturnRcptLine.FIND('-') THEN BEGIN
        //                                                        ItemJnlRollRndg := TRUE;
        //                                                        REPEAT
        //                                                          IF TrackingSpecificationExists THEN BEGIN  // Item Tracking
        //                                                            ItemEntryRelation.GET(TempInvoicingSpecification."Item Ledger Entry No.");
        //                                                            ReturnRcptLine.GET(ItemEntryRelation."Source ID",ItemEntryRelation."Source Ref. No.");
        //                                                          END ELSE
        //                                                            ItemEntryRelation."Item Entry No." := ReturnRcptLine."Item Rcpt. Entry No.";
        //                                                          ReturnRcptLine.TESTFIELD("Sell-to Customer No.",SalesLine."Sell-to Customer No.");
        //                                                          ReturnRcptLine.TESTFIELD(Type,SalesLine.Type);
        //                                                          ReturnRcptLine.TESTFIELD("No.",SalesLine."No.");
        //                                                          ReturnRcptLine.TESTFIELD("Gen. Bus. Posting Group",SalesLine."Gen. Bus. Posting Group");
        //                                                          ReturnRcptLine.TESTFIELD("Gen. Prod. Posting Group",SalesLine."Gen. Prod. Posting Group");
        //                                                          ReturnRcptLine.TESTFIELD("Job No.",SalesLine."Job No.");
        //                                                          ReturnRcptLine.TESTFIELD("Unit of Measure Code",SalesLine."Unit of Measure Code");
        //                                                          ReturnRcptLine.TESTFIELD("Variant Code",SalesLine."Variant Code");
        //                                                          IF SalesLine."Qty. to Invoice" * ReturnRcptLine.Quantity < 0 THEN
        //                                                            SalesLine.FIELDERROR("Qty. to Invoice",Text024);
        //                                                          IF TrackingSpecificationExists THEN BEGIN  // Item Tracking
        //                                                            QtyToBeInvoiced := TempInvoicingSpecification."Qty. to Invoice";
        //                                                            QtyToBeInvoicedBase := TempInvoicingSpecification."Qty. to Invoice (Base)";
        //                                                          END ELSE BEGIN
        //                                                            QtyToBeInvoiced := RemQtyToBeInvoiced - SalesLine."Return Qty. to Receive";
        //                                                            QtyToBeInvoicedBase := RemQtyToBeInvoicedBase - SalesLine."Return Qty. to Receive (Base)";
        //                                                          END;
        //                                                          IF ABS(QtyToBeInvoiced) >
        //                                                             ABS(ReturnRcptLine.Quantity - ReturnRcptLine."Quantity Invoiced")
        //                                                          THEN BEGIN
        //                                                            QtyToBeInvoiced := ReturnRcptLine.Quantity - ReturnRcptLine."Quantity Invoiced";
        //                                                            QtyToBeInvoicedBase := ReturnRcptLine."Quantity (Base)" - ReturnRcptLine."Qty. Invoiced (Base)";
        //                                                          END;
        //  
        //                                                          IF TrackingSpecificationExists THEN
        //                                                            ItemTrackingMgt.AdjustQuantityRounding(
        //                                                              RemQtyToBeInvoiced,QtyToBeInvoiced,
        //                                                              RemQtyToBeInvoicedBase,QtyToBeInvoicedBase);
        //  
        //                                                          RemQtyToBeInvoiced := RemQtyToBeInvoiced - QtyToBeInvoiced;
        //                                                          RemQtyToBeInvoicedBase := RemQtyToBeInvoicedBase - QtyToBeInvoicedBase;
        //                                                          ReturnRcptLine."Quantity Invoiced" :=
        //                                                            ReturnRcptLine."Quantity Invoiced" + QtyToBeInvoiced;
        //                                                          ReturnRcptLine."Qty. Invoiced (Base)" :=
        //                                                            ReturnRcptLine."Qty. Invoiced (Base)" + QtyToBeInvoicedBase;
        //                                                          ReturnRcptLine."Return Qty. Rcd. Not Invd." :=
        //                                                            ReturnRcptLine.Quantity - ReturnRcptLine."Quantity Invoiced";
        //                                                          ReturnRcptLine.MODIFY;
        //                                                          IF SalesLine.Type = SalesLine.Type::Item THEN
        //                                                            PostItemJnlLine(
        //                                                              SalesLine,
        //                                                              0,0,
        //                                                              QtyToBeInvoiced,
        //                                                              QtyToBeInvoicedBase,
        //                                                              // ReturnRcptLine."Item Rcpt. Entry No."
        //                                                              ItemEntryRelation."Item Entry No.",'',TempInvoicingSpecification,FALSE);
        //                                                          IF TrackingSpecificationExists THEN
        //                                                            EndLoop := (TempInvoicingSpecification.NEXT = 0)
        //                                                          ELSE
        //                                                            EndLoop :=
        //                                                              (ReturnRcptLine.NEXT = 0) OR (ABS(RemQtyToBeInvoiced) <= ABS(SalesLine."Return Qty. to Receive"));
        //                                                        UNTIL EndLoop;
        //                                                      END ELSE
        //                                                        ERROR(
        //                                                          Text025,
        //                                                          SalesLine."Return Receipt Line No.",SalesLine."Return Receipt No.");
        //                                                    END;
        //  
        //                                                    IF ABS(RemQtyToBeInvoiced) > ABS(SalesLine."Return Qty. to Receive") THEN BEGIN
        //                                                      IF "Document Type" = "Document Type"::"Credit Memo" THEN
        //                                                        ERROR(
        //                                                          Text038,
        //                                                          ReturnRcptLine."Document No.");
        //                                                      ERROR(Text037);
        //                                                    END;
        //                                                  END ELSE BEGIN
        //                                                    IF ABS(RemQtyToBeInvoiced) > ABS(SalesLine."Qty. to Ship") THEN BEGIN
        //                                                      SalesShptLine.RESET;
        //                                                      CASE "Document Type" OF
        //                                                        "Document Type"::Order:
        //                                                          BEGIN
        //                                                            SalesShptLine.SETCURRENTKEY("Order No.","Order Line No.");
        //                                                            SalesShptLine.SETRANGE("Order No.",SalesLine."Document No.");
        //                                                            SalesShptLine.SETRANGE("Order Line No.",SalesLine."Line No.");
        //                                                          END;
        //                                                        "Document Type"::Invoice:
        //                                                          BEGIN
        //                                                            SalesShptLine.SETRANGE("Document No.",SalesLine."Shipment No.");
        //                                                            SalesShptLine.SETRANGE("Line No.",SalesLine."Shipment Line No.");
        //                                                          END;
        //                                                      END;
        //  
        //                                                      IF NOT TrackingSpecificationExists THEN
        //                                                        HasATOShippedNotInvoiced := GetATOItemLedgEntriesNotInvoiced(SalesLine,TempItemLedgEntryNotInvoiced);
        //  
        //                                                      SalesShptLine.SETFILTER("Qty. Shipped Not Invoiced",'<>0');
        //                                                      IF SalesShptLine.FINDFIRST THEN BEGIN
        //                                                        ItemJnlRollRndg := TRUE;
        //                                                        REPEAT
        //                                                          SetItemEntryRelation(
        //                                                            ItemEntryRelation,SalesShptLine,
        //                                                            TempInvoicingSpecification,TempItemLedgEntryNotInvoiced,
        //                                                            TrackingSpecificationExists,HasATOShippedNotInvoiced);
        //  
        //                                                          UpdateRemainingQtyToBeInvoiced(SalesShptLine,RemQtyToInvoiceCurrLine,RemQtyToInvoiceCurrLineBase);
        //  
        //                                                          SalesShptLine.TESTFIELD("Sell-to Customer No.",SalesLine."Sell-to Customer No.");
        //                                                          SalesShptLine.TESTFIELD(Type,SalesLine.Type);
        //                                                          SalesShptLine.TESTFIELD("No.",SalesLine."No.");
        //                                                          SalesShptLine.TESTFIELD("Gen. Bus. Posting Group",SalesLine."Gen. Bus. Posting Group");
        //                                                          SalesShptLine.TESTFIELD("Gen. Prod. Posting Group",SalesLine."Gen. Prod. Posting Group");
        //                                                          SalesShptLine.TESTFIELD("Job No.",SalesLine."Job No.");
        //                                                          SalesShptLine.TESTFIELD("Unit of Measure Code",SalesLine."Unit of Measure Code");
        //                                                          SalesShptLine.TESTFIELD("Variant Code",SalesLine."Variant Code");
        //                                                          IF -SalesLine."Qty. to Invoice" * SalesShptLine.Quantity < 0 THEN
        //                                                            SalesLine.FIELDERROR("Qty. to Invoice",Text011);
        //  
        //                                                          UpdateQtyToBeInvoiced(
        //                                                            QtyToBeInvoiced,QtyToBeInvoicedBase,
        //                                                            TrackingSpecificationExists,HasATOShippedNotInvoiced,
        //                                                            SalesLine,SalesShptLine,
        //                                                            TempInvoicingSpecification,TempItemLedgEntryNotInvoiced);
        //  
        //                                                          IF TrackingSpecificationExists OR HasATOShippedNotInvoiced THEN
        //                                                            ItemTrackingMgt.AdjustQuantityRounding(
        //                                                              RemQtyToInvoiceCurrLine,QtyToBeInvoiced,
        //                                                              RemQtyToInvoiceCurrLineBase,QtyToBeInvoicedBase);
        //  
        //                                                          RemQtyToBeInvoiced := RemQtyToBeInvoiced - QtyToBeInvoiced;
        //                                                          RemQtyToBeInvoicedBase := RemQtyToBeInvoicedBase - QtyToBeInvoicedBase;
        //                                                          UpdateInvoicedQtyOnShipmentLine(SalesShptLine,QtyToBeInvoiced,QtyToBeInvoicedBase);
        //                                                          IF SalesLine.Type = SalesLine.Type::Item THEN
        //                                                            PostItemJnlLine(
        //                                                              SalesLine,
        //                                                              0,0,
        //                                                              QtyToBeInvoiced,
        //                                                              QtyToBeInvoicedBase,
        //                                                              // SalesShptLine."Item Shpt. Entry No."
        //                                                              ItemEntryRelation."Item Entry No.",'',TempInvoicingSpecification,FALSE);
        //                                                        UNTIL IsEndLoopForShippedNotInvoiced(
        //                                                                RemQtyToBeInvoiced,TrackingSpecificationExists,HasATOShippedNotInvoiced,
        //                                                                SalesShptLine,TempInvoicingSpecification,TempItemLedgEntryNotInvoiced,SalesLine);
        //                                                      END ELSE
        //                                                        ERROR(
        //                                                          Text026,
        //                                                          SalesLine."Shipment Line No.",SalesLine."Shipment No.");
        //                                                    END;
        //  
        //                                                    IF ABS(RemQtyToBeInvoiced) > ABS(SalesLine."Qty. to Ship") THEN BEGIN
        //                                                      IF "Document Type" = "Document Type"::Invoice THEN
        //                                                        ERROR(
        //                                                          Text027,
        //                                                          SalesShptLine."Document No.");
        //                                                      ERROR(Text013);
        //                                                    END;
        //                                                  END;
        //  
        //                                                  IF TrackingSpecificationExists THEN
        //                                                    SaveInvoiceSpecification(TempInvoicingSpecification);
        //                                                END;
        //  
        //                                                CASE SalesLine.Type OF
        //                                                  SalesLine.Type::"G/L Account":
        //                                                    IF (SalesLine."No." <> '') AND NOT SalesLine."System-Created Entry" THEN BEGIN
        //                                                      GLAcc.GET(SalesLine."No.");
        //                                                      GLAcc.TESTFIELD("Direct Posting",TRUE);
        //                                                      IF (SalesLine."IC Partner Code" <> '') AND Invoice THEN
        //                                                        InsertICGenJnlLine(TempSalesLine,ICGenJnlLineNo);
        //                                                    END;
        //                                                  SalesLine.Type::Item:
        //                                                    BEGIN
        //                                                      IF (SalesLine."Qty. to Ship" <> 0) AND (SalesLine."Purch. Order Line No." <> 0) THEN BEGIN
        //                                                        DropShipPostBuffer."Order No." := SalesLine."Purchase Order No.";
        //                                                        DropShipPostBuffer."Order Line No." := SalesLine."Purch. Order Line No.";
        //                                                        DropShipPostBuffer.Quantity := -SalesLine."Qty. to Ship";
        //                                                        DropShipPostBuffer."Quantity (Base)" := -SalesLine."Qty. to Ship (Base)";
        //                                                        DropShipPostBuffer."Item Shpt. Entry No." :=
        //                                                          PostAssocItemJnlLine(DropShipPostBuffer.Quantity,DropShipPostBuffer."Quantity (Base)");
        //                                                        DropShipPostBuffer.INSERT;
        //                                                        SalesLine."Appl.-to Item Entry" := DropShipPostBuffer."Item Shpt. Entry No.";
        //                                                      END;
        //  
        //                                                      CLEAR(TempPostedATOLink);
        //                                                      TempPostedATOLink.SETRANGE("Order No.",SalesLine."Document No.");
        //                                                      TempPostedATOLink.SETRANGE("Order Line No.",SalesLine."Line No.");
        //                                                      IF TempPostedATOLink.FINDFIRST THEN
        //                                                        PostATOAssocItemJnlLine(SalesLine,TempPostedATOLink,RemQtyToBeInvoiced,RemQtyToBeInvoicedBase);
        //  
        //                                                      IF RemQtyToBeInvoiced <> 0 THEN
        //                                                        ItemLedgShptEntryNo :=
        //                                                          PostItemJnlLine(
        //                                                            SalesLine,
        //                                                            RemQtyToBeInvoiced,RemQtyToBeInvoicedBase,
        //                                                            RemQtyToBeInvoiced,RemQtyToBeInvoicedBase,
        //                                                            0,'',DummyTrackingSpecification,FALSE);
        //  
        //                                                      IF SalesLine.IsCreditDocType THEN BEGIN
        //                                                        IF ABS(SalesLine."Return Qty. to Receive") > ABS(RemQtyToBeInvoiced) THEN
        //                                                          ItemLedgShptEntryNo :=
        //                                                            PostItemJnlLine(
        //                                                              SalesLine,
        //                                                              SalesLine."Return Qty. to Receive" - RemQtyToBeInvoiced,
        //                                                              SalesLine."Return Qty. to Receive (Base)" - RemQtyToBeInvoicedBase,
        //                                                              0,0,0,'',DummyTrackingSpecification,FALSE);
        //                                                      END ELSE BEGIN
        //                                                        IF ABS(SalesLine."Qty. to Ship") > ABS(RemQtyToBeInvoiced) + ABS(TempPostedATOLink."Assembled Quantity") THEN
        //                                                          ItemLedgShptEntryNo :=
        //                                                            PostItemJnlLine(
        //                                                              SalesLine,
        //                                                              SalesLine."Qty. to Ship" - TempPostedATOLink."Assembled Quantity" - RemQtyToBeInvoiced,
        //                                                              SalesLine."Qty. to Ship (Base)" - TempPostedATOLink."Assembled Quantity (Base)" - RemQtyToBeInvoicedBase,
        //                                                              0,0,0,'',DummyTrackingSpecification,FALSE);
        //                                                      END;
        //                                                    END;
        //                                                  SalesLine.Type::Resource:
        //                                                    IF SalesLine."Qty. to Invoice" <> 0 THEN
        //                                                      PostResJnlLine(SalesHeader,SalesLine,JobTaskSalesLine);
        //                                                  SalesLine.Type::"Charge (Item)":
        //                                                    IF (Invoice AND (SalesLine."Qty. to Invoice" <> 0)) OR ItemChargeAssgntOnly THEN BEGIN
        //                                                      ItemJnlRollRndg := TRUE;
        //                                                      SalesLineBackup.COPY(SalesLine);
        //                                                      IF FindTempItemChargeAssgntSales(SalesLineBackup."Line No.") THEN
        //                                                        REPEAT
        //                                                          IF ItemChargeAssgntOnly AND (GenJnlLineDocNo = '') THEN
        //                                                            GenJnlLineDocNo := TempItemChargeAssgntSales."Applies-to Doc. No.";
        //                                                          CASE TempItemChargeAssgntSales."Applies-to Doc. Type" OF
        //                                                            TempItemChargeAssgntSales."Applies-to Doc. Type"::Shipment:
        //                                                              BEGIN
        //                                                                PostItemChargePerShpt(SalesLineBackup);
        //                                                                TempItemChargeAssgntSales.MARK(TRUE);
        //                                                              END;
        //                                                            TempItemChargeAssgntSales."Applies-to Doc. Type"::"Return Receipt":
        //                                                              BEGIN
        //                                                                PostItemChargePerRetRcpt(SalesLineBackup);
        //                                                                TempItemChargeAssgntSales.MARK(TRUE);
        //                                                              END;
        //                                                            TempItemChargeAssgntSales."Applies-to Doc. Type"::Order,
        //                                                            TempItemChargeAssgntSales."Applies-to Doc. Type"::Invoice,
        //                                                            TempItemChargeAssgntSales."Applies-to Doc. Type"::"Return Order",
        //                                                            TempItemChargeAssgntSales."Applies-to Doc. Type"::"Credit Memo":
        //                                                              CheckItemCharge(TempItemChargeAssgntSales);
        //                                                          END;
        //                                                        UNTIL TempItemChargeAssgntSales.NEXT = 0;
        //                                                    END;
        //                                                END;
        //  
        //                                                IF (SalesLine.Type >= SalesLine.Type::"G/L Account") AND (SalesLine."Qty. to Invoice" <> 0) THEN BEGIN
        //                                                  AdjustPrepmtAmountLCY(SalesLine);
        //                                                  // Copy sales to buffer
        //                                                  FillInvPostingBuffer(SalesLine,SalesLineACY);
        //                                                  InsertPrepmtAdjInvPostingBuf(SalesLine);
        //                                                END;
        //  
        //                                                IF NOT ("Document Type" IN ["Document Type"::Invoice,"Document Type"::"Credit Memo"]) THEN
        //                                                  SalesLine.TESTFIELD("Job No.",'');
        //  
        //                                                IF (SalesShptHeader."No." <> '') AND (SalesLine."Shipment No." = '') AND
        //                                                   NOT RoundingLineInserted AND NOT TempSalesLine."Prepayment Line"
        //                                                THEN BEGIN
        //                                                  // Insert shipment line
        //                                                  SalesShptLine.InitFromSalesLine(SalesShptHeader,TempSalesLine);
        //                                                  IF (SalesLine.Type = SalesLine.Type::Item) AND (TempSalesLine."Qty. to Ship" <> 0) THEN BEGIN
        //                                                    IF WhseShip THEN BEGIN
        //                                                      WhseShptLine.GetWhseShptLine(
        //                                                        WhseShptLine,WhseShptHeader."No.",DATABASE::"Sales Line",
        //                                                        SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.");
        //                                                      PostWhseShptLines(WhseShptLine,SalesShptLine,SalesLine);
        //                                                    END;
        //                                                    IF WhseReceive THEN BEGIN
        //                                                      WhseRcptLine.GetWhseRcptLine(
        //                                                        WhseRcptLine,WhseRcptHeader."No.",DATABASE::"Sales Line",
        //                                                        SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.");
        //                                                      WhseRcptLine.TESTFIELD("Qty. to Receive",-SalesShptLine.Quantity);
        //                                                      SaveTempWhseSplitSpec(SalesLine,TempHandlingSpecification);
        //                                                      WhsePostRcpt.CreatePostedRcptLine(
        //                                                        WhseRcptLine,PostedWhseRcptHeader,PostedWhseRcptLine,TempWhseSplitSpecification);
        //                                                    END;
        //  
        //                                                    SalesShptLine."Item Shpt. Entry No." :=
        //                                                      InsertShptEntryRelation(SalesShptLine); // ItemLedgShptEntryNo
        //                                                    SalesShptLine."Item Charge Base Amount" :=
        //                                                      ROUND(CostBaseAmount / SalesLine.Quantity * SalesShptLine.Quantity);
        //                                                  END;
        //                                                  SalesShptLine."Authorized for Credit Card" := IsAuthorized(TransactionLogEntryNo);
        //                                                  SalesShptLine.INSERT;
        //  
        //                                                  CheckCertificateOfSupplyStatus(SalesShptHeader,SalesShptLine);
        //  
        //                                                  ServItemMgt.CreateServItemOnSalesLineShpt(Rec,TempSalesLine,SalesShptLine);
        //  
        //                                                  IF SalesLine."BOM Item No." <> '' THEN BEGIN
        //                                                    ServItemMgt.ReturnServItemComp(TempServiceItem1,TempServiceItemComp1);
        //                                                    IF TempServiceItem1.FINDSET THEN
        //                                                      REPEAT
        //                                                        TempServiceItem2 := TempServiceItem1;
        //                                                        IF TempServiceItem2.INSERT THEN;
        //                                                      UNTIL TempServiceItem1.NEXT = 0;
        //                                                    IF TempServiceItemComp1.FINDSET THEN
        //                                                      REPEAT
        //                                                        TempServiceItemComp2 := TempServiceItemComp1;
        //                                                        IF TempServiceItemComp2.INSERT THEN;
        //                                                      UNTIL TempServiceItemComp1.NEXT = 0;
        //                                                  END;
        //                                                END;
        //  
        //                                                IF (ReturnRcptHeader."No." <> '') AND (SalesLine."Return Receipt No." = '') AND
        //                                                   NOT RoundingLineInserted
        //                                                THEN BEGIN
        //                                                  // Insert return receipt line
        //                                                  ReturnRcptLine.InitFromSalesLine(ReturnRcptHeader,TempSalesLine);
        //                                                  IF (SalesLine.Type = SalesLine.Type::Item) AND (TempSalesLine."Return Qty. to Receive" <> 0) THEN BEGIN
        //                                                    IF WhseReceive THEN BEGIN
        //                                                      WhseRcptLine.GetWhseRcptLine(
        //                                                        WhseRcptLine,WhseRcptHeader."No.",DATABASE::"Sales Line",
        //                                                        SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.");
        //                                                      WhseRcptLine.TESTFIELD("Qty. to Receive",ReturnRcptLine.Quantity);
        //                                                      SaveTempWhseSplitSpec(SalesLine,TempHandlingSpecification);
        //                                                      WhsePostRcpt.CreatePostedRcptLine(
        //                                                        WhseRcptLine,PostedWhseRcptHeader,PostedWhseRcptLine,TempWhseSplitSpecification);
        //                                                    END;
        //                                                    IF WhseShip THEN BEGIN
        //                                                      WhseShptLine.GetWhseShptLine(
        //                                                        WhseShptLine,WhseShptHeader."No.",DATABASE::"Sales Line",
        //                                                        SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.");
        //                                                      WhseShptLine.TESTFIELD("Qty. to Ship",-ReturnRcptLine.Quantity);
        //                                                      SaveTempWhseSplitSpec(SalesLine,TempHandlingSpecification);
        //                                                      WhsePostShpt.SetWhseJnlRegisterCU(WhseJnlPostLine);
        //                                                      WhsePostShpt.CreatePostedShptLine(
        //                                                        WhseShptLine,PostedWhseShptHeader,PostedWhseShptLine,TempWhseSplitSpecification);
        //                                                    END;
        //  
        //                                                    ReturnRcptLine."Item Rcpt. Entry No." :=
        //                                                      InsertReturnEntryRelation(ReturnRcptLine); // ItemLedgShptEntryNo;
        //                                                    ReturnRcptLine."Item Charge Base Amount" :=
        //                                                      ROUND(CostBaseAmount / SalesLine.Quantity * ReturnRcptLine.Quantity);
        //                                                  END;
        //                                                  ReturnRcptLine.INSERT;
        //                                                END;
        //  
        //                                                IF Invoice THEN
        //                                                  // Insert invoice line or credit memo line
        //                                                  IF "Document Type" IN ["Document Type"::Order,"Document Type"::Invoice] THEN BEGIN
        //                                                    SalesInvLine.InitFromSalesLine(SalesInvHeader,TempSalesLine);
        //                                                    SalesInvLine.INSERT;
        //                                                    ItemJnlPostLine.CollectValueEntryRelation(TempValueEntryRelation,SalesInvLine.RowID1);
        //                                                    CreatePostedDeferralScheduleFromSalesDoc(TempSalesLine,SalesInvLine.GetDocumentType,
        //                                                      SalesInvHeader."No.",SalesInvLine."Line No.",SalesInvHeader."Posting Date");
        //                                                  END ELSE BEGIN // Credit Memo
        //                                                    SalesCrMemoLine.InitFromSalesLine(SalesCrMemoHeader,TempSalesLine);
        //                                                    SalesCrMemoLine.INSERT;
        //                                                    ItemJnlPostLine.CollectValueEntryRelation(TempValueEntryRelation,SalesCrMemoLine.RowID1);
        //                                                    CreatePostedDeferralScheduleFromSalesDoc(TempSalesLine,SalesCrMemoLine.GetDocumentType,
        //                                                      SalesCrMemoHeader."No.",SalesCrMemoLine."Line No.",SalesCrMemoHeader."Posting Date");
        //                                                  END;
        //  
        //                                                IF RoundingLineInserted THEN
        //                                                  LastLineRetrieved := TRUE
        //                                                ELSE BEGIN
        //                                                  BiggestLineNo := MAX(BiggestLineNo,SalesLine."Line No.");
        //                                                  LastLineRetrieved := GetNextSalesline(SalesLine);
        //                                                  IF LastLineRetrieved AND SalesSetup."Invoice Rounding" THEN
        //                                                    InvoiceRounding(FALSE,BiggestLineNo);
        //                                                END;
        //                                              UNTIL LastLineRetrieved;
        //  
        //                                            IF NOT ("Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"]) THEN BEGIN
        //                                              ReverseAmount(TotalSalesLine);
        //                                              ReverseAmount(TotalSalesLineLCY);
        //                                              TotalSalesLineLCY."Unit Cost (LCY)" := -TotalSalesLineLCY."Unit Cost (LCY)";
        //                                            END;
        //  
        //                                            // Post drop shipment of purchase order
        //                                            PurchSetup.GET;
        //                                            IF DropShipPostBuffer.FIND('-') THEN
        //                                              REPEAT
        //                                                PurchOrderHeader.GET(
        //                                                  PurchOrderHeader."Document Type"::Order,
        //                                                  DropShipPostBuffer."Order No.");
        //                                                PurchPost.ArchiveUnpostedOrder(PurchOrderHeader);
        //                                                PurchRcptHeader.INIT;
        //                                                PurchRcptHeader.TRANSFERFIELDS(PurchOrderHeader);
        //                                                PurchRcptHeader."No." := PurchOrderHeader."Receiving No.";
        //                                                PurchRcptHeader."Order No." := PurchOrderHeader."No.";
        //                                                PurchRcptHeader."Posting Date" := "Posting Date";
        //                                                PurchRcptHeader."Document Date" := "Document Date";
        //                                                PurchRcptHeader."No. Printed" := 0;
        //                                                PurchRcptHeader.INSERT;
        //  
        //                                                ApprovalsMgmt.PostApprovalEntries(RECORDID,PurchRcptHeader.RECORDID,PurchRcptHeader."No.");
        //  
        //                                                IF PurchSetup."Copy Comments Order to Receipt" THEN BEGIN
        //                                                  CopyPurchCommentLines(
        //                                                    PurchOrderHeader."Document Type",PurchCommentLine."Document Type"::Receipt,
        //                                                    PurchOrderHeader."No.",PurchRcptHeader."No.");
        //                                                  RecordLinkManagement.CopyLinks(PurchOrderHeader,PurchRcptHeader);
        //                                                END;
        //                                                DropShipPostBuffer.SETRANGE("Order No.",DropShipPostBuffer."Order No.");
        //                                                REPEAT
        //                                                  PurchOrderLine.GET(
        //                                                    PurchOrderLine."Document Type"::Order,
        //                                                    DropShipPostBuffer."Order No.",DropShipPostBuffer."Order Line No.");
        //                                                  PurchRcptLine.INIT;
        //                                                  PurchRcptLine.TRANSFERFIELDS(PurchOrderLine);
        //                                                  PurchRcptLine."Posting Date" := PurchRcptHeader."Posting Date";
        //                                                  PurchRcptLine."Document No." := PurchRcptHeader."No.";
        //                                                  PurchRcptLine.Quantity := DropShipPostBuffer.Quantity;
        //                                                  PurchRcptLine."Quantity (Base)" := DropShipPostBuffer."Quantity (Base)";
        //                                                  PurchRcptLine."Quantity Invoiced" := 0;
        //                                                  PurchRcptLine."Qty. Invoiced (Base)" := 0;
        //                                                  PurchRcptLine."Order No." := PurchOrderLine."Document No.";
        //                                                  PurchRcptLine."Order Line No." := PurchOrderLine."Line No.";
        //                                                  PurchRcptLine."Qty. Rcd. Not Invoiced" :=
        //                                                    PurchRcptLine.Quantity - PurchRcptLine."Quantity Invoiced";
        //  
        //                                                  IF PurchRcptLine.Quantity <> 0 THEN BEGIN
        //                                                    PurchRcptLine."Item Rcpt. Entry No." := DropShipPostBuffer."Item Shpt. Entry No.";
        //                                                    PurchRcptLine."Item Charge Base Amount" := PurchOrderLine."Line Amount"
        //                                                  END;
        //                                                  PurchRcptLine.INSERT;
        //                                                  PurchOrderLine."Qty. to Receive" := DropShipPostBuffer.Quantity;
        //                                                  PurchOrderLine."Qty. to Receive (Base)" := DropShipPostBuffer."Quantity (Base)";
        //                                                  PurchPost.UpdateBlanketOrderLine(PurchOrderLine,TRUE,FALSE,FALSE);
        //                                                UNTIL DropShipPostBuffer.NEXT = 0;
        //                                                DropShipPostBuffer.SETRANGE("Order No.");
        //                                              UNTIL DropShipPostBuffer.NEXT = 0;
        //  
        //                                            IF Invoice THEN BEGIN
        //                                              // Post sales and VAT to G/L entries from posting buffer
        //                                              LineCount := 0;
        //                                              IF InvPostingBuffer[1].FIND('+') THEN
        //                                                REPEAT
        //                                                  LineCount := LineCount + 1;
        //                                                  Window.UPDATE(3,LineCount);
        //  
        //                                                  GenJnlLine.INIT;
        //                                                  GenJnlLine."Posting Date" := "Posting Date";
        //                                                  GenJnlLine."Document Date" := "Document Date";
        //                                                  GenJnlLine.Description := "Posting Description";
        //                                                  GenJnlLine."Reason Code" := "Reason Code";
        //                                                  GenJnlLine."Document Type" := GenJnlLineDocType;
        //                                                  GenJnlLine."Document No." := GenJnlLineDocNo;
        //                                                  GenJnlLine."External Document No." := GenJnlLineExtDocNo;
        //                                                  GenJnlLine."Account No." := InvPostingBuffer[1]."G/L Account";
        //                                                  GenJnlLine."System-Created Entry" := InvPostingBuffer[1]."System-Created Entry";
        //                                                  GenJnlLine.Amount := InvPostingBuffer[1].Amount;
        //                                                  GenJnlLine."Source Currency Code" := "Currency Code";
        //                                                  GenJnlLine."Source Currency Amount" := InvPostingBuffer[1]."Amount (ACY)";
        //                                                  GenJnlLine.Correction := Correction;
        //                                                  IF InvPostingBuffer[1].Type <> InvPostingBuffer[1].Type::"Prepmt. Exch. Rate Difference" THEN
        //                                                    GenJnlLine."Gen. Posting Type" := GenJnlLine."Gen. Posting Type"::Sale;
        //                                                  GenJnlLine."Gen. Bus. Posting Group" := InvPostingBuffer[1]."Gen. Bus. Posting Group";
        //                                                  GenJnlLine."Gen. Prod. Posting Group" := InvPostingBuffer[1]."Gen. Prod. Posting Group";
        //                                                  GenJnlLine."VAT Bus. Posting Group" := InvPostingBuffer[1]."VAT Bus. Posting Group";
        //                                                  GenJnlLine."VAT Prod. Posting Group" := InvPostingBuffer[1]."VAT Prod. Posting Group";
        //                                                  GenJnlLine."Tax Area Code" := InvPostingBuffer[1]."Tax Area Code";
        //                                                  GenJnlLine."Tax Liable" := InvPostingBuffer[1]."Tax Liable";
        //                                                  GenJnlLine."Tax Group Code" := InvPostingBuffer[1]."Tax Group Code";
        //                                                  GenJnlLine."Use Tax" := InvPostingBuffer[1]."Use Tax";
        //                                                  GenJnlLine.Quantity := InvPostingBuffer[1].Quantity;
        //                                                  GenJnlLine."VAT Calculation Type" := InvPostingBuffer[1]."VAT Calculation Type";
        //                                                  GenJnlLine."VAT Base Amount" := InvPostingBuffer[1]."VAT Base Amount";
        //                                                  GenJnlLine."VAT Base Discount %" := "VAT Base Discount %";
        //                                                  GenJnlLine."Source Curr. VAT Base Amount" := InvPostingBuffer[1]."VAT Base Amount (ACY)";
        //                                                  GenJnlLine."VAT Amount" := InvPostingBuffer[1]."VAT Amount";
        //                                                  GenJnlLine."Source Curr. VAT Amount" := InvPostingBuffer[1]."VAT Amount (ACY)";
        //                                                  GenJnlLine."VAT Difference" := InvPostingBuffer[1]."VAT Difference";
        //                                                  GenJnlLine."VAT Posting" := GenJnlLine."VAT Posting"::"Manual VAT Entry";
        //                                                  GenJnlLine."Job No." := InvPostingBuffer[1]."Job No.";
        //                                                  GenJnlLine."Shortcut Dimension 1 Code" := InvPostingBuffer[1]."Global Dimension 1 Code";
        //                                                  GenJnlLine."Shortcut Dimension 2 Code" := InvPostingBuffer[1]."Global Dimension 2 Code";
        //                                                  GenJnlLine."Dimension Set ID" := InvPostingBuffer[1]."Dimension Set ID";
        //                                                  GenJnlLine."Source Code" := SrcCode;
        //                                                  GenJnlLine."EU 3-Party Trade" := "EU 3-Party Trade";
        //                                                  GenJnlLine."Sell-to/Buy-from No." := "Sell-to Customer No.";
        //                                                  GenJnlLine."Bill-to/Pay-to No." := "Bill-to Customer No.";
        //                                                  GenJnlLine."Country/Region Code" := "VAT Country/Region Code";
        //                                                  GenJnlLine."VAT Registration No." := "VAT Registration No.";
        //                                                  GenJnlLine."Source Type" := GenJnlLine."Source Type"::Customer;
        //                                                  GenJnlLine."Source No." := "Bill-to Customer No.";
        //                                                  GenJnlLine."Posting No. Series" := "Posting No. Series";
        //                                                  GenJnlLine."Ship-to/Order Address Code" := "Ship-to Code";
        //                                                  IF InvPostingBuffer[1].Type = InvPostingBuffer[1].Type::"Fixed Asset" THEN BEGIN
        //                                                    GenJnlLine."Account Type" := GenJnlLine."Account Type"::"Fixed Asset";
        //                                                    GenJnlLine."FA Posting Type" := GenJnlLine."FA Posting Type"::Disposal;
        //                                                    GenJnlLine."FA Posting Date" := InvPostingBuffer[1]."FA Posting Date";
        //                                                    GenJnlLine."Depreciation Book Code" := InvPostingBuffer[1]."Depreciation Book Code";
        //                                                    GenJnlLine."Depr. until FA Posting Date" := InvPostingBuffer[1]."Depr. until FA Posting Date";
        //                                                    GenJnlLine."Duplicate in Depreciation Book" := InvPostingBuffer[1]."Duplicate in Depreciation Book";
        //                                                    GenJnlLine."Use Duplication List" := InvPostingBuffer[1]."Use Duplication List";
        //                                                  END;
        //                                                  GenJnlLine."Deferral Code" := InvPostingBuffer[1]."Deferral Code";
        //                                                  GenJnlLine."Deferral Line No." := InvPostingBuffer[1]."Deferral Line No.";
        //                                                  GenJnlLine."IC Partner Code" := "Sell-to IC Partner Code";
        //                                                  GLEntryNo := RunGenJnlPostLine(GenJnlLine);
        //                                                  GenJnlLine."Account Type" := GenJnlLine."Account Type"::"G/L Account";
        //                                                  GenJnlLine.VALIDATE("FA Posting Type",GenJnlLine."FA Posting Type"::" ");
        //  
        //                                                  IF (InvPostingBuffer[1]."Job No." <> '') AND
        //                                                     (InvPostingBuffer[1].Type = InvPostingBuffer[1].Type::"G/L Account")
        //                                                  THEN
        //                                                    JobPostLine.PostSalesGLAccounts(InvPostingBuffer[1],GLEntryNo);
        //  
        //                                                UNTIL InvPostingBuffer[1].NEXT(-1) = 0;
        //  
        //                                              InvPostingBuffer[1].DELETEALL;
        //  
        //                                              // Post customer entry
        //                                              Window.UPDATE(4,1);
        //                                              PostCustomerEntry(
        //                                                SalesHeader,TotalSalesLine,TotalSalesLineLCY,
        //                                                GenJnlLineDocType,GenJnlLineDocNo,GenJnlLineExtDocNo,SrcCode);
        //  
        //                                              UpdateSalesHeader(CustLedgEntry);
        //  
        //                                              // Balancing account
        //                                              IF "Bal. Account No." <> '' THEN BEGIN
        //                                                Window.UPDATE(5,1);
        //                                                IF NOT IsOnlinePayment(SalesHeader) THEN
        //                                                  PostBalanceEntry(
        //                                                    0,SalesHeader,TotalSalesLine,TotalSalesLineLCY,
        //                                                    GenJnlLineDocType,GenJnlLineDocNo,GenJnlLineExtDocNo,SrcCode);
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
        //                                            MakeInventoryAdjustment;
        //  
        //                                            IF Ship THEN BEGIN
        //                                              "Last Shipping No." := "Shipping No.";
        //                                              "Shipping No." := '';
        //                                            END;
        //                                            IF Invoice THEN BEGIN
        //                                              "Last Posting No." := "Posting No.";
        //                                              "Posting No." := '';
        //                                            END;
        //                                            IF Receive THEN BEGIN
        //                                              "Last Return Receipt No." := "Return Receipt No.";
        //                                              "Return Receipt No." := '';
        //                                            END;
        //  
        //                                            IF ("Document Type" IN ["Document Type"::Order,"Document Type"::"Return Order"]) AND
        //                                               (NOT EverythingInvoiced)
        //                                            THEN BEGIN
        //                                              MODIFY;
        //                                              // Insert T336 records
        //                                              InsertTrackingSpecification;
        //  
        //                                              IF SalesLine.FINDSET THEN
        //                                                REPEAT
        //                                                  IF SalesLine.Quantity <> 0 THEN BEGIN
        //                                                    IF Ship THEN BEGIN
        //                                                      SalesLine."Quantity Shipped" :=
        //                                                        SalesLine."Quantity Shipped" +
        //                                                        SalesLine."Qty. to Ship";
        //                                                      SalesLine."Qty. Shipped (Base)" :=
        //                                                        SalesLine."Qty. Shipped (Base)" +
        //                                                        SalesLine."Qty. to Ship (Base)";
        //                                                    END;
        //                                                    IF Receive THEN BEGIN
        //                                                      SalesLine."Return Qty. Received" :=
        //                                                        SalesLine."Return Qty. Received" + SalesLine."Return Qty. to Receive";
        //                                                      SalesLine."Return Qty. Received (Base)" :=
        //                                                        SalesLine."Return Qty. Received (Base)" +
        //                                                        SalesLine."Return Qty. to Receive (Base)";
        //                                                    END;
        //                                                    IF Invoice THEN BEGIN
        //                                                      IF "Document Type" = "Document Type"::Order THEN BEGIN
        //                                                        IF ABS(SalesLine."Quantity Invoiced" + SalesLine."Qty. to Invoice") >
        //                                                           ABS(SalesLine."Quantity Shipped")
        //                                                        THEN BEGIN
        //                                                          SalesLine.VALIDATE("Qty. to Invoice",
        //                                                            SalesLine."Quantity Shipped" - SalesLine."Quantity Invoiced");
        //                                                          SalesLine."Qty. to Invoice (Base)" :=
        //                                                            SalesLine."Qty. Shipped (Base)" - SalesLine."Qty. Invoiced (Base)";
        //                                                        END;
        //                                                      END ELSE
        //                                                        IF ABS(SalesLine."Quantity Invoiced" + SalesLine."Qty. to Invoice") >
        //                                                           ABS(SalesLine."Return Qty. Received")
        //                                                        THEN BEGIN
        //                                                          SalesLine.VALIDATE("Qty. to Invoice",
        //                                                            SalesLine."Return Qty. Received" - SalesLine."Quantity Invoiced");
        //                                                          SalesLine."Qty. to Invoice (Base)" :=
        //                                                            SalesLine."Return Qty. Received (Base)" - SalesLine."Qty. Invoiced (Base)";
        //                                                        END;
        //  
        //                                                      SalesLine."Quantity Invoiced" := SalesLine."Quantity Invoiced" + SalesLine."Qty. to Invoice";
        //                                                      SalesLine."Qty. Invoiced (Base)" := SalesLine."Qty. Invoiced (Base)" + SalesLine."Qty. to Invoice (Base)";
        //                                                      IF SalesLine."Qty. to Invoice" <> 0 THEN BEGIN
        //                                                        SalesLine."Prepmt Amt Deducted" :=
        //                                                          SalesLine."Prepmt Amt Deducted" + SalesLine."Prepmt Amt to Deduct";
        //                                                        SalesLine."Prepmt VAT Diff. Deducted" :=
        //                                                          SalesLine."Prepmt VAT Diff. Deducted" + SalesLine."Prepmt VAT Diff. to Deduct";
        //                                                        DecrementPrepmtAmtInvLCY(
        //                                                          SalesLine,SalesLine."Prepmt. Amount Inv. (LCY)",SalesLine."Prepmt. VAT Amount Inv. (LCY)");
        //                                                        SalesLine."Prepmt Amt to Deduct" :=
        //                                                          SalesLine."Prepmt. Amt. Inv." - SalesLine."Prepmt Amt Deducted";
        //                                                        SalesLine."Prepmt VAT Diff. to Deduct" := 0;
        //                                                      END;
        //                                                    END;
        //  
        //                                                    UpdateBlanketOrderLine(SalesLine,Ship,Receive,Invoice);
        //                                                    SalesLine.InitOutstanding;
        //                                                    CheckATOLink(SalesLine);
        //                                                    IF WhseHandlingRequired OR (SalesSetup."Default Quantity to Ship" = SalesSetup."Default Quantity to Ship"::Blank)
        //                                                    THEN BEGIN
        //                                                      IF "Document Type" = "Document Type"::"Return Order" THEN BEGIN
        //                                                        SalesLine."Return Qty. to Receive" := 0;
        //                                                        SalesLine."Return Qty. to Receive (Base)" := 0;
        //                                                      END ELSE BEGIN
        //                                                        SalesLine."Qty. to Ship" := 0;
        //                                                        SalesLine."Qty. to Ship (Base)" := 0;
        //                                                      END;
        //                                                      SalesLine.InitQtyToInvoice;
        //                                                    END ELSE BEGIN
        //                                                      IF "Document Type" = "Document Type"::"Return Order" THEN
        //                                                        SalesLine.InitQtyToReceive
        //                                                      ELSE
        //                                                        SalesLine.InitQtyToShip2;
        //                                                    END;
        //  
        //                                                    IF (SalesLine."Purch. Order Line No." <> 0) AND
        //                                                       (SalesLine.Quantity = SalesLine."Quantity Invoiced")
        //                                                    THEN
        //                                                      UpdateAssocLines(SalesLine);
        //                                                    SalesLine.SetDefaultQuantity;
        //                                                    SalesLine.MODIFY;
        //                                                  END;
        //                                                UNTIL SalesLine.NEXT = 0;
        //  
        //                                              UpdateAssocOrder;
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
        //                                              WhseSalesRelease.Release(SalesHeader);
        //                                              UpdateItemChargeAssgnt;
        //                                            END ELSE BEGIN
        //                                              CASE "Document Type" OF
        //                                                "Document Type"::Invoice:
        //                                                  BEGIN
        //                                                    SalesLine.SETFILTER("Shipment No.",'<>%1','');
        //                                                    IF SalesLine.FINDSET THEN
        //                                                      REPEAT
        //                                                        IF SalesLine.Type <> SalesLine.Type::" " THEN BEGIN
        //                                                          SalesShptLine.GET(SalesLine."Shipment No.",SalesLine."Shipment Line No.");
        //                                                          TempSalesLine.GET(
        //                                                            TempSalesLine."Document Type"::Order,
        //                                                            SalesShptLine."Order No.",SalesShptLine."Order Line No.");
        //                                                          IF SalesLine.Type = SalesLine.Type::"Charge (Item)" THEN
        //                                                            UpdateSalesOrderChargeAssgnt(SalesLine,TempSalesLine);
        //                                                          TempSalesLine."Quantity Invoiced" :=
        //                                                            TempSalesLine."Quantity Invoiced" + SalesLine."Qty. to Invoice";
        //                                                          TempSalesLine."Qty. Invoiced (Base)" :=
        //                                                            TempSalesLine."Qty. Invoiced (Base)" + SalesLine."Qty. to Invoice (Base)";
        //                                                          IF ABS(TempSalesLine."Quantity Invoiced") > ABS(TempSalesLine."Quantity Shipped") THEN
        //                                                            ERROR(
        //                                                              Text014,
        //                                                              TempSalesLine."Document No.");
        //                                                          TempSalesLine.InitQtyToInvoice;
        //                                                          IF TempSalesLine."Prepayment %" <> 0 THEN BEGIN
        //                                                            TempSalesLine."Prepmt Amt Deducted" := TempSalesLine."Prepmt Amt Deducted" + SalesLine."Prepmt Amt to Deduct";
        //                                                            TempSalesLine."Prepmt VAT Diff. Deducted" :=
        //                                                              TempSalesLine."Prepmt VAT Diff. Deducted" + SalesLine."Prepmt VAT Diff. to Deduct";
        //                                                            DecrementPrepmtAmtInvLCY(
        //                                                              SalesLine,TempSalesLine."Prepmt. Amount Inv. (LCY)",TempSalesLine."Prepmt. VAT Amount Inv. (LCY)");
        //                                                            TempSalesLine."Prepmt Amt to Deduct" :=
        //                                                              TempSalesLine."Prepmt. Amt. Inv." - TempSalesLine."Prepmt Amt Deducted";
        //                                                            TempSalesLine."Prepmt VAT Diff. to Deduct" := 0;
        //                                                          END;
        //                                                          TempSalesLine.InitOutstanding;
        //                                                          IF (TempSalesLine."Purch. Order Line No." <> 0) AND
        //                                                             (TempSalesLine.Quantity = TempSalesLine."Quantity Invoiced")
        //                                                          THEN
        //                                                            UpdateAssocLines(TempSalesLine);
        //                                                          TempSalesLine.MODIFY;
        //                                                        END;
        //                                                      UNTIL SalesLine.NEXT = 0;
        //                                                    InsertTrackingSpecification;
        //  
        //                                                    SalesLine.SETRANGE("Shipment No.");
        //                                                  END;
        //                                                "Document Type"::"Credit Memo":
        //                                                  BEGIN
        //                                                    SalesLine.SETFILTER("Return Receipt No.",'<>%1','');
        //                                                    IF SalesLine.FINDSET THEN
        //                                                      REPEAT
        //                                                        IF SalesLine.Type <> SalesLine.Type::" " THEN BEGIN
        //                                                          ReturnRcptLine.GET(SalesLine."Return Receipt No.",SalesLine."Return Receipt Line No.");
        //                                                          TempSalesLine.GET(
        //                                                            TempSalesLine."Document Type"::"Return Order",
        //                                                            ReturnRcptLine."Return Order No.",ReturnRcptLine."Return Order Line No.");
        //                                                          IF SalesLine.Type = SalesLine.Type::"Charge (Item)" THEN
        //                                                            UpdateSalesOrderChargeAssgnt(SalesLine,TempSalesLine);
        //                                                          TempSalesLine."Quantity Invoiced" :=
        //                                                            TempSalesLine."Quantity Invoiced" + SalesLine."Qty. to Invoice";
        //                                                          TempSalesLine."Qty. Invoiced (Base)" :=
        //                                                            TempSalesLine."Qty. Invoiced (Base)" + SalesLine."Qty. to Invoice (Base)";
        //                                                          IF ABS(TempSalesLine."Quantity Invoiced") > ABS(TempSalesLine."Return Qty. Received") THEN
        //                                                            ERROR(
        //                                                              Text036,
        //                                                              TempSalesLine."Document No.");
        //                                                          TempSalesLine.InitQtyToInvoice;
        //                                                          TempSalesLine.InitOutstanding;
        //                                                          TempSalesLine.MODIFY;
        //                                                        END;
        //                                                      UNTIL SalesLine.NEXT = 0;
        //                                                    InsertTrackingSpecification;
        //  
        //                                                    SalesLine.SETRANGE("Return Receipt No.");
        //                                                  END;
        //                                                ELSE BEGIN
        //                                                  UpdateAssocOrder;
        //                                                  IF DropShipOrder THEN
        //                                                    InsertTrackingSpecification;
        //                                                  IF SalesLine.FINDSET THEN
        //                                                    REPEAT
        //                                                      IF SalesLine."Purch. Order Line No." <> 0 THEN
        //                                                        UpdateAssocLines(SalesLine);
        //                                                      IF SalesLine."Prepayment %" <> 0 THEN
        //                                                        DecrementPrepmtAmtInvLCY(
        //                                                          SalesLine,SalesLine."Prepmt. Amount Inv. (LCY)",SalesLine."Prepmt. VAT Amount Inv. (LCY)");
        //                                                    UNTIL SalesLine.NEXT = 0;
        //                                                END;
        //                                              END;
        //  
        //                                              SalesLine.SETFILTER("Qty. to Assemble to Order",'<>0');
        //                                              IF SalesLine.FINDSET THEN
        //                                                REPEAT
        //                                                  FinalizePostATO(SalesLine);
        //                                                UNTIL SalesLine.NEXT = 0;
        //                                              SalesLine.SETRANGE("Qty. to Assemble to Order");
        //  
        //                                              SalesLine.SETFILTER("Blanket Order Line No.",'<>0');
        //                                              IF SalesLine.FINDSET THEN
        //                                                REPEAT
        //                                                  UpdateBlanketOrderLine(SalesLine,Ship,Receive,Invoice);
        //                                                UNTIL SalesLine.NEXT = 0;
        //                                              SalesLine.SETRANGE("Blanket Order Line No.");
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
        //                                              ApprovalsMgmt.DeleteApprovalEntry(DATABASE::"Sales Header","Document Type","No.");
        //  
        //                                              IF HASLINKS THEN
        //                                                DELETELINKS;
        //  
        //                                              CRMIntegrationManagement.SetCRMSalesOrderIdOnSalesHeaderDeletion(SalesHeader,FALSE);
        //  
        //                                              DELETE;
        //                                              ReserveSalesLine.DeleteInvoiceSpecFromHeader(SalesHeader);
        //                                              DeleteATOLinks(SalesHeader);
        //                                              IF SalesLine.FINDFIRST THEN
        //                                                REPEAT
        //                                                  IF SalesLine."Deferral Code" <> '' THEN
        //                                                    DeferralUtilities.RemoveOrSetDeferralSchedule(
        //                                                      '',DeferralUtilities.GetSalesDeferralDocType,'','',
        //                                                      SalesLine."Document Type",
        //                                                      SalesLine."Document No.",
        //                                                      SalesLine."Line No.",0,0D,
        //                                                      SalesLine.Description,
        //                                                      '',
        //                                                      TRUE);
        //                                                  IF SalesLine.HASLINKS THEN
        //                                                    SalesLine.DELETELINKS;
        //                                                UNTIL SalesLine.NEXT = 0;
        //                                              SalesLine.DELETEALL;
        //                                              DeleteItemChargeAssgnt;
        //                                              SalesCommentLine.SETRANGE("Document Type","Document Type");
        //                                              SalesCommentLine.SETRANGE("No.","No.");
        //                                              IF NOT SalesCommentLine.ISEMPTY THEN
        //                                                SalesCommentLine.DELETEALL;
        //                                              DeleteWhseRqst(SalesHeader);
        //                                            END;
        //  
        //                                            InsertValueEntryRelation;
        //                                            IF NOT InvtPickPutaway THEN
        //                                              COMMIT;
        //                                            ClearPostBuffers;
        //                                            Window.CLOSE;
        //                                            IF Invoice AND ("Bill-to IC Partner Code" <> '') THEN
        //                                              IF "Document Type" IN ["Document Type"::Order,"Document Type"::Invoice] THEN
        //                                                ICInOutBoxMgt.CreateOutboxSalesInvTrans(SalesInvHeader)
        //                                              ELSE
        //                                                ICInOutBoxMgt.CreateOutboxSalesCrMemoTrans(SalesCrMemoHeader);
        //                                          END;
        //  
        //                                          TransactionLogEntryNo := CaptureOrRefundCreditCardPmnt(CustLedgEntry);
        //  
        //                                          Rec := SalesHeader;
        //                                          SynchBOMSerialNo(TempServiceItem2,TempServiceItemComp2);
        //                                          IF NOT InvtPickPutaway THEN BEGIN
        //                                            COMMIT;
        //                                            UpdateAnalysisView.UpdateAll(0,TRUE);
        //                                            UpdateItemAnalysisView.UpdateAll(0,TRUE);
        //                                          END;
        //  
        //                                          // Balancing account - online payment
        //                                          IF ("Bal. Account No." <> '') AND IsOnlinePayment(SalesHeader) AND Invoice THEN
        //                                            PostBalanceEntry(
        //                                              TransactionLogEntryNo,SalesHeader,TotalSalesLine,TotalSalesLineLCY,
        //                                              GenJnlLineDocType,GenJnlLineDocNo,GenJnlLineExtDocNo,SrcCode);
        //  
        //                                          OnAfterPostSalesDoc(Rec,GenJnlPostLine,SalesShptHeader."No.",ReturnRcptHeader."No.",SalesInvHeader."No.",
        //                                            SalesCrMemoHeader."No.");
        //                                          CRMIntegrationManagement.PostCRMSalesDocumentOnAfterPostSalesDoc(Rec);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..67
        //                                            IF Invoice THEN
        //                                              CopyAndCheckItemCharge(SalesHeader);
        //                                          #72..93
        //                                            IF "Posting No." = '***' THEN
        //                                          #95..126
        //                                                  "Posting No." := '***';
        //                                          #128..181
        //                                              COMMIT;
        //                                          #184..199
        //                                                "Posting No." := '***';
        //                                          #201..210
        //                                              ArchiveUnpostedOrder; // has a COMMIT;
        //                                          #212..268
        //                                          #271..285
        //                                            SortLines(SalesLine);
        //                                          #286..400
        //                                                  //SalesLine.TESTFIELD("Gen. Bus. Posting Group");xxxxxxxx
        //                                                  //SalesLine.TESTFIELD("Gen. Prod. Posting Group");xxxxxxx
        //                                          #403..417
        //                                                RoundDeferralHeaderAmount(DeferralHeader);
        //                                          #418..669
        //                                                    IF Invoice OR ItemChargeAssgntOnly THEN BEGIN
        //                                          #671..724
        //                                                      SaveTempWhseSplitSpec(SalesLine);
        //                                          #726..767
        //                                                      SaveTempWhseSplitSpec(SalesLine);
        //                                          #769..776
        //                                                      SaveTempWhseSplitSpec(SalesLine);
        //                                          #778..796
        //                                          #799..802
        //                                          #805..829
        //                                          #831..845
        //                                                  RecordLinkManagement.CopyLinks(Rec,PurchRcptHeader);
        //                                          #847..948
        //                                                  IF (InvPostingBuffer[1]."Job No." <> '') AND (InvPostingBuffer[1].Type = InvPostingBuffer[1].Type::"G/L Account") THEN
        //                                                    JobPostLine.SetGLEntryNoOnJobLedgerEntry(InvPostingBuffer[1],"Posting Date",GenJnlLineDocNo,GLEntryNo);
        //                                          #953..1217
        //                                          #1221..1225
        //                                          #1235..1243
        //                                              WhseRqst.SETCURRENTKEY("Source Type","Source Subtype","Source No.");
        //                                              WhseRqst.SETRANGE("Source Type",DATABASE::"Sales Line");
        //                                              WhseRqst.SETRANGE("Source Subtype","Document Type");
        //                                              WhseRqst.SETRANGE("Source No.","No.");
        //                                              IF NOT WhseRqst.ISEMPTY THEN
        //                                                WhseRqst.DELETEALL;
        //                                          #1245..1274
        //                                          CRMIntegrationManagement.AddPostedSalesDocumentToCRMAccountWall(SalesHeader);
        //                                          CRMIntegrationManagement.SetCRMSalesOrderStatusToInvoiced(SalesHeader);
        //  
        //                                          OnAfterPostSalesDoc(Rec,GenJnlPostLine,SalesShptHeader."No.",ReturnRcptHeader."No.",SalesInvHeader."No.",
        //                                            SalesCrMemoHeader."No.");
        //                                        END;
        //  
        //                           Target=OnRun }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF NOT ItemJnlRollRndg THEN BEGIN
        //                                            RemAmt := 0;
        //                                            RemDiscAmt := 0;
        //                                          #4..166
        //  
        //                                              OriginalItemJnlLine := ItemJnlLine;
        //                                              ItemJnlPostLine.RunWithCheck(ItemJnlLine);
        //  
        //                                              IF IsATO THEN
        //                                                PostItemJnlLineTracking(
        //                                                  SalesLine,TempWhseTrackingSpecification,PostWhseJnlLine,QtyToBeInvoiced,TempATOTrackingSpecification)
        //                                              ELSE
        //                                                PostItemJnlLineTracking(SalesLine,TempWhseTrackingSpecification,PostWhseJnlLine,QtyToBeInvoiced,TempHandlingSpecification);
        //  
        //                                              IF PostWhseJnlLine THEN BEGIN
        //                                                ItemTrackingMgt.SplitWhseJnlLine(TempWhseJnlLine,TempWhseJnlLine2,TempWhseTrackingSpecification,FALSE);
        //                                                IF TempWhseJnlLine2.FINDSET THEN
        //                                          #180..207
        //                                          END;
        //  
        //                                          EXIT(ItemJnlLine."Item Shpt. Entry No.");
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..169
        //                                              IF ItemJnlPostLine.CollectTrackingSpecification(TempHandlingSpecification) THEN
        //                                                IF TempHandlingSpecification.FINDSET THEN
        //                                                  REPEAT
        //                                                    TempTrackingSpecification := TempHandlingSpecification;
        //                                                    TempTrackingSpecification."Source Type" := DATABASE::"Sales Line";
        //                                                    TempTrackingSpecification."Source Subtype" := "Document Type";
        //                                                    TempTrackingSpecification."Source ID" := "Document No.";
        //                                                    TempTrackingSpecification."Source Batch Name" := '';
        //                                                    TempTrackingSpecification."Source Prod. Order Line" := 0;
        //                                                    TempTrackingSpecification."Source Ref. No." := "Line No.";
        //                                                    IF TempTrackingSpecification.INSERT THEN;
        //                                                    IF QtyToBeInvoiced <> 0 THEN BEGIN
        //                                                      TempTrackingSpecificationInv := TempTrackingSpecification;
        //                                                      IF TempTrackingSpecificationInv.INSERT THEN;
        //                                                    END;
        //                                                    IF PostWhseJnlLine THEN BEGIN
        //                                                      TempWhseTrackingSpecification := TempTrackingSpecification;
        //                                                      IF TempWhseTrackingSpecification.INSERT THEN;
        //                                                    END;
        //                                                  UNTIL TempHandlingSpecification.NEXT = 0;
        //                                          #177..210
        //                                        END;
        //  
        //                           Target=PostItemJnlLine(PROCEDURE 2) }
        //      { Deletion          ;Target=PostItemJnlLineTracking(PROCEDURE 131).SalesLine(Parameter 1004);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1004;SalesLine                ;Record       ;Subtype="Sales Line" }
        //                           }
        //                            }
        //      { Deletion          ;Target=PostItemJnlLineTracking(PROCEDURE 131).TempWhseTrackingSpecification(Parameter 1003);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1003;TempWhseTrackingSpecification;Record   ;Temporary=Yes;
        //                                                                            AsVar=Yes;
        //                                                                            Subtype="Tracking Specification" }
        //                           }
        //                            }
        //      { Deletion          ;Target=PostItemJnlLineTracking(PROCEDURE 131).PostWhseJnlLine(Parameter 1002);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1002;PostWhseJnlLine          ;Boolean       }
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Target=PostItemJnlLineTracking(PROCEDURE 131).QtyToBeInvoiced(Parameter 1001);
        //                           Property=Name;
        //                           OriginalValue=QtyToBeInvoiced;
        //                           ModifiedValue=DeferralHeader }
        //      { PropertyModification;
        //                           Target=PostItemJnlLineTracking(PROCEDURE 131).QtyToBeInvoiced(Parameter 1001);
        //                           Property=Data type;
        //                           OriginalValue=Decimal;
        //                           ModifiedValue=Record }
        //      { PropertyInsertion ;Target=PostItemJnlLineTracking(PROCEDURE 131).QtyToBeInvoiced(Parameter 1001);
        //                           Property=AsVar;
        //                           ModifiedValue=Yes }
        //      { PropertyInsertion ;Target=PostItemJnlLineTracking(PROCEDURE 131).QtyToBeInvoiced(Parameter 1001);
        //                           Property=Subtype;
        //                           ModifiedValue="Deferral Header" }
        //      { Deletion          ;Target=PostItemJnlLineTracking(PROCEDURE 131).TempTrackingSpec(Parameter 1000);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1000;TempTrackingSpec         ;Record       ;Temporary=Yes;
        //                                                                            AsVar=Yes;
        //                                                                            Subtype="Tracking Specification" }
        //                           }
        //                            }
        //      { Insertion         ;Target=RoundDeferralHeaderAmount(PROCEDURE 131);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             CurrExchRate@1002 : Record "Currency Exchange Rate";
        //                             UseDate@1000 : Date;
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Target=PostItemJnlLineTracking(PROCEDURE 131);
        //                           Property=Name;
        //                           OriginalValue=PostItemJnlLineTracking;
        //                           ModifiedValue=RoundDeferralHeaderAmount }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF ItemJnlPostLine.CollectTrackingSpecification(TempTrackingSpec) THEN
        //                                            IF TempTrackingSpec.FINDSET THEN
        //                                              REPEAT
        //                                                TempTrackingSpecification := TempTrackingSpec;
        //                                                TempTrackingSpecification."Source Type" := DATABASE::"Sales Line";
        //                                                TempTrackingSpecification."Source Subtype" := SalesLine."Document Type";
        //                                                TempTrackingSpecification."Source ID" := SalesLine."Document No.";
        //                                                TempTrackingSpecification."Source Batch Name" := '';
        //                                                TempTrackingSpecification."Source Prod. Order Line" := 0;
        //                                                TempTrackingSpecification."Source Ref. No." := SalesLine."Line No.";
        //                                                IF TempTrackingSpecification.INSERT THEN;
        //                                                IF QtyToBeInvoiced <> 0 THEN BEGIN
        //                                                  TempTrackingSpecificationInv := TempTrackingSpecification;
        //                                                  IF TempTrackingSpecificationInv.INSERT THEN;
        //                                                END;
        //                                                IF PostWhseJnlLine THEN BEGIN
        //                                                  TempWhseTrackingSpecification := TempTrackingSpecification;
        //                                                  IF TempWhseTrackingSpecification.INSERT THEN;
        //                                                END;
        //                                              UNTIL TempTrackingSpec.NEXT = 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF SalesLine."Deferral Code" <> '' THEN
        //                                            IF DeferralHeader.GET(DeferralUtilities.GetSalesDeferralDocType,'','',
        //                                                 SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.")
        //                                            THEN
        //                                              WITH DeferralHeader DO BEGIN
        //                                                Increment(TotalDeferralHeader."Amount to Defer","Amount to Defer");
        //                                                IF SalesHeader."Currency Code" <> '' THEN BEGIN
        //                                                  IF SalesHeader."Posting Date" = 0D THEN
        //                                                    UseDate := WORKDATE
        //                                                  ELSE
        //                                                    UseDate := SalesHeader."Posting Date";
        //  
        //                                                  "Amount to Defer (LCY)" :=
        //                                                    ROUND(
        //                                                      CurrExchRate.ExchangeAmtFCYToLCY(
        //                                                        UseDate,SalesHeader."Currency Code",
        //                                                        TotalDeferralHeader."Amount to Defer",SalesHeader."Currency Factor")) -
        //                                                    TotalDeferralHeader."Amount to Defer (LCY)"
        //                                                END ELSE
        //                                                  "Amount to Defer (LCY)" := "Amount to Defer";
        //                                                Increment(TotalDeferralHeader."Amount to Defer (LCY)","Amount to Defer (LCY)");
        //                                              END;
        //                                        END;
        //  
        //                           Target=PostItemJnlLineTracking(PROCEDURE 131) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          DropShipPostBuffer.RESET;
        //                                          IF DropShipPostBuffer.ISEMPTY THEN
        //                                            EXIT;
        //                                          #4..18
        //                                            PurchOrderLine."Quantity Received" := PurchOrderLine."Quantity Received" + DropShipPostBuffer.Quantity;
        //                                            PurchOrderLine."Qty. Received (Base)" := PurchOrderLine."Qty. Received (Base)" + DropShipPostBuffer."Quantity (Base)";
        //                                            PurchOrderLine.InitOutstanding;
        //                                            PurchOrderLine.ClearQtyIfBlank;
        //                                            PurchOrderLine.InitQtyToReceive;
        //                                            PurchOrderLine.MODIFY;
        //                                          UNTIL DropShipPostBuffer.NEXT = 0;
        //                                          DropShipPostBuffer.DELETEALL;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..21
        //                                          #23..26
        //                                        END;
        //  
        //                           Target=UpdateAssocOrder(PROCEDURE 4) }
        //      { Deletion          ;Target=FillInvPostingBuffer(PROCEDURE 5804).TotalVATBase(Variable 1015);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TotalVATBase@1015 : Decimal;
        //                           }
        //                            }
        //      { Deletion          ;Target=FillInvPostingBuffer(PROCEDURE 5804).TotalVATBaseACY(Variable 1014);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TotalVATBaseACY@1014 : Decimal;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GenPostingSetup.GET(SalesLine."Gen. Bus. Posting Group",SalesLine."Gen. Prod. Posting Group");
        //  
        //                                          InvPostingBuffer[1].PrepareSales(SalesLine);
        //  
        //                                          #5..7
        //                                          TotalAmountACY := SalesLineACY.Amount;
        //  
        //                                          IF SalesLine."Deferral Code" <> '' THEN
        //                                            GetAmountsForDeferral(SalesLine,AmtToDefer,AmtToDeferACY,DeferralAccount)
        //                                          ELSE BEGIN
        //                                            AmtToDefer := 0;
        //                                            AmtToDeferACY := 0;
        //                                          #15..66
        //                                            END;
        //                                          END;
        //  
        //                                          // Don't adjust VAT Base Amounts if deferrals are adjusting total amount
        //                                          TotalVATBase := TotalAmount;
        //                                          TotalVATBaseACY := TotalAmountACY;
        //                                          IF SalesLine."Deferral Code" <> '' THEN
        //                                            IF (AmtToDefer = TotalAmount) AND (AmtToDeferACY = TotalAmountACY) THEN BEGIN
        //                                              AmtToDefer := 0;
        //                                          #76..83
        //                                            TotalVATACY,
        //                                            TotalAmount,
        //                                            TotalAmountACY,
        //                                            SalesLine."VAT Difference",
        //                                            TotalVATBase,
        //                                            TotalVATBaseACY);
        //  
        //                                          IF (SalesLine.Type = SalesLine.Type::"G/L Account") OR (SalesLine.Type = SalesLine.Type::"Fixed Asset") THEN BEGIN
        //                                            SalesAccount := SalesLine."No.";
        //                                          #93..118
        //                                          UpdInvPostingBuffer(FALSE);
        //                                          IF SalesLine."Deferral Code" <> '' THEN
        //                                            FillDeferralPostingBuffer(SalesLine,AmtToDefer,AmtToDeferACY,DeferralAccount,SalesAccount);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          //GenPostingSetup.GET(SalesLine."Gen. Bus. Posting Group",SalesLine."Gen. Prod. Posting Group");xxxxx
        //                                          #2..10
        //                                            AdjustAmountsForDeferral(SalesHeader,SalesLine,AmtToDefer,AmtToDeferACY,DeferralAccount)
        //                                          #12..69
        //                                          #73..86
        //                                            SalesLine."VAT Difference");
        //                                          #90..121
        //                                        END;
        //  
        //                           Target=FillInvPostingBuffer(PROCEDURE 5804) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          InvPostingBuffer[1]."Dimension Set ID" := SalesLine."Dimension Set ID";
        //  
        //                                          DimMgt.UpdateGlobalDimFromDimSetID(InvPostingBuffer[1]."Dimension Set ID",
        //                                          #4..11
        //                                            END;
        //                                          END;
        //  
        //                                          InvPostingBuffer[2] := InvPostingBuffer[1];
        //                                          IF InvPostingBuffer[2].FIND THEN BEGIN
        //                                            InvPostingBuffer[2].Amount := InvPostingBuffer[2].Amount + InvPostingBuffer[1].Amount;
        //                                          #18..44
        //  
        //                                          IF RestoreFAType THEN
        //                                            InvPostingBuffer[1].Type := InvPostingBuffer[1].Type::"Fixed Asset";
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..14
        //                                          IF SalesLine."Line Discount %" = 100 THEN BEGIN
        //                                            InvPostingBuffer[1]."VAT Base Amount" := 0;
        //                                            InvPostingBuffer[1]."VAT Base Amount (ACY)" := 0;
        //                                            InvPostingBuffer[1]."VAT Amount" := 0;
        //                                            InvPostingBuffer[1]."VAT Amount (ACY)" := 0;
        //                                          END;
        //                                          #15..47
        //                                        END;
        //  
        //                           Target=UpdInvPostingBuffer(PROCEDURE 6) }
        //      { Deletion          ;Target=DivideAmount(PROCEDURE 8).OriginalDeferralAmount(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             OriginalDeferralAmount@1006 : Decimal;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF RoundingLineInserted AND (RoundingLineNo = SalesLine."Line No.") THEN
        //                                            EXIT;
        //                                          WITH SalesLine DO
        //                                          #4..8
        //                                              Amount := 0;
        //                                              "Amount Including VAT" := 0;
        //                                            END ELSE BEGIN
        //                                              OriginalDeferralAmount := GetDeferralAmount;
        //                                              TempVATAmountLine.GET("VAT Identifier","VAT Calculation Type","Tax Group Code",FALSE,"Line Amount" >= 0);
        //                                              IF "VAT Calculation Type" = "VAT Calculation Type"::"Sales Tax" THEN
        //                                                "VAT %" := TempVATAmountLine."VAT %";
        //                                          #16..101
        //                                                END;
        //  
        //                                              TempVATAmountLineRemainder.MODIFY;
        //                                              IF "Deferral Code" <> '' THEN
        //                                                CalcDeferralAmounts(SalesHeader,SalesLine,OriginalDeferralAmount);
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..11
        //                                          #13..104
        //                                            END;
        //                                        END;
        //  
        //                           Target=DivideAmount(PROCEDURE 8) }
        //      { Deletion          ;Target=InvoiceRounding(PROCEDURE 12).TempSalesLineForCalc(Variable 1003);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TempSalesLineForCalc@1003 : TEMPORARY Record "Sales Line";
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
        //                                                CreateTempSalesLineForCalc(TempSalesLineForCalc,CustPostingGr."Invoice Rounding Account");
        //                                                SalesLine := TempSalesLineForCalc;
        //                                              END ELSE BEGIN
        //                                                "Line No." := BiggestLineNo;
        //                                                VALIDATE(Type,Type::"G/L Account");
        //                                                VALIDATE("No.",CustPostingGr."Invoice Rounding Account");
        //                                              END;
        //                                              VALIDATE(Quantity,1);
        //                                              IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN
        //                                                VALIDATE("Return Qty. to Receive",Quantity)
        //                                          #30..46
        //                                              RoundingLineNo := "Line No.";
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..19
        //                                          #22..24
        //                                              END;
        //                                              VALIDATE("No.",CustPostingGr."Invoice Rounding Account");
        //                                          #27..49
        //                                        END;
        //  
        //                           Target=InvoiceRounding(PROCEDURE 12) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF (SalesLine."Blanket Order No." <> '') AND (SalesLine."Blanket Order Line No." <> 0) AND
        //                                             ((Ship AND (SalesLine."Qty. to Ship" <> 0)) OR
        //                                              (Receive AND (SalesLine."Return Qty. to Receive" <> 0)) OR
        //                                          #4..119
        //                                                BlanketOrderSalesLine.MODIFY;
        //                                              END;
        //                                            END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF SalesLine."Document Type" IN [SalesLine."Document Type"::"Return Order",SalesLine."Document Type"::"Credit Memo"] THEN
        //                                            EXIT;
        //                                          #1..122
        //                                        END;
        //  
        //                           Target=UpdateBlanketOrderLine(PROCEDURE 21) }
        //      { Deletion          ;Target=CreateTempSalesLineForCalc(PROCEDURE 167);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CreateTempSalesLineForCalc@167(VAR SalesLineForCalc@1000 : Record "Sales Line";InvoiceRoundingAccount@1001 : Code[20]);
        //                             BEGIN
        //                               SalesLineForCalc := SalesLine;
        //                               SalesLineForCalc.SetHideValidationDialog(TRUE);
        //                               SalesLineForCalc.VALIDATE("No.",InvoiceRoundingAccount);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=TransferTrackingSpecification(PROCEDURE 141);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE TransferTrackingSpecification@141(VAR FromTrackingSpec@1000 : Record "Tracking Specification";VAR ToTrackingSpec@1001 : Record "Tracking Specification");
        //                             BEGIN
        //                               FromTrackingSpec.RESET;
        //                               IF FromTrackingSpec.FINDSET THEN BEGIN
        //                                 REPEAT
        //                                   ToTrackingSpec := FromTrackingSpec;
        //                                   IF ToTrackingSpec.INSERT THEN;
        //                                 UNTIL FromTrackingSpec.NEXT = 0;
        //                                 FromTrackingSpec.DELETEALL;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          TransferTrackingSpecification(TempTrackingSpecificationInv,TempHandlingSpecification);
        //                                          TransferTrackingSpecification(TempATOTrackingSpecification,TempHandlingSpecification);
        //  
        //                                          TempHandlingSpecification.RESET;
        //                                          IF TempHandlingSpecification.FINDSET THEN BEGIN
        //                                          #6..14
        //                                            EXIT(0);
        //                                          END;
        //                                          EXIT(ItemLedgShptEntryNo);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          TempTrackingSpecificationInv.RESET;
        //                                          IF TempTrackingSpecificationInv.FINDSET THEN BEGIN
        //                                            REPEAT
        //                                              TempHandlingSpecification := TempTrackingSpecificationInv;
        //                                              IF TempHandlingSpecification.INSERT THEN;
        //                                            UNTIL TempTrackingSpecificationInv.NEXT = 0;
        //                                            TempTrackingSpecificationInv.DELETEALL;
        //                                          END;
        //                                          #3..17
        //                                        END;
        //  
        //                           Target=InsertShptEntryRelation(PROCEDURE 38) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          TransferTrackingSpecification(TempTrackingSpecificationInv,TempHandlingSpecification);
        //                                          TransferTrackingSpecification(TempATOTrackingSpecification,TempHandlingSpecification);
        //  
        //                                          TempHandlingSpecification.RESET;
        //                                          IF TempHandlingSpecification.FINDSET THEN BEGIN
        //                                          #6..14
        //                                            EXIT(0);
        //                                          END;
        //                                          EXIT(ItemLedgShptEntryNo);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          TempTrackingSpecificationInv.RESET;
        //                                          IF TempTrackingSpecificationInv.FINDSET THEN BEGIN
        //                                            REPEAT
        //                                              TempHandlingSpecification := TempTrackingSpecificationInv;
        //                                              IF TempHandlingSpecification.INSERT THEN;
        //                                            UNTIL TempTrackingSpecificationInv.NEXT = 0;
        //                                            TempTrackingSpecificationInv.DELETEALL;
        //                                          END;
        //                                          #3..17
        //                                        END;
        //  
        //                           Target=InsertReturnEntryRelation(PROCEDURE 39) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH TempItemChargeAssgntSales DO BEGIN
        //                                            SalesLineToPost := SalesLine;
        //                                            SalesLineToPost."No." := "Item No.";
        //                                          #4..36
        //                                              TotalChargeAmtLCY := TotalChargeAmtLCY + SalesLineToPost.Amount;
        //                                            SalesLineToPost."Unit Cost (LCY)" := ROUND(
        //                                                SalesLineToPost.Amount / QuantityBase,GLSetup."Unit-Amount Rounding Precision");
        //                                            UpdateSalesLineDimSetIDFromAppliedEntry(SalesLineToPost,SalesLine);
        //                                            SalesLineToPost."Line No." := "Document Line No.";
        //                                            PostItemJnlLine(
        //                                              SalesLineToPost,
        //                                              0,0,-QuantityBase,-QuantityBase,
        //                                              SalesLineToPost."Appl.-to Item Entry",
        //                                              "Item Charge No.",DummyTrackingSpecification,FALSE);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..39
        //                                          #41..47
        //                                        END;
        //  
        //                           Target=PostItemCharge(PROCEDURE 42) }
        //      { Deletion          ;Target=SaveTempWhseSplitSpec(PROCEDURE 31).TempSrcTrackingSpec(Parameter 1001);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1001;TempSrcTrackingSpec      ;Record       ;Temporary=Yes;
        //                                                                            AsVar=Yes;
        //                                                                            Subtype="Tracking Specification" }
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          TempWhseSplitSpecification.RESET;
        //                                          TempWhseSplitSpecification.DELETEALL;
        //                                          IF TempSrcTrackingSpec.FINDSET THEN
        //                                            REPEAT
        //                                              TempWhseSplitSpecification := TempSrcTrackingSpec;
        //                                              TempWhseSplitSpecification."Source Type" := DATABASE::"Sales Line";
        //                                              TempWhseSplitSpecification."Source Subtype" := SalesLine3."Document Type";
        //                                              TempWhseSplitSpecification."Source ID" := SalesLine3."Document No.";
        //                                              TempWhseSplitSpecification."Source Ref. No." := SalesLine3."Line No.";
        //                                              TempWhseSplitSpecification.INSERT;
        //                                            UNTIL TempSrcTrackingSpec.NEXT = 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          TempWhseSplitSpecification.RESET;
        //                                          TempWhseSplitSpecification.DELETEALL;
        //                                          IF TempHandlingSpecification.FINDSET THEN
        //                                            REPEAT
        //                                              TempWhseSplitSpecification := TempHandlingSpecification;
        //                                          #6..10
        //                                            UNTIL TempHandlingSpecification.NEXT = 0;
        //                                        END;
        //  
        //                           Target=SaveTempWhseSplitSpec(PROCEDURE 31) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF PrepmtSalesLine."Prepayment Line" THEN BEGIN
        //                                            PrepmtVATPart :=
        //                                              (PrepmtSalesLine."Amount Including VAT" - PrepmtSalesLine.Amount) / PrepmtSalesLine."Unit Price";
        //                                          #4..22
        //  
        //                                                  "Prepmt. VAT Amount Inv. (LCY)" :=
        //                                                    CalcRoundedAmount(SalesLine."Prepmt Amt to Deduct" * PrepmtVATPart,PrepmtVATAmtRemainder);
        //                                                  IF ("Prepayment %" <> 100) OR IsFinalInvoice OR ("Currency Code" <> '') THEN
        //                                                    CalcPrepmtRoundingAmounts(TempPrepmtDeductLCYSalesLine,SalesLine,DeductionFactor,TotalRoundingAmount);
        //                                                  MODIFY;
        //  
        //                                          #30..44
        //                                              PrepmtSalesLine,TotalRoundingAmount,TotalPrepmtAmount,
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
        //      { Deletion          ;Target=UpdatePrepmtSalesLineWithRounding(PROCEDURE 89).AmountRoundingPrecision(Variable 1007);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             AmountRoundingPrecision@1007 : Decimal;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH PrepmtSalesLine DO BEGIN
        //                                            NewAmountIncludingVAT := TotalPrepmtAmount[1] + TotalPrepmtAmount[2] + TotalRoundingAmount[1] + TotalRoundingAmount[2];
        //                                            IF "Prepayment %" = 100 THEN
        //                                              TotalRoundingAmount[1] += "Amount Including VAT" - NewAmountIncludingVAT;
        //                                            AmountRoundingPrecision := GetAmountRoundingPrecisionInLCY("Currency Code");
        //  
        //                                            IF ABS(TotalRoundingAmount[1]) <= AmountRoundingPrecision THEN BEGIN
        //                                              IF "Prepayment %" = 100 THEN
        //                                                Prepmt100PctVATRoundingAmt := TotalRoundingAmount[1];
        //                                              TotalRoundingAmount[1] := 0;
        //                                            END;
        //                                            "Prepmt. Amount Inv. (LCY)" := TotalRoundingAmount[1];
        //                                            Amount := TotalPrepmtAmount[1] + TotalRoundingAmount[1];
        //  
        //                                            IF (PricesInclVATRoundingAmount[1] <> 0) AND (TotalRoundingAmount[1] = 0) THEN BEGIN
        //                                              IF ("Prepayment %" = 100) AND FinalInvoice AND
        //                                                 (Amount + TotalPrepmtAmount[2] = "Amount Including VAT")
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
        //                                            "Prepmt. VAT Amount Inv. (LCY)" := TotalRoundingAmount[2] + Prepmt100PctVATRoundingAmt;
        //                                            NewAmountIncludingVAT := Amount + TotalPrepmtAmount[2] + TotalRoundingAmount[2];
        //                                            IF (PricesInclVATRoundingAmount[1] = 0) AND (PricesInclVATRoundingAmount[2] = 0) OR
        //                                               ("Currency Code" <> '') AND FinalInvoice
        //                                            THEN
        //                                              Increment(
        //                                                TotalSalesLineLCY."Amount Including VAT",
        //                                                "Amount Including VAT" - NewAmountIncludingVAT - Prepmt100PctVATRoundingAmt);
        //                                            IF "Currency Code" = '' THEN
        //                                              TotalSalesLine."Amount Including VAT" := TotalSalesLineLCY."Amount Including VAT";
        //                                            "Amount Including VAT" := NewAmountIncludingVAT;
        //  
        //                                            IF FinalInvoice AND (TotalSalesLine.Amount = 0) AND (TotalSalesLine."Amount Including VAT" <> 0) AND
        //                                               (ABS(TotalSalesLine."Amount Including VAT") <= Currency."Amount Rounding Precision")
        //                                            THEN BEGIN
        //                                              "Amount Including VAT" += TotalSalesLineLCY."Amount Including VAT";
        //                                              TotalSalesLine."Amount Including VAT" := 0;
        //                                              TotalSalesLineLCY."Amount Including VAT" := 0;
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          WITH PrepmtSalesLine DO BEGIN
        //                                            IF ABS(TotalRoundingAmount[1]) <= GLSetup."Amount Rounding Precision" THEN BEGIN
        //                                          #8..22
        //                                            IF ((ABS(TotalRoundingAmount[2]) <= GLSetup."Amount Rounding Precision") OR
        //                                          #24..46
        //                                          END;
        //                                        END;
        //  
        //                           Target=UpdatePrepmtSalesLineWithRounding(PROCEDURE 89) }
        //      { Insertion         ;Target=PostJobContractLine(PROCEDURE 54);
        //                           ChangedElements=ReturnValueCollection
        //                           {
        //                              : Integer;
        //                           }
        //                            }
        //      { PropertyInsertion ;Target=PostJobContractLine(PROCEDURE 54);
        //                           Property=Local;
        //                           ModifiedValue=Yes }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF SalesLine."Job Contract Entry No." = 0 THEN
        //                                            EXIT;
        //                                          IF (SalesHeader."Document Type" <> SalesHeader."Document Type"::Invoice) AND
        //                                          #4..12
        //                                          IF SalesHeader."Document Type" = SalesHeader."Document Type"::"Credit Memo" THEN
        //                                            SalesLine."Document No." := SalesCrMemoHeader."No.";
        //                                          JobContractLine := TRUE;
        //                                          JobPostLine.PostInvoiceContractLine(SalesHeader,SalesLine);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..15
        //                                          EXIT(JobPostLine.PostInvoiceContractLine(SalesHeader,SalesLine));
        //                                        END;
        //  
        //                           Target=PostJobContractLine(PROCEDURE 54) }
        //      { Deletion          ;Target=ArchiveUnpostedOrder(PROCEDURE 56).SalesHeader(Parameter 1001);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1001;SalesHeader              ;Record       ;Subtype="Sales Header" }
        //                           }
        //                            }
        //      { PropertyInsertion ;Target=ArchiveUnpostedOrder(PROCEDURE 56);
        //                           Property=Local;
        //                           ModifiedValue=Yes }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          SalesSetup.GET;
        //                                          IF NOT SalesSetup."Archive Quotes and Orders" THEN
        //                                            EXIT;
        //                                          IF NOT (SalesHeader."Document Type" IN [SalesHeader."Document Type"::Order,SalesHeader."Document Type"::"Return Order"]) THEN
        //                                          #5..13
        //                                          IF NOT SalesLine.ISEMPTY AND NOT PreviewMode THEN BEGIN
        //                                            RoundDeferralsForArchive(SalesHeader,SalesLine);
        //                                            ArchiveManagement.ArchSalesDocumentNoConfirm(SalesHeader);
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
        //                                          WITH SalesHeader2 DO BEGIN
        //                                            GenJnlLine2.INIT;
        //                                            GenJnlLine2."Posting Date" := "Posting Date";
        //                                          #4..44
        //                                            GenJnlLine2."Source Code" := SourceCode;
        //                                            GenJnlLine2."Posting No. Series" := "Posting No. Series";
        //                                            GenJnlLine2."IC Partner Code" := "Sell-to IC Partner Code";
        //                                            GenJnlLine2."Posting Group" := "Customer Posting Group";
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
        //                           Target=PostCustomerEntry(PROCEDURE 101) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WhseShptLine2.GetATOAndNonATOLines(ATOWhseShptLine,NonATOWhseShptLine,ATOLineFound,NonATOLineFound);
        //                                          IF ATOLineFound THEN
        //                                            TotalSalesShptLineQty += ATOWhseShptLine."Qty. to Ship";
        //                                          IF NonATOLineFound THEN
        //                                            TotalSalesShptLineQty += NonATOWhseShptLine."Qty. to Ship";
        //                                          SalesShptLine2.TESTFIELD(Quantity,TotalSalesShptLineQty);
        //  
        //                                          SaveTempWhseSplitSpec(SalesLine2,TempATOTrackingSpecification);
        //                                          WhsePostShpt.SetWhseJnlRegisterCU(WhseJnlPostLine);
        //                                          IF ATOLineFound AND (ATOWhseShptLine."Qty. to Ship (Base)" > 0) THEN
        //                                            WhsePostShpt.CreatePostedShptLine(
        //                                              ATOWhseShptLine,PostedWhseShptHeader,PostedWhseShptLine,TempWhseSplitSpecification);
        //  
        //                                          SaveTempWhseSplitSpec(SalesLine2,TempHandlingSpecification);
        //                                          IF NonATOLineFound AND (NonATOWhseShptLine."Qty. to Ship (Base)" > 0) THEN
        //                                            WhsePostShpt.CreatePostedShptLine(
        //                                              NonATOWhseShptLine,PostedWhseShptHeader,PostedWhseShptLine,TempWhseSplitSpecification);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..7
        //                                          SaveTempWhseSplitSpec(SalesLine2);
        //  
        //                                          #9..12
        //                                          #15..17
        //                                        END;
        //  
        //                           Target=PostWhseShptLines(PROCEDURE 74) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH SalesHeader DO BEGIN
        //                                            SalesInvHeader.INIT;
        //                                            SalesInvHeader.TRANSFERFIELDS(SalesHeader);
        //  
        //                                            IF "Document Type" = "Document Type"::Order THEN BEGIN
        //                                              IF PreviewMode THEN
        //                                                SalesInvHeader."No." := FakeDocNoTxt
        //                                              ELSE
        //                                                SalesInvHeader."No." := "Posting No.";
        //                                              IF SalesSetup."Ext. Doc. No. Mandatory" THEN
        //                                                TESTFIELD("External Document No.");
        //                                              SalesInvHeader."Pre-Assigned No. Series" := '';
        //                                          #13..36
        //                                              RecordLinkManagement.CopyLinks(SalesHeader,SalesInvHeader);
        //                                            END;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..5
        //                                              SalesInvHeader."No." := "Posting No.";
        //                                          #10..39
        //                                        END;
        //  
        //                           Target=InsertInvoiceHeader(PROCEDURE 116) }
        //      { Insertion         ;Target=FillDeferralPostingBuffer(PROCEDURE 123);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DeferralHeader@1005 : Record "Deferral Header";
        //                             DeferralLine@1006 : Record "Deferral Line";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          DeferralTemplate.GET(SalesLine."Deferral Code");
        //  
        //                                          IF TempDeferralHeader.GET(DeferralUtilities.GetSalesDeferralDocType,'','',
        //                                               SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.")
        //                                          THEN BEGIN
        //                                            IF TempDeferralHeader."Amount to Defer" <> 0 THEN BEGIN
        //                                              TempDeferralLine.SETRANGE("Deferral Doc. Type",DeferralUtilities.GetSalesDeferralDocType);
        //                                              TempDeferralLine.SETRANGE("Gen. Jnl. Template Name",'');
        //                                              TempDeferralLine.SETRANGE("Gen. Jnl. Batch Name",'');
        //                                              TempDeferralLine.SETRANGE("Document Type",SalesLine."Document Type");
        //                                              TempDeferralLine.SETRANGE("Document No.",SalesLine."Document No.");
        //                                              TempDeferralLine.SETRANGE("Line No.",SalesLine."Line No.");
        //  
        //                                              // The remaining amounts only need to be adjusted into the deferral account and are always reversed
        //                                              IF (RemainAmtToDefer <> 0) OR (RemainAmtToDeferACY <> 0) THEN BEGIN
        //                                                DeferralPostBuffer[1].PrepareSales(SalesLine,GenJnlLineDocNo);
        //                                                DeferralPostBuffer[1]."Amount (LCY)" := RemainAmtToDefer;
        //                                                DeferralPostBuffer[1].Amount := RemainAmtToDeferACY;
        //                                                DeferralPostBuffer[1]."Sales/Purch Amount (LCY)" := 0;
        //                                                DeferralPostBuffer[1]."Sales/Purch Amount" := 0;
        //                                                DeferralPostBuffer[1].ReverseAmounts;
        //                                                DeferralPostBuffer[1]."G/L Account" := SalesAccount;
        //                                                DeferralPostBuffer[1]."Deferral Account" := DeferralAccount;
        //                                                // Remainder always goes to the Posting Date
        //                                                DeferralPostBuffer[1]."Posting Date" := SalesHeader."Posting Date";
        //                                                DeferralPostBuffer[1].Description := DeferralTemplate.Description;
        //                                                DeferralPostBuffer[1]."Period Description" := DeferralTemplate."Period Description";
        //                                                DeferralPostBuffer[1]."Deferral Line No." := InvDefLineNo;
        //                                                UpdDeferralPostBuffer;
        //                                              END;
        //  
        //                                              // Add the deferral lines for each period to the deferral posting buffer merging when they are the same
        //                                              IF TempDeferralLine.FINDSET THEN
        //                                                REPEAT
        //                                                  IF (TempDeferralLine."Amount (LCY)" <> 0) OR (TempDeferralLine.Amount <> 0) THEN BEGIN
        //                                                    DeferralPostBuffer[1].PrepareSales(SalesLine,GenJnlLineDocNo);
        //                                                    DeferralPostBuffer[1]."Amount (LCY)" := TempDeferralLine."Amount (LCY)";
        //                                                    DeferralPostBuffer[1].Amount := TempDeferralLine.Amount;
        //                                                    DeferralPostBuffer[1]."Sales/Purch Amount (LCY)" := TempDeferralLine."Amount (LCY)";
        //                                                    DeferralPostBuffer[1]."Sales/Purch Amount" := TempDeferralLine.Amount;
        //                                                    IF NOT SalesLine.IsCreditDocType THEN
        //                                                      DeferralPostBuffer[1].ReverseAmounts;
        //                                                    DeferralPostBuffer[1]."G/L Account" := SalesAccount;
        //                                                    DeferralPostBuffer[1]."Deferral Account" := DeferralAccount;
        //                                                    DeferralPostBuffer[1]."Posting Date" := TempDeferralLine."Posting Date";
        //                                                    DeferralPostBuffer[1].Description := TempDeferralLine.Description;
        //                                                    DeferralPostBuffer[1]."Period Description" := DeferralTemplate."Period Description";
        //                                                    DeferralPostBuffer[1]."Deferral Line No." := InvDefLineNo;
        //                                                    UpdDeferralPostBuffer;
        //                                                  END ELSE
        //                                                    ERROR(ZeroDeferralAmtErr,SalesLine."No.",SalesLine."Deferral Code");
        //  
        //                                                UNTIL TempDeferralLine.NEXT = 0
        //  
        //                                              ELSE
        //                                                ERROR(NoDeferralScheduleErr,SalesLine."No.",SalesLine."Deferral Code");
        //                                            END ELSE
        //                                              ERROR(NoDeferralScheduleErr,SalesLine."No.",SalesLine."Deferral Code")
        //                                          END ELSE
        //                                            ERROR(NoDeferralScheduleErr,SalesLine."No.",SalesLine."Deferral Code");
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          DeferralTemplate.GET(SalesLine."Deferral Code");
        //  
        //                                          IF DeferralHeader.GET(DeferralUtilities.GetSalesDeferralDocType,'','',
        //                                               SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.")
        //                                          THEN BEGIN
        //                                            IF DeferralHeader."Amount to Defer" <> 0 THEN BEGIN
        //                                              DeferralLine.SETRANGE("Deferral Doc. Type",DeferralUtilities.GetSalesDeferralDocType);
        //                                              DeferralLine.SETRANGE("Gen. Jnl. Template Name",'');
        //                                              DeferralLine.SETRANGE("Gen. Jnl. Batch Name",'');
        //                                              DeferralLine.SETRANGE("Document Type",SalesLine."Document Type");
        //                                              DeferralLine.SETRANGE("Document No.",SalesLine."Document No.");
        //                                              DeferralLine.SETRANGE("Line No.",SalesLine."Line No.");
        //                                          #13..32
        //                                              IF DeferralLine.FINDSET THEN
        //                                                REPEAT
        //                                                  IF (DeferralLine."Amount (LCY)" <> 0) OR (DeferralLine.Amount <> 0) THEN BEGIN
        //                                                    DeferralPostBuffer[1].PrepareSales(SalesLine,GenJnlLineDocNo);
        //                                                    DeferralPostBuffer[1]."Amount (LCY)" := DeferralLine."Amount (LCY)";
        //                                                    DeferralPostBuffer[1].Amount := DeferralLine.Amount;
        //                                                    DeferralPostBuffer[1]."Sales/Purch Amount (LCY)" := DeferralLine."Amount (LCY)";
        //                                                    DeferralPostBuffer[1]."Sales/Purch Amount" := DeferralLine.Amount;
        //                                          #41..44
        //                                                    DeferralPostBuffer[1]."Posting Date" := DeferralLine."Posting Date";
        //                                                    DeferralPostBuffer[1].Description := DeferralLine.Description;
        //                                          #47..52
        //                                                UNTIL DeferralLine.NEXT = 0
        //                                          #54..60
        //                                        END;
        //  
        //                           Target=FillDeferralPostingBuffer(PROCEDURE 123) }
        //      { Insertion         ;Target=AdjustAmountsForDeferral(PROCEDURE 127);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1000;SalesHeader              ;Record       ;Subtype="Sales Header" }
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Target=GetAmountsForDeferral(PROCEDURE 127);
        //                           Property=Name;
        //                           OriginalValue=GetAmountsForDeferral;
        //                           ModifiedValue=AdjustAmountsForDeferral }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          DeferralTemplate.GET(SalesLine."Deferral Code");
        //                                          DeferralTemplate.TESTFIELD("Deferral Account");
        //                                          DeferralAccount := DeferralTemplate."Deferral Account";
        //  
        //                                          IF TempDeferralHeader.GET(DeferralUtilities.GetSalesDeferralDocType,'','',
        //                                               SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.")
        //                                          THEN BEGIN
        //                                            AmtToDeferACY := TempDeferralHeader."Amount to Defer";
        //                                            AmtToDefer := TempDeferralHeader."Amount to Defer (LCY)";
        //                                          END;
        //  
        //                                          IF NOT SalesLine.IsCreditDocType THEN BEGIN
        //                                            AmtToDefer := -AmtToDefer;
        //                                            AmtToDeferACY := -AmtToDeferACY;
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..4
        //                                          RunRoundDeferralAmount(SalesHeader,SalesLine,AmtToDefer,AmtToDeferACY);
        //                                          #12..15
        //                                        END;
        //  
        //                           Target=GetAmountsForDeferral(PROCEDURE 127) }
        //      { Deletion          ;Target=UpdateSalesLineDimSetIDFromAppliedEntry(PROCEDURE 137);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE UpdateSalesLineDimSetIDFromAppliedEntry@137(VAR SalesLineToPost@1000 : Record "Sales Line";SalesLine@1001 : Record "Sales Line");
        //                             VAR
        //                               ItemLedgEntry@1002 : Record "Item Ledger Entry";
        //                               DimensionMgt@1003 : Codeunit DimensionManagement;
        //                               DimSetID@1004 : ARRAY [10] OF Integer;
        //                             BEGIN
        //                               DimSetID[1] := SalesLine."Dimension Set ID";
        //                               WITH SalesLineToPost DO BEGIN
        //                                 IF "Appl.-to Item Entry" <> 0 THEN BEGIN
        //                                   ItemLedgEntry.GET("Appl.-to Item Entry");
        //                                   DimSetID[2] := ItemLedgEntry."Dimension Set ID";
        //                                 END;
        //                                 "Dimension Set ID" :=
        //                                   DimensionMgt.GetCombinedDimensionSetID(DimSetID,"Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=CheckDeferralPosting(PROCEDURE 157);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CheckDeferralPosting@157(SalesHeader@1000 : Record "Sales Header");
        //                             VAR
        //                               SalesLine@1001 : Record "Sales Line";
        //                             BEGIN
        //                               SalesLine.SETRANGE("Document Type",SalesHeader."Document Type");
        //                               SalesLine.SETRANGE("Document No.",SalesHeader."No.");
        //                               SalesLine.SETFILTER("Qty. to Invoice",'<>%1',0);
        //                               SalesLine.SETFILTER("Deferral Code",'<>%1','');
        //                               IF SalesLine.FINDSET THEN
        //                                 REPEAT
        //                                   IF SalesLine."Line Discount Amount" <> 0 THEN
        //                                     ERROR(
        //                                       STRSUBSTNO(
        //                                         CannotPostDiscountDeferralErr,
        //                                         SalesLine."Line No.",SalesLine.FIELDCAPTION("Line Discount Amount")));
        //                                   IF SalesLine."Inv. Discount Amount" <> 0 THEN
        //                                     ERROR(
        //                                       STRSUBSTNO(
        //                                         CannotPostDiscountDeferralErr,
        //                                         SalesLine."Line No.",SalesLine.FIELDCAPTION("Inv. Discount Amount")));
        //                                 UNTIL SalesLine.NEXT = 0;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=CalcDeferralAmounts(PROCEDURE 164);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CalcDeferralAmounts@164(SalesHeader@1000 : Record "Sales Header";SalesLine@1003 : Record "Sales Line";OriginalDeferralAmount@1002 : Decimal);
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
        //                               IF SalesHeader."Posting Date" = 0D THEN
        //                                 UseDate := WORKDATE
        //                               ELSE
        //                                 UseDate := SalesHeader."Posting Date";
        //  
        //                               IF DeferralHeader.GET(
        //                                    DeferralUtilities.GetSalesDeferralDocType,'','',SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.")
        //                               THEN BEGIN
        //                                 TempDeferralHeader := DeferralHeader;
        //                                 IF SalesLine.Quantity <> SalesLine."Qty. to Invoice" THEN
        //                                   TempDeferralHeader."Amount to Defer" :=
        //                                     ROUND(TempDeferralHeader."Amount to Defer" *
        //                                       SalesLine.GetDeferralAmount / OriginalDeferralAmount,Currency."Amount Rounding Precision");
        //                                 TempDeferralHeader."Amount to Defer (LCY)" :=
        //                                   ROUND(
        //                                     CurrExchRate.ExchangeAmtFCYToLCY(
        //                                       UseDate,SalesHeader."Currency Code",
        //                                       TempDeferralHeader."Amount to Defer",SalesHeader."Currency Factor"));
        //                                 TempDeferralHeader.INSERT;
        //  
        //                                 WITH DeferralLine DO BEGIN
        //                                   SETRANGE("Deferral Doc. Type",DeferralHeader."Deferral Doc. Type");
        //                                   SETRANGE("Gen. Jnl. Template Name",DeferralHeader."Gen. Jnl. Template Name");
        //                                   SETRANGE("Gen. Jnl. Batch Name",DeferralHeader."Gen. Jnl. Batch Name");
        //                                   SETRANGE("Document Type",DeferralHeader."Document Type");
        //                                   SETRANGE("Document No.",DeferralHeader."Document No.");
        //                                   SETRANGE("Line No.",DeferralHeader."Line No.");
        //                                   IF FINDSET THEN BEGIN
        //                                     TotalDeferralCount := COUNT;
        //                                     REPEAT
        //                                       DeferralCount := DeferralCount + 1;
        //                                       TempDeferralLine.INIT;
        //                                       TempDeferralLine := DeferralLine;
        //  
        //                                       IF DeferralCount = TotalDeferralCount THEN BEGIN
        //                                         TempDeferralLine.Amount := TempDeferralHeader."Amount to Defer" - TotalAmount;
        //                                         TempDeferralLine."Amount (LCY)" := TempDeferralHeader."Amount to Defer (LCY)" - TotalAmountLCY;
        //                                       END ELSE BEGIN
        //                                         IF SalesLine.Quantity <> SalesLine."Qty. to Invoice" THEN
        //                                           TempDeferralLine.Amount :=
        //                                             ROUND(TempDeferralLine.Amount *
        //                                               SalesLine.GetDeferralAmount / OriginalDeferralAmount,Currency."Amount Rounding Precision");
        //  
        //                                         TempDeferralLine."Amount (LCY)" :=
        //                                           ROUND(
        //                                             CurrExchRate.ExchangeAmtFCYToLCY(
        //                                               UseDate,SalesHeader."Currency Code",
        //                                               TempDeferralLine.Amount,SalesHeader."Currency Factor"));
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
        //      { Deletion          ;Target=CreatePostedDeferralScheduleFromSalesDoc(PROCEDURE 165);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CreatePostedDeferralScheduleFromSalesDoc@165(SalesLine@1008 : Record "Sales Line";NewDocumentType@1007 : Integer;NewDocumentNo@1003 : Code[20];NewLineNo@1002 : Integer;PostingDate@1000 : Date);
        //                             VAR
        //                               PostedDeferralHeader@1006 : Record "Posted Deferral Header";
        //                               PostedDeferralLine@1005 : Record "Posted Deferral Line";
        //                               DeferralTemplate@1004 : Record "Deferral Template";
        //                               DeferralAccount@1001 : Code[20];
        //                             BEGIN
        //                               IF DeferralTemplate.GET(SalesLine."Deferral Code") THEN
        //                                 DeferralAccount := DeferralTemplate."Deferral Account";
        //  
        //                               IF TempDeferralHeader.GET(
        //                                    DeferralUtilities.GetSalesDeferralDocType,'','',SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.")
        //                               THEN BEGIN
        //                                 PostedDeferralHeader.InitFromDeferralHeader(TempDeferralHeader,'','',
        //                                   NewDocumentType,NewDocumentNo,NewLineNo,DeferralAccount,SalesLine."Sell-to Customer No.",PostingDate);
        //                                 WITH TempDeferralLine DO BEGIN
        //                                   SETRANGE("Deferral Doc. Type",DeferralUtilities.GetSalesDeferralDocType);
        //                                   SETRANGE("Gen. Jnl. Template Name",'');
        //                                   SETRANGE("Gen. Jnl. Batch Name",'');
        //                                   SETRANGE("Document Type",SalesLine."Document Type");
        //                                   SETRANGE("Document No.",SalesLine."Document No.");
        //                                   SETRANGE("Line No.",SalesLine."Line No.");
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
        //      { PropertyModification;
        //                           Target=DeleteWhseRqst(PROCEDURE 122).SalesHeader(Parameter 1001);
        //                           Property=Name;
        //                           OriginalValue=SalesHeader;
        //                           ModifiedValue=SalesLine }
        //      { PropertyModification;
        //                           Target=DeleteWhseRqst(PROCEDURE 122).SalesHeader(Parameter 1001);
        //                           Property=Subtype;
        //                           OriginalValue="Sales Header";
        //                           ModifiedValue="Sales Line" }
        //      { Insertion         ;Target=RunRoundDeferralAmount(PROCEDURE 122);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1000;SalesHeader              ;Record       ;Subtype="Sales Header" }
        //                           }
        //                            }
        //      { Insertion         ;Target=RunRoundDeferralAmount(PROCEDURE 122);
        //                           InsertAfter=SalesHeader(Parameter 1001);
        //                           ChangedElements=ParameterCollection
        //                           {
        //                             { 1002;AmtToDefer               ;Decimal      ;AsVar=Yes }
        //                             { 1003;AmtToDeferACY            ;Decimal      ;AsVar=Yes }
        //                           }
        //                            }
        //      { Deletion          ;Target=DeleteWhseRqst(PROCEDURE 122).WarehouseRequest(Variable 1000);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             WarehouseRequest@1000 : Record "Warehouse Request";
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Target=DeleteWhseRqst(PROCEDURE 122);
        //                           Property=Name;
        //                           OriginalValue=DeleteWhseRqst;
        //                           ModifiedValue=RunRoundDeferralAmount }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WarehouseRequest.SETCURRENTKEY("Source Type","Source Subtype","Source No.");
        //                                          WarehouseRequest.SETRANGE("Source Type",DATABASE::"Sales Line");
        //                                          WarehouseRequest.SETRANGE("Source Subtype",SalesHeader."Document Type");
        //                                          WarehouseRequest.SETRANGE("Source No.",SalesHeader."No.");
        //                                          IF NOT WarehouseRequest.ISEMPTY THEN
        //                                            WarehouseRequest.DELETEALL;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF DeferralHeader.GET(DeferralUtilities.GetSalesDeferralDocType,'','',
        //                                               SalesLine."Document Type",SalesLine."Document No.",SalesLine."Line No.")
        //                                          THEN
        //                                            DeferralUtilities.RoundDeferralAmount(
        //                                              DeferralHeader,SalesHeader."Currency Code",
        //                                              SalesHeader."Currency Factor",SalesHeader."Posting Date",
        //                                              AmtToDeferACY,AmtToDefer);
        //                                        END;
        //  
        //                           Target=DeleteWhseRqst(PROCEDURE 122) }
        //      { PropertyModification;
        //                           Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 57).CurrencyCode(Parameter 1000);
        //                           Property=Name;
        //                           OriginalValue=CurrencyCode;
        //                           ModifiedValue=SalesLine }
        //      { PropertyDeletion  ;Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 57).CurrencyCode(Parameter 1000);
        //                           Property=Length;
        //                           OriginalValue=10 }
        //      { PropertyModification;
        //                           Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 57).CurrencyCode(Parameter 1000);
        //                           Property=Data type;
        //                           OriginalValue=Code;
        //                           ModifiedValue=Record }
        //      { PropertyInsertion ;Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 57).CurrencyCode(Parameter 1000);
        //                           Property=AsVar;
        //                           ModifiedValue=Yes }
        //      { PropertyInsertion ;Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 57).CurrencyCode(Parameter 1000);
        //                           Property=Subtype;
        //                           ModifiedValue="Sales Line" }
        //      { Deletion          ;Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 57).AmountRoundingPrecision(ReturnValue);
        //                           ChangedElements=ReturnValueCollection
        //                           {
        //                              AmountRoundingPrecision : Decimal;
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 57);
        //                           Property=Name;
        //                           OriginalValue=GetAmountRoundingPrecisionInLCY;
        //                           ModifiedValue=SortLines }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF CurrencyCode = '' THEN
        //                                            EXIT(GLSetup."Amount Rounding Precision");
        //                                          AmountRoundingPrecision := Currency."Amount Rounding Precision" / SalesHeader."Currency Factor";
        //                                          IF AmountRoundingPrecision < GLSetup."Amount Rounding Precision" THEN
        //                                            EXIT(GLSetup."Amount Rounding Precision");
        //                                          EXIT(AmountRoundingPrecision);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          GetGLSetup;
        //                                          IF GLSetup.OptimGLEntLockForMultiuserEnv THEN
        //                                            SalesLine.SETCURRENTKEY("Document Type","Document No.",Type,"No.")
        //                                          ELSE
        //                                            SalesLine.SETCURRENTKEY("Document Type","Document No.","Line No.")
        //                                        END;
        //  
        //                           Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 57) }
        //      { Move              ;Target=PostAssocItemJnlLine(PROCEDURE 3);
        //                           InsertAfter=PostItemChargePerRetRcpt(PROCEDURE 5810);
        //                           IncludeSiblings=UpdateAssocOrder(PROCEDURE 4),UpdateAssocLines(PROCEDURE 5),FillInvPostingBuffer(PROCEDURE 5804),UpdInvPostingBuffer(PROCEDURE 6),InsertPrepmtAdjInvPostingBuf(PROCEDURE 80),FillPrepmtAdjInvPostingBuffer(PROCEDURE 81),GetCurrency(PROCEDURE 17),DivideAmount(PROCEDURE 8),RoundAmount(PROCEDURE 9),ReverseAmount(PROCEDURE 10),InvoiceRounding(PROCEDURE 12),IncrAmount(PROCEDURE 13),Increment(PROCEDURE 14),GetSalesLines(PROCEDURE 16),GetSalesLinesTemp(PROCEDURE 33),SumSalesLines(PROCEDURE 15),SumSalesLinesTemp(PROCEDURE 25),SumSalesLines2(PROCEDURE 11),GetSalesLineAdjCostLCY(PROCEDURE 48),TestDeleteHeader(PROCEDURE 19),DeleteHeader(PROCEDURE 18),UpdateBlanketOrderLine(PROCEDURE 21),CopyCommentLines(PROCEDURE 22),RunGenJnlPostLine(PROCEDURE 23),CheckDim(PROCEDURE 34),CheckDimComb(PROCEDURE 30),CheckDimValuePosting(PROCEDURE 28),DeleteItemChargeAssgnt(PROCEDURE 5803),UpdateItemChargeAssgnt(PROCEDURE 5808),UpdateSalesOrderChargeAssgnt(PROCEDURE 5814),UpdateSalesChargeAssgntLines(PROCEDURE 5813),InsertAssocOrderCharge(PROCEDURE 45),CopyAndCheckItemCharge(PROCEDURE 5806),ClearItemChargeAssgntFilter(PROCEDURE 27),GetItemChargeLine(PROCEDURE 5809),OnlyAssgntPosting(PROCEDURE 36),CalcQtyToInvoice(PROCEDURE 24),CheckWarehouse(PROCEDURE 7301),CreateWhseJnlLine(PROCEDURE 7302),WhseHandlingRequired(PROCEDURE 7307),GetLocation(PROCEDURE 7300),InsertShptEntryRelation(PROCEDURE 38),InsertReturnEntryRelation(PROCEDURE 39),CheckTrackingSpecification(PROCEDURE 46),GetTrackingQuantities(PROCEDURE 47),SaveInvoiceSpecification(PROCEDURE 37),InsertTrackingSpecification(PROCEDURE 35),InsertValueEntryRelation(PROCEDURE 40),PostItemCharge(PROCEDURE 42),SaveTempWhseSplitSpec(PROCEDURE 31),TransferReservToItemJnlLine(PROCEDURE 32),TransferReservFromPurchLine(PROCEDURE 41),SetWhseRcptHeader(PROCEDURE 43),SetWhseShptHeader(PROCEDURE 44),CopyPurchCommentLines(PROCEDURE 148),GetItem(PROCEDURE 49),GetNextSalesline(PROCEDURE 50),CreatePrepaymentLines(PROCEDURE 51),InsertedPrepmtVATBaseToDeduct(PROCEDURE 82),DividePrepmtAmountLCY(PROCEDURE 83),UpdatePrepmtAmountInvBuf(PROCEDURE 92),AdjustPrepmtAmountLCY(PROCEDURE 84),CalcPrepmtAmtToDeduct(PROCEDURE 93),GetQtyToInvoice(PROCEDURE 100),GetLineDataFromOrder(PROCEDURE 94),CalcPrepmtRoundingAmounts(PROCEDURE 79),UpdatePrepmtSalesLineWithRounding(PROCEDURE 89),CalcRoundedAmount(PROCEDURE 91),GetSalesOrderLine(PROCEDURE 85),DecrementPrepmtAmtInvLCY(PROCEDURE 86),AdjustFinalInvWith100PctPrepmt(PROCEDURE 97),GetPrepmtDiffToLineAmount(PROCEDURE 98),MergeSaleslines(PROCEDURE 52),PostJobContractLine(PROCEDURE 54),InsertICGenJnlLine(PROCEDURE 150),PostICGenJnl(PROCEDURE 151),TestGetShipmentPPmtAmtToDeduct(PROCEDURE 29),AdjustInvLineWith100PctPrepmt(PROCEDURE 99),ArchiveUnpostedOrder(PROCEDURE 56),SynchBOMSerialNo(PROCEDURE 1204),GetGLSetup(PROCEDURE 60),LockTables(PROCEDURE 58),PostCustomerEntry(PROCEDURE 101),UpdateSalesHeader(PROCEDURE 102),CaptureOrRefundCreditCardPmnt(PROCEDURE 70),AuthorizeCreditCard(PROCEDURE 62),MAX(PROCEDURE 55),PostBalanceEntry(PROCEDURE 63),FindCustLedgEntry(PROCEDURE 71),IsOnlinePayment(PROCEDURE 64) }
        //      { Move              ;Target=GetAmountRoundingPrecisionInLCY(PROCEDURE 57);
        //                           InsertAfter=IsOnlinePayment(PROCEDURE 64) }
        //      { Move              ;Target=IsAuthorized(PROCEDURE 65);
        //                           InsertAfter=SortLines(PROCEDURE 57);
        //                           IncludeSiblings=ItemLedgerEntryExist(PROCEDURE 7),CheckPostRestrictions(PROCEDURE 115),CheckCustBlockage(PROCEDURE 1029),CheckDocumentType(PROCEDURE 1030),UpdateWonOpportunities(PROCEDURE 66),UpdateQtyToBeInvoiced(PROCEDURE 90),UpdateRemainingQtyToBeInvoiced(PROCEDURE 125),IsEndLoopForShippedNotInvoiced(PROCEDURE 96),SetItemEntryRelation(PROCEDURE 87),PostATOAssocItemJnlLine(PROCEDURE 76),GetOpenLinkedATOs(PROCEDURE 72),ReopenAsmOrders(PROCEDURE 69),InitPostATO(PROCEDURE 53),PostATO(PROCEDURE 59),FinalizePostATO(PROCEDURE 61),CheckATOLink(PROCEDURE 78),DeleteATOLinks(PROCEDURE 67),HasQtyToAsm(PROCEDURE 68),GetATOItemLedgEntriesNotInvoiced(PROCEDURE 77),SetWhseJnlRegisterCU(PROCEDURE 26),PostWhseShptLines(PROCEDURE 74),GetCountryCode(PROCEDURE 75),GetCountryRegionCode(PROCEDURE 103),UpdateIncomingDocument(PROCEDURE 95),CheckItemCharge(PROCEDURE 88),CheckItemReservDisruption(PROCEDURE 104),InsertTempSKU(PROCEDURE 106),InitProgressWindow(PROCEDURE 105),CheckCertificateOfSupplyStatus(PROCEDURE 188),HasSpecificTracking(PROCEDURE 107),HasInvtPickLine(PROCEDURE 108),InsertShipmentHeader(PROCEDURE 110),InsertReturnReceiptHeader(PROCEDURE 113),InsertInvoiceHeader(PROCEDURE 116),InsertCrMemoHeader(PROCEDURE 118),CheckICPartnerBlocked(PROCEDURE 20),SendICDocument(PROCEDURE 109),UpdateHandledICInboxTransaction(PROCEDURE 111),GetPostedDocumentRecord(PROCEDURE 222),MakeInventoryAdjustment(PROCEDURE 112),CheckTrackingAndWarehouseForShip(PROCEDURE 114),CheckTrackingAndWarehouseForReceive(PROCEDURE 117),FindTempItemChargeAssgntSales(PROCEDURE 119),UpdateInvoicedQtyOnShipmentLine(PROCEDURE 120),SetPreviewMode(PROCEDURE 121) }
        //      { Move              ;Target=DeleteWhseRqst(PROCEDURE 122);
        //                           InsertAfter=SetPreviewMode(PROCEDURE 121) }
        //      { Move              ;Target=FillDeferralPostingBuffer(PROCEDURE 123);
        //                           InsertAfter=RunRoundDeferralAmount(PROCEDURE 122);
        //                           IncludeSiblings=UpdDeferralPostBuffer(PROCEDURE 124),RoundDeferralsForArchive(PROCEDURE 126),AdjustAmountsForDeferral(PROCEDURE 127),CheckMandatoryHeaderFields(PROCEDURE 128),DefaultGLAccount(PROCEDURE 129),IsCombinedDeferralZero(PROCEDURE 130) }
        //      { Deletion          ;Target=TempATOTrackingSpecification(Variable 1063);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TempATOTrackingSpecification@1063 : TEMPORARY Record "Tracking Specification";
        //                           }
        //                            }
        //      { Deletion          ;Target=TempDeferralHeader(Variable 1209);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TempDeferralHeader@1209 : TEMPORARY Record "Deferral Header";
        //                           }
        //                            }
        //      { Deletion          ;Target=TempDeferralLine(Variable 1235);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TempDeferralLine@1235 : TEMPORARY Record "Deferral Line";
        //                           }
        //                            }
        //      { Deletion          ;Target=FakeDocNoTxt(Variable 1071);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             FakeDocNoTxt@1071 : TextConst 'ENU=***';
        //                           }
        //                            }
        //      { Deletion          ;Target=CannotPostDiscountDeferralErr(Variable 1074);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             CannotPostDiscountDeferralErr@1074 : TextConst '@@@=@1 - Line No., %2 - Line/Inv. Discount Amount field name.;ENU=You cannot post line %1 because it contains a deferral code and a %2.';
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=DropShipPostBuffer(Variable 1070);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             WhseRqst@1077 : Record "Warehouse Request";
        //                           }
        //                            }
        //      { Insertion         ;InsertAfter=TempSKU(Variable 1175);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             TotalDeferralHeader@1063 : Record "Deferral Header";
        //                             DeferralHeader@1065 : Record "Deferral Header";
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
