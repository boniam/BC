#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532057 tableextension70000027 extends "Purch. Rcpt. Line" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Description 2"(Field 12)".

    }

    //Unsupported feature: Variable Insertion (Variable: PurchCalcDiscount) (VariableCollection) on "InsertInvLineFromRcptLine(PROCEDURE 2)".


    //Unsupported feature: Code Modification on "InsertInvLineFromRcptLine(PROCEDURE 2)".

    //procedure InsertInvLineFromRcptLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        SETRANGE("Document No.","Document No.");

        TempPurchLine := PurchLine;
        #4..120
          PurchLine."Shortcut Dimension 1 Code" := "Shortcut Dimension 1 Code";
          PurchLine."Shortcut Dimension 2 Code" := "Shortcut Dimension 2 Code";
          PurchLine."Dimension Set ID" := "Dimension Set ID";

          IF "Sales Order No." = '' THEN
            PurchLine."Drop Shipment" := FALSE
          ELSE
            PurchLine."Drop Shipment" := TRUE;

          PurchLine.INSERT;

          ItemTrackingMgt.CopyHandledItemTrkgToInvLine2(PurchOrderLine,PurchLine);

          NextLineNo := NextLineNo + 10000;
          IF "Attached to Line No." = 0 THEN
            SETRANGE("Attached to Line No.","Line No.");
        UNTIL (NEXT = 0) OR ("Attached to Line No." = 0);
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..123
          PurchLine."Order No." := "Order No.";
        #125..130
          PurchCalcDiscount.CalculateInvoiceDiscountOnLine(PurchLine);
        #131..137
        */
    //end;

    //Unsupported feature: Property Insertion (Local) on "ShowItemPurchInvLines(PROCEDURE 9)".



    //Unsupported feature: Code Modification on "InitFromPurchLine(PROCEDURE 12)".

    //procedure InitFromPurchLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        INIT;
        TRANSFERFIELDS(PurchLine);
        IF ("No." = '') AND (Type IN [Type::"G/L Account"..Type::"Charge (Item)"]) THEN
          Type := Type::" ";
        "Posting Date" := PurchRcptHeader."Posting Date";
        "Document No." := PurchRcptHeader."No.";
        Quantity := PurchLine."Qty. to Receive";
        #8..22
          IF Factor <> 1 THEN
            UpdateJobPrices(Factor);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        INIT;
        TRANSFERFIELDS(PurchLine);
        #5..25
        */
    //end;
}
