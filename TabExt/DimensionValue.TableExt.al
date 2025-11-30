#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532083 tableextension70000053 extends "Dimension Value" 
{

    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TESTFIELD("Dimension Code");
        TESTFIELD(Code);
        "Global Dimension No." := GetGlobalDimensionNo;

        IF CostAccSetup.GET THEN BEGIN
          CostAccMgt.UpdateCostCenterFromDim(Rec,Rec,0);
          CostAccMgt.UpdateCostObjectFromDim(Rec,Rec,0);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        TESTFIELD("Dimension Code");
        TESTFIELD(Code);
        GLSetup.GET;
        "Global Dimension No." := 0;
        IF GLSetup."Global Dimension 1 Code" = "Dimension Code" THEN
          "Global Dimension No." := 1;
        IF GLSetup."Global Dimension 2 Code" = "Dimension Code" THEN
          "Global Dimension No." := 2;
        #4..8
        */
    //end;


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF "Dimension Code" <> xRec."Dimension Code" THEN
          "Global Dimension No." := GetGlobalDimensionNo;
        IF CostAccSetup.GET THEN BEGIN
          CostAccMgt.UpdateCostCenterFromDim(Rec,xRec,1);
          CostAccMgt.UpdateCostObjectFromDim(Rec,xRec,1);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        IF "Dimension Code" <> xRec."Dimension Code" THEN BEGIN
          GLSetup.GET;
          "Global Dimension No." := 0;
          IF GLSetup."Global Dimension 1 Code" = "Dimension Code" THEN
            "Global Dimension No." := 1;
          IF GLSetup."Global Dimension 2 Code" = "Dimension Code" THEN
            "Global Dimension No." := 2;
        END;
        #3..6
        */
    //end;

    var
        GLSetup: Record "General Ledger Setup";
}
