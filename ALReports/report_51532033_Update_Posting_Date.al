#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532033 "Update Posting Date"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Posting Date.rdlc';
    UsageCategory = Tasks;

    dataset
    {
        dataitem("User Setup";"User Setup")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "User Setup"."Allow Posting From":=Today;
                if ("User Setup"."User ID"='LAINISHA\SMAINA') or ("User Setup"."User ID"='LAINISHA\SKARUGU')
                  or ("User Setup"."User ID"='LAINISHA\MWAWIRA')or ("User Setup"."User ID"='LAINISHA\ADMINISTRATOR') then begin
                "User Setup"."Allow Posting From":=CalcDate('-2D',Today);
                  end;
                "User Setup"."Allow Posting To":=Today;
                "User Setup".Modify;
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
