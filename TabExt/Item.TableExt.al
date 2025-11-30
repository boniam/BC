#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
TableExtension 51532039 tableextension70000009 extends Item 
{
    fields
    {
        field(50000;"Item G/L Budget Account";Code[20])
        {
            TableRelation = "G/L Account"."No.";

            trigger OnValidate()
            begin
                // Control to prevent Modification once Entry Exist
                Rec.TestNoEntriesExist(Rec.FieldCaption(Rec."Item G/L Budget Account"));
            end;
        }
        field(50001;Status;Option)
        {
            OptionCaption = 'New,Pending Approval,Approved';
            OptionMembers = New,"Pending Approval",Approved;
        }
    }


    //Unsupported feature: Code Modification on "FindItemVend(PROCEDURE 5)".

    //procedure FindItemVend();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        TESTFIELD("No.");
        ItemVend.RESET;
        ItemVend.SETRANGE("Item No.","No.");
        #4..9
          GetPlanningParameters.AtSKU(SKU,"No.",ItemVend."Variant Code",LocationCode);
          IF ItemVend."Vendor No." = '' THEN
            ItemVend."Vendor No." := SKU."Vendor No.";
          IF ItemVend."Vendor Item No." = '' THEN
            ItemVend."Vendor Item No." := SKU."Vendor Item No.";
          ItemVend."Lead Time Calculation" := SKU."Lead Time Calculation";
        END;
        IF FORMAT(ItemVend."Lead Time Calculation") = '' THEN
          IF Vend.GET(ItemVend."Vendor No.") THEN
            ItemVend."Lead Time Calculation" := Vend."Lead Time Calculation";
        ItemVend.RESET;
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #1..12
          IF (ItemVend."Vendor Item No." = '') AND (ItemVend."Vendor No." = SKU."Vendor No.") THEN
        #14..20
        */
    //end;


    //Unsupported feature: Code Modification on "TestNoEntriesExist(PROCEDURE 1006)".

    //procedure TestNoEntriesExist();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
        /*
        IF "No." = '' THEN
          EXIT;

        ItemLedgEntry.SETCURRENTKEY("Item No.");
        ItemLedgEntry.SETRANGE("Item No.","No.");
        IF NOT ItemLedgEntry.ISEMPTY THEN
        #7..19
            Text008,
            CurrentFieldName,
            PurchOrderLine."Document Type");
        */
    //end;
    //>>>> MODIFIED CODE:
    //begin
        /*
        #4..22
        */
    //end;
}
