#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
PageExtension 51532212 pageextension70000084 extends "Bank Acc. Reconciliation List"
{

    //Unsupported feature: Property Modification (SourceTableView) on ""Bank Acc. Reconciliation List"(Page 388)".

    layout
    {
        addafter(StatementEndingBalance)
        {
            field("Reconciliation Type"; rec."Reconciliation Type")
            {
                ApplicationArea = All;
            }
        }
    }

    var
        BankAccount: Record "Bank Account";
        BankRec: Record "Bank Acc. Reconciliation";
}
