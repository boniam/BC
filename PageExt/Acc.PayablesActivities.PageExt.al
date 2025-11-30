#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532361 pageextension70000233 extends "Acc. Payables Activities"
{
    layout
    {

        //Unsupported feature: Property Insertion (Visible) on ""Purchase Return Orders"(Control 4)".

        addafter("Purchase Return Orders")
        {
            field("Payment Vouchers"; rec."Payment Vouchers")
            {
                ApplicationArea = All;
                Caption = 'Payment Vouchers';
            }
            field("Petty Cash Vouchers"; rec."Petty Cash Vouchers")
            {
                ApplicationArea = All;
                Caption = 'Petty Cash';
            }
        }
        addafter("Approved Purchase Orders")
        {
            field("Staff Advance"; rec."Staff Advance")
            {
                ApplicationArea = All;
                Caption = 'Approved Staff Advance';
            }
            field("Staff Claims"; rec."Staff Claims")
            {
                ApplicationArea = All;
                Caption = 'Approved Staff Claims';
            }
        }
    }
}
