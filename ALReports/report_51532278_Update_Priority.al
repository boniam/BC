#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532278 "Update Priority"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Priority.rdlc';

    dataset
    {
        dataitem(Loans;Loans)
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if ProductFactory.Get(Loans."Loan Product Type") then
                  begin
                    Loans."Recovery Priority":=ProductFactory."Recovery Priority";
                    Loans.Modify;
                end;
            end;

            trigger OnPostDataItem()
            begin
                Message('Done');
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
