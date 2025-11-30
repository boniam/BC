#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532072 pageextension70000009 extends "Customer List"
{

    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Customer List"(Page 22)".

    layout
    {
        addafter(Name)
        {
            field("Account Type"; rec."Account Type")
            {
                ApplicationArea = All;
            }
        }
        addafter("Location Code")
        {
            field(Balance; Rec.Balance)
            {
                ApplicationArea = All;
            }
        }
        addafter("Shipping Agent Code")
        {
            field("Monthly Rent"; rec."Monthly Rent")
            {
                ApplicationArea = All;
            }
            field("Rent Due"; rec."Rent Due")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {

        //Unsupported feature: Property Modification (Name) on "CustomerLedgerEntries(Action 22)".


        //Unsupported feature: Property Modification (Name) on ""Sales_InvoiceDiscounts"(Action 25)".


        //Unsupported feature: Property Modification (Name) on ""Sales_Prices"(Action 26)".


        //Unsupported feature: Property Modification (Name) on ""Sales_LineDiscounts"(Action 71)".

    }

    //Unsupported feature: Property Deletion (Editable).

}
