#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532048 "MD Reg Accounts"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/MD Reg Accounts.rdlc';

    dataset
    {
        dataitem("Savings Accounts";"Savings Accounts")
        {
            DataItemTableView = where("Product Type"=filter('RF'));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "Savings Accounts"."Product Type":='EF';
                "Savings Accounts"."Product Name":='Entrance Fee Account';
                //"Savings Accounts"."No.":='EF'+FORMAT(COPYSTR("Savings Accounts"."No.",3,20));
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
