#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532019 "Update Savings Loan Disburse"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Savings Loan Disburse.rdlc';

    dataset
    {
        dataitem(Sav;"Savings Accounts")
        {
            RequestFilterFields = "Product Type";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Sav."Loan Disbursement Account":=false;
                Sav.Modify;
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
