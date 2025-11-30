#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532057 "Post Share Pledge"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Post Share Pledge.rdlc';

    dataset
    {
        dataitem("Share Pledge Amount";"Share Pledge Amount")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if SavingsAccounts.Get("Share Pledge Amount"."No.") then begin
                  SavingsAccounts."Pledge Amount":="Share Pledge Amount"."Pledge amt";
                  SavingsAccounts.Modify;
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

    var
        SavingsAccounts: Record "Savings Accounts";
}
