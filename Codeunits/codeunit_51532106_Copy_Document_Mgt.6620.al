#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532106 "Copy Document Mgt.6620"
{

    trigger OnRun()
    begin

        //  OBJECT Modification "Copy Document Mgt."(Codeunit 6620)
        //  {
        //    OBJECT-PROPERTIES
        //    {
        //      Date=05052016D;
        //      Time=172510T;
        //      Modified=Yes;
        //      Version List=NAVW19.00 FundsV1.1;
        //    }
        //    PROPERTIES
        //    {
        //      Target="Copy Document Mgt."(Codeunit 6620);
        //    }
        //    CHANGES
        //    {
        //      { Insertion         ;Target=CopySalesDoc(PROCEDURE 16);
        //                           InsertAfter=FromSalesCrMemoLine(Variable 1014);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             CustLedgEntry@1013 : Record "Cust. Ledger Entry";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH ToSalesHeader DO BEGIN
        //                                            IF NOT CreateToHeader THEN BEGIN
        //                                              TESTFIELD(Status,Status::Open);
        //                                              IF FromDocNo = '' THEN
        //                                                ERROR(Text000);
        //                                              FIND;
        //                                            END;
        //                                            TransferOldExtLines.ClearLineNumbers;
        //                                            CASE FromDocType OF
        //                                              SalesDocType::Quote,
        //                                              SalesDocType::"Blanket Order",
        //                                              SalesDocType::Order,
        //                                              SalesDocType::Invoice,
        //                                              SalesDocType::"Return Order",
        //                                              SalesDocType::"Credit Memo":
        //                                                BEGIN
        //                                                  FromSalesHeader.GET(SalesHeaderDocType(FromDocType),FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromSalesHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  IF MoveNegLines THEN
        //                                                    DeleteSalesLinesWithNegQty(FromSalesHeader,TRUE);
        //                                                  CheckSalesDocItselfCopy(ToSalesHeader,FromSalesHeader);
        //  
        //                                                  IF "Document Type" <= "Document Type"::Invoice THEN BEGIN
        //                                                    FromSalesHeader.CALCFIELDS("Amount Including VAT");
        //                                                    "Amount Including VAT" := FromSalesHeader."Amount Including VAT";
        //                                                    CheckCreditLimit(FromSalesHeader,ToSalesHeader);
        //                                                  END;
        //                                                  CheckCopyFromSalesHeaderAvail(FromSalesHeader,ToSalesHeader);
        //  
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromSalesHeader(FromSalesHeader,ToSalesHeader);
        //                                                END;
        //                                              SalesDocType::"Posted Shipment":
        //                                                BEGIN
        //                                                  FromSalesShptHeader.GET(FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromSalesShptHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  CheckCopyFromSalesShptAvail(FromSalesShptHeader,ToSalesHeader);
        //  
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromSalesShptHeader(FromSalesShptHeader,ToSalesHeader);
        //                                                END;
        //                                              SalesDocType::"Posted Invoice":
        //                                                BEGIN
        //                                                  FromSalesInvHeader.GET(FromDocNo);
        //                                                  FromSalesInvHeader.TESTFIELD("Prepayment Invoice",FALSE);
        //                                                  WarnSalesInvoicePmtDisc(ToSalesHeader,FromSalesHeader,FromDocType,FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromSalesInvHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  IF "Document Type" <= "Document Type"::Invoice THEN BEGIN
        //                                                    FromSalesInvHeader.CALCFIELDS("Amount Including VAT");
        //                                                    "Amount Including VAT" := FromSalesInvHeader."Amount Including VAT";
        //                                                    IF IncludeHeader THEN
        //                                                      FromSalesHeader.TRANSFERFIELDS(FromSalesInvHeader);
        //                                                    CheckCreditLimit(FromSalesHeader,ToSalesHeader);
        //                                                  END;
        //                                                  CheckCopyFromSalesInvoiceAvail(FromSalesInvHeader,ToSalesHeader);
        //  
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromSalesInvHeader(FromSalesInvHeader,ToSalesHeader);
        //                                                END;
        //                                              SalesDocType::"Posted Return Receipt":
        //                                                BEGIN
        //                                                  FromReturnRcptHeader.GET(FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromReturnRcptHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  CheckCopyFromSalesRetRcptAvail(FromReturnRcptHeader,ToSalesHeader);
        //  
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromSalesReturnRcptHeader(FromReturnRcptHeader,ToSalesHeader);
        //                                                END;
        //                                              SalesDocType::"Posted Credit Memo":
        //                                                BEGIN
        //                                                  FromSalesCrMemoHeader.GET(FromDocNo);
        //                                                  FromSalesCrMemoHeader.TESTFIELD("Prepayment Credit Memo",FALSE);
        //                                                  WarnSalesInvoicePmtDisc(ToSalesHeader,FromSalesHeader,FromDocType,FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromSalesCrMemoHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  IF "Document Type" <= "Document Type"::Invoice THEN BEGIN
        //                                                    FromSalesCrMemoHeader.CALCFIELDS("Amount Including VAT");
        //                                                    "Amount Including VAT" := FromSalesCrMemoHeader."Amount Including VAT";
        //                                                    IF IncludeHeader THEN
        //                                                      FromSalesHeader.TRANSFERFIELDS(FromSalesInvHeader);
        //                                                    CheckCreditLimit(FromSalesHeader,ToSalesHeader);
        //                                                  END;
        //                                                  CheckCopyFromSalesCrMemoAvail(FromSalesCrMemoHeader,ToSalesHeader);
        //  
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromSalesCrMemoHeader(FromSalesCrMemoHeader,ToSalesHeader);
        //                                                END;
        //                                            END;
        //                                            ToSalesLine.LOCKTABLE;
        //  
        //                                            IF CreateToHeader THEN BEGIN
        //                                              INSERT(TRUE);
        //                                              ToSalesLine.SETRANGE("Document Type","Document Type");
        //                                              ToSalesLine.SETRANGE("Document No.","No.");
        //                                            END ELSE BEGIN
        //                                              ToSalesLine.SETRANGE("Document Type","Document Type");
        //                                              ToSalesLine.SETRANGE("Document No.","No.");
        //                                              IF IncludeHeader THEN
        //                                                IF NOT ToSalesLine.ISEMPTY THEN BEGIN
        //                                                  COMMIT;
        //                                                  IF NOT
        //                                                     CONFIRM(
        //                                                       Text002 +
        //                                                       Text003,TRUE,
        //                                                       "Document Type","No.")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  ToSalesLine.DELETEALL(TRUE);
        //                                                END;
        //                                            END;
        //  
        //                                            IF ToSalesLine.FINDLAST THEN
        //                                              NextLineNo := ToSalesLine."Line No."
        //                                            ELSE
        //                                              NextLineNo := 0;
        //  
        //                                            IF IncludeHeader THEN BEGIN
        //                                              IF Cust.GET(FromSalesHeader."Sell-to Customer No.") THEN
        //                                                Cust.CheckBlockedCustOnDocs(Cust,"Document Type",FALSE,FALSE);
        //                                              IF Cust.GET(FromSalesHeader."Bill-to Customer No.") THEN
        //                                                Cust.CheckBlockedCustOnDocs(Cust,"Document Type",FALSE,FALSE);
        //                                              OldSalesHeader := ToSalesHeader;
        //                                              CASE FromDocType OF
        //                                                SalesDocType::Quote,
        //                                                SalesDocType::"Blanket Order",
        //                                                SalesDocType::Order,
        //                                                SalesDocType::Invoice,
        //                                                SalesDocType::"Return Order",
        //                                                SalesDocType::"Credit Memo":
        //                                                  BEGIN
        //                                                    TRANSFERFIELDS(FromSalesHeader,FALSE);
        //                                                    "Last Shipping No." := '';
        //                                                    Status := Status::Open;
        //                                                    IF "Document Type" <> "Document Type"::Order THEN
        //                                                      "Prepayment %" := 0;
        //                                                    IF FromDocType = SalesDocType::"Return Order" THEN
        //                                                      VALIDATE("Ship-to Code");
        //                                                    IF FromDocType IN [SalesDocType::Quote,SalesDocType::"Blanket Order"] THEN
        //                                                      IF OldSalesHeader."Posting Date" = 0D THEN
        //                                                        "Posting Date" := WORKDATE
        //                                                      ELSE
        //                                                        "Posting Date" := OldSalesHeader."Posting Date";
        //                                                  END;
        //                                                SalesDocType::"Posted Shipment":
        //                                                  BEGIN
        //                                                    VALIDATE("Sell-to Customer No.",FromSalesShptHeader."Sell-to Customer No.");
        //                                                    TRANSFERFIELDS(FromSalesShptHeader,FALSE);
        //                                                  END;
        //                                                SalesDocType::"Posted Invoice":
        //                                                  BEGIN
        //                                                    VALIDATE("Sell-to Customer No.",FromSalesInvHeader."Sell-to Customer No.");
        //                                                    TRANSFERFIELDS(FromSalesInvHeader,FALSE);
        //                                                  END;
        //                                                SalesDocType::"Posted Return Receipt":
        //                                                  BEGIN
        //                                                    VALIDATE("Sell-to Customer No.",FromReturnRcptHeader."Sell-to Customer No.");
        //                                                    TRANSFERFIELDS(FromReturnRcptHeader,FALSE);
        //                                                  END;
        //                                                SalesDocType::"Posted Credit Memo":
        //                                                  BEGIN
        //                                                    VALIDATE("Sell-to Customer No.",FromSalesCrMemoHeader."Sell-to Customer No.");
        //                                                    TRANSFERFIELDS(FromSalesCrMemoHeader,FALSE);
        //                                                  END;
        //                                              END;
        //                                              Invoice := FALSE;
        //                                              Ship := FALSE;
        //                                              IF Status = Status::Released THEN BEGIN
        //                                                Status := Status::Open;
        //                                                ReleaseDocument := TRUE;
        //                                              END;
        //                                              IF MoveNegLines OR IncludeHeader THEN
        //                                                VALIDATE("Location Code");
        //  
        //                                              CopyFieldsFromOldSalesHeader(ToSalesHeader,OldSalesHeader);
        //                                              IF RecalculateLines THEN
        //                                                CreateDim(
        //                                                  DATABASE::"Responsibility Center","Responsibility Center",
        //                                                  DATABASE::Customer,"Bill-to Customer No.",
        //                                                  DATABASE::"Salesperson/Purchaser","Salesperson Code",
        //                                                  DATABASE::Campaign,"Campaign No.",
        //                                                  DATABASE::"Customer Template","Bill-to Customer Template Code");
        //                                              "No. Printed" := 0;
        //                                              "Applies-to Doc. Type" := "Applies-to Doc. Type"::" ";
        //                                              "Applies-to Doc. No." := '';
        //                                              "Applies-to ID" := '';
        //                                              "Opportunity No." := '';
        //                                              "Quote No." := '';
        //                                              IF ((FromDocType = SalesDocType::"Posted Invoice") AND
        //                                                  ("Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"])) OR
        //                                                 ((FromDocType = SalesDocType::"Posted Credit Memo") AND
        //                                                  NOT ("Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"]))
        //                                              THEN
        //                                                UpdateCustLedgEntry(ToSalesHeader,FromDocType,FromDocNo);
        //  
        //                                              IF "Document Type" IN ["Document Type"::"Blanket Order","Document Type"::Quote] THEN
        //                                                "Posting Date" := 0D;
        //  
        //                                              Correction := FALSE;
        //                                              IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN BEGIN
        //                                                "Shipment Date" := 0D;
        //                                                GLSetUp.GET;
        //                                                Correction := GLSetUp."Mark Cr. Memos as Corrections";
        //                                                IF ("Payment Terms Code" <> '') AND ("Document Date" <> 0D) THEN
        //                                                  PaymentTerms.GET("Payment Terms Code")
        //                                                ELSE
        //                                                  CLEAR(PaymentTerms);
        //                                                IF NOT PaymentTerms."Calc. Pmt. Disc. on Cr. Memos" THEN BEGIN
        //                                                  "Payment Terms Code" := '';
        //                                                  "Payment Discount %" := 0;
        //                                                  "Pmt. Discount Date" := 0D;
        //                                                END;
        //                                              END;
        //  
        //                                              IF CreateToHeader THEN BEGIN
        //                                                VALIDATE("Payment Terms Code");
        //                                                MODIFY(TRUE);
        //                                              END ELSE
        //                                                MODIFY;
        //                                            END;
        //  
        //                                            LinesNotCopied := 0;
        //                                            CASE FromDocType OF
        //                                              SalesDocType::Quote,
        //                                              SalesDocType::"Blanket Order",
        //                                              SalesDocType::Order,
        //                                              SalesDocType::Invoice,
        //                                              SalesDocType::"Return Order",
        //                                              SalesDocType::"Credit Memo":
        //                                                BEGIN
        //                                                  ItemChargeAssgntNextLineNo := 0;
        //                                                  FromSalesLine.RESET;
        //                                                  FromSalesLine.SETRANGE("Document Type",FromSalesHeader."Document Type");
        //                                                  FromSalesLine.SETRANGE("Document No.",FromSalesHeader."No.");
        //                                                  IF MoveNegLines THEN
        //                                                    FromSalesLine.SETFILTER(Quantity,'<=0');
        //                                                  IF FromSalesLine.FIND('-') THEN
        //                                                    REPEAT
        //                                                      IF NOT ExtTxtAttachedToPosSalesLine(FromSalesHeader,MoveNegLines,FromSalesLine."Attached to Line No.") THEN BEGIN
        //                                                        InitAsmCopyHandling(TRUE);
        //                                                        ToSalesLine."Document Type" := "Document Type";
        //                                                        AsmHdrExistsForFromDocLine := FromSalesLine.AsmToOrderExists(AsmHeader);
        //                                                        IF AsmHdrExistsForFromDocLine THEN BEGIN
        //                                                          CASE ToSalesLine."Document Type" OF
        //                                                            ToSalesLine."Document Type"::Order:
        //                                                              BEGIN
        //                                                                QtyToAsmToOrder := FromSalesLine."Qty. to Assemble to Order";
        //                                                                QtyToAsmToOrderBase := FromSalesLine."Qty. to Asm. to Order (Base)";
        //                                                              END;
        //                                                            ToSalesLine."Document Type"::Quote,
        //                                                            ToSalesLine."Document Type"::"Blanket Order":
        //                                                              BEGIN
        //                                                                QtyToAsmToOrder := FromSalesLine.Quantity;
        //                                                                QtyToAsmToOrderBase := FromSalesLine."Quantity (Base)";
        //                                                              END;
        //                                                          END;
        //                                                          GenerateAsmDataFromNonPosted(AsmHeader);
        //                                                        END;
        //                                                        IF CopySalesLine(ToSalesHeader,ToSalesLine,FromSalesHeader,FromSalesLine,
        //                                                             NextLineNo,LinesNotCopied,FALSE,DeferralTypeForSalesDoc(FromDocType),CopyPostedDeferral)
        //                                                        THEN BEGIN
        //                                                          IF FromSalesLine.Type = FromSalesLine.Type::"Charge (Item)" THEN
        //                                                            CopyFromSalesDocAssgntToLine(ToSalesLine,FromSalesLine,ItemChargeAssgntNextLineNo);
        //                                                        END;
        //                                                      END;
        //                                                    UNTIL FromSalesLine.NEXT = 0;
        //                                                END;
        //                                              SalesDocType::"Posted Shipment":
        //                                                BEGIN
        //                                                  FromSalesHeader.TRANSFERFIELDS(FromSalesShptHeader);
        //                                                  FromSalesShptLine.RESET;
        //                                                  FromSalesShptLine.SETRANGE("Document No.",FromSalesShptHeader."No.");
        //                                                  IF MoveNegLines THEN
        //                                                    FromSalesShptLine.SETFILTER(Quantity,'<=0');
        //                                                  CopySalesShptLinesToDoc(ToSalesHeader,FromSalesShptLine,LinesNotCopied,MissingExCostRevLink);
        //                                                END;
        //                                              SalesDocType::"Posted Invoice":
        //                                                BEGIN
        //                                                  FromSalesHeader.TRANSFERFIELDS(FromSalesInvHeader);
        //                                                  FromSalesInvLine.RESET;
        //                                                  FromSalesInvLine.SETRANGE("Document No.",FromSalesInvHeader."No.");
        //                                                  IF MoveNegLines THEN
        //                                                    FromSalesInvLine.SETFILTER(Quantity,'<=0');
        //                                                  CopySalesInvLinesToDoc(ToSalesHeader,FromSalesInvLine,LinesNotCopied,MissingExCostRevLink);
        //                                                END;
        //                                              SalesDocType::"Posted Return Receipt":
        //                                                BEGIN
        //                                                  FromSalesHeader.TRANSFERFIELDS(FromReturnRcptHeader);
        //                                                  FromReturnRcptLine.RESET;
        //                                                  FromReturnRcptLine.SETRANGE("Document No.",FromReturnRcptHeader."No.");
        //                                                  IF MoveNegLines THEN
        //                                                    FromReturnRcptLine.SETFILTER(Quantity,'<=0');
        //                                                  CopySalesReturnRcptLinesToDoc(ToSalesHeader,FromReturnRcptLine,LinesNotCopied,MissingExCostRevLink);
        //                                                END;
        //                                              SalesDocType::"Posted Credit Memo":
        //                                                BEGIN
        //                                                  FromSalesHeader.TRANSFERFIELDS(FromSalesCrMemoHeader);
        //                                                  FromSalesCrMemoLine.RESET;
        //                                                  FromSalesCrMemoLine.SETRANGE("Document No.",FromSalesCrMemoHeader."No.");
        //                                                  IF MoveNegLines THEN
        //                                                    FromSalesCrMemoLine.SETFILTER(Quantity,'<=0');
        //                                                  CopySalesCrMemoLinesToDoc(ToSalesHeader,FromSalesCrMemoLine,LinesNotCopied,MissingExCostRevLink);
        //                                                END;
        //                                            END;
        //                                          END;
        //  
        //                                          IF MoveNegLines THEN BEGIN
        //                                            DeleteSalesLinesWithNegQty(FromSalesHeader,FALSE);
        //                                            LinkJobPlanningLine(ToSalesHeader);
        //                                          END;
        //  
        //                                          IF ReleaseDocument THEN BEGIN
        //                                            ToSalesHeader.Status := ToSalesHeader.Status::Released;
        //                                            ReleaseSalesDocument.Reopen(ToSalesHeader);
        //                                          END ELSE
        //                                            IF (FromDocType IN
        //                                                [SalesDocType::Quote,
        //                                                 SalesDocType::"Blanket Order",
        //                                                 SalesDocType::Order,
        //                                                 SalesDocType::Invoice,
        //                                                 SalesDocType::"Return Order",
        //                                                 SalesDocType::"Credit Memo"])
        //                                               AND NOT IncludeHeader AND NOT RecalculateLines
        //                                            THEN
        //                                              IF FromSalesHeader.Status = FromSalesHeader.Status::Released THEN BEGIN
        //                                                ReleaseSalesDocument.RUN(ToSalesHeader);
        //                                                ReleaseSalesDocument.Reopen(ToSalesHeader);
        //                                              END;
        //                                          CASE TRUE OF
        //                                            MissingExCostRevLink AND (LinesNotCopied <> 0):
        //                                              MESSAGE(Text019 + Text020 + Text004);
        //                                            MissingExCostRevLink:
        //                                              MESSAGE(Text019);
        //                                            LinesNotCopied <> 0:
        //                                              MESSAGE(Text004);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..17
        //                                                  IF MoveNegLines THEN
        //                                                    DeleteSalesLinesWithNegQty(FromSalesHeader,TRUE);
        //                                                  IF (FromSalesHeader."Document Type" = "Document Type") AND
        //                                                     (FromSalesHeader."No." = "No.")
        //                                                  THEN
        //                                                    ERROR(Text001,"Document Type","No.");
        //                                          #26..39
        //                                          #45..54
        //                                          #60..74
        //                                          #80..87
        //                                                  WarnSalesInvoicePmtDisc(ToSalesHeader,FromSalesHeader,FromDocType,FromDocNo);
        //                                          #95..210
        //                                              THEN BEGIN
        //                                                CustLedgEntry.SETCURRENTKEY("Document No.");
        //                                                IF FromDocType = SalesDocType::"Posted Invoice" THEN
        //                                                  CustLedgEntry.SETRANGE("Document Type",CustLedgEntry."Document Type"::Invoice)
        //                                                ELSE
        //                                                  CustLedgEntry.SETRANGE("Document Type",CustLedgEntry."Document Type"::"Credit Memo");
        //                                                CustLedgEntry.SETRANGE("Document No.",FromDocNo);
        //                                                CustLedgEntry.SETRANGE("Customer No.","Bill-to Customer No.");
        //                                                CustLedgEntry.SETRANGE(Open,TRUE);
        //                                                IF CustLedgEntry.FINDFIRST THEN BEGIN
        //                                                  IF FromDocType = SalesDocType::"Posted Invoice" THEN BEGIN
        //                                                    "Applies-to Doc. Type" := "Applies-to Doc. Type"::Invoice;
        //                                                    "Applies-to Doc. No." := FromDocNo;
        //                                                  END ELSE BEGIN
        //                                                    "Applies-to Doc. Type" := "Applies-to Doc. Type"::"Credit Memo";
        //                                                    "Applies-to Doc. No." := FromDocNo;
        //                                                  END;
        //                                                  CustLedgEntry.CALCFIELDS("Remaining Amount");
        //                                                  CustLedgEntry."Amount to Apply" := CustLedgEntry."Remaining Amount";
        //                                                  CustLedgEntry."Accepted Payment Tolerance" := 0;
        //                                                  CustLedgEntry."Accepted Pmt. Disc. Tolerance" := FALSE;
        //                                                  CODEUNIT.RUN(CODEUNIT::"Cust. Entry-Edit",CustLedgEntry);
        //                                          #230..232
        //                                          #214..256
        //                                                      InitAsmCopyHandling(TRUE);
        //                                                      ToSalesLine."Document Type" := "Document Type";
        //                                                      AsmHdrExistsForFromDocLine := FromSalesLine.AsmToOrderExists(AsmHeader);
        //                                                      IF AsmHdrExistsForFromDocLine THEN BEGIN
        //                                                        CASE ToSalesLine."Document Type" OF
        //                                                          ToSalesLine."Document Type"::Order:
        //                                                            BEGIN
        //                                                              QtyToAsmToOrder := FromSalesLine."Qty. to Assemble to Order";
        //                                                              QtyToAsmToOrderBase := FromSalesLine."Qty. to Asm. to Order (Base)";
        //                                                            END;
        //                                                          ToSalesLine."Document Type"::Quote,
        //                                                          ToSalesLine."Document Type"::"Blanket Order":
        //                                                            BEGIN
        //                                                              QtyToAsmToOrder := FromSalesLine.Quantity;
        //                                                              QtyToAsmToOrderBase := FromSalesLine."Quantity (Base)";
        //                                                            END;
        //                                                        END;
        //                                                        GenerateAsmDataFromNonPosted(AsmHeader);
        //                                                      END;
        //                                                      IF CopySalesLine(ToSalesHeader,ToSalesLine,FromSalesHeader,FromSalesLine,
        //                                                           NextLineNo,LinesNotCopied,FALSE,DeferralTypeForSalesDoc(FromDocType),CopyPostedDeferral)
        //                                                      THEN BEGIN
        //                                                        IF FromSalesLine.Type = FromSalesLine.Type::"Charge (Item)" THEN
        //                                                          CopyFromSalesDocAssgntToLine(ToSalesLine,FromSalesLine,ItemChargeAssgntNextLineNo);
        //                                          #283..354
        //                                        END;
        //  
        //                           Target=CopySalesDoc(PROCEDURE 16) }
        //      { Insertion         ;Target=CopyPurchDoc(PROCEDURE 22);
        //                           InsertAfter=FromPurchCrMemoLine(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             VendLedgEntry@1003 : Record "Vendor Ledger Entry";
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          WITH ToPurchHeader DO BEGIN
        //                                            IF NOT CreateToHeader THEN BEGIN
        //                                              TESTFIELD(Status,Status::Open);
        //                                          #4..14
        //                                              PurchDocType::"Credit Memo":
        //                                                BEGIN
        //                                                  FromPurchHeader.GET(PurchHeaderDocType(FromDocType),FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromPurchHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  IF MoveNegLines THEN
        //                                                    DeletePurchLinesWithNegQty(FromPurchHeader,TRUE);
        //                                                  CheckPurchDocItselfCopy(ToPurchHeader,FromPurchHeader);
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromPurchaseHeader(FromPurchHeader,ToPurchHeader);
        //                                                END;
        //                                              PurchDocType::"Posted Receipt":
        //                                                BEGIN
        //                                                  FromPurchRcptHeader.GET(FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromPurchRcptHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromPurchaseRcptHeader(FromPurchRcptHeader,ToPurchHeader);
        //                                                END;
        //                                              PurchDocType::"Posted Invoice":
        //                                                BEGIN
        //                                                  FromPurchInvHeader.GET(FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromPurchInvHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  FromPurchInvHeader.TESTFIELD("Prepayment Invoice",FALSE);
        //                                                  WarnPurchInvoicePmtDisc(ToPurchHeader,FromPurchHeader,FromDocType,FromDocNo);
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromPurchaseInvHeader(FromPurchInvHeader,ToPurchHeader);
        //                                                END;
        //                                              PurchDocType::"Posted Return Shipment":
        //                                                BEGIN
        //                                                  FromReturnShptHeader.GET(FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromReturnShptHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromPurchaseReturnShptHeader(FromReturnShptHeader,ToPurchHeader);
        //                                                END;
        //                                              PurchDocType::"Posted Credit Memo":
        //                                                BEGIN
        //                                                  FromPurchCrMemoHeader.GET(FromDocNo);
        //                                                  IF NOT CheckDateOrder(
        //                                                       "Posting No.","Posting No. Series",
        //                                                       "Posting Date",FromPurchCrMemoHeader."Posting Date")
        //                                                  THEN
        //                                                    EXIT;
        //                                                  FromPurchCrMemoHeader.TESTFIELD("Prepayment Credit Memo",FALSE);
        //                                                  WarnPurchInvoicePmtDisc(ToPurchHeader,FromPurchHeader,FromDocType,FromDocNo);
        //                                                  IF NOT IncludeHeader AND NOT RecalculateLines THEN
        //                                                    CheckFromPurchaseCrMemoHeader(FromPurchCrMemoHeader,ToPurchHeader);
        //                                          #76..120
        //                                                    TRANSFERFIELDS(FromPurchHeader,FALSE);
        //                                                    "Last Receiving No." := '';
        //                                                    Status := Status::Open;
        //                                                    "IC Status" := "IC Status"::New;
        //                                                    IF "Document Type" <> "Document Type"::Order THEN
        //                                                      "Prepayment %" := 0;
        //                                                    IF FromDocType IN [PurchDocType::Quote,PurchDocType::"Blanket Order"] THEN
        //                                          #128..177
        //                                                  ("Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"])) OR
        //                                                 ((FromDocType = PurchDocType::"Posted Credit Memo") AND
        //                                                  NOT ("Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"]))
        //                                              THEN
        //                                                UpdateVendLedgEntry(ToPurchHeader,FromDocType,FromDocNo);
        //  
        //                                              IF "Document Type" IN ["Document Type"::"Blanket Order","Document Type"::Quote] THEN
        //                                                "Posting Date" := 0D;
        //  
        //                                          #187..196
        //                                                  "Payment Terms Code" := '';
        //                                                  "Payment Discount %" := 0;
        //                                                  "Pmt. Discount Date" := 0D;
        //                                                END;
        //                                              END;
        //  
        //                                          #203..223
        //                                                    FromPurchLine.SETFILTER(Quantity,'<=0');
        //                                                  IF FromPurchLine.FIND('-') THEN
        //                                                    REPEAT
        //                                                      IF NOT ExtTxtAttachedToPosPurchLine(FromPurchHeader,MoveNegLines,FromPurchLine."Attached to Line No.") THEN
        //                                                        IF CopyPurchLine(ToPurchHeader,ToPurchLine,FromPurchHeader,FromPurchLine,
        //                                                             NextLineNo,LinesNotCopied,FALSE,DeferralTypeForPurchDoc(FromDocType),CopyPostedDeferral)
        //                                                        THEN BEGIN
        //                                                          IF FromPurchLine.Type = FromPurchLine.Type::"Charge (Item)" THEN
        //                                                            CopyFromPurchDocAssgntToLine(ToPurchLine,FromPurchLine,ItemChargeAssgntNextLineNo);
        //                                                        END;
        //                                                    UNTIL FromPurchLine.NEXT = 0;
        //                                                END;
        //                                              PurchDocType::"Posted Receipt":
        //                                          #237..300
        //                                            LinesNotCopied <> 0:
        //                                              MESSAGE(Text004);
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..17
        //                                                  IF MoveNegLines THEN
        //                                                    DeletePurchLinesWithNegQty(FromPurchHeader,TRUE);
        //                                                  IF (FromPurchHeader."Document Type" = "Document Type") AND
        //                                                     (FromPurchHeader."No." = "No.")
        //                                                  THEN
        //                                                    ERROR(Text001,"Document Type","No.");
        //                                          #26..31
        //                                          #37..42
        //                                          #48..55
        //                                          #61..66
        //                                          #73..123
        //                                          #125..180
        //                                              THEN BEGIN
        //                                                VendLedgEntry.SETCURRENTKEY("Document No.");
        //                                                IF FromDocType = PurchDocType::"Posted Invoice" THEN
        //                                                  VendLedgEntry.SETRANGE("Document Type",VendLedgEntry."Document Type"::Invoice)
        //                                                ELSE
        //                                                  VendLedgEntry.SETRANGE("Document Type",VendLedgEntry."Document Type"::"Credit Memo");
        //                                                VendLedgEntry.SETRANGE("Document No.",FromDocNo);
        //                                                VendLedgEntry.SETRANGE("Vendor No.","Pay-to Vendor No.");
        //                                                VendLedgEntry.SETRANGE(Open,TRUE);
        //                                                IF VendLedgEntry.FINDFIRST THEN BEGIN
        //                                                  IF FromDocType = PurchDocType::"Posted Invoice" THEN BEGIN
        //                                                    "Applies-to Doc. Type" := "Applies-to Doc. Type"::Invoice;
        //                                                    "Applies-to Doc. No." := FromDocNo;
        //                                                  END ELSE BEGIN
        //                                                    "Applies-to Doc. Type" := "Applies-to Doc. Type"::"Credit Memo";
        //                                                    "Applies-to Doc. No." := FromDocNo;
        //                                                  END;
        //                                                  VendLedgEntry.CALCFIELDS("Remaining Amount");
        //                                                  VendLedgEntry."Amount to Apply" := VendLedgEntry."Remaining Amount";
        //                                                  VendLedgEntry."Accepted Payment Tolerance" := 0;
        //                                                  VendLedgEntry."Accepted Pmt. Disc. Tolerance" := FALSE;
        //                                                  CODEUNIT.RUN(CODEUNIT::"Vend. Entry-Edit",VendLedgEntry);
        //                                          #200..202
        //                                          #184..226
        //                                                      IF CopyPurchLine(ToPurchHeader,ToPurchLine,FromPurchHeader,FromPurchLine,
        //                                                           NextLineNo,LinesNotCopied,FALSE,DeferralTypeForPurchDoc(FromDocType),CopyPostedDeferral)
        //                                                      THEN BEGIN
        //                                                        IF FromPurchLine.Type = FromPurchLine.Type::"Charge (Item)" THEN
        //                                                          CopyFromPurchDocAssgntToLine(ToPurchLine,FromPurchLine,ItemChargeAssgntNextLineNo);
        //                                                      END;
        //                                          #234..303
        //                                        END;
        //  
        //                           Target=CopyPurchDoc(PROCEDURE 22) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CopyThisLine := TRUE;
        //  
        //                                          CheckSalesRounding(FromSalesLine,RoundingLineInserted);
        //  
        //                                          IF ((ToSalesHeader."Language Code" <> FromSalesHeader."Language Code") OR RecalculateLines) AND
        //                                             (FromSalesLine."Attached to Line No." <> 0) OR
        //                                             FromSalesLine."Prepayment Line" OR RoundingLineInserted
        //                                          THEN
        //                                            EXIT(FALSE);
        //                                          ToSalesLine.SetSalesHeader(ToSalesHeader);
        //                                          IF RecalculateLines AND NOT FromSalesLine."System-Created Entry" THEN
        //                                            ToSalesLine.INIT
        //                                          ELSE BEGIN
        //                                            ToSalesLine := FromSalesLine;
        //                                            ToSalesLine."Returns Deferral Start Date" := 0D;
        //                                            IF ToSalesHeader."Document Type" IN [ToSalesHeader."Document Type"::Quote,ToSalesHeader."Document Type"::"Blanket Order"] THEN
        //                                              ToSalesLine."Deferral Code" := '';
        //                                          END;
        //  
        //                                          IF (NOT RecalculateLines) AND (ToSalesLine."No." <> '') THEN
        //                                            ToSalesLine.TESTFIELD("VAT Bus. Posting Group",ToSalesHeader."VAT Bus. Posting Group");
        //  
        //                                          NextLineNo := NextLineNo + 10000;
        //                                          ToSalesLine."Document Type" := ToSalesHeader."Document Type";
        //                                          ToSalesLine."Document No." := ToSalesHeader."No.";
        //                                          ToSalesLine."Line No." := NextLineNo;
        //                                          IF (ToSalesLine.Type <> ToSalesLine.Type::" ") AND
        //                                             (ToSalesLine."Document Type" IN [ToSalesLine."Document Type"::"Return Order",ToSalesLine."Document Type"::"Credit Memo"])
        //                                          THEN BEGIN
        //                                            ToSalesLine."Job Contract Entry No." := 0;
        //                                            IF (ToSalesLine.Amount = 0) OR
        //                                               (ToSalesHeader."Prices Including VAT" <> FromSalesHeader."Prices Including VAT") OR
        //                                               (ToSalesHeader."Currency Factor" <> FromSalesHeader."Currency Factor")
        //                                            THEN BEGIN
        //                                              InvDiscountAmount := ToSalesLine."Inv. Discount Amount";
        //                                              ToSalesLine.VALIDATE("Line Discount %");
        //                                              ToSalesLine.VALIDATE("Inv. Discount Amount",InvDiscountAmount);
        //                                            END;
        //                                          END;
        //                                          ToSalesLine.VALIDATE("Currency Code",FromSalesHeader."Currency Code");
        //  
        //                                          UpdateSalesLine(ToSalesHeader,ToSalesLine,FromSalesHeader,
        //                                            FromSalesLine,CopyThisLine,RecalculateAmount,FromSalesDocType,CopyPostedDeferral);
        //                                          ToSalesLine.CheckLocationOnWMS;
        //  
        //                                          IF ExactCostRevMandatory AND
        //                                             (FromSalesLine.Type = FromSalesLine.Type::Item) AND
        //                                             (FromSalesLine."Appl.-from Item Entry" <> 0) AND
        //                                             NOT MoveNegLines
        //                                          THEN BEGIN
        //                                            IF RecalculateAmount THEN BEGIN
        //                                              ToSalesLine.VALIDATE("Unit Price",FromSalesLine."Unit Price");
        //                                              ToSalesLine.VALIDATE("Line Discount %",FromSalesLine."Line Discount %");
        //                                              ToSalesLine.VALIDATE(
        //                                                "Line Discount Amount",
        //                                                ROUND(FromSalesLine."Line Discount Amount",Currency."Amount Rounding Precision"));
        //                                              ToSalesLine.VALIDATE(
        //                                                "Inv. Discount Amount",
        //                                                ROUND(FromSalesLine."Inv. Discount Amount",Currency."Amount Rounding Precision"));
        //                                            END;
        //                                            ToSalesLine.VALIDATE("Appl.-from Item Entry",FromSalesLine."Appl.-from Item Entry");
        //                                            IF NOT CreateToHeader THEN
        //                                              IF ToSalesLine."Shipment Date" = 0D THEN BEGIN
        //                                                IF ToSalesHeader."Shipment Date" <> 0D THEN
        //                                                  ToSalesLine."Shipment Date" := ToSalesHeader."Shipment Date"
        //                                                ELSE
        //                                                  ToSalesLine."Shipment Date" := WORKDATE;
        //                                              END;
        //                                          END;
        //  
        //                                          IF MoveNegLines AND (ToSalesLine.Type <> ToSalesLine.Type::" ") THEN BEGIN
        //                                            ToSalesLine.VALIDATE(Quantity,-FromSalesLine.Quantity);
        //                                            ToSalesLine."Appl.-to Item Entry" := FromSalesLine."Appl.-to Item Entry";
        //                                            ToSalesLine."Appl.-from Item Entry" := FromSalesLine."Appl.-from Item Entry";
        //                                            ToSalesLine."Job No." := FromSalesLine."Job No.";
        //                                            ToSalesLine."Job Task No." := FromSalesLine."Job Task No.";
        //                                            ToSalesLine."Job Contract Entry No." := FromSalesLine."Job Contract Entry No.";
        //                                          END;
        //  
        //                                          IF (ToSalesHeader."Language Code" <> FromSalesHeader."Language Code") OR RecalculateLines THEN BEGIN
        //                                            IF TransferExtendedText.SalesCheckIfAnyExtText(ToSalesLine,FALSE) THEN BEGIN
        //                                              TransferExtendedText.InsertSalesExtText(ToSalesLine);
        //                                              ToSalesLine2.SETRANGE("Document Type",ToSalesLine."Document Type");
        //                                              ToSalesLine2.SETRANGE("Document No.",ToSalesLine."Document No.");
        //                                              ToSalesLine2.FINDLAST;
        //                                              NextLineNo := ToSalesLine2."Line No.";
        //                                            END;
        //                                          END ELSE
        //                                            ToSalesLine."Attached to Line No." :=
        //                                              TransferOldExtLines.TransferExtendedText(FromSalesLine."Line No.",NextLineNo,FromSalesLine."Attached to Line No.");
        //  
        //                                          IF NOT RecalculateLines THEN BEGIN
        //                                            ToSalesLine."Dimension Set ID" := FromSalesLine."Dimension Set ID";
        //                                            ToSalesLine."Shortcut Dimension 1 Code" := FromSalesLine."Shortcut Dimension 1 Code";
        //                                            ToSalesLine."Shortcut Dimension 2 Code" := FromSalesLine."Shortcut Dimension 2 Code";
        //                                          END;
        //  
        //                                          IF CopyThisLine THEN BEGIN
        //                                            ToSalesLine.INSERT;
        //                                            HandleAsmAttachedToSalesLine(ToSalesLine);
        //                                            IF ToSalesLine.Reserve = ToSalesLine.Reserve::Always THEN
        //                                              ToSalesLine.AutoReserve;
        //                                          END ELSE
        //                                            LinesNotCopied := LinesNotCopied + 1;
        //                                          EXIT(TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..19
        //                                          #23..29
        //                                            InvDiscountAmount := ToSalesLine."Inv. Discount Amount";
        //                                            ToSalesLine."Job Contract Entry No." := 0;
        //                                            ToSalesLine.VALIDATE("Line Discount %");
        //                                            ToSalesLine.VALIDATE("Inv. Discount Amount",InvDiscountAmount);
        //                                          #39..105
        //                                        END;
        //  
        //                           Target=CopySalesLine(PROCEDURE 7) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CopyThisLine := TRUE;
        //  
        //                                          CheckPurchRounding(FromPurchLine,RoundingLineInserted);
        //                                          #4..15
        //                                            IF ToPurchHeader."Document Type" IN [ToPurchHeader."Document Type"::Quote,ToPurchHeader."Document Type"::"Blanket Order"] THEN
        //                                              ToPurchLine."Deferral Code" := ''
        //                                          END;
        //  
        //                                          IF (NOT RecalculateLines) AND (ToPurchLine."No." <> '') THEN
        //                                            ToPurchLine.TESTFIELD("VAT Bus. Posting Group",ToPurchHeader."VAT Bus. Posting Group");
        //  
        //                                          NextLineNo := NextLineNo + 10000;
        //                                          ToPurchLine."Document Type" := ToPurchHeader."Document Type";
        //                                          ToPurchLine."Document No." := ToPurchHeader."No.";
        //                                          ToPurchLine."Line No." := NextLineNo;
        //                                          ToPurchLine.VALIDATE("Currency Code",FromPurchHeader."Currency Code");
        //                                          IF (ToPurchLine.Type <> ToPurchLine.Type::" ") AND
        //                                             ((ToPurchLine.Amount = 0) OR
        //                                              (ToPurchHeader."Prices Including VAT" <> FromPurchHeader."Prices Including VAT") OR
        //                                              (ToPurchHeader."Currency Factor" <> FromPurchHeader."Currency Factor"))
        //                                          THEN BEGIN
        //                                            InvDiscountAmount := ToPurchLine."Inv. Discount Amount";
        //                                            ToPurchLine.VALIDATE("Line Discount %");
        //                                            ToPurchLine.VALIDATE("Inv. Discount Amount",InvDiscountAmount);
        //                                          #36..98
        //                                          ELSE
        //                                            LinesNotCopied := LinesNotCopied + 1;
        //                                          EXIT(TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..18
        //                                          #23..27
        //                                          IF ToPurchLine.Type <> ToPurchLine.Type::" " THEN BEGIN
        //                                          #33..101
        //                                        END;
        //  
        //                           Target=CopyPurchLine(PROCEDURE 20) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          CopyPostedDeferral := FALSE;
        //                                          DeferralDocType := DeferralUtilities.GetPurchDeferralDocType;
        //                                          IF RecalculateLines AND NOT FromPurchLine."System-Created Entry" THEN BEGIN
        //                                            ToPurchLine.VALIDATE(Type,FromPurchLine.Type);
        //                                            ToPurchLine.VALIDATE(Description,FromPurchLine.Description);
        //                                            ToPurchLine.VALIDATE("Description 2",FromPurchLine."Description 2");
        //                                            IF (FromPurchLine.Type <> 0) AND (FromPurchLine."No." <> '') THEN BEGIN
        //                                              IF ToPurchLine.Type = ToPurchLine.Type::"G/L Account" THEN BEGIN
        //                                                ToPurchLine."No." := FromPurchLine."No.";
        //                                                IF GLAcc."No." <> FromPurchLine."No." THEN
        //                                                  GLAcc.GET(FromPurchLine."No.");
        //                                          #12..30
        //                                                 NOT FromPurchLine."Special Order"
        //                                              THEN
        //                                                ToPurchLine.VALIDATE("Purchasing Code",FromPurchLine."Purchasing Code");
        //                                            END;
        //                                            IF (FromPurchLine.Type = FromPurchLine.Type::" ") AND (FromPurchLine."No." <> '') THEN
        //                                              ToPurchLine.VALIDATE("No.",FromPurchLine."No.");
        //                                          #37..60
        //                                            ToPurchLine.UpdateWithWarehouseReceive;
        //                                            ToPurchLine."Pay-to Vendor No." := ToPurchHeader."Pay-to Vendor No.";
        //                                          END;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..8
        //                                                ToPurchLine."Expense Code":=FromPurchLine."Expense Code"; //Copy Expense Code
        //                                          #9..33
        //                                                ToPurchLine."Requisition No":=FromPurchHeader."No.";  //Copy requisition no
        //                                                ToPurchLine."Requisition Line No." := FromPurchLine."Line No.";
        //                                          #34..63
        //                                        END;
        //  
        //                           Target=UpdatePurchLine(PROCEDURE 135) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF HideDialog THEN
        //                                            EXIT;
        //  
        //                                          #4..16
        //                                              ToSalesLine.VALIDATE("Shipment Date",WORKDATE);
        //                                          END;
        //  
        //                                          IF ItemCheckAvail.SalesLineCheck(ToSalesLine) THEN
        //                                            ItemCheckAvail.RaiseUpdateInterruptedError;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..19
        //                                          IF ItemCheckAvail.SalesLineCheck(ToSalesLine,TRUE) THEN
        //                                            ItemCheckAvail.RaiseUpdateInterruptedError;
        //                                        END;
        //  
        //                           Target=CheckItemAvailable(PROCEDURE 5) }
        //      { Deletion          ;Target=CopySalesInvLinesToDoc(PROCEDURE 34).SalesCombDocLineNo(Variable 1015);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             SalesCombDocLineNo@1015 : Integer;
        //                           }
        //                            }
        //      { Deletion          ;Target=CopySalesInvLinesToDoc(PROCEDURE 34).FirstLineShipped(Variable 1016);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             FirstLineShipped@1016 : Boolean;
        //                           }
        //                            }
        //      { Deletion          ;Target=CopySalesInvLinesToDoc(PROCEDURE 34).FirstLineText(Variable 1017);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             FirstLineText@1017 : Boolean;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          MissingExCostRevLink := FALSE;
        //                                          InitCurrency(ToSalesHeader."Currency Code");
        //                                          FromSalesLineBuf.RESET;
        //                                          #4..9
        //  
        //                                          // Fill sales line buffer
        //                                          SalesInvLineCount := 0;
        //                                          FirstLineText := FALSE;
        //                                          WITH FromSalesInvLine DO
        //                                            IF FINDSET THEN
        //                                              REPEAT
        //                                                FromLineCounter := FromLineCounter + 1;
        //                                                IF IsTimeForUpdate THEN
        //                                                  Window.UPDATE(1,FromLineCounter);
        //                                                SetTempSalesInvLine(FromSalesInvLine,TempSalesInvLine,SalesInvLineCount,NextLineNo,FirstLineText);
        //                                                IF FromSalesInvHeader."No." <> "Document No." THEN BEGIN
        //                                                  FromSalesInvHeader.GET("Document No.");
        //                                                  TransferOldExtLines.ClearLineNumbers;
        //                                          #24..63
        //                                          // Create sales line from buffer
        //                                          Window.UPDATE(1,FromLineCounter);
        //                                          BufferCount := 0;
        //                                          FirstLineShipped := TRUE;
        //                                          WITH FromSalesLineBuf DO BEGIN
        //                                            // Sorting according to Sales Line Document No.,Line No.
        //                                            SETCURRENTKEY("Document Type","Document No.","Line No.");
        //                                          #71..84
        //                                                  OldShptDocNo := '';
        //                                                  InsertOldSalesDocNoLine(ToSalesHeader,OldInvDocNo,2,NextLineNo);
        //                                                END;
        //                                                CheckFirstLineShipped("Document No.","Shipment Line No.",SalesCombDocLineNo,NextLineNo,FirstLineShipped);
        //                                                IF ("Document No." <> OldShptDocNo) AND ("Shipment Line No." > 0) THEN BEGIN
        //                                                  IF FirstLineShipped THEN
        //                                                    SalesCombDocLineNo := NextLineNo;
        //                                                  OldShptDocNo := "Document No.";
        //                                                  InsertOldSalesCombDocNoLine(ToSalesHeader,OldInvDocNo,OldShptDocNo,SalesCombDocLineNo,TRUE);
        //                                                  NextLineNo := NextLineNo + 10000;
        //                                                  FirstLineShipped := TRUE;
        //                                                END;
        //  
        //                                                InitFromSalesLine2(FromSalesLine2,FromSalesLineBuf);
        //                                          #99..118
        //                                                  FromSalesInvLine.GET("Shipment No.","Return Receipt Line No.");
        //  
        //                                                  // copy item tracking
        //                                                  IF (Type = Type::Item) AND (Quantity <> 0) AND SalesDocCanReceiveTracking(ToSalesHeader) THEN BEGIN
        //                                                    FromSalesInvLine."Document No." := OldInvDocNo;
        //                                                    FromSalesInvLine."Line No." := "Return Receipt Line No.";
        //                                                    FromSalesInvLine.GetItemLedgEntries(ItemLedgEntryBuf,TRUE);
        //                                          #126..139
        //                                            END;
        //                                          END;
        //                                          Window.CLOSE;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..12
        //                                          #14..19
        //                                                IF Type = Type::Item THEN BEGIN
        //                                                  SalesInvLineCount += 1;
        //                                                  TempSalesInvLine := FromSalesInvLine;
        //                                                  TempSalesInvLine.INSERT;
        //                                                END;
        //  
        //                                          #21..66
        //                                          #68..87
        //                                                IF ("Document No." <> OldShptDocNo) AND ("Shipment Line No." > 0) THEN BEGIN
        //                                                  OldShptDocNo := "Document No.";
        //                                                  InsertOldSalesCombDocNoLine(ToSalesHeader,OldInvDocNo,OldShptDocNo,NextLineNo,TRUE);
        //                                          #96..121
        //                                                  IF (Type = Type::Item) AND (Quantity <> 0) THEN BEGIN
        //                                          #123..142
        //                                        END;
        //  
        //                           Target=CopySalesInvLinesToDoc(PROCEDURE 34) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF FromShptOrRcpt THEN BEGIN
        //                                            FromSalesLineBuf.RESET;
        //                                            FromSalesLineBuf.DELETEALL;
        //                                          #4..45
        //                                                FromSalesLine."Quantity (Base)" := FromSalesLine."Quantity (Base)" - FromSalesLineBuf."Quantity (Base)";
        //                                                FromSalesLine.Quantity := FromSalesLine.Quantity - FromSalesLineBuf.Quantity;
        //                                                FromSalesLineBuf."Appl.-from Item Entry" := "Entry No.";
        //                                                NextLineNo := NextLineNo + 1;
        //                                                FromSalesLineBuf."Line No." := NextLineNo;
        //                                                NextLineNo := NextLineNo + 1;
        //                                                FromSalesLineBuf."Document No." := "Document No.";
        //                                          #53..68
        //                                            CheckUnappliedLines(LinesApplied,MissingExCostRevLink);
        //                                          END;
        //                                          EXIT(TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..48
        //                                          #50..71
        //                                        END;
        //  
        //                           Target=SplitPstdSalesLinesPerILE(PROCEDURE 35) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          MissingExCostRevLink := FALSE;
        //                                          InitCurrency(ToPurchHeader."Currency Code");
        //                                          FromPurchLineBuf.RESET;
        //                                          #4..94
        //                                                  FromPurchInvLine.GET("Receipt No.","Return Shipment Line No.");
        //  
        //                                                  // copy item tracking
        //                                                  IF (Type = Type::Item) AND (Quantity <> 0) AND ("Prod. Order No." = '') AND
        //                                                     PurchaseDocCanReceiveTracking(ToPurchHeader)
        //                                                  THEN BEGIN
        //                                                    FromPurchInvLine."Document No." := OldInvDocNo;
        //                                                    FromPurchInvLine."Line No." := "Return Shipment Line No.";
        //                                                    FromPurchInvLine.GetItemLedgEntries(ItemLedgEntryBuf,TRUE);
        //                                          #104..120
        //                                          END;
        //  
        //                                          Window.CLOSE;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..97
        //                                                  IF (Type = Type::Item) AND (Quantity <> 0) AND ("Prod. Order No." = '') THEN BEGIN
        //                                          #101..123
        //                                        END;
        //  
        //                           Target=CopyPurchInvLinesToDoc(PROCEDURE 52) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF FromShptOrRcpt THEN BEGIN
        //                                            FromPurchLineBuf.RESET;
        //                                            FromPurchLineBuf.DELETEALL;
        //                                          #4..63
        //                                                      FromPurchLineBuf."Quantity (Base)" := -"Remaining Quantity";
        //                                                    ConvertFromBase(
        //                                                      FromPurchLineBuf.Quantity,FromPurchLineBuf."Quantity (Base)",FromPurchLineBuf."Qty. per Unit of Measure");
        //                                                  END ELSE BEGIN
        //                                                    ReappDone := TRUE;
        //                                                    FromPurchLineBuf."Quantity (Base)" := Sign(Quantity) * Quantity - ApplyRec.Returned("Entry No.");
        //                                                    ConvertFromBase(
        //                                                      FromPurchLineBuf.Quantity,FromPurchLineBuf."Quantity (Base)",FromPurchLineBuf."Qty. per Unit of Measure");
        //                                                  END;
        //                                          #73..89
        //                                                  FromPurchLineBuf.INSERT
        //                                                ELSE
        //                                                  SkippedLine := TRUE;
        //                                              END ELSE
        //                                                IF "Remaining Quantity" = 0 THEN
        //                                                  SkippedLine := TRUE;
        //                                            UNTIL (NEXT = 0) OR (FromPurchLine."Quantity (Base)" = 0);
        //                                          #97..100
        //                                          CheckUnappliedLines(SkippedLine,MissingExCostRevLink);
        //  
        //                                          EXIT(TRUE);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..66
        //                                                  END
        //                                                  ELSE
        //                                                    BEGIN
        //                                                    ReappDone := TRUE;
        //                                                    FromPurchLineBuf."Quantity (Base)" := FromPurchLine."Quantity (Base)" - ApplyRec.Returned("Entry No.");
        //                                                    FromPurchLineBuf."Quantity (Base)" :=
        //                                                      Sign(Quantity) * Quantity - ApplyRec.Returned("Entry No.");
        //                                          #70..92
        //                                              END
        //                                              ELSE
        //                                          #94..103
        //                                        END;
        //  
        //                           Target=SplitPstdPurchLinesPerILE(PROCEDURE 55) }
        //      { Deletion          ;Target=InsertOldSalesDocNoLine(PROCEDURE 41).GlobalLanguageID(Variable 1005);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             GlobalLanguageID@1005 : Integer;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF SkipCopyFromDescription THEN
        //                                            EXIT;
        //  
        //                                          GlobalLanguageID := SetLanguageByCode(ToSalesHeader."Language Code");
        //  
        //                                          NextLineNo := NextLineNo + 10000;
        //                                          ToSalesLine2.INIT;
        //                                          ToSalesLine2."Line No." := NextLineNo;
        //                                          ToSalesLine2."Document Type" := ToSalesHeader."Document Type";
        //                                          ToSalesLine2."Document No." := ToSalesHeader."No.";
        //                                          ToSalesLine2.Description := STRSUBSTNO(Text015,SELECTSTR(OldDocType,Text013),OldDocNo);
        //                                          ToSalesLine2.INSERT;
        //  
        //                                          SetLanguageByID(GlobalLanguageID);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                          #6..12
        //                                        END;
        //  
        //                           Target=InsertOldSalesDocNoLine(PROCEDURE 41) }
        //      { Deletion          ;Target=InsertOldSalesCombDocNoLine(PROCEDURE 62).GlobalLanguageID(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             GlobalLanguageID@1006 : Integer;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GlobalLanguageID := SetLanguageByCode(ToSalesHeader."Language Code");
        //  
        //                                          NextLineNo := NextLineNo + 10000;
        //                                          ToSalesLine2.INIT;
        //                                          ToSalesLine2."Line No." := NextLineNo;
        //                                          #6..17
        //                                                COPYSTR(SELECTSTR(3,Text016) + OldDocNo,1,23),
        //                                                COPYSTR(SELECTSTR(4,Text016) + OldDocNo2,1,23));
        //                                          ToSalesLine2.INSERT;
        //  
        //                                          SetLanguageByID(GlobalLanguageID);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #3..20
        //                                        END;
        //  
        //                           Target=InsertOldSalesCombDocNoLine(PROCEDURE 62) }
        //      { Deletion          ;Target=InsertOldPurchDocNoLine(PROCEDURE 56).GlobalLanguageID(Variable 1005);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             GlobalLanguageID@1005 : Integer;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF SkipCopyFromDescription THEN
        //                                            EXIT;
        //  
        //                                          GlobalLanguageID := SetLanguageByCode(ToPurchHeader."Language Code");
        //  
        //                                          NextLineNo := NextLineNo + 10000;
        //                                          ToPurchLine2.INIT;
        //                                          ToPurchLine2."Line No." := NextLineNo;
        //                                          ToPurchLine2."Document Type" := ToPurchHeader."Document Type";
        //                                          ToPurchLine2."Document No." := ToPurchHeader."No.";
        //                                          ToPurchLine2.Description := STRSUBSTNO(Text015,SELECTSTR(OldDocType,Text014),OldDocNo);
        //                                          ToPurchLine2.INSERT;
        //  
        //                                          SetLanguageByID(GlobalLanguageID);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..3
        //                                          #6..12
        //                                        END;
        //  
        //                           Target=InsertOldPurchDocNoLine(PROCEDURE 56) }
        //      { Deletion          ;Target=InsertOldPurchCombDocNoLine(PROCEDURE 72).GlobalLanguageID(Variable 1006);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             GlobalLanguageID@1006 : Integer;
        //                           }
        //                            }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          GlobalLanguageID := SetLanguageByCode(ToPurchHeader."Language Code");
        //  
        //                                          NextLineNo := NextLineNo + 10000;
        //                                          ToPurchLine2.INIT;
        //                                          ToPurchLine2."Line No." := NextLineNo;
        //                                          #6..17
        //                                                COPYSTR(SELECTSTR(3,Text017) + OldDocNo,1,23),
        //                                                COPYSTR(SELECTSTR(4,Text017) + OldDocNo2,1,23));
        //                                          ToPurchLine2.INSERT;
        //  
        //                                          SetLanguageByID(GlobalLanguageID);
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #3..20
        //                                        END;
        //  
        //                           Target=InsertOldPurchCombDocNoLine(PROCEDURE 72) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF (OrgQtyBase = 0) OR (SalesLine.Quantity = 0) OR
        //                                             ((FromPricesInclVAT = ToPricesInclVAT) AND (OrgQtyBase = SalesLine."Quantity (Base)"))
        //                                          THEN
        //                                            EXIT;
        //  
        //                                          Amount := SalesLine.Quantity * SalesLine."Unit Price";
        //                                          #7..16
        //                                          CalcVAT(
        //                                            Amount,SalesLine."VAT %",FromPricesInclVAT,ToPricesInclVAT,Currency."Amount Rounding Precision");
        //                                          SalesLine."Inv. Discount Amount" := Amount;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF (OrgQtyBase = 0) OR (SalesLine.Quantity = 0) THEN
        //                                          #4..19
        //                                        END;
        //  
        //                           Target=UpdateRevSalesLineAmount(PROCEDURE 67) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF (OrgQtyBase = 0) OR (PurchLine.Quantity = 0) OR
        //                                             ((FromPricesInclVAT = ToPricesInclVAT) AND (OrgQtyBase = PurchLine."Quantity (Base)"))
        //                                          THEN
        //                                            EXIT;
        //  
        //                                          Amount := PurchLine.Quantity * PurchLine."Direct Unit Cost";
        //                                          #7..16
        //                                          CalcVAT(
        //                                            Amount,PurchLine."VAT %",FromPricesInclVAT,ToPricesInclVAT,Currency."Amount Rounding Precision");
        //                                          PurchLine."Inv. Discount Amount" := Amount;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          IF (OrgQtyBase = 0) OR (PurchLine.Quantity = 0) THEN
        //                                          #4..19
        //                                        END;
        //  
        //                           Target=UpdateRevPurchLineAmount(PROCEDURE 65) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF ToSalesLine."Document Type" <> ToSalesLine."Document Type"::Order THEN BEGIN
        //                                            ToSalesLine."Prepayment %" := 0;
        //                                            ToSalesLine."Prepayment VAT %" := 0;
        //                                          #4..17
        //                                          ToSalesLine."Prepayment VAT Difference" := 0;
        //                                          ToSalesLine."Prepmt VAT Diff. to Deduct" := 0;
        //                                          ToSalesLine."Prepmt VAT Diff. Deducted" := 0;
        //                                          ToSalesLine."Prepmt. Amt. Incl. VAT" := 0;
        //                                          ToSalesLine."Prepmt. VAT Amount Inv. (LCY)" := 0;
        //                                          ToSalesLine."Quantity Shipped" := 0;
        //                                          ToSalesLine."Qty. Shipped (Base)" := 0;
        //                                          ToSalesLine."Return Qty. Received" := 0;
        //                                          #26..44
        //                                          ToSalesLine."Job No." := '';
        //                                          ToSalesLine."Job Task No." := '';
        //                                          ToSalesLine."Job Contract Entry No." := 0;
        //                                          IF ToSalesLine."Document Type" IN
        //                                             [ToSalesLine."Document Type"::"Blanket Order",
        //                                              ToSalesLine."Document Type"::"Credit Memo",
        //                                              ToSalesLine."Document Type"::"Return Order"]
        //                                          THEN BEGIN
        //                                            ToSalesLine."Blanket Order No." := '';
        //                                            ToSalesLine."Blanket Order Line No." := 0;
        //                                          END;
        //                                          #56..71
        //                                          ToSalesLine."Purch. Order Line No." := 0;
        //                                          ToSalesLine."Special Order Purchase No." := '';
        //                                          ToSalesLine."Special Order Purch. Line No." := 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..20
        //                                          #23..47
        //                                          IF ToSalesLine."Document Type" = ToSalesLine."Document Type"::"Blanket Order" THEN BEGIN
        //                                          #53..74
        //                                        END;
        //  
        //                           Target=SetDefaultValuesToSalesLine(PROCEDURE 103) }
        //      { CodeModification  ;OriginalCode=BEGIN
        //                                          IF ToPurchLine."Document Type" <> ToPurchLine."Document Type"::Order THEN BEGIN
        //                                            ToPurchLine."Prepayment %" := 0;
        //                                            ToPurchLine."Prepayment VAT %" := 0;
        //                                          #4..17
        //                                          ToPurchLine."Prepayment VAT Difference" := 0;
        //                                          ToPurchLine."Prepmt VAT Diff. to Deduct" := 0;
        //                                          ToPurchLine."Prepmt VAT Diff. Deducted" := 0;
        //                                          ToPurchLine."Prepmt. Amt. Incl. VAT" := 0;
        //                                          ToPurchLine."Prepmt. VAT Amount Inv. (LCY)" := 0;
        //                                          ToPurchLine."Quantity Received" := 0;
        //                                          ToPurchLine."Qty. Received (Base)" := 0;
        //                                          ToPurchLine."Return Qty. Shipped" := 0;
        //                                          #26..41
        //                                          ToPurchLine."Amt. Rcd. Not Invoiced (LCY)" := 0;
        //                                          ToPurchLine."Return Shpd. Not Invd." := 0;
        //                                          ToPurchLine."Return Shpd. Not Invd. (LCY)" := 0;
        //                                          IF ToPurchLine."Document Type" IN
        //                                             [ToPurchLine."Document Type"::"Blanket Order",
        //                                              ToPurchLine."Document Type"::"Credit Memo",
        //                                              ToPurchLine."Document Type"::"Return Order"]
        //                                          THEN BEGIN
        //                                            ToPurchLine."Blanket Order No." := '';
        //                                            ToPurchLine."Blanket Order Line No." := 0;
        //                                          END;
        //                                          #53..68
        //                                          ToPurchLine."Sales Order Line No." := 0;
        //                                          ToPurchLine."Special Order Sales No." := '';
        //                                          ToPurchLine."Special Order Sales Line No." := 0;
        //                                        END;
        //  
        //                           ModifiedCode=BEGIN
        //                                          #1..20
        //                                          #23..44
        //                                          IF ToPurchLine."Document Type" = ToPurchLine."Document Type"::"Blanket Order" THEN BEGIN
        //                                          #50..71
        //                                        END;
        //  
        //                           Target=SetDefaultValuesToPurchLine(PROCEDURE 108) }
        //      { Deletion          ;Target=CheckDateOrder(PROCEDURE 37);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CheckDateOrder@37(PostingNo@1003 : Code[20];PostingNoSeries@1000 : Code[10];OldPostingDate@1004 : Date;NewPostingDate@1001 : Date) : Boolean;
        //                             VAR
        //                               NoSeries@1002 : Record "No. Series";
        //                             BEGIN
        //                               IF IncludeHeader THEN
        //                                 IF (PostingNo <> '') AND (OldPostingDate <> NewPostingDate) THEN
        //                                   IF NoSeries.GET(PostingNoSeries) THEN
        //                                     IF NoSeries."Date Order" THEN
        //                                       EXIT(CONFIRM(DiffPostDateOrderQst));
        //                               EXIT(TRUE)
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=CheckSalesDocItselfCopy(PROCEDURE 49);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CheckSalesDocItselfCopy@49(FromSalesHeader@1000 : Record "Sales Header";ToSalesHeader@1001 : Record "Sales Header");
        //                             BEGIN
        //                               IF (FromSalesHeader."Document Type" = ToSalesHeader."Document Type") AND
        //                                  (FromSalesHeader."No." = ToSalesHeader."No.")
        //                               THEN
        //                                 ERROR(Text001,ToSalesHeader."Document Type",ToSalesHeader."No.");
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=CheckPurchDocItselfCopy(PROCEDURE 58);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CheckPurchDocItselfCopy@58(FromPurchHeader@1000 : Record "Purchase Header";ToPurchHeader@1001 : Record "Purchase Header");
        //                             BEGIN
        //                               IF (FromPurchHeader."Document Type" = ToPurchHeader."Document Type") AND
        //                                  (FromPurchHeader."No." = ToPurchHeader."No.")
        //                               THEN
        //                                 ERROR(Text001,ToPurchHeader."Document Type",ToPurchHeader."No.");
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=UpdateCustLedgEntry(PROCEDURE 43);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE UpdateCustLedgEntry@43(VAR ToSalesHeader@1004 : Record "Sales Header";FromDocType@1000 : Option;FromDocNo@1002 : Code[20]);
        //                             VAR
        //                               CustLedgEntry@1001 : Record "Cust. Ledger Entry";
        //                             BEGIN
        //                               CustLedgEntry.SETCURRENTKEY("Document No.");
        //                               IF FromDocType = SalesDocType::"Posted Invoice" THEN
        //                                 CustLedgEntry.SETRANGE("Document Type",CustLedgEntry."Document Type"::Invoice)
        //                               ELSE
        //                                 CustLedgEntry.SETRANGE("Document Type",CustLedgEntry."Document Type"::"Credit Memo");
        //                               CustLedgEntry.SETRANGE("Document No.",FromDocNo);
        //                               CustLedgEntry.SETRANGE("Customer No.",ToSalesHeader."Bill-to Customer No.");
        //                               CustLedgEntry.SETRANGE(Open,TRUE);
        //                               IF CustLedgEntry.FINDFIRST THEN BEGIN
        //                                 IF FromDocType = SalesDocType::"Posted Invoice" THEN BEGIN
        //                                   ToSalesHeader."Applies-to Doc. Type" := ToSalesHeader."Applies-to Doc. Type"::Invoice;
        //                                   ToSalesHeader."Applies-to Doc. No." := FromDocNo;
        //                                 END ELSE BEGIN
        //                                   ToSalesHeader."Applies-to Doc. Type" := ToSalesHeader."Applies-to Doc. Type"::"Credit Memo";
        //                                   ToSalesHeader."Applies-to Doc. No." := FromDocNo;
        //                                 END;
        //                                 CustLedgEntry.CALCFIELDS("Remaining Amount");
        //                                 CustLedgEntry."Amount to Apply" := CustLedgEntry."Remaining Amount";
        //                                 CustLedgEntry."Accepted Payment Tolerance" := 0;
        //                                 CustLedgEntry."Accepted Pmt. Disc. Tolerance" := FALSE;
        //                                 CODEUNIT.RUN(CODEUNIT::"Cust. Entry-Edit",CustLedgEntry);
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=UpdateVendLedgEntry(PROCEDURE 66);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             PROCEDURE UpdateVendLedgEntry@66(VAR ToPurchHeader@1001 : Record "Purchase Header";FromDocType@1002 : Option;FromDocNo@1003 : Code[20]);
        //                             VAR
        //                               VendLedgEntry@1000 : Record "Vendor Ledger Entry";
        //                             BEGIN
        //                               VendLedgEntry.SETCURRENTKEY("Document No.");
        //                               IF FromDocType = PurchDocType::"Posted Invoice" THEN
        //                                 VendLedgEntry.SETRANGE("Document Type",VendLedgEntry."Document Type"::Invoice)
        //                               ELSE
        //                                 VendLedgEntry.SETRANGE("Document Type",VendLedgEntry."Document Type"::"Credit Memo");
        //                               VendLedgEntry.SETRANGE("Document No.",FromDocNo);
        //                               VendLedgEntry.SETRANGE("Vendor No.",ToPurchHeader."Pay-to Vendor No.");
        //                               VendLedgEntry.SETRANGE(Open,TRUE);
        //                               IF VendLedgEntry.FINDFIRST THEN BEGIN
        //                                 IF FromDocType = PurchDocType::"Posted Invoice" THEN BEGIN
        //                                   ToPurchHeader."Applies-to Doc. Type" := ToPurchHeader."Applies-to Doc. Type"::Invoice;
        //                                   ToPurchHeader."Applies-to Doc. No." := FromDocNo;
        //                                 END ELSE BEGIN
        //                                   ToPurchHeader."Applies-to Doc. Type" := ToPurchHeader."Applies-to Doc. Type"::"Credit Memo";
        //                                   ToPurchHeader."Applies-to Doc. No." := FromDocNo;
        //                                 END;
        //                                 VendLedgEntry.CALCFIELDS("Remaining Amount");
        //                                 VendLedgEntry."Amount to Apply" := VendLedgEntry."Remaining Amount";
        //                                 VendLedgEntry."Accepted Payment Tolerance" := 0;
        //                                 VendLedgEntry."Accepted Pmt. Disc. Tolerance" := FALSE;
        //                                 CODEUNIT.RUN(CODEUNIT::"Vend. Entry-Edit",VendLedgEntry);
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=ExtTxtAttachedToPosSalesLine(PROCEDURE 130);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE ExtTxtAttachedToPosSalesLine@130(SalesHeader@1002 : Record "Sales Header";MoveNegLines@1003 : Boolean;AttachedToLineNo@1001 : Integer) : Boolean;
        //                             VAR
        //                               AttachedToSalesLine@1000 : Record "Sales Line";
        //                             BEGIN
        //                               IF MoveNegLines THEN
        //                                 IF AttachedToLineNo <> 0 THEN
        //                                   IF AttachedToSalesLine.GET(SalesHeader."Document Type",SalesHeader."No.",AttachedToLineNo) THEN
        //                                     IF AttachedToSalesLine.Quantity >= 0 THEN
        //                                       EXIT(TRUE);
        //  
        //                               EXIT(FALSE);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=ExtTxtAttachedToPosPurchLine(PROCEDURE 134);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE ExtTxtAttachedToPosPurchLine@134(PurchHeader@1002 : Record "Purchase Header";MoveNegLines@1003 : Boolean;AttachedToLineNo@1001 : Integer) : Boolean;
        //                             VAR
        //                               AttachedToPurchLine@1000 : Record "Purchase Line";
        //                             BEGIN
        //                               IF MoveNegLines THEN
        //                                 IF AttachedToLineNo <> 0 THEN
        //                                   IF AttachedToPurchLine.GET(PurchHeader."Document Type",PurchHeader."No.",AttachedToLineNo) THEN
        //                                     IF AttachedToPurchLine.Quantity >= 0 THEN
        //                                       EXIT(TRUE);
        //  
        //                               EXIT(FALSE);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=SalesDocCanReceiveTracking(PROCEDURE 64);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE SalesDocCanReceiveTracking@64(SalesHeader@1000 : Record "Sales Header") : Boolean;
        //                             BEGIN
        //                               EXIT(
        //                                 (SalesHeader."Document Type" <> SalesHeader."Document Type"::Quote) AND
        //                                 (SalesHeader."Document Type" <> SalesHeader."Document Type"::"Blanket Order"));
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=PurchaseDocCanReceiveTracking(PROCEDURE 69);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE PurchaseDocCanReceiveTracking@69(PurchaseHeader@1000 : Record "Purchase Header") : Boolean;
        //                             BEGIN
        //                               EXIT(
        //                                 (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::Quote) AND
        //                                 (PurchaseHeader."Document Type" <> PurchaseHeader."Document Type"::"Blanket Order"));
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=CheckFirstLineShipped(PROCEDURE 177);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE CheckFirstLineShipped@177(DocNo@1000 : Code[20];ShipmentLineNo@1001 : Integer;VAR SalesCombDocLineNo@1003 : Integer;VAR NextLineNo@1004 : Integer;VAR FirstLineShipped@1002 : Boolean);
        //                             BEGIN
        //                               IF (DocNo = '') AND (ShipmentLineNo = 0) AND FirstLineShipped THEN BEGIN
        //                                 FirstLineShipped := FALSE;
        //                                 SalesCombDocLineNo := NextLineNo;
        //                                 NextLineNo := NextLineNo + 10000;
        //                               END;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=SetTempSalesInvLine(PROCEDURE 78);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE SetTempSalesInvLine@78(FromSalesInvLine@1000 : Record "Sales Invoice Line";VAR TempSalesInvLine@1001 : TEMPORARY Record "Sales Invoice Line";VAR SalesInvLineCount@1003 : Integer;VAR NextLineNo@1004 : Integer;VAR FirstLineText@1002 : Boolean);
        //                             BEGIN
        //                               IF FromSalesInvLine.Type = FromSalesInvLine.Type::Item THEN BEGIN
        //                                 SalesInvLineCount += 1;
        //                                 TempSalesInvLine := FromSalesInvLine;
        //                                 TempSalesInvLine.INSERT;
        //                                 IF FirstLineText THEN BEGIN
        //                                   NextLineNo := NextLineNo + 10000;
        //                                   FirstLineText := FALSE;
        //                                 END;
        //                               END ELSE
        //                                 IF FromSalesInvLine.Type = FromSalesInvLine.Type::" " THEN
        //                                   FirstLineText := TRUE;
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=SetLanguageByCode(PROCEDURE 137);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE SetLanguageByCode@137(LanguageCode@1000 : Code[10]) PreviousGlobalLanguageID : Integer;
        //                             VAR
        //                               Language@1001 : Record Language;
        //                             BEGIN
        //                               IF LanguageCode = '' THEN
        //                                 EXIT(0);
        //  
        //                               PreviousGlobalLanguageID := GLOBALLANGUAGE;
        //                               GLOBALLANGUAGE(Language.GetLanguageID(LanguageCode));
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=SetLanguageByID(PROCEDURE 136);
        //                           ChangedElements=PROCEDURECollection
        //                           {
        //                             LOCAL PROCEDURE SetLanguageByID@136(LanguageID@1000 : Integer);
        //                             BEGIN
        //                               IF LanguageID <> 0 THEN
        //                                 GLOBALLANGUAGE(LanguageID);
        //                             END;
        //  
        //                           }
        //                            }
        //      { Deletion          ;Target=DiffPostDateOrderQst(Variable 1065);
        //                           ChangedElements=VariableCollection
        //                           {
        //                             DiffPostDateOrderQst@1065 : TextConst 'ENU=The Posting Date of the copied document is different from the Posting Date of the original document. The original document already has a Posting No. based on a number series with date order. When you post the copied document, you may have the wrong date order in the posted documents.\Do you want to continue?';
        //                           }
        //                            }
        //      { PropertyModification;
        //                           Property=Version List;
        //                           OriginalValue=NAVW19.00.00.47042;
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
