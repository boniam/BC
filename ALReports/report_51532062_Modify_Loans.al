#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532062 "Modify Loans"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify Loans.rdlc';

    dataset
    {
        dataitem(Loans;Loans)
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                ProductFactory.Get(Loans."Loan Product Type");
                Loans."Recovery Priority":=ProductFactory."Recovery Priority";
                Loans.Modify;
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

    var
        ProductFactory: Record "Product Factory";
}
