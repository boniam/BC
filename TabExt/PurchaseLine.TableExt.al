#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532043 tableextension70000013 extends "Purchase Line"
{

    //Unsupported feature: Property Insertion (PasteIsValid) on ""Purchase Line"(Table 39)".

    fields
    {
        modify("No.")
        {
            TableRelation = if (Type = const(" ")) "Standard Text"
            else if (Type = const("G/L Account"),
                                     "System-Created Entry" = const(false)) "G/L Account" where("Direct Posting" = const(true),
                                                                                               "Account Type" = const(Posting),
                                                                                               Blocked = const(false),
                                                                                               "Expense Code" = field("Expense Code"))
            else if (Type = const("G/L Account"),
                                                                                                        "System-Created Entry" = const(true)) "G/L Account"
            else if (Type = const(Item)) Item
            else if (Type = const("Fixed Asset")) "Fixed Asset"
            else if (Type = const("Charge (Item)")) "Item Charge";
        }
        modify("Location Code")
        {
            TableRelation = if (Type = filter(Item | "Fixed Asset" | "Charge (Item)")) Location where("Use As In-Transit" = const(false));
        }

        //Unsupported feature: Property Modification (Data type) on ""Description 2"(Field 12)".

        modify("Responsibility Center")
        {
            TableRelation = "Responsibility CenterBR";
        }

        //Unsupported feature: Code Modification on ""No."(Field 6).OnValidate".

        //trigger "(Field 6)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestStatusOpen;
        TESTFIELD("Qty. Rcd. Not Invoiced",0);
        TESTFIELD("Quantity Received",0);
        TESTFIELD("Receipt No.",'');

        TESTFIELD("Prepmt. Amt. Inv.",0);

        TestReturnFieldsZero;

        IF "Drop Shipment" THEN
          ERROR(
            Text001,
            FIELDCAPTION("No."),"Sales Order No.");

        IF "Special Order" THEN
          ERROR(
            Text001,
            FIELDCAPTION("No."),"Special Order Sales No.");

        IF "Prod. Order No." <> '' THEN
          ERROR(
            Text044,
            FIELDCAPTION(Type),FIELDCAPTION("Prod. Order No."),"Prod. Order No.");

        IF "No." <> xRec."No." THEN BEGIN
          IF (Quantity <> 0) AND ItemExists(xRec."No.") THEN BEGIN
            ReservePurchLine.VerifyChange(Rec,xRec);
            CALCFIELDS("Reserved Qty. (Base)");
            TESTFIELD("Reserved Qty. (Base)",0);
            IF Type = Type::Item THEN
              WhseValidateSourceLine.PurchaseLineVerifyChange(Rec,xRec);
          END;
          IF Type = Type::Item THEN
            DeleteItemChargeAssgnt("Document Type","Document No.","Line No.");
          IF Type = Type::"Charge (Item)" THEN
            DeleteChargeChargeAssgnt("Document Type","Document No.","Line No.");
        END;
        TempPurchLine := Rec;
        INIT;
        IF xRec."Line Amount" <> 0 THEN
          "Recalculate Invoice Disc." := TRUE;
        Type := TempPurchLine.Type;
        "No." := TempPurchLine."No.";
        IF "No." = '' THEN
          EXIT;
        IF Type <> Type::" " THEN BEGIN
          Quantity := TempPurchLine.Quantity;
          "Outstanding Qty. (Base)" := TempPurchLine."Outstanding Qty. (Base)";
        END;

        "System-Created Entry" := TempPurchLine."System-Created Entry";
        GetPurchHeader;
        PurchHeader.TESTFIELD("Buy-from Vendor No.");

        "Buy-from Vendor No." := PurchHeader."Buy-from Vendor No.";
        "Currency Code" := PurchHeader."Currency Code";
        "Expected Receipt Date" := PurchHeader."Expected Receipt Date";
        "Shortcut Dimension 1 Code" := PurchHeader."Shortcut Dimension 1 Code";
        "Shortcut Dimension 2 Code" := PurchHeader."Shortcut Dimension 2 Code";
        IF NOT IsServiceItem THEN
          "Location Code" := PurchHeader."Location Code";
        "Transaction Type" := PurchHeader."Transaction Type";
        "Transport Method" := PurchHeader."Transport Method";
        "Pay-to Vendor No." := PurchHeader."Pay-to Vendor No.";
        "Gen. Bus. Posting Group" := PurchHeader."Gen. Bus. Posting Group";
        "VAT Bus. Posting Group" := PurchHeader."VAT Bus. Posting Group";
        "Entry Point" := PurchHeader."Entry Point";
        Area := PurchHeader.Area;
        "Transaction Specification" := PurchHeader."Transaction Specification";
        "Tax Area Code" := PurchHeader."Tax Area Code";
        "Tax Liable" := PurchHeader."Tax Liable";
        IF NOT "System-Created Entry" AND ("Document Type" = "Document Type"::Order) AND (Type <> Type::" ") THEN
          "Prepayment %" := PurchHeader."Prepayment %";
        "Prepayment Tax Area Code" := PurchHeader."Tax Area Code";
        "Prepayment Tax Liable" := PurchHeader."Tax Liable";
        "Responsibility Center" := PurchHeader."Responsibility Center";

        "Requested Receipt Date" := PurchHeader."Requested Receipt Date";
        "Promised Receipt Date" := PurchHeader."Promised Receipt Date";
        "Inbound Whse. Handling Time" := PurchHeader."Inbound Whse. Handling Time";
        "Order Date" := PurchHeader."Order Date";
        UpdateLeadTimeFields;
        UpdateDates;

        CASE Type OF
          Type::" ":
            BEGIN
              StdTxt.GET("No.");
              Description := StdTxt.Description;
              "Allow Item Charge Assignment" := FALSE;
            END;
          Type::"G/L Account":
            BEGIN
              GLAcc.GET("No.");
              GLAcc.CheckGLAcc;
              IF NOT "System-Created Entry" THEN
                GLAcc.TESTFIELD("Direct Posting",TRUE);
              Description := GLAcc.Name;
              "Gen. Prod. Posting Group" := GLAcc."Gen. Prod. Posting Group";
              "VAT Prod. Posting Group" := GLAcc."VAT Prod. Posting Group";
              "Tax Group Code" := GLAcc."Tax Group Code";
              "Allow Invoice Disc." := FALSE;
              "Allow Item Charge Assignment" := FALSE;
              InitDeferralCode;
            END;
          Type::Item:
            BEGIN
              GetItem;
              GetGLSetup;
              Item.TESTFIELD(Blocked,FALSE);
              Item.TESTFIELD("Gen. Prod. Posting Group");
              IF Item.Type = Item.Type::Inventory THEN BEGIN
                Item.TESTFIELD("Inventory Posting Group");
                "Posting Group" := Item."Inventory Posting Group";
              END;
              Description := Item.Description;
              "Description 2" := Item."Description 2";
              "Unit Price (LCY)" := Item."Unit Price";
              "Units per Parcel" := Item."Units per Parcel";
              "Indirect Cost %" := Item."Indirect Cost %";
              "Overhead Rate" := Item."Overhead Rate";
              "Allow Invoice Disc." := Item."Allow Invoice Disc.";
              "Gen. Prod. Posting Group" := Item."Gen. Prod. Posting Group";
              "VAT Prod. Posting Group" := Item."VAT Prod. Posting Group";
              "Tax Group Code" := Item."Tax Group Code";
              Nonstock := Item."Created From Nonstock Item";
              "Item Category Code" := Item."Item Category Code";
              "Product Group Code" := Item."Product Group Code";
              "Allow Item Charge Assignment" := TRUE;
              PrepmtMgt.SetPurchPrepaymentPct(Rec,PurchHeader."Posting Date");

              IF Item."Price Includes VAT" THEN BEGIN
                IF NOT VATPostingSetup.GET(
                     Item."VAT Bus. Posting Gr. (Price)",Item."VAT Prod. Posting Group")
                THEN
                  VATPostingSetup.INIT;
                CASE VATPostingSetup."VAT Calculation Type" OF
                  VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT":
                    VATPostingSetup."VAT %" := 0;
                  VATPostingSetup."VAT Calculation Type"::"Sales Tax":
                    ERROR(
                      Text002,
                      VATPostingSetup.FIELDCAPTION("VAT Calculation Type"),
                      VATPostingSetup."VAT Calculation Type");
                END;
                "Unit Price (LCY)" :=
                  ROUND("Unit Price (LCY)" / (1 + VATPostingSetup."VAT %" / 100),
                    GLSetup."Unit-Amount Rounding Precision");
              END;

              IF PurchHeader."Language Code" <> '' THEN
                GetItemTranslation;

              "Unit of Measure Code" := Item."Purch. Unit of Measure";
              InitDeferralCode;
            END;
          Type::"3":
            ERROR(Text003);
          Type::"Fixed Asset":
            BEGIN
              FA.GET("No.");
              FA.TESTFIELD(Inactive,FALSE);
              FA.TESTFIELD(Blocked,FALSE);
              GetFAPostingGroup;
              Description := FA.Description;
              "Description 2" := FA."Description 2";
              "Allow Invoice Disc." := FALSE;
              "Allow Item Charge Assignment" := FALSE;
            END;
          Type::"Charge (Item)":
            BEGIN
              ItemCharge.GET("No.");
              Description := ItemCharge.Description;
              "Gen. Prod. Posting Group" := ItemCharge."Gen. Prod. Posting Group";
              "VAT Prod. Posting Group" := ItemCharge."VAT Prod. Posting Group";
              "Tax Group Code" := ItemCharge."Tax Group Code";
              "Allow Invoice Disc." := FALSE;
              "Allow Item Charge Assignment" := FALSE;
              "Indirect Cost %" := 0;
              "Overhead Rate" := 0;
            END;
        END;

        IF NOT (Type IN [Type::" ",Type::"Fixed Asset"]) THEN
          VALIDATE("VAT Prod. Posting Group");

        UpdatePrepmtSetupFields;

        IF Type <> Type::" " THEN BEGIN
          Quantity := xRec.Quantity;
          VALIDATE("Unit of Measure Code");
          IF Quantity <> 0 THEN BEGIN
            InitOutstanding;
            IF "Document Type" IN ["Document Type"::"Return Order","Document Type"::"Credit Memo"] THEN
              InitQtyToShip
            ELSE
              InitQtyToReceive;
          END;
          UpdateWithWarehouseReceive;
          UpdateDirectUnitCost(FIELDNO("No."));
          IF xRec."Job No." <> '' THEN
            VALIDATE("Job No.",xRec."Job No.");
          "Job Line Type" := xRec."Job Line Type";
          IF xRec."Job Task No." <> '' THEN BEGIN
            VALIDATE("Job Task No.",xRec."Job Task No.");
            IF "No." = xRec."No." THEN
              VALIDATE("Job Planning Line No.",xRec."Job Planning Line No.");
          END;
        END;

        IF NOT ISTEMPORARY THEN
          CreateDim(
            DimMgt.TypeToTableID3(Type),"No.",
            DATABASE::Job,"Job No.",
            DATABASE::"Responsibility Center","Responsibility Center",
            DATABASE::"Work Center","Work Center No.");

        PurchHeader.GET("Document Type","Document No.");
        UpdateItemReference;

        GetDefaultBin;

        IF JobTaskIsSet THEN BEGIN
          CreateTempJobJnlLine(TRUE);
          UpdateJobPrices;
        END
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        TestStatusOpen;

        //Comment if Expense codes are not applicable
        IF (Type=Type::"G/L Account") AND ("Expense Code"='') THEN
           ERROR('Expense Code Must be specified for Type [G/L ACCOUNT]');
        //End of Expense codes
        #2..43
        //Add Expense code
        "Expense Code":=TempPurchLine."Expense Code";
        #44..168
              // Added for to set FA posting to blank
              "FA Posting Type" := "FA Posting Type"::" ";
              //Ended  for  setting FA posting to blank
               FASetup.GET;
               //Check whether Asset has been disposed
                FADeprBook.GET("No.",FASetup."Default Depr. Book");
                WITH FADeprBook DO BEGIN
                 IF "Disposal Date" > 0D THEN
                      ERROR('Asset No. %1 is already disposed you cannot transact with it',"No.");
                END;
                //End Check whether disposed
        #169..210
        CreateDim(
          DimMgt.TypeToTableID3(Type),"No.",
          DATABASE::Job,"Job No.",
          DATABASE::"Responsibility Center","Responsibility Center",
          DATABASE::"Work Center","Work Center No.");

        PurchHeader.GET("Document Type","Document No.");
        UpdateItemCrossRef;
        #220..226
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "Quantity(Field 15).OnValidate".

        //trigger (Variable: PurchRcptLine)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "Quantity(Field 15).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestStatusOpen;

        IF "Drop Shipment" AND ("Document Type" <> "Document Type"::Invoice) THEN
        #4..80
        END;

        CheckWMS;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..83

        //Ensure when dealing with Invoices copied from receipt lines user cannot change the Quantity to a higher figure
        IF "Document Type"="Document Type"::Invoice THEN BEGIN
          IF ("Receipt No."<>'') AND ("Receipt Line No."<>0) THEN BEGIN
            PurchRcptLine.RESET;
            PurchRcptLine.SETRANGE(PurchRcptLine."Document No.","Receipt No.");
            PurchRcptLine.SETRANGE(PurchRcptLine."Line No.","Receipt Line No.");
            IF PurchRcptLine.FIND('-') THEN BEGIN
               IF Quantity>PurchRcptLine."Qty. Rcd. Not Invoiced" THEN
                  ERROR(Text100,Quantity,PurchRcptLine."Qty. Rcd. Not Invoiced","Receipt No.");
            END;
          END;
        END;
        //End;
        "Qty UnOrdered" := Quantity;
        */
        //end;


        //Unsupported feature: Code Modification on ""Blanket Order Line No."(Field 98).OnValidate".

        //trigger "(Field 98)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TESTFIELD("Quantity Received",0);
        IF "Blanket Order Line No." <> 0 THEN BEGIN
          PurchLine2.GET("Document Type"::"Blanket Order","Blanket Order No.","Blanket Order Line No.");
          PurchLine2.TESTFIELD(Type,Type);
          PurchLine2.TESTFIELD("No.","No.");
          PurchLine2.TESTFIELD("Pay-to Vendor No.","Pay-to Vendor No.");
          PurchLine2.TESTFIELD("Buy-from Vendor No.","Buy-from Vendor No.");
          VALIDATE("Variant Code",PurchLine2."Variant Code");
          VALIDATE("Location Code",PurchLine2."Location Code");
          VALIDATE("Unit of Measure Code",PurchLine2."Unit of Measure Code");
          VALIDATE("Direct Unit Cost",PurchLine2."Direct Unit Cost");
          VALIDATE("Line Discount %",PurchLine2."Line Discount %");
        END;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
        #9..13
        */
        //end;


        //Unsupported feature: Code Modification on ""Job Task No."(Field 1001).OnValidate".

        //trigger "(Field 1001)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TESTFIELD("Receipt No.",'');

        IF "Job Task No." <> xRec."Job Task No." THEN BEGIN
        #4..9
          CLEAR(JobJnlLine);
          "Job Line Type" := "Job Line Type"::" ";
          UpdateJobPrices;
          CreateDim(
            DimMgt.TypeToTableID3(Type),"No.",
            DATABASE::Job,"Job No.",
            DATABASE::"Responsibility Center","Responsibility Center",
            DATABASE::"Work Center","Work Center No.");
          EXIT;
        END;

        #21..23
          UpdateJobPrices;
        END;
        UpdateDimensionsFromJobTask;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12
        #18..26
        */
        //end;


        //Unsupported feature: Code Modification on ""Variant Code"(Field 5402).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        IF "Variant Code" <> '' THEN
          TESTFIELD(Type,Type::Item);
        TestStatusOpen;
        #4..26
        UpdateLeadTimeFields;
        UpdateDates;
        GetDefaultBin;
        UpdateItemReference;

        IF JobTaskIsSet THEN BEGIN
          CreateTempJobJnlLine(TRUE);
          UpdateJobPrices;
        END;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..29
        UpdateItemCrossRef;
        #31..35
        */
        //end;


        //Unsupported feature: Code Modification on ""Unit of Measure Code"(Field 5407).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestStatusOpen;
        TESTFIELD("Quantity Received",0);
        TESTFIELD("Qty. Received (Base)",0);
        TESTFIELD("Qty. Rcd. Not Invoiced",0);
        TESTFIELD("Return Qty. Shipped",0);
        TESTFIELD("Return Qty. Shipped (Base)",0);
        IF "Unit of Measure Code" <> xRec."Unit of Measure Code" THEN BEGIN
          TESTFIELD("Receipt No.",'');
          TESTFIELD("Return Shipment No.",'');
        #10..27
              "Unit of Measure" := UnitOfMeasureTranslation.Description;
          END;
        END;
        UpdateItemReference;
        IF "Prod. Order No." = '' THEN BEGIN
          IF (Type = Type::Item) AND ("No." <> '') THEN BEGIN
            GetItem;
        #35..45
          "Qty. per Unit of Measure" := 0;

        VALIDATE(Quantity);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        #7..30
        DistIntegration.EnterPurchaseItemCrossRef(Rec);
        #32..48
        */
        //end;
        field(50000; Committed; Boolean)
        {
        }
        field(50004; "Expense Code"; Code[10])
        {
            TableRelation = if (Type = const("G/L Account")) "Expense Code";

            trigger OnValidate()
            begin
                //TestStatusOpen;
                Rec.TestField(Rec.Type, Rec.Type::"G/L Account");
                //Orders lines from Grants cannot be modified
                Rec.TestField(Rec."Grant No", '');
                //Cannot modify Committed Entries
                Rec.TestField(Rec.Committed, false);
            end;
        }
        //TODO field(50006;"Order No.";Code[20])
        // {
        // }
        field(39005600; "Grant No"; Code[20])
        {
        }
        field(39005601; "Job Contract Entry No."; Integer)
        {
            Caption = 'Job Contract Entry No.';
            Editable = false;

            trigger OnValidate()
            var
                JobPlanningLine: Record "Staff Advanc Surrender Details";
            begin
                /*JobPlanningLine.SETCURRENTKEY("Job Contract Entry No.");
                JobPlanningLine.SETRANGE("Job Contract Entry No.","Job Contract Entry No.");
                JobPlanningLine.FINDFIRST;
                CreateDim(
                  DimMgt.TypeToTableID3(Type),"No.",
                  DATABASE::Table167,JobPlanningLine."Job No.",
                    DATABASE::"Responsibility Center","Responsibility Center");
                */

            end;
        }
        field(39005602; "Grant Task Line No"; Code[20])
        {
        }
        field(39005605; "Requisition No"; Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                //"Manual Requisition No":="Requisition No";
            end;
        }
        field(39005606; "RFQ Remarks"; Text[50])
        {
        }
        field(39005607; "Requisition Line No."; Integer)
        {
        }
        field(39005608; "Qty Ordered"; Decimal)
        {
        }
        field(39005609; "Qty UnOrdered"; Decimal)
        {
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TestStatusOpen;
    IF NOT StatusCheckSuspended AND (PurchHeader.Status = PurchHeader.Status::Released) AND
       (Type IN [Type::"G/L Account",Type::"Charge (Item)"])
    THEN
    #5..77
      PurchCommentLine.DELETEALL;

    IF ("Line No." <> 0) AND ("Attached to Line No." = 0) THEN BEGIN
      PurchLine2.COPY(Rec);
      IF PurchLine2.FIND('<>') THEN BEGIN
        PurchLine2.VALIDATE("Recalculate Invoice Disc.",TRUE);
        PurchLine2.MODIFY;
      END;
    #86..88
      DeferralUtilities.DeferralCodeOnDelete(
        DeferralUtilities.GetPurchDeferralDocType,'','',
        "Document Type","Document No.","Line No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    TestStatusOpen;

    //Cannot modify Committed Entries
    TESTFIELD(Committed,FALSE);
    PurchHeader.TESTFIELD(Cancelled,FALSE);

    #2..80
      PurchLine2.RESET;
      PurchLine2.SETRANGE("Document Type","Document Type");
      PurchLine2.SETRANGE("Document No.","Document No.");
      PurchLine2.SETFILTER("Line No.",'<>%1',"Line No.");
      IF PurchLine2.FINDFIRST THEN BEGIN
    #83..91
    */
    //end;


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TestStatusOpen;
    IF Quantity <> 0 THEN
      ReservePurchLine.VerifyQuantity(Rec,xRec);

    LOCKTABLE;
    PurchHeader."No." := '';
    IF ("Deferral Code" <> '') AND (GetDeferralAmount <> 0) THEN
      UpdateDeferralAmounts;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
    //Validate to ensure dimension 1 and 2 not blank
    GetPurchHeader;
    PurchHeader.TESTFIELD("Shortcut Dimension 1 Code");
    PurchHeader.TESTFIELD("Shortcut Dimension 2 Code");
    PurchHeader.TESTFIELD("Responsibility Center");
    PurchHeader.TESTFIELD(Cancelled,FALSE);
    //End Validate

    #5..8
    */
    //end;


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF ("Document Type" = "Document Type"::"Blanket Order") AND
       ((Type <> xRec.Type) OR ("No." <> xRec."No."))
    THEN BEGIN
    #4..13

    IF ((Quantity <> 0) OR (xRec.Quantity <> 0)) AND ItemExists(xRec."No.") THEN
      ReservePurchLine.VerifyChange(Rec,xRec);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..16

    //Cannot modify Committed Entries
      TESTFIELD(Committed,FALSE);
      PurchHeader.TESTFIELD(Cancelled,FALSE);
    */
    //end;


    //Unsupported feature: Code Modification on "UpdateDirectUnitCost(PROCEDURE 2)".

    //procedure UpdateDirectUnitCost();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF (CurrFieldNo <> 0) AND ("Prod. Order No." <> '') THEN
      UpdateAmounts;

    #4..12
      VALIDATE("Direct Unit Cost");

      IF CalledByFieldNo IN [FIELDNO("No."),FIELDNO("Variant Code"),FIELDNO("Location Code")] THEN
        UpdateItemReference;
    END;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..15
        SetVendorItemNo;
    END;
    */
    //end;

    //Unsupported feature: Property Insertion (Local) on "UpdatePrepmtSetupFields(PROCEDURE 102)".



    //Unsupported feature: Code Modification on "GetFAPostingGroup(PROCEDURE 10)".

    //procedure GetFAPostingGroup();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF (Type <> Type::"Fixed Asset") OR ("No." = '') THEN
      EXIT;
    IF "Depreciation Book Code" = '' THEN BEGIN
    #4..20
      LocalGLAcc.GET(FAPostingGr."Maintenance Expense Account");
    END;
    LocalGLAcc.CheckGLAcc;
    LocalGLAcc.TESTFIELD("Gen. Prod. Posting Group");
    "Posting Group" := FADeprBook."FA Posting Group";
    "Gen. Prod. Posting Group" := LocalGLAcc."Gen. Prod. Posting Group";
    "Tax Group Code" := LocalGLAcc."Tax Group Code";
    VALIDATE("VAT Prod. Posting Group",LocalGLAcc."VAT Prod. Posting Group");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..23
    //LocalGLAcc.TESTFIELD("Gen. Prod. Posting Group");
    #25..28
    */
    //end;


    //Unsupported feature: Code Modification on "ValidateShortcutDimCode(PROCEDURE 29)".

    //procedure ValidateShortcutDimCode();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
    VerifyItemLineDim;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
    */
    //end;


    //Unsupported feature: Code Modification on "UpdateItemChargeAssgnt(PROCEDURE 5807)".

    //procedure UpdateItemChargeAssgnt();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CALCFIELDS("Qty. Assigned","Qty. to Assign");
    IF ABS("Quantity Invoiced") > ABS(("Qty. Assigned" + "Qty. to Assign")) THEN
      ERROR(Text032,FIELDCAPTION("Quantity Invoiced"),FIELDCAPTION("Qty. Assigned"),FIELDCAPTION("Qty. to Assign"));
    #4..38
            ItemChargeAssgntPurch."Unit Cost" :=
              ROUND(("Line Amount" - "Inv. Discount Amount") / Quantity / ShareOfVAT,
                Currency."Unit-Amount Rounding Precision");
        IF TotalQtyToAssign <> 0 THEN BEGIN
          ItemChargeAssgntPurch."Amount to Assign" :=
            ROUND(ItemChargeAssgntPurch."Qty. to Assign" / TotalQtyToAssign * TotalAmtToAssign,
              Currency."Amount Rounding Precision");
    #46..49
      UNTIL ItemChargeAssgntPurch.NEXT = 0;
      CALCFIELDS("Qty. to Assign");
    END;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..41
        IF TotalQtyToAssign > 0 THEN BEGIN
    #43..52
    */
    //end;


    //Unsupported feature: Code Modification on "VerifyItemLineDim(PROCEDURE 73)".

    //procedure VerifyItemLineDim();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF IsReceivedShippedItemDimChanged THEN
      ConfirmReceivedShippedItemDimChange;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    IF ("Dimension Set ID" <> xRec."Dimension Set ID") AND (Type = Type::Item) THEN
      IF ("Qty. Rcd. Not Invoiced" <> 0) OR ("Return Qty. Shipped Not Invd." <> 0) THEN
        IF NOT CONFIRM(Text049,TRUE,TABLECAPTION) THEN
          ERROR(Text050);
    */
    //end;


    //Unsupported feature: Code Modification on "UpdateDimensionsFromJobTask(PROCEDURE 60)".

    //procedure UpdateDimensionsFromJobTask();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    DimSetArrID[1] := "Dimension Set ID";
    DimSetArrID[2] := DimMgt.CreateDimSetFromJobTaskDim("Job No.","Job Task No.",DimValue1,DimValue2);
    "Dimension Set ID" := DimMgt.GetCombinedDimensionSetID(DimSetArrID,DimValue1,DimValue2);
    "Shortcut Dimension 1 Code" := DimValue1;
    "Shortcut Dimension 2 Code" := DimValue2;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    */
    //end;


    //Unsupported feature: Code Modification on "UpdateICPartner(PROCEDURE 81)".

    //procedure UpdateICPartner();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IF PurchHeader."Send IC Document" AND
       (PurchHeader."IC Direction" = PurchHeader."IC Direction"::Outgoing)
    THEN
    #4..20
              ICPartner."Outbound Purch. Item No. Type"::"Internal No.",
              ICPartner."Outbound Purch. Item No. Type"::"Cross Reference":
                BEGIN
                  IF ICPartner."Outbound Purch. Item No. Type" = ICPartner."Outbound Purch. Item No. Type"::"Internal No." THEN
                    VALIDATE("IC Partner Ref. Type","IC Partner Ref. Type"::Item)
                  ELSE
                    VALIDATE("IC Partner Ref. Type","IC Partner Ref. Type"::"Cross Reference");
                  ItemCrossReference.SETRANGE("Cross-Reference Type",ItemCrossReference."Cross-Reference Type"::Vendor);
                  ItemCrossReference.SETRANGE("Cross-Reference Type No.","Buy-from Vendor No.");
                  ItemCrossReference.SETRANGE("Item No.","No.");
                  ItemCrossReference.SETRANGE("Variant Code","Variant Code");
                  ItemCrossReference.SETRANGE("Unit of Measure","Unit of Measure Code");
                  IF ItemCrossReference.FINDFIRST THEN
                    "IC Partner Reference" := ItemCrossReference."Cross-Reference No."
                  ELSE
                    "IC Partner Reference" := "No.";
                END;
              ICPartner."Outbound Purch. Item No. Type"::"Vendor Item No.":
                BEGIN
    #40..47
            "IC Partner Reference" := '';
          END;
      END;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..23
    #28..32
                  IF ItemCrossReference.FINDFIRST THEN BEGIN
                    VALIDATE("IC Partner Ref. Type","IC Partner Ref. Type"::"Cross Reference");
                    "IC Partner Reference" := ItemCrossReference."Cross-Reference No.";
                  END ELSE BEGIN
                    "IC Partner Ref. Type" := "IC Partner Ref. Type"::Item;
                    "IC Partner Reference" := "No.";
                  END;
    #37..50
    */
    //end;


    //Unsupported feature: Code Modification on "CalcTotalAmtToAssign(PROCEDURE 84)".

    //procedure CalcTotalAmtToAssign();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TotalAmtToAssign := ("Line Amount" - "Inv. Discount Amount") * TotalQtyToAssign / Quantity;

    IF PurchHeader."Prices Including VAT" THEN
      TotalAmtToAssign := TotalAmtToAssign / (1 + "VAT %" / 100) - "VAT Difference";

    TotalAmtToAssign := ROUND(TotalAmtToAssign,Currency."Amount Rounding Precision");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
      TotalAmtToAssign := TotalAmtToAssign / (1 + "VAT %" / 100);

    TotalAmtToAssign := ROUND(TotalAmtToAssign,Currency."Amount Rounding Precision");
    */
    //end;

    var
        PurchRcptLine: Record "Purch. Rcpt. Line";
        Text100: label 'The quantity (%1) you are entering is greater than the Qty. Received not Invoiced (%2) in Receipt No (%3)';
}
