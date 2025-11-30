#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532304 pageextension70000176 extends "Get Post.Doc - P.InvLn Subform" 
{

    //Unsupported feature: Code Modification on "IsShowRec(PROCEDURE 3)".

    //procedure IsShowRec();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        WITH PurchInvLine2 DO BEGIN
          RemainingQty := 0;
          IF "Document No." <> PurchInvHeader."No." THEN
            PurchInvHeader.GET("Document No.");
          IF PurchInvHeader."Prepayment Invoice" THEN
            EXIT(FALSE);
          IF RevQtyFilter THEN BEGIN
            IF PurchInvHeader."Currency Code" <> ToPurchHeader."Currency Code" THEN
              EXIT(FALSE);
        #10..18
            EXIT(TRUE);
          EXIT(RemainingQty > 0);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..4
        #7..21
        */
    //end;
}
