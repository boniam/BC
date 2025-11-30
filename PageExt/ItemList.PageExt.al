#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532082 pageextension70000014 extends "Item List"
{
    layout
    {
        addafter("Default Deferral Template Code")
        {
            field("Net Change"; Rec."Net Change")
            {
                ApplicationArea = All;
            }
            field("Reorder Point"; Rec."Reorder Point")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {

        //Unsupported feature: Property Modification (Name) on ""Sales_Prices"(Action 36)".


        //Unsupported feature: Property Modification (Name) on ""Sales_LineDiscounts"(Action 34)".


        //Unsupported feature: Property Modification (Name) on "Prices(Action 39)".


        //Unsupported feature: Property Modification (Name) on ""Line Discounts"(Action 42)".


        //Unsupported feature: Property Modification (Name) on ""Prices_Prices"(Action 1901240604)".


        //Unsupported feature: Property Modification (Name) on ""Prices_LineDiscounts"(Action 1900869004)".

    }
}
