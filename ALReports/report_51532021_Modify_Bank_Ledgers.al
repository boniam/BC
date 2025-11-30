#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532021 "Modify Bank Ledgers"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify Bank Ledgers.rdlc';
    Permissions = TableData "Bank Account Ledger Entry"=rimd;

    dataset
    {
        dataitem("Bank Account Ledger Entry";"Bank Account Ledger Entry")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "Bank Account Ledger Entry"."Statement Difference":= "Bank Account Ledger Entry".Amount;
                "Bank Account Ledger Entry".Modify;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}
