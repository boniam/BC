#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532041 tableextension70000011 extends "Sales Header" 
{
    fields
    {
        modify("Bill-to City")
        {
            TableRelation = "Post Code".City;
        }
        modify("Ship-to City")
        {
            TableRelation = "Post Code".City;
        }
        modify("Sell-to City")
        {
            TableRelation = "Post Code".City;
        }
        modify("Bill-to Post Code")
        {
            TableRelation = "Post Code";
        }

        //Unsupported feature: Property Modification (Data type) on ""Bill-to County"(Field 86)".

        modify("Sell-to Post Code")
        {
            TableRelation = "Post Code";
        }

        //Unsupported feature: Property Modification (Data type) on ""Sell-to County"(Field 89)".

        modify("Ship-to Post Code")
        {
            TableRelation = "Post Code";
        }

        //Unsupported feature: Property Modification (Data type) on ""Ship-to County"(Field 92)".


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
            #4..7
              "Prepmt. Cr. Memo No.","Prepmt. Cr. Memo No. Series",
              FIELDCAPTION("Prepmt. Cr. Memo No."),FIELDCAPTION("Prepmt. Cr. Memo No. Series"));

            IF "Incoming Document Entry No." = 0 THEN
              VALIDATE("Document Date","Posting Date");

            IF ("Document Type" IN ["Document Type"::Invoice,"Document Type"::"Credit Memo"]) AND
               NOT ("Posting Date" = xRec."Posting Date")
            #16..21
                ConfirmUpdateCurrencyFactor;
            END;

            IF "Posting Date" <> xRec."Posting Date" THEN
              IF DeferralHeadersExist THEN
                ConfirmUpdateDeferralDate;
            SynchronizeAsmHeader;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..10
            VALIDATE("Document Date","Posting Date");
            #13..24
            SynchronizeAsmHeader;
            */
        //end;


        //Unsupported feature: Code Modification on ""Location Code"(Field 28).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            TESTFIELD(Status,Status::Open);
            IF ("Location Code" <> xRec."Location Code") AND
               (xRec."Sell-to Customer No." = "Sell-to Customer No.")
            THEN
              MessageIfSalesLinesExist(FIELDCAPTION("Location Code"));

            UpdateShipToAddress;
            UpdateOutboundWhseHandlingTime;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..7

            IF "Location Code" <> '' THEN BEGIN
              IF Location.GET("Location Code") THEN
                "Outbound Whse. Handling Time" := Location."Outbound Whse. Handling Time";
            END ELSE BEGIN
              IF InvtSetup.GET THEN
                "Outbound Whse. Handling Time" := InvtSetup."Outbound Whse. Handling Time";
            END;
            */
        //end;


        //Unsupported feature: Code Modification on ""Gen. Bus. Posting Group"(Field 74).OnValidate".

        //trigger  Bus()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            TESTFIELD(Status,Status::Open);
            IF xRec."Gen. Bus. Posting Group" <> "Gen. Bus. Posting Group" THEN BEGIN
              IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN
                "VAT Bus. Posting Group" := GenBusPostingGrp."Def. VAT Bus. Posting Group";
              RecreateSalesLines(FIELDCAPTION("Gen. Bus. Posting Group"));
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            TESTFIELD(Status,Status::Open);
            IF xRec."Gen. Bus. Posting Group" <> "Gen. Bus. Posting Group" THEN
              IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN BEGIN
                "VAT Bus. Posting Group" := GenBusPostingGrp."Def. VAT Bus. Posting Group";
                RecreateSalesLines(FIELDCAPTION("Gen. Bus. Posting Group"));
              END;
            */
        //end;


        //Unsupported feature: Code Modification on ""Payment Method Code"(Field 104).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IF DOPaymentTransLogEntry.FINDFIRST THEN
              DOPaymentTransLogMgt.ValidateHasNoValidTransactions("Document Type",FORMAT("Document Type"),"No.");
            IF DOPaymentMgt.IsValidPaymentMethod(xRec."Payment Method Code") AND NOT DOPaymentMgt.IsValidPaymentMethod("Payment Method Code")
            #4..6
            IF "Payment Method Code" <> '' THEN
              PaymentMethod.GET("Payment Method Code");
            IF PaymentMethod."Direct Debit" THEN BEGIN
              "Direct Debit Mandate ID" := SEPADirectDebitMandate.GetDefaultMandate("Bill-to Customer No.","Due Date");
              IF "Payment Terms Code" = '' THEN
                "Payment Terms Code" := PaymentMethod."Direct Debit Pmt. Terms Code";
            END;
            #14..16
              TESTFIELD("Applies-to Doc. No.",'');
              TESTFIELD("Applies-to ID",'');
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..9
              IF "Direct Debit Mandate ID" = '' THEN
                "Direct Debit Mandate ID" := SEPADirectDebitMandate.GetDefaultMandate("Bill-to Customer No.","Due Date");
            #11..19
            */
        //end;

        //Unsupported feature: Property Deletion (InitValue) on "Reserve(Field 117)".



        //Unsupported feature: Code Modification on ""Sell-to Contact No."(Field 5052).OnValidate".

        //trigger "(Field 5052)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            TESTFIELD(Status,Status::Open);

            IF ("Sell-to Contact No." <> xRec."Sell-to Contact No.") AND
            #4..47
                  ERROR(Text038,Cont."No.",Cont.Name,"Sell-to Customer No.");
            END;

            IF "Sell-to Contact No." <> '' THEN
              IF Cont.GET("Sell-to Contact No.") THEN
                IF ("Salesperson Code" = '') AND (Cont."Salesperson Code" <> '') THEN
                  VALIDATE("Salesperson Code",Cont."Salesperson Code");

            UpdateSellToCust("Sell-to Contact No.");
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..50
            UpdateSellToCust("Sell-to Contact No.");
            */
        //end;


        //Unsupported feature: Code Modification on ""Responsibility Center"(Field 5700).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            TESTFIELD(Status,Status::Open);
            IF NOT UserSetupMgt.CheckRespCenter(0,"Responsibility Center") THEN
              ERROR(
                Text027,
                RespCenter.TABLECAPTION,UserSetupMgt.GetSalesFilter);

            "Location Code" := UserSetupMgt.GetLocation(0,'',"Responsibility Center");
            UpdateOutboundWhseHandlingTime;
            UpdateShipToAddress;

            CreateDim(
            #12..18
              RecreateSalesLines(FIELDCAPTION("Responsibility Center"));
              "Assigned User ID" := '';
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..7
            IF "Location Code" <> '' THEN BEGIN
              IF Location.GET("Location Code") THEN
                "Outbound Whse. Handling Time" := Location."Outbound Whse. Handling Time";
            END ELSE BEGIN
              IF InvtSetup.GET THEN
                "Outbound Whse. Handling Time" := InvtSetup."Outbound Whse. Handling Time";
            END;

            #9..21
            */
        //end;

        //Unsupported feature: Deletion (FieldCollection) on "Shipped(Field 5755)".

        field(39005544;Cancelled;Boolean)
        {
        }
        field(39005545;"Cancelled By";Code[20])
        {
        }
        field(39005546;"Cancelled Date";Date)
        {
        }
        field(39005547;"Created By";Code[20])
        {
        }
        field(39005548;"Created Date Time";DateTime)
        {
        }
    }


    //Unsupported feature: Code Insertion (VariableCollection) on "OnDelete".

    //trigger (Variable: Opp)()
    //Parameters and return type have not been exported.
    //begin
        /*
        */
    //end;


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF DOPaymentTransLogEntry.FINDFIRST THEN
          DOPaymentTransLogMgt.ValidateCanDeleteDocument("Payment Method Code","Document Type",FORMAT("Document Type"),"No.");

        IF NOT UserSetupMgt.CheckRespCenter(0,"Responsibility Center") THEN
          ERROR(
            Text022,
            RespCenter.TABLECAPTION,UserSetupMgt.GetSalesFilter);

        SalesPost.DeleteHeader(
          Rec,SalesShptHeader,SalesInvHeader,SalesCrMemoHeader,ReturnRcptHeader,SalesInvHeaderPrepmt,SalesCrMemoHeaderPrepmt);

        UpdateOpportunity;

        VALIDATE("Applies-to ID",'');
        VALIDATE("Incoming Document Entry No.",0);

        #17..40
           (ReturnRcptHeader."No." <> '') OR
           (SalesInvHeaderPrepmt."No." <> '') OR
           (SalesCrMemoHeaderPrepmt."No." <> '')
        THEN
          MESSAGE(PostedDocsToPrintCreatedMsg);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..8
        IF ("Opportunity No." <> '') AND
           ("Document Type" IN ["Document Type"::Quote,"Document Type"::Order])
        THEN
          IF Opp.GET("Opportunity No.") THEN BEGIN
            IF "Document Type" = "Document Type"::Order THEN BEGIN
              IF NOT CONFIRM(Text040,TRUE) THEN
                ERROR(Text044);
              TempOpportunityEntry.INIT;
              TempOpportunityEntry.VALIDATE("Opportunity No.",Opp."No.");
              TempOpportunityEntry."Sales Cycle Code" := Opp."Sales Cycle Code";
              TempOpportunityEntry."Contact No." := Opp."Contact No.";
              TempOpportunityEntry."Contact Company No." := Opp."Contact Company No.";
              TempOpportunityEntry."Salesperson Code" := Opp."Salesperson Code";
              TempOpportunityEntry."Campaign No." := Opp."Campaign No.";
              TempOpportunityEntry."Action Taken" := TempOpportunityEntry."Action Taken"::Lost;
              TempOpportunityEntry.INSERT;
              TempOpportunityEntry.SETRANGE("Action Taken",TempOpportunityEntry."Action Taken"::Lost);
              PAGE.RUNMODAL(PAGE::"Close Opportunity",TempOpportunityEntry);
              IF Opp.GET("Opportunity No.") THEN
                IF Opp.Status <> Opp.Status::Lost THEN
                  ERROR(Text043);
            END;
            Opp."Sales Document Type" := Opp."Sales Document Type"::" ";
            Opp."Sales Document No." := '';
            Opp.MODIFY;
            "Opportunity No." := '';
          END;

        SalesPost.DeleteHeader(
          Rec,SalesShptHeader,SalesInvHeader,SalesCrMemoHeader,ReturnRcptHeader,SalesInvHeaderPrepmt,SalesCrMemoHeaderPrepmt);
        #14..43
        THEN BEGIN
          COMMIT;

          IF SalesShptHeader."No." <> '' THEN
            IF CONFIRM(
                 Text000,TRUE,
                 SalesShptHeader."No.")
            THEN BEGIN
              SalesShptHeader.SETRECFILTER;
              SalesShptHeader.PrintRecords(TRUE);
            END;

          IF SalesInvHeader."No." <> '' THEN
            IF CONFIRM(
                 Text001,TRUE,
                 SalesInvHeader."No.")
            THEN BEGIN
              SalesInvHeader.SETRECFILTER;
              SalesInvHeader.PrintRecords(TRUE);
            END;

          IF SalesCrMemoHeader."No." <> '' THEN
            IF CONFIRM(
                 Text002,TRUE,
                 SalesCrMemoHeader."No.")
            THEN BEGIN
              SalesCrMemoHeader.SETRECFILTER;
              SalesCrMemoHeader.PrintRecords(TRUE);
            END;

          IF ReturnRcptHeader."No." <> '' THEN
            IF CONFIRM(
                 Text023,TRUE,
                 ReturnRcptHeader."No.")
            THEN BEGIN
              ReturnRcptHeader.SETRECFILTER;
              ReturnRcptHeader.PrintRecords(TRUE);
            END;

          IF SalesInvHeaderPrepmt."No." <> '' THEN
            IF CONFIRM(
                 Text055,TRUE,
                 SalesInvHeader."No.")
            THEN BEGIN
              SalesInvHeaderPrepmt.SETRECFILTER;
              SalesInvHeaderPrepmt.PrintRecords(TRUE);
            END;

          IF SalesCrMemoHeaderPrepmt."No." <> '' THEN
            IF CONFIRM(
                 Text054,TRUE,
                 SalesCrMemoHeaderPrepmt."No.")
            THEN BEGIN
              SalesCrMemoHeaderPrepmt.SETRECFILTER;
              SalesCrMemoHeaderPrepmt.PrintRecords(TRUE);
            END;
        END;


        {
        UserSetup.RESET;
        UserSetup.SETRANGE("User ID",USERID);
        IF UserSetup.FIND('-') THEN
        BEGIN
        "Responsibility Center":=UserSetup."Responsibility Centre";xxxxxxxx
        "Global Dimension 1 Code":=UserSetup."Global Dimension 1 Code";
        "Shortcut Dimension 2 Code":=UserSetup."Global Dimension 2 Code";
        }
        */
    //end;


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        InitInsert;
        InsertMode := TRUE;

        #4..7
          VALIDATE("Sell-to Contact No.",GetFilterContNo);

        "Doc. No. Occurrence" := ArchiveManagement.GetNextOccurrenceNo(DATABASE::"Sales Header","Document Type","No.");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..10
        //**Coretec
        "Assigned User ID" := USERID;

        SalesLine.RESET;
        SalesLine.SETRANGE("Document No.","No.");
        IF SalesLine.FINDFIRST THEN;

        "Posting Description" := COPYSTR(FORMAT("Document Type") + ' ' + "No."+' ['+SalesLine.Description+']',1,50);
        */
    //end;


    //Unsupported feature: Code Insertion on "OnModify".

    //trigger OnModify()
    //begin
        /*
        SalesLine.RESET;
        SalesLine.SETRANGE("Document No.","No.");
        IF SalesLine.FINDFIRST THEN;
        "Posting Description" := COPYSTR(FORMAT("Document Type") + ' ' + "No."+' ['+SalesLine.Description+']',1,50);
        */
    //end;


    //Unsupported feature: Code Modification on "InitRecord(PROCEDURE 10)".

    //procedure InitRecord();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        SalesSetup.GET;

        CASE "Document Type" OF
        #4..65

        "Posting Description" := FORMAT("Document Type") + ' ' + "No.";

        UpdateOutboundWhseHandlingTime;

        "Responsibility Center" := UserSetupMgt.GetRespCenter(0,"Responsibility Center");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..68
        Reserve := Reserve::Optional;

        IF InvtSetup.GET THEN
          VALIDATE("Outbound Whse. Handling Time",InvtSetup."Outbound Whse. Handling Time");

        "Responsibility Center" := UserSetupMgt.GetRespCenter(0,"Responsibility Center");
        */
    //end;


    //Unsupported feature: Code Modification on "RecreateSalesLines(PROCEDURE 4)".

    //procedure RecreateSalesLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF SalesLinesExist THEN BEGIN
          IF HideValidationDialog OR NOT GUIALLOWED THEN
            Confirmed := TRUE
        #4..63
                IF TempATOLink.AsmExistsForSalesLine(SalesLineTmp) THEN BEGIN
                  ATOLink := TempATOLink;
                  ATOLink.INSERT;
                  ATOLink.UpdateAsmFromSalesLineATOExist(SalesLine);
                  TempATOLink.DELETE;
                END;
              UNTIL SalesLineTmp.NEXT = 0;
        #71..81
              Text017,ChangedFieldName);
        END;
        SalesLine.BlockDynamicTracking(FALSE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..66
                  SalesLine.AutoAsmToOrder;
        #68..84
        */
    //end;


    //Unsupported feature: Code Modification on "UpdateSalesLines(PROCEDURE 15)".

    //procedure UpdateSalesLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF NOT SalesLinesExist THEN
          EXIT;

        #4..69
              FIELDCAPTION("Outbound Whse. Handling Time"):
                IF SalesLine."No." <> '' THEN
                  SalesLine.VALIDATE("Outbound Whse. Handling Time","Outbound Whse. Handling Time");
              SalesLine.FIELDCAPTION("Deferral Code"):
                IF SalesLine."No." <> '' THEN
                  SalesLine.VALIDATE("Deferral Code");
            END;
            SalesLineReserve.AssignForPlanning(SalesLine);
            SalesLine.MODIFY(TRUE);
          UNTIL SalesLine.NEXT = 0;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..72
        #76..79
        */
    //end;


    //Unsupported feature: Code Modification on "CreateInvtPutAwayPick(PROCEDURE 29)".

    //procedure CreateInvtPutAwayPick();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF "Document Type" = "Document Type"::Order THEN
          IF NOT IsApprovedForPosting THEN
            EXIT;
        TESTFIELD(Status,Status::Released);

        WhseRequest.RESET;
        #7..16
        END;
        WhseRequest.SETRANGE("Source No.","No.");
        REPORT.RUNMODAL(REPORT::"Create Invt Put-away/Pick/Mvmt",TRUE,FALSE,WhseRequest);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #4..19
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
        #4..14
            NewDimSetID := DimMgt.GetDeltaDimSetID(SalesLine."Dimension Set ID",NewParentDimSetID,OldParentDimSetID);
            IF SalesLine."Dimension Set ID" <> NewDimSetID THEN BEGIN
              SalesLine."Dimension Set ID" := NewDimSetID;

              IF NOT HideValidationDialog AND GUIALLOWED THEN
                VerifyShippedReceivedItemLineDimChange(ShippedReceivedItemLineDimChangeConfirmed);

              DimMgt.UpdateGlobalDimFromDimSetID(
                SalesLine."Dimension Set ID",SalesLine."Shortcut Dimension 1 Code",SalesLine."Shortcut Dimension 2 Code");
              SalesLine.MODIFY;
              ATOLink.UpdateAsmDimFromSalesLine(SalesLine);
            END;
          UNTIL SalesLine.NEXT = 0;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..17
        #22..27
        */
    //end;

    //Unsupported feature: Property Insertion (Local) on "IsApprovedForPosting(PROCEDURE 53)".



    //Unsupported feature: Code Modification on "IsApprovedForPosting(PROCEDURE 53)".

    //procedure IsApprovedForPosting();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF ApprovalsMgmt.PrePostApprovalCheckSales(Rec) THEN BEGIN
          IF PrepaymentMgt.TestSalesPrepayment(Rec) THEN
            ERROR(STRSUBSTNO(Text071,"Document Type","No."));
          IF "Document Type" = "Document Type"::Order THEN
            IF PrepaymentMgt.TestSalesPayment(Rec) THEN
              ERROR(STRSUBSTNO(Text072,"Document Type","No."));
          EXIT(TRUE);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..3
          IF PrepaymentMgt.TestSalesPayment(Rec) THEN
            ERROR(STRSUBSTNO(Text072,"Document Type","No."));
          EXIT(TRUE);
        END;
        */
    //end;


    //Unsupported feature: Code Modification on "CreateSalesLine(PROCEDURE 78)".

    //procedure CreateSalesLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        SalesLine.INIT;
        SalesLine."Line No." := SalesLine."Line No." + 10000;
        SalesLine.VALIDATE(Type,TempSalesLine.Type);
        #4..16
            SalesLine."Purch. Order Line No." := TempSalesLine."Purch. Order Line No.";
            SalesLine."Drop Shipment" := SalesLine."Purch. Order Line No." <> 0;
          END;
          SalesLine.VALIDATE("Shipment Date",TempSalesLine."Shipment Date");
        END;
        SalesLine.INSERT;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..19
        END;
        SalesLine.INSERT;
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "UpdateAllLineDim(PROCEDURE 34).ShippedReceivedItemLineDimChangeConfirmed(Variable 1004)".


    var
        Opp: Record Opportunity;
        TempOpportunityEntry: Record "Opportunity Entry" temporary;

    var
        Text000: label 'Do you want to print shipment %1?';
        Text001: label 'Do you want to print invoice %1?';
        Text002: label 'Do you want to print credit memo %1?';

    var
        Text023: label 'Do you want to print return receipt %1?';

    var
        Text043: label 'Wizard Aborted';

    var
        Text055: label 'Do you want to print prepayment invoice %1?';
        Text054: label 'Do you want to print prepayment credit memo %1?';

    var
        UserSetup: Record "User Setup";
}
