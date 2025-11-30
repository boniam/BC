#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532105 tableextension70000075 extends "Service Header" 
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Bill-to County"(Field 86)".


        //Unsupported feature: Property Modification (Data type) on "County(Field 89)".


        //Unsupported feature: Property Modification (Data type) on ""Ship-to County"(Field 92)".


        //Unsupported feature: Code Modification on ""Payment Terms Code"(Field 23).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IF ("Payment Terms Code" <> '') AND ("Document Date" <> 0D) THEN BEGIN
              PaymentTerms.GET("Payment Terms Code");
              IF ("Document Type" IN ["Document Type"::"Credit Memo"]) AND
            #4..15
              VALIDATE("Pmt. Discount Date",0D);
              VALIDATE("Payment Discount %",0);
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..18
            UpdatePmtDiscDate;
            */
        //end;


        //Unsupported feature: Code Modification on ""Payment Discount %"(Field 25).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            GLSetup.GET;
            IF "Payment Discount %" < GLSetup."VAT Tolerance %" THEN
              "VAT Base Discount %" := "Payment Discount %"
            ELSE
              "VAT Base Discount %" := GLSetup."VAT Tolerance %";
            VALIDATE("VAT Base Discount %");
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            #1..6
            UpdatePmtDiscDate;
            */
        //end;


        //Unsupported feature: Code Insertion on ""Pmt. Discount Date"(Field 26)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
            /*
            UpdatePmtDiscDate;
            */
        //end;


        //Unsupported feature: Code Modification on ""Gen. Bus. Posting Group"(Field 74).OnValidate".

        //trigger  Bus()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
            /*
            IF "Gen. Bus. Posting Group" <> xRec."Gen. Bus. Posting Group" THEN BEGIN
              IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN
                "VAT Bus. Posting Group" := GenBusPostingGrp."Def. VAT Bus. Posting Group";
              RecreateServLines(FIELDCAPTION("Gen. Bus. Posting Group"));
            END;
            */
        //end;
        //>>>> MODIFIED CODE:
        //begin
            /*
            IF "Gen. Bus. Posting Group" <> xRec."Gen. Bus. Posting Group" THEN
              IF GenBusPostingGrp.ValidateVatBusPostingGroup(GenBusPostingGrp,"Gen. Bus. Posting Group") THEN BEGIN
                "VAT Bus. Posting Group" := GenBusPostingGrp."Def. VAT Bus. Posting Group";
                RecreateServLines(FIELDCAPTION("Gen. Bus. Posting Group"));
              END;
            */
        //end;
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF NOT UserSetupMgt.CheckRespCenter(2,"Responsibility Center") THEN
          ERROR(
            Text000,
        #4..55
        IF (ServShptHeader."No." <> '') OR
           (ServInvHeader."No." <> '') OR
           (ServCrMemoHeader."No." <> '')
        THEN
          MESSAGE(PostedDocsToPrintCreatedMsg);

        ServOrderAlloc.RESET;
        ServOrderAlloc.SETCURRENTKEY("Document Type");
        #64..108
          ServDocLog."Document Type"::Shipment,ServDocLog."Document Type"::"Posted Invoice",
          ServDocLog."Document Type"::"Posted Credit Memo");
        ServDocLog.DELETEALL;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..58
        THEN BEGIN
          COMMIT;

          IF ServShptHeader."No." <> '' THEN
            IF CONFIRM(Text048,TRUE,ServShptHeader."No.") THEN BEGIN
              ServShptHeader.SETRECFILTER;
              ServShptHeader.PrintRecords(TRUE);
            END;

          IF ServInvHeader."No." <> '' THEN
            IF CONFIRM(Text049,TRUE,ServInvHeader."No.") THEN BEGIN
              ServInvHeader.SETRECFILTER;
              ServInvHeader.PrintRecords(TRUE);
            END;

          IF ServCrMemoHeader."No." <> '' THEN
            IF CONFIRM(Text002,TRUE,ServCrMemoHeader."No.") THEN BEGIN
              ServCrMemoHeader.SETRECFILTER;
              ServCrMemoHeader.PrintRecords(TRUE);
            END;
        END;
        #61..111
        */
    //end;

    //Unsupported feature: Variable Insertion (Variable: DimensionSetIDArr) (VariableCollection) on "CreateDim(PROCEDURE 16)".



    //Unsupported feature: Code Modification on "CreateDim(PROCEDURE 16)".

    //procedure CreateDim();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        SourceCodeSetup.GET;

        TableID[1] := Type1;
        #4..14
        "Shortcut Dimension 2 Code" := '';
        OldDimSetID := "Dimension Set ID";

        IF "Contract No." <> '' THEN BEGIN
          ServiceContractHeader.GET(ServiceContractHeader."Contract Type"::Contract,"Contract No.");
          ContractDimensionSetID := ServiceContractHeader."Dimension Set ID";
        END;

        "Dimension Set ID" :=
          DimMgt.GetDefaultDimID(
            TableID,No,SourceCodeSetup."Service Management",
            "Shortcut Dimension 1 Code","Shortcut Dimension 2 Code",ContractDimensionSetID,DATABASE::"Service Contract Header");

        IF ("Dimension Set ID" <> OldDimSetID) AND (ServItemLineExists OR ServLineExists) THEN BEGIN
          MODIFY;
          UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..17
        DimensionSetIDArr[1] :=
          DimMgt.GetDefaultDimID(
            TableID,No,SourceCodeSetup."Service Management",
            "Shortcut Dimension 1 Code","Shortcut Dimension 2 Code",0,0);

        IF "Contract No." <> '' THEN BEGIN
          ServiceContractHeader.GET(ServiceContractHeader."Contract Type"::Contract,"Contract No.");
          DimensionSetIDArr[2] := ServiceContractHeader."Dimension Set ID";
        #21..23
          DimMgt.GetCombinedDimensionSetID(
            DimensionSetIDArr,"Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");
        #27..31
        */
    //end;

    local procedure UpdatePmtDiscDate()
    begin
        if Rec."Payment Discount %" = 0 then
          if Rec."Document Type" <> Rec."document type"::"Credit Memo" then
            Rec."Pmt. Discount Date" := Rec."Due Date";
    end;

    //Unsupported feature: Deletion (VariableCollection) on "CreateDim(PROCEDURE 16).ContractDimensionSetID(Variable 1014)".


    var
        Text002: label 'Do you want to print credit memo %1?';

    var
        Text048: label 'Do you want to print shipment %1?';
        Text049: label 'Do you want to print invoice %1?';
}
