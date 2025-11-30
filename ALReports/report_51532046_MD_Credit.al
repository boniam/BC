#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532046 "MD Credit"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/MD Credit.rdlc';

    dataset
    {
        dataitem("Credit Ledger Entry";"Credit Ledger Entry")
        {
            DataItemTableView = where("Loan No"=filter('LN30595'));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "Credit Ledger Entry"."Loan No":='LN30668';
                "Credit Ledger Entry".Modify;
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
