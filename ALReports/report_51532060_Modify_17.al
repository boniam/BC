#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532060 "Modify 17"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify 17.rdlc';
    Permissions = TableData "G/L Entry"=rimd;

    dataset
    {
        dataitem("G/L Entry";"G/L Entry")
        {
            DataItemTableView = where("Global Dimension 2 Code"=filter('CIAGIINI'));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "G/L Entry"."Global Dimension 1 Code":="G/L Entry"."Global Dimension 2 Code";
                "G/L Entry".Modify;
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
