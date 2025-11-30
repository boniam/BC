#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532104 tableextension70000074 extends "Transfer Header" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Transfer-from County"(Field 9)".


        //Unsupported feature: Property Modification (Data type) on ""Transfer-to County"(Field 18)".


        //Unsupported feature: Property Modification (CalcFormula) on ""Completely Shipped"(Field 5752)".


        //Unsupported feature: Property Modification (CalcFormula) on ""Completely Received"(Field 5753)".


        //Unsupported feature: Property Insertion (Editable) on ""Assigned User ID"(Field 9000)".

    }

    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        GetInventorySetup;
        IF "No." = '' THEN BEGIN
          TestNoSeries;
          NoSeriesMgt.InitSeries(GetNoSeriesCode,xRec."No. Series","Posting Date","No.","No. Series");
        END;
        InitRecord;
        VALIDATE("Shipment Date",WORKDATE);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..7
        //**Coretec
        "Assigned User ID" := USERID;
        */
    //end;


    //Unsupported feature: Code Modification on "ValidateShortcutDimCode(PROCEDURE 19)".

    //procedure ValidateShortcutDimCode();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        OldDimSetID := "Dimension Set ID";
        DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");

        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF TransferLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..5
          IF SalesLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
        */
    //end;


    //Unsupported feature: Code Modification on "UpdateTransLines(PROCEDURE 15)".

    //procedure UpdateTransLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TransLine.SETRANGE("Document No.","No.");
        TransLine.SETFILTER("Item No.",'<>%1','');
        IF TransLine.FINDSET THEN BEGIN
          TransLine.LOCKTABLE;
          REPEAT
        #6..26
              FIELDNO("Shipping Agent Code"):
                BEGIN
                  TransLine.VALIDATE("Shipping Agent Code","Shipping Agent Code");
                  TransLine.BlockDynamicTracking(TRUE);
                  TransLine.VALIDATE("Shipping Agent Service Code","Shipping Agent Service Code");
                  TransLine.VALIDATE("Shipment Date","Shipment Date");
                  TransLine.VALIDATE("Receipt Date","Receipt Date");
                  TransLine.VALIDATE("Shipping Time","Shipping Time");
                  TransLine.BlockDynamicTracking(FALSE);
                  TransLine.DateConflictCheck;
                END;
              FIELDNO("Shipping Agent Service Code"):
                BEGIN
                  TransLine.BlockDynamicTracking(TRUE);
                  TransLine.VALIDATE("Shipping Agent Service Code","Shipping Agent Service Code");
                  TransLine.VALIDATE("Shipment Date","Shipment Date");
                  TransLine.VALIDATE("Receipt Date","Receipt Date");
                  TransLine.VALIDATE("Shipping Time","Shipping Time");
                  TransLine.BlockDynamicTracking(FALSE);
                  TransLine.DateConflictCheck;
                END;
              FIELDNO("Shipment Date"):
                BEGIN
                  TransLine.BlockDynamicTracking(TRUE);
                  TransLine.VALIDATE("Shipment Date","Shipment Date");
                  TransLine.VALIDATE("Receipt Date","Receipt Date");
                  TransLine.VALIDATE("Shipping Time","Shipping Time");
                  TransLine.BlockDynamicTracking(FALSE);
                  TransLine.DateConflictCheck;
                END;
              FIELDNO("Receipt Date"),FIELDNO("Shipping Time"):
                BEGIN
                  TransLine.BlockDynamicTracking(TRUE);
                  TransLine.VALIDATE("Shipping Time","Shipping Time");
                  TransLine.VALIDATE("Receipt Date","Receipt Date");
                  TransLine.BlockDynamicTracking(FALSE);
                  TransLine.DateConflictCheck;
                END;
              FIELDNO("Outbound Whse. Handling Time"):
                TransLine.VALIDATE("Outbound Whse. Handling Time","Outbound Whse. Handling Time");
        #67..71
            TransLine.MODIFY(TRUE);
          UNTIL TransLine.NEXT = 0;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        IF GUIALLOWED THEN
          CASE FieldRef OF
            FIELDNO("Shipping Agent Code"),
            FIELDNO("Shipping Agent Service Code"),
            FIELDNO("Shipment Date"),
            FIELDNO("Receipt Date"),
            FIELDNO("Shipping Time"),
            FIELDNO("Outbound Whse. Handling Time"),
            FIELDNO("Inbound Whse. Handling Time"):
              ConfirmResvDateConflict;
          END;

        TransLine.SETRANGE("Document No.","No.");
        #3..29
        #31..34
        #37..39
        #41..44
        #47..49
        #51..53
        #56..58
                  TransLine.VALIDATE("Shipping Time","Shipping Time");
                  TransLine.VALIDATE("Receipt Date","Receipt Date");
        #64..74
        */
    //end;


    //Unsupported feature: Code Modification on "ShowDocDim(PROCEDURE 3)".

    //procedure ShowDocDim();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet2(
            "Dimension Set ID",STRSUBSTNO('%1 %2',TABLECAPTION,"No."),
            "Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");

        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          IF TransferLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..8
          IF SalesLinesExist THEN
            UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
        */
    //end;

    //Unsupported feature: Property Modification (Name) on "TransferLinesExist(PROCEDURE 5)".



    //Unsupported feature: Code Modification on "UpdateAllLineDim(PROCEDURE 34)".

    //procedure UpdateAllLineDim();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        // Update all lines with changed dimensions.

        IF NewParentDimSetID = OldParentDimSetID THEN
        #4..12
            NewDimSetID := DimMgt.GetDeltaDimSetID(TransLine."Dimension Set ID",NewParentDimSetID,OldParentDimSetID);
            IF TransLine."Dimension Set ID" <> NewDimSetID THEN BEGIN
              TransLine."Dimension Set ID" := NewDimSetID;

              VerifyShippedLineDimChange(ShippedLineDimChangeConfirmed);

              DimMgt.UpdateGlobalDimFromDimSetID(
                TransLine."Dimension Set ID",TransLine."Shortcut Dimension 1 Code",TransLine."Shortcut Dimension 2 Code");
              TransLine.MODIFY;
            END;
          UNTIL TransLine.NEXT = 0;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..15
        #19..23
        */
    //end;

    local procedure ConfirmResvDateConflict()
    var
        ResvEngMgt: Codeunit "Reservation Engine Mgt.";
    begin
        if ResvEngMgt.ResvExistsForTransHeader(Rec) then
          if not Confirm(Text005 + Text006,false) then
            Error('');
    end;

    //Unsupported feature: Deletion (VariableCollection) on "UpdateAllLineDim(PROCEDURE 34).ShippedLineDimChangeConfirmed(Variable 1003)".


    var
        Text005: label 'Reservations exist for this order. These reservations will be canceled if a date conflict is caused by this change.\\';
        Text006: label 'Do you want to continue?';
}
