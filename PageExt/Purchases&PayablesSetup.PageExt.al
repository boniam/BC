#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532222 pageextension70000094 extends "Purchases & Payables Setup"
{
    layout
    {
        addafter("Default Qty. to Receive")
        {
            field("Requisition Default Vendor"; rec."Requisition Default Vendor")
            {
                ApplicationArea = All;
            }
            field("Allow Invoice on PO"; rec."Allow Invoice on PO")
            {
                ApplicationArea = All;
            }
        }
        addafter("Posted Prepmt. Cr. Memo Nos.")
        {
            field("Stores Requisition No"; rec."Stores Requisition No")
            {
                ApplicationArea = All;
            }
            field("Requisition No"; rec."Requisition No")
            {
                ApplicationArea = All;
            }
            field("Quotation Request No"; rec."Quotation Request No")
            {
                ApplicationArea = All;
            }
        }
        addafter("Notify On Success")
        {
            field("Item Reorder Notific Email"; rec."Item Reorder Notific Email")
            {
                ApplicationArea = All;
            }
        }
    }
}
