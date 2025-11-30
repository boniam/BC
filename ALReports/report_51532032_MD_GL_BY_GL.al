#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532032 "MD GL BY GL"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/MD GL BY GL.rdlc';
    Permissions = TableData "G/L Entry"=rimd;

    dataset
    {
        dataitem("G/L Entry";"G/L Entry")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //IF "G/L Entry"."Global Dimension 1 Code"='CIAGIINI' THEN BEGIN
                "G/L Entry"."Global Dimension 2 Code":='KAGIO';
                  "G/L Entry"."Global Dimension 1 Code":='KAGIO';
                "G/L Entry".Modify;
                //END;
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
