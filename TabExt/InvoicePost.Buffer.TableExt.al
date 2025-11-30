#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532044 tableextension70000014 extends "Invoice Post. Buffer" 
{
    fields
    {
        modify("FA Posting Type")
        {
            OptionCaption = ' ,Acquisition Cost,Maintenance,Custom 1,Custom 2';

            //Unsupported feature: Property Modification (OptionString) on ""FA Posting Type"(Field 5601)".

        }
    }

    //Unsupported feature: Code Modification on "PrepareSales(PROCEDURE 1)".

    //procedure PrepareSales();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CLEAR(Rec);
        Type := SalesLine.Type;
        "System-Created Entry" := TRUE;
        #4..27
          "Use Tax" := FALSE;
          Quantity := SalesLine."Qty. to Invoice (Base)";
        END;

        IF SalesLine."Line Discount %" = 100 THEN BEGIN
          "VAT Base Amount" := 0;
          "VAT Base Amount (ACY)" := 0;
          "VAT Amount" := 0;
          "VAT Amount (ACY)" := 0;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..30
        */
    //end;


    //Unsupported feature: Code Modification on "SetAmounts(PROCEDURE 5)".

    //procedure SetAmounts();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        Amount := TotalAmount;
        "VAT Base Amount" := TotalVATBase;
        "VAT Amount" := TotalVAT;
        "Amount (ACY)" := TotalAmountACY;
        "VAT Base Amount (ACY)" := TotalVATBaseACY;
        "VAT Amount (ACY)" := TotalVATACY;
        "VAT Difference" := VATDifference;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        Amount := TotalAmount;
        "VAT Base Amount" := TotalAmount;
        "VAT Amount" := TotalVAT;
        "Amount (ACY)" := TotalAmountACY;
        "VAT Base Amount (ACY)" := TotalAmountACY;
        "VAT Amount (ACY)" := TotalVATACY;
        "VAT Difference" := "VAT Difference";
        */
    //end;


    //Unsupported feature: Code Modification on "PreparePurchase(PROCEDURE 6)".

    //procedure PreparePurchase();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CLEAR(Rec);
        Type := PurchLine.Type;
        "System-Created Entry" := TRUE;
        #4..34
          "Use Tax" := FALSE;
          Quantity := PurchLine."Qty. to Invoice (Base)";
        END;

        IF PurchLine."Line Discount %" = 100 THEN BEGIN
          "VAT Base Amount" := 0;
          "VAT Base Amount (ACY)" := 0;
          "VAT Amount" := 0;
          "VAT Amount (ACY)" := 0;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..37
        */
    //end;


    //Unsupported feature: Code Modification on "PrepareService(PROCEDURE 11)".

    //procedure PrepareService();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        CLEAR(Rec);
        CASE ServiceLine.Type OF
          ServiceLine.Type::Item:
        #4..25
          "Use Tax" := FALSE;
          Quantity := ServiceLine."Qty. to Invoice (Base)";
        END;

        IF ServiceLine."Line Discount %" = 100 THEN BEGIN
          "VAT Base Amount" := 0;
          "VAT Base Amount (ACY)" := 0;
          "VAT Amount" := 0;
          "VAT Amount (ACY)" := 0;
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..28
        */
    //end;

    //Unsupported feature: Deletion (ParameterCollection) on "SetAmounts(PROCEDURE 5).TotalVATBase(Parameter 1006)".


    //Unsupported feature: Deletion (ParameterCollection) on "SetAmounts(PROCEDURE 5).TotalVATBaseACY(Parameter 1005)".

}
