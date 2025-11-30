#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532341 pageextension70000213 extends "Acc. Receivables Adm. RC"
{
    layout
    {
        addafter(Control1902899408)
        {
            part(Control47; "All Users Activities")
            {
            }
        }
    }
    actions
    {

        //Unsupported feature: Property Modification (Name) on "CustomersBalance(Action 2)".


        //Unsupported feature: Property Modification (Name) on "SalesJournals(Action 31)".


        //Unsupported feature: Property Modification (Name) on "CashReceiptJournals(Action 32)".


        //Unsupported feature: Property Modification (Name) on "GeneralJournals(Action 33)".

        addafter("Sales &Reminder")
        {
            action(Receipt)
            {
                ApplicationArea = All;
                Caption = 'Receipt';
                Image = Receipt;
                RunObject = Page "Receipt Header";
            }
            action("Staff Advance")
            {
                ApplicationArea = All;
                Caption = 'Staff Advance';
                Image = EmployeeAgreement;
                RunObject = Page "Staff Advance Request";
            }
            action("Staff Advance Surrender")
            {
                ApplicationArea = All;
                Caption = 'Staff Advance Surrender';
                Image = ContractPayment;
                RunObject = Page "Staff Advance Surrender";
            }
            action("Travel Advance")
            {
                ApplicationArea = All;
                Caption = 'Travel Advance';
                Image = Travel;
                RunObject = Page "Imprest Request Header";
            }
            action("Travel Advance Liquidation")
            {
                ApplicationArea = All;
                Caption = 'Travel Advance Liquidation';
                Image = Return;
                RunObject = Page "Imprest Surrender";
            }
            action("Staff Claim")
            {
                ApplicationArea = All;
                Caption = 'Staff Claim';
                Image = ReturnReceipt;
                RunObject = Page "Staff Claims";
            }
            action("Store Requisition")
            {
                ApplicationArea = All;
                Caption = 'Store Requisition';
                Image = Item;
                RunObject = Page "Store Requisition Header";
            }
            action("Purchase Requisition")
            {
                ApplicationArea = All;
                Caption = 'Purchase Requisition';
                Image = Purchasing;
                RunObject = Page "Internal Requisitions";
            }
        }
    }
}
