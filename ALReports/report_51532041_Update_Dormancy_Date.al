#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532041 "Update Dormancy Date"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Update Dormancy Date.rdlc';

    dataset
    {
        dataitem("Savings Accounts";"Savings Accounts")
        {
            CalcFields = "Last Transaction Date";
            DataItemTableView = where(Status=filter(Dormant));
            RequestFilterFields = "No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if "Savings Accounts"."Last Transaction Date" <> 0D then
                "Savings Accounts"."Date of Dormancy":=CalcDate('6M',"Savings Accounts"."Last Transaction Date");

                //MESSAGE('Last Tr %1 Dormancy %2',"Savings Accounts"."Last Transaction Date","Savings Accounts"."Date of Dormancy");
                "Savings Accounts".Modify;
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
