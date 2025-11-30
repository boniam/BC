#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532034 "Delete Journal Two"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Delete Journal Two.rdlc';

    dataset
    {
        dataitem("Journal Two";"Journal Two")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "Journal Two".DeleteAll;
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
