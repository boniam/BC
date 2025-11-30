#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532406 "Re-activated Accounts"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Re-activated Accounts.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(MemberChange;"Reactivate/Deactivate Header")
        {
            DataItemTableView = where("Charege Transaction Type"=const('ACC.ACT'));
            RequestFilterFields = "Application Date";
            column(ReportForNavId_1; 1)
            {
            }
            column(No_MemberChange;MemberChange."No.")
            {
            }
            column(ApplicationTime_MemberChange;MemberChange."Application Time")
            {
            }
            column(AccountType_MemberChange;MemberChange."Account Type")
            {
            }
            column(AccountNo_MemberChange;MemberChange."Account No.")
            {
            }
            column(Name_MemberChange;MemberChange.Name)
            {
            }
            column(Description_MemberChange;MemberChange.Description)
            {
            }
            column(GlobalDimension1Code_MemberChange;MemberChange."Global Dimension 1 Code")
            {
            }
            column(Sn;Sn)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Sn+=1;
                if SavingsAccounts.Get(MemberChange."Account No.") then begin
                  if (SavingsAccounts.Status=SavingsAccounts.Status::Dormant) or (SavingsAccounts.Status=SavingsAccounts.Status::Closed) then begin
                   CurrReport.Skip;// ERROR('DOMANT %1',SavingsAccounts."No.");
                    end;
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
        TransactionTypes: Record "Transaction Types";
        Sn: Integer;
        SavingsAccounts: Record "Savings Accounts";
}
