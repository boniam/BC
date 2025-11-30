#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532405 "Fuliza Auto Recover"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Fuliza Auto Recover.rdlc';

    dataset
    {
        dataitem(SavingsAccounts;"Savings Accounts")
        {
            DataItemTableView = where("Product Type"=const('SAVINGS'),Balance=filter(>0));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                SaccoTransactions.Loanautorecovery(SavingsAccounts."No.");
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
        SaccoTransactions: Codeunit "Sacco Transactions";
}
