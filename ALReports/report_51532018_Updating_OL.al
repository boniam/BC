#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532018 "Updating OL"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Updating OL.rdlc';

    dataset
    {
        dataitem("Savings Accounts";"Savings Accounts")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if "Savings Accounts"."Product Type" = 'OLSAV' then begin
                "Savings Accounts"."Customer Posting Group":='OLSAV';
                  "Savings Accounts".Modify;
                  end;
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
