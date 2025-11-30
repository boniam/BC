#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532318 pageextension70000190 extends "Whse. Item Tracking Lines"
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on ""Reclass_SerialNoInfoCard"(Action 37)".


        //Unsupported feature: Property Modification (Name) on ""Reclass_LotNoInfoCard"(Action 42)".


        //Unsupported feature: Property Modification (Name) on ""Line_SerialNoInfoCard"(Action 21)".


        //Unsupported feature: Property Modification (Name) on ""Line_LotNoInforCard"(Action 33)".

    }

    //Unsupported feature: Variable Insertion (Variable: Controls) (VariableCollection) on "SetSource(PROCEDURE 3)".


    //Unsupported feature: Code Modification on "SetSource(PROCEDURE 3)".

    //procedure SetSource();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    FormUpdated := FALSE;
    FormSourceType := SourceType;
    WhseWorksheetLine := WhseWrkshLine;
    GetItem(WhseWorksheetLine."Item No.");
    ItemTrackingMgt.CheckWhseItemTrkgSetup(
      WhseWorksheetLine."Item No.",WhseSNRequired,WhseLNRequired,TRUE);

    SetControlsAsHandle;
    Reclass := IsReclass(FormSourceType,WhseWorksheetLine."Worksheet Template Name");
    SetControlsAsReclass;

    SetFilters(Rec,FormSourceType);
    ItemTrackingMgt.UpdateQuantities(
      WhseWorksheetLine,TotalWhseItemTrackingLine,SourceQuantityArray,UndefinedQtyArray,FormSourceType);
    UpdateColorOfQty;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..7
    IF SourceType = DATABASE::"Warehouse Journal Line" THEN
      SetControls(Controls::Handle,FALSE)
    ELSE
      SetControls(Controls::Handle,TRUE);

    Reclass := IsReclass(SourceType,WhseWorksheetLine."Worksheet Template Name");
    SetControls(Controls::Reclass,Reclass);

    SetFilters(Rec,FormSourceType);
    SourceQuantityArray[1] := ABS(WhseWorksheetLine."Qty. (Base)");
    SourceQuantityArray[2] := ABS(WhseWorksheetLine."Qty. to Handle (Base)");
    CalculateSums;
    */
    //end;


    //Unsupported feature: Code Modification on "CalculateSums(PROCEDURE 2)".

    //procedure CalculateSums();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    ItemTrackingMgt.CalculateSums(
      WhseWorksheetLine,TotalWhseItemTrackingLine,
      SourceQuantityArray,UndefinedQtyArray,FormSourceType);
    UpdateColorOfQty;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    WITH TotalWhseItemTrackingLine DO BEGIN
      SETCURRENTKEY(
        "Source ID","Source Type","Source Subtype","Source Batch Name",
        "Source Prod. Order Line","Source Ref. No.");
      SETRANGE("Source Type",FormSourceType);
      SETRANGE("Location Code",WhseWorksheetLine."Location Code");

      CASE FormSourceType OF
        DATABASE::"Posted Whse. Receipt Line",
        DATABASE::"Warehouse Shipment Line",
        DATABASE::"Whse. Internal Put-away Line",
        DATABASE::"Whse. Internal Pick Line",
        DATABASE::"Assembly Line",
        DATABASE::"Internal Movement Line":
          BEGIN
            SETRANGE("Source ID",WhseWorksheetLine."Whse. Document No.");
            SETRANGE("Source Ref. No.",WhseWorksheetLine."Whse. Document Line No.");
          END;
        DATABASE::"Prod. Order Component":
          BEGIN
            SETRANGE("Source Subtype",WhseWorksheetLine."Source Subtype");
            SETRANGE("Source ID",WhseWorksheetLine."Source No.");
            SETRANGE("Source Prod. Order Line",WhseWorksheetLine."Source Line No.");
            SETRANGE("Source Ref. No.",WhseWorksheetLine."Source Subline No.");
          END;
        DATABASE::"Whse. Worksheet Line",
        DATABASE::"Warehouse Journal Line":
          BEGIN
            SETRANGE("Source Batch Name",WhseWorksheetLine."Worksheet Template Name");
            SETRANGE("Source ID",WhseWorksheetLine.Name);
            SETRANGE("Source Ref. No.",WhseWorksheetLine."Line No.");
          END;
      END;
      CALCSUMS("Quantity (Base)","Qty. to Handle (Base)");
    END;

    UpdateUndefinedQty;
    */
    //end;

    //Unsupported feature: ReturnValue Insertion (ReturnValue: QtyIsValid) (ReturnValueCollection) on "UpdateUndefinedQty(PROCEDURE 5)".



    //Unsupported feature: Code Modification on "UpdateUndefinedQty(PROCEDURE 5)".

    //procedure UpdateUndefinedQty();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    QtyIsValid := ItemTrackingMgt.UpdateUndefinedQty(TotalWhseItemTrackingLine,SourceQuantityArray,UndefinedQtyArray);
    UpdateColorOfQty;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    UndefinedQtyArray[1] := SourceQuantityArray[1] - TotalWhseItemTrackingLine."Quantity (Base)";
    UndefinedQtyArray[2] := SourceQuantityArray[2] - TotalWhseItemTrackingLine."Qty. to Handle (Base)";

    IF ABS(SourceQuantityArray[1]) < ABS(TotalWhseItemTrackingLine."Quantity (Base)") THEN BEGIN
      ColorOfQuantityArray[1] := 255;
      QtyIsValid := FALSE;
    END ELSE BEGIN
      ColorOfQuantityArray[1] := 0;
      QtyIsValid := TRUE;
    END;

    IF ABS(SourceQuantityArray[2]) < ABS(TotalWhseItemTrackingLine."Qty. to Handle (Base)") THEN
      ColorOfQuantityArray[2] := 255
    ELSE
      ColorOfQuantityArray[2] := 0;
    */
    //end;

    local procedure SetControls(Controls: Option Handle,Reclass; SetAccess: Boolean)
    begin
        case Controls of
            Controls::Handle:
                begin
                    Handle1Visible := SetAccess;
                    Handle2Visible := SetAccess;
                    Handle3Visible := SetAccess;
                    // "Qty. to Handle (Base)Visible" := SetAccess;//TODO
                    // "Qty. to Handle (Base)Editable" := SetAccess;
                end;
            Controls::Reclass:
                begin
                    // "New Serial No.Visible" := SetAccess;
                    // "New Serial No.Editable" := SetAccess;
                    // "New Lot No.Visible" := SetAccess;
                    // "New Lot No.Editable" := SetAccess;
                    // "New Expiration DateVisible" := SetAccess;
                    // "New Expiration DateEditable" := SetAccess;
                    ButtonLineReclassVisible := SetAccess;
                    ButtonLineVisible := not SetAccess;
                end;
        end;
    end;

    //Unsupported feature: Deletion (ReturnValueCollection) on "UpdateUndefinedQty(PROCEDURE 5).QtyIsValid(ReturnValue)".

}
