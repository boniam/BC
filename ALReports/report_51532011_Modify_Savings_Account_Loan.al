#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532011 "Modify Savings Account Loan"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Modify Savings Account Loan.rdlc';
    UsageCategory = Tasks;

    dataset
    {
        dataitem("Savings Accounts";"Savings Accounts")
        {
            DataItemTableView = where("Loan Disbursement Account"=const(true),Status=const(Active));
            RequestFilterFields = "Member No.","Product Type";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                "Savings Accounts"."Loan Disbursement Account":=false;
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
