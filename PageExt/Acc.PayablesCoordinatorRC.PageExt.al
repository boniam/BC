#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532340 pageextension70000212 extends "Acc. Payables Coordinator RC"
{
    actions
    {

        //Unsupported feature: Property Modification (Name) on "VendorsBalance(Action 5)".


        //Unsupported feature: Property Modification (Name) on "PurchaseJournals(Action 22)".


        //Unsupported feature: Property Modification (Name) on "PaymentJournals(Action 23)".


        //Unsupported feature: Property Modification (Name) on "GeneralJournals(Action 24)".

        addafter("Purchase Credit &Memo")
        {
            action("Payment Voucher")
            {
                ApplicationArea = All;
                Caption = 'Payment Voucher';
                Image = Payment;
                RunObject = Page "Payment Header";
            }
            action("Petty Cash Voucher")
            {
                ApplicationArea = All;
                Caption = 'Petty Cash Voucher';
                Image = CashFlow;
                RunObject = Page "Cash Payment Header";
            }
        }
    }
}
