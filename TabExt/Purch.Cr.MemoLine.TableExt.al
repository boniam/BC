#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532059 tableextension70000029 extends "Purch. Cr. Memo Line" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Description 2"(Field 12)".

    }

    //Unsupported feature: Code Modification on "InitFromPurchLine(PROCEDURE 8)".

    //procedure InitFromPurchLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        INIT;
        TRANSFERFIELDS(PurchLine);
        IF ("No." = '') AND (Type IN [Type::"G/L Account"..Type::"Charge (Item)"]) THEN
          Type := Type::" ";
        "Posting Date" := PurchCrMemoHdr."Posting Date";
        "Document No." := PurchCrMemoHdr."No.";
        Quantity := PurchLine."Qty. to Invoice";
        "Quantity (Base)" := PurchLine."Qty. to Invoice (Base)";
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        INIT;
        TRANSFERFIELDS(PurchLine);
        #5..8

        DeferralUtilities.CreateScheduleFromPurchDoc(PurchLine,GetDocumentType,
          "Document No.","Line No.",PurchCrMemoHdr."Currency Code",PurchCrMemoHdr."Posting Date");
        */
    //end;
}
