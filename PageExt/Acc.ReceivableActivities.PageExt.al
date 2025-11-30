#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532362 pageextension70000234 extends "Acc. Receivable Activities"
{
    layout
    {
        modify(Payments)
        {
            Caption = 'Receipts';

            //Unsupported feature: Property Modification (Name) on "Payments(Control 10)".

        }

        //Unsupported feature: Property Insertion (Visible) on ""Sales Return Orders - All"(Control 4)".

        addafter("Customers - Blocked")
        {
            field("Pending Receipts"; rec.Receipts)
            {
                ApplicationArea = All;
                Caption = 'Pending Receipts';
            }
            field("Staff Advance Surrender"; rec."Staff Advance Surrender")
            {
                ApplicationArea = All;
                Caption = 'Approved Staff Advance Surrender';
            }
            field("Imprest Surrender"; rec."Imprest Surrender")
            {
                ApplicationArea = All;
                Caption = 'Approved Imprest Surrender';
            }
        }
        addafter("Approved Sales Orders")
        {
            field("Staff Claims"; rec."Staff Claims")
            {
                ApplicationArea = All;
                Caption = 'Approved Staff Claims';
            }
        }
    }
}
