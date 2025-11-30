#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532065 "Modify Cust"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify Cust.rdlc';

    dataset
    {
        dataitem("Savings Accounts"; Customer)
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                // if "Savings Accounts"."Account Type" = "Savings Accounts".
                if "Savings Accounts"."Account Type" = '1' then
                    "Savings Accounts"."Account Type" := "Savings Accounts"."Account Type"::" ";
                if "Savings Accounts"."Account Type" = '2' then
                    "Savings Accounts"."Account Type" := "Savings Accounts"."Account Type"::"Cashier Excess";
                if "Savings Accounts"."Account Type" = '3' then
                    "Savings Accounts"."Account Type" := "Savings Accounts"."Account Type"::"Cashier Shortage";
                if "Savings Accounts"."Account Type" = '4' then
                    "Savings Accounts"."Account Type" := "Savings Accounts"."Account Type"::Employer;
                if "Savings Accounts"."Account Type" = '5' then
                    "Savings Accounts"."Account Type" := "Savings Accounts"."Account Type"::Others;
                if "Savings Accounts"."Account Type" = '6' then
                    "Savings Accounts"."Account Type" := "Savings Accounts"."Account Type"::"Staff Advance";
                if "Savings Accounts"."Account Type" = '7' then
                    "Savings Accounts"."Account Type" := "Savings Accounts"."Account Type"::"Training Advance";
                if "Savings Accounts"."Account Type" = '8' then
                    "Savings Accounts"."Account Type" := "Savings Accounts"."Account Type"::"Travel Advance";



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
