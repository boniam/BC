#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532317 pageextension70000189 extends "Item Tracking Lines" 
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on ""Reclass_SerialNoInfoCard"(Action 67)".


        //Unsupported feature: Property Modification (Name) on ""Reclass_LotNoInfoCard"(Action 68)".


        //Unsupported feature: Property Modification (Name) on ""Line_SerialNoInfoCard"(Action 73)".


        //Unsupported feature: Property Modification (Name) on ""Line_LotNoInfoCard"(Action 74)".

    }

    //Unsupported feature: Code Modification on "OnClosePage".

    //trigger OnClosePage()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF UpdateUndefinedQty THEN
          WriteToDatabase;
        IF FormRunMode = FormRunMode::"Drop Shipment" THEN
        #4..8
          END;
        IF FormRunMode = FormRunMode::Transfer THEN
          SynchronizeLinkedSources('');
        SynchronizeWarehouseItemTracking;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..11
        */
    //end;


    //Unsupported feature: Code Modification on "AddReservEntriesToTempRecSet(PROCEDURE 15)".

    //procedure AddReservEntriesToTempRecSet();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF ReservEntry.FINDSET THEN
          REPEAT
            IF Color = 0 THEN BEGIN
              TempReservEntry := ReservEntry;
              TempReservEntry.INSERT;
            END;
            IF ReservEntry.TrackingExists THEN BEGIN
              AddTracking := TRUE;
              IF (SecondSourceID = DATABASE::"Warehouse Shipment Line") AND
                 FromReservEntry.GET(ReservEntry."Entry No.",NOT ReservEntry.Positive)
              THEN
                AddTracking := (FromReservEntry."Source Type" = DATABASE::"Assembly Header") = IsAssembleToOrder;

              IF AddTracking THEN BEGIN
                TempTrackingSpecification.TRANSFERFIELDS(ReservEntry);
                // Ensure uniqueness of Entry No. by making it negative:
                TempTrackingSpecification."Entry No." *= -1;
                IF SwapSign THEN
                  TempTrackingSpecification."Quantity (Base)" *= -1;
                IF Color <> 0 THEN BEGIN
                  TempTrackingSpecification."Quantity Handled (Base)" :=
                    TempTrackingSpecification."Quantity (Base)";
                  TempTrackingSpecification."Quantity Invoiced (Base)" :=
                    TempTrackingSpecification."Quantity (Base)";
                  TempTrackingSpecification."Qty. to Handle (Base)" := 0;
                  TempTrackingSpecification."Qty. to Invoice (Base)" := 0;
                END;
                TempTrackingSpecification."Buffer Status" := Color;
                TempTrackingSpecification.INSERT;
              END;
            END;
          UNTIL ReservEntry.NEXT = 0;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..7
              TempTrackingSpecification.TRANSFERFIELDS(ReservEntry);
              // Ensure uniqueness of Entry No. by making it negative:
              TempTrackingSpecification."Entry No." *= -1;
              IF SwapSign THEN
                TempTrackingSpecification."Quantity (Base)" *= -1;
              IF Color <> 0 THEN BEGIN
                TempTrackingSpecification."Quantity Handled (Base)" :=
                  TempTrackingSpecification."Quantity (Base)";
                TempTrackingSpecification."Quantity Invoiced (Base)" :=
                  TempTrackingSpecification."Quantity (Base)";
                TempTrackingSpecification."Qty. to Handle (Base)" := 0;
                TempTrackingSpecification."Qty. to Invoice (Base)" := 0;
              END;
              TempTrackingSpecification."Buffer Status" := Color;
              TempTrackingSpecification.INSERT;
            END;
          UNTIL ReservEntry.NEXT = 0;
        */
    //end;


    //Unsupported feature: Code Modification on "SetQtyToHandleAndInvoice(PROCEDURE 7)".

    //procedure SetQtyToHandleAndInvoice();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF IsCorrection THEN
          EXIT;

        #4..31
        END;

        IF TrackingSpecification."Lot No." <> '' THEN
          FOR ReservEntry1."Reservation Status" := ReservEntry1."Reservation Status"::Reservation TO
              ReservEntry1."Reservation Status"::Prospect
          DO BEGIN
            ReservEntry1.SETRANGE("Reservation Status",ReservEntry1."Reservation Status");
        #39..67
              ReservEntry1."Qty. to Invoice (Base)" := TotalQtyToInvoice;
              ReservEntry1.MODIFY;
            END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..34
          FOR ReservEntry1."Reservation Status" := ReservEntry1."Reservation Status"::Tracking TO
        #36..70
        */
    //end;

    //Unsupported feature: Deletion (VariableCollection) on "AddReservEntriesToTempRecSet(PROCEDURE 15).FromReservEntry(Variable 1003)".


    //Unsupported feature: Deletion (VariableCollection) on "AddReservEntriesToTempRecSet(PROCEDURE 15).AddTracking(Variable 1005)".


    //Unsupported feature: Property Deletion (DelayedInsert).

}
