#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532042 tableextension70000012 extends "Purchase Header" 
{
    fields
    {

        //Unsupported feature: Property Modification (Name) on ""Vendor Shipment No."(Field 67)".


        //Unsupported feature: Property Modification (Data type) on ""Pay-to County"(Field 86)".


        //Unsupported feature: Property Modification (Data type) on ""Buy-from County"(Field 89)".


        //Unsupported feature: Property Modification (Data type) on ""Ship-to County"(Field 92)".


        //Unsupported feature: Property Modification (Editable) on "Status(Field 120)".

        modify("Responsibility Center")
        {
            TableRelation = "Responsibility CenterBR";
        }

        //Unsupported feature: Property Insertion (Editable) on ""Assigned User ID"(Field 9000)".


        //Unsupported feature: Code Modification on ""Posting Date"(Field 20).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            TestNoSeriesDate(
              "Posting No.","Posting No. Series",
              FIELDCAPTION("Posting No."),FIELDCAPTION("Posting No. Series"));
            TestNoSeriesDate(
              "Prepayment No.","Prepayment No. Series",
              FIELDCAPTION("Prepayment No."),FIELDCAPTION("Prepayment No. Series"));
            TestNoSeriesDate(
              "Prepmt. Cr. Memo No.","Prepmt. Cr. Memo No. Series",
              FIELDCAPTION("Prepmt. Cr. Memo No."),FIELDCAPTION("Prepmt. Cr. Memo No. Series"));

            IF "Incoming Document Entry No." = 0 THEN
              VALIDATE("Document Date","Posting Date");

            IF ("Document Type" IN ["Document Type"::Invoice,"Document Type"::"Credit Memo"]) AND
               NOT ("Posting Date" = xRec."Posting Date")
            THEN
              PriceMessageIfPurchLinesExist(FIELDCAPTION("Posting Date"));

            IF "Currency Code" <> '' THEN BEGIN
              UpdateCurrencyFactor;
              IF "Currency Factor" <> xRec."Currency Factor" THEN
                SkipJobCurrFactorUpdate := NOT ConfirmUpdateCurrencyFactor;
            END;

            IF "Posting Date" <> xRec."Posting Date" THEN
              IF DeferralHeadersExist THEN
                ConfirmUpdateDeferralDate;

            IF PurchLinesExist THEN
              JobUpdatePurchLines(SkipJobCurrFactorUpdate);
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..10
            VALIDATE("Document Date","Posting Date");
            #13..21
                ConfirmUpdateCurrencyFactor;
            END;
            IF PurchLinesExist THEN
              JobUpdatePurchLines;
            */
        //end;


        //Unsupported feature: Code Modification on ""Gen. Bus. Posting Group"(Field 74).OnValidate".

        //trigger  Bus()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            TESTFIELD(Status,Status::Open);
            IF (xRec."Buy-from Vendor No." = "Buy-from Vendor No.") AND
               (xRec."Gen. Bus. Posting Group" <> "Gen. Bus. Posting Group")
            THEN BEGIN
              IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN
                "VAT Bus. Posting Group" := GenBusPostingGrp."Def. VAT Bus. Posting Group";
              RecreatePurchLines(FIELDCAPTION("Gen. Bus. Posting Group"));
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..3
            THEN
              IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN BEGIN
                "VAT Bus. Posting Group" := GenBusPostingGrp."Def. VAT Bus. Posting Group";
                RecreatePurchLines(FIELDCAPTION("Gen. Bus. Posting Group"));
              END;
            */
        //end;


        //Unsupported feature: Code Modification on ""Responsibility Center"(Field 5700).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            TESTFIELD(Status,Status::Open);
            IF NOT UserSetupMgt.CheckRespCenter(1,"Responsibility Center") THEN
              ERROR(
            #4..22

            IF xRec."Responsibility Center" <> "Responsibility Center" THEN BEGIN
              RecreatePurchLines(FIELDCAPTION("Responsibility Center"));
              "Assigned User ID" := '';
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..25
              //"Assigned User ID" := '';
            END;
            */
        //end;
        field(50000;Copied;Boolean)
        {
        }
        field(50001;"Debit Note";Boolean)
        {
        }
        field(39005531;"Order Posting Status";Option)
        {
            Editable = false;
            OptionMembers = " ",Frozen,UnFrozen;
        }
        field(39005532;"Frozen By";Code[20])
        {
            Editable = false;
        }
        field(39005533;"UnFrozen By";Code[20])
        {
            Editable = false;
        }
        field(39005536;Cancelled;Boolean)
        {
            Editable = false;
        }
        field(39005537;"Cancelled By";Code[20])
        {
        }
        field(39005538;"Cancelled Date";Date)
        {
        }
        field(39005539;DocApprovalType;Option)
        {
            OptionMembers = Purchase,Requisition,Quote;
        }
        field(39005540;"Procurement Category Code";Code[20])
        {
        }
        field(39005541;"Invoice Basis";Option)
        {
            Editable = false;
            OptionMembers = "PO Based","Direct Invoice";
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF NOT UserSetupMgt.CheckRespCenter(1,"Responsibility Center") THEN
          ERROR(
            Text023,
        #4..33
           (ReturnShptHeader."No." <> '') OR
           (PurchInvHeaderPrepmt."No." <> '') OR
           (PurchCrMemoHeaderPrepmt."No." <> '')
        THEN
          MESSAGE(PostedDocsToPrintCreatedMsg);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        ERROR('Delete Not allowed');
        #1..36
        THEN BEGIN
          COMMIT;

          IF PurchRcptHeader."No." <> '' THEN
            IF CONFIRM(
                 Text000,TRUE,
                 PurchRcptHeader."No.")
            THEN BEGIN
              PurchRcptHeader.SETRECFILTER;
              PurchRcptHeader.PrintRecords(TRUE);
            END;

          IF PurchInvHeader."No." <> '' THEN
            IF CONFIRM(
                 Text001,TRUE,
                 PurchInvHeader."No.")
            THEN BEGIN
              PurchInvHeader.SETRECFILTER;
              PurchInvHeader.PrintRecords(TRUE);
            END;

          IF PurchCrMemoHeader."No." <> '' THEN
            IF CONFIRM(
                 Text002,TRUE,
                 PurchCrMemoHeader."No.")
            THEN BEGIN
              PurchCrMemoHeader.SETRECFILTER;
              PurchCrMemoHeader.PrintRecords(TRUE);
            END;

          IF ReturnShptHeader."No." <> '' THEN
            IF CONFIRM(
                 Text024,TRUE,
                 ReturnShptHeader."No.")
            THEN BEGIN
              ReturnShptHeader.SETRECFILTER;
              ReturnShptHeader.PrintRecords(TRUE);
            END;

          IF PurchInvHeaderPrepmt."No." <> '' THEN
            IF CONFIRM(
                 Text043,TRUE,
                 PurchInvHeader."No.")
            THEN BEGIN
              PurchInvHeaderPrepmt.SETRECFILTER;
              PurchInvHeaderPrepmt.PrintRecords(TRUE);
            END;

          IF PurchCrMemoHeaderPrepmt."No." <> '' THEN
            IF CONFIRM(
                 Text044,TRUE,
                 PurchCrMemoHeaderPrepmt."No.")
            THEN BEGIN
              PurchCrMemoHeaderPrepmt.SETRECFILTER;
              PurchCrMemoHeaderPrepmt.PrintRecords(TRUE);
            END;
        END;
        */
    //end;


    //Unsupported feature: Code Insertion (VariableCollection) on "OnInsert".

    //trigger (Variable: Used)()
    //Parameters and return type have not been exported.
    //begin
        /*
        */
    //end;


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF NOT SkipInitialization THEN
          InitInsert;

        IF GETFILTER("Buy-from Vendor No.") <> '' THEN
          IF GETRANGEMIN("Buy-from Vendor No.") = GETRANGEMAX("Buy-from Vendor No.") THEN
            VALIDATE("Buy-from Vendor No.",GETRANGEMIN("Buy-from Vendor No."));

        "Doc. No. Occurrence" := ArchiveManagement.GetNextOccurrenceNo(DATABASE::"Purchase Header","Document Type","No.");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..8

          PurchSetup.GET;
        //Added for Internal Requisition in Quote window
        IF DocApprovalType=(DocApprovalType::Requisition) THEN BEGIN
        "Buy-from Vendor No.":=PurchSetup."Requisition Default Vendor";
         VALIDATE("Buy-from Vendor No.");
        END;

        //Check for No. Duplication
        IF "Document Type"="Document Type"::Order THEN
          BEGIN
            Used := CheckNos.PurchaseOrderNoUsed("No.");
            IF Used THEN
              BEGIN
                ERROR('Document No.: ' + FORMAT("No.") + ' has already been used');
              END;
          END;
        IF "Document Type"="Document Type"::Invoice THEN
          BEGIN
            Used := CheckNos.PurchaseInvoiceNoUsed("No.");
            IF Used THEN
              BEGIN
                ERROR ('Document No.:' + FORMAT("No.") + ' has already been used');
              END;
          END;
        IF "Document Type"="Document Type"::"Return Order" THEN
          BEGIN
            Used := CheckNos.PurchaseReturnOrderNoUsed("No.");
            IF Used THEN
              BEGIN
                ERROR('Document No.: ' + FORMAT("No.") + ' has already been used');
              END;
          END;
        IF "Document Type"="Document Type"::"Credit Memo" THEN
          BEGIN
          Used := CheckNos.PurchaseCreditMemoNoUsed("No.");
          IF Used THEN
            BEGIN
              ERROR('Document No.: ' + FORMAT("No.") + ' has already been used');
            END;
          END;

        //Check for No. Duplication

        "Assigned User ID" := USERID;
        IF UserSe.GET(USERID) THEN  BEGIN
        "Shortcut Dimension 1 Code":=UserSe."Global Dimension 1 Code";
        "Shortcut Dimension 2 Code":=UserSe."Global Dimension 2 Code";
        "Responsibility Center":=UserSe."Responsibility Centre";
        END;
        */
    //end;


    //Unsupported feature: Code Modification on "InitRecord(PROCEDURE 10)".

    //procedure InitRecord();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        PurchSetup.GET;

        CASE "Document Type" OF
        #4..61
          Correction := GLSetup."Mark Cr. Memos as Corrections";
        END;

        "Posting Description" := FORMAT("Document Type") + ' ' + "No.";

        IF InvtSetup.GET THEN
          "Inbound Whse. Handling Time" := InvtSetup."Inbound Whse. Handling Time";

        "Responsibility Center" := UserSetupMgt.GetRespCenter(1,"Responsibility Center");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..64
        //Added Internal requisition Posting Description
        IF DocApprovalType=DocApprovalType::Purchase THEN
        "Posting Description" := FORMAT("Document Type") + ' ' + "No."
         ELSE
          "Posting Description" := 'Internal Requisition' + ' ' + "No.";
        #66..70
        */
    //end;


    //Unsupported feature: Code Modification on "TestNoSeries(PROCEDURE 6)".

    //procedure TestNoSeries();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        PurchSetup.GET;
        CASE "Document Type" OF
          "Document Type"::Quote:
            PurchSetup.TESTFIELD("Quote Nos.");
          "Document Type"::Order:
            PurchSetup.TESTFIELD("Order Nos.");
        #7..18
          "Document Type"::"Blanket Order":
            PurchSetup.TESTFIELD("Blanket Order Nos.");
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..3
          IF DocApprovalType=DocApprovalType::Requisition THEN //Take care of Req in Quote window
            PurchSetup.TESTFIELD("Requisition No")
           ELSE
        #4..21
        */
    //end;


    //Unsupported feature: Code Modification on "GetNoSeriesCode(PROCEDURE 9)".

    //procedure GetNoSeriesCode();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CASE "Document Type" OF
          "Document Type"::Quote:
            EXIT(PurchSetup."Quote Nos.");
          "Document Type"::Order:
            EXIT(PurchSetup."Order Nos.");
        #6..11
          "Document Type"::"Blanket Order":
            EXIT(PurchSetup."Blanket Order Nos.");
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        CASE "Document Type" OF
          "Document Type"::Quote:
           IF DocApprovalType=DocApprovalType::Requisition THEN //Take care of Req in Quote window
            EXIT(PurchSetup."Requisition No")
           ELSE
        #3..14
        */
    //end;


    //Unsupported feature: Code Modification on "ConfirmUpdateCurrencyFactor(PROCEDURE 13)".

    //procedure ConfirmUpdateCurrencyFactor();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF HideValidationDialog THEN
          Confirmed := TRUE
        ELSE
          Confirmed := CONFIRM(Text022,FALSE);
        IF Confirmed THEN
          VALIDATE("Currency Factor")
        ELSE
          "Currency Factor" := xRec."Currency Factor";
        EXIT(Confirmed);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..8
        */
    //end;


    //Unsupported feature: Code Modification on "UpdatePurchLines(PROCEDURE 15)".

    //procedure UpdatePurchLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF NOT PurchLinesExist THEN
          EXIT;

        #4..59
              FIELDCAPTION("Inbound Whse. Handling Time"):
                IF PurchLine."No." <> '' THEN
                  PurchLine.VALIDATE("Inbound Whse. Handling Time","Inbound Whse. Handling Time");
              PurchLine.FIELDCAPTION("Deferral Code"):
                IF PurchLine."No." <> '' THEN
                  PurchLine.VALIDATE("Deferral Code");
            END;
            PurchLine.MODIFY(TRUE);
            PurchLineReserve.VerifyChange(PurchLine,xPurchLine);
          UNTIL PurchLine.NEXT = 0;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..62
        #66..69
        */
    //end;


    //Unsupported feature: Code Modification on "UpdateAllLineDim(PROCEDURE 34)".

    //procedure UpdateAllLineDim();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        // Update all lines with changed dimensions.

        IF NewParentDimSetID = OldParentDimSetID THEN
        #4..13
            NewDimSetID := DimMgt.GetDeltaDimSetID(PurchLine."Dimension Set ID",NewParentDimSetID,OldParentDimSetID);
            IF PurchLine."Dimension Set ID" <> NewDimSetID THEN BEGIN
              PurchLine."Dimension Set ID" := NewDimSetID;

              IF NOT HideValidationDialog AND GUIALLOWED THEN
                VerifyReceivedShippedItemLineDimChange(ReceivedShippedItemLineDimChangeConfirmed);

              DimMgt.UpdateGlobalDimFromDimSetID(
                PurchLine."Dimension Set ID",PurchLine."Shortcut Dimension 1 Code",PurchLine."Shortcut Dimension 2 Code");
              PurchLine.MODIFY;
            END;
          UNTIL PurchLine.NEXT = 0;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..16
        #21..25
        */
    //end;


    //Unsupported feature: Code Modification on "JobUpdatePurchLines(PROCEDURE 28)".

    //procedure JobUpdatePurchLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        WITH PurchLine DO BEGIN
          SETFILTER("Job No.",'<>%1','');
          SETFILTER("Job Task No.",'<>%1','');
          LOCKTABLE;
          IF FINDSET(TRUE,FALSE) THEN BEGIN
            SetPurchHeader(Rec);
            REPEAT
              IF NOT SkipJobCurrFactorUpdate THEN
                JobSetCurrencyFactor;
              CreateTempJobJnlLine(FALSE);
              UpdateJobPrices;
              MODIFY;
            UNTIL NEXT = 0;
          END;
        END
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..7
              JobSetCurrencyFactor;
        #10..15
        */
    //end;

    //Unsupported feature: Property Modification (Name) on "TriggerOnAfterPostPurchaseDoc(PROCEDURE 116)".


    //Unsupported feature: Property Insertion (Attributes) on "TriggerOnAfterPostPurchaseDoc(PROCEDURE 116)".



    //Unsupported feature: Code Modification on "TriggerOnAfterPostPurchaseDoc(PROCEDURE 116)".

    //procedure TriggerOnAfterPostPurchaseDoc();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        PurchPost.OnAfterPostPurchaseDoc(Rec,GenJnlPostLine,PurchRcpHdrNo,RetShptHdrNo,PurchInvHdrNo,PurchCrMemoHdrNo);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "UpdateAllLineDim(PROCEDURE 34).ReceivedShippedItemLineDimChangeConfirmed(Variable 1003)".


    //Unsupported feature: Deletion (ParameterCollection) on "JobUpdatePurchLines(PROCEDURE 28).SkipJobCurrFactorUpdate(Parameter 1000)".


    //Unsupported feature: Deletion (VariableCollection) on "TriggerOnAfterPostPurchaseDoc(PROCEDURE 116).PurchPost(Variable 1000)".


    var
        Used: Boolean;
        CheckNos: Codeunit "Check Manual Nos";


    //Unsupported feature: Property Modification (Subtype) on "RespCenter(Variable 1056)".

    //var
        //>>>> ORIGINAL VALUE:
        //RespCenter : "Responsibility Center";
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //RespCenter : "Responsibility CenterBR";
        //Variable type has not been exported.

    var
        Text000: label 'Do you want to print receipt %1?';
        Text001: label 'Do you want to print invoice %1?';
        Text002: label 'Do you want to print credit memo %1?';

    var
        Text024: label 'Do you want to print return shipment %1?';

    var
        Text043: label 'Do you want to print prepayment invoice %1?';
        Text044: label 'Do you want to print prepayment credit memo %1?';

    var
        usersetup: Decimal;
        UserSe: Record "User Setup";
}
