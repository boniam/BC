#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532294 "Agents Application Balance"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Agents Application Balance.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Agent Applications Two";"Agent Applications Two")
        {
            DataItemTableView = sorting("Agent Code") order(ascending);
            RequestFilterFields = "Agent Code",Status,"Date Entered";
            column(ReportForNavId_1; 1)
            {
            }
            column(Agent_Code;"Agent Applications Two"."Agent Code")
            {
            }
            column(Name;"Agent Applications Two".Name)
            {
            }
            column(Account;"Agent Applications Two".Account)
            {
            }
            column(Mobile_Number;"Agent Applications Two"."Mobile No")
            {
            }
            column(Place_of_Business;"Agent Applications Two"."Place of Business")
            {
            }
            column(Date_of_Approval;"Agent Applications Two"."Date Entered")
            {
            }
            column(AccBal;AccBal)
            {
            }
            column(CI_Picture;CompanyInformation.Picture)
            {
            }
            column(CI_Name;CompanyInformation.Name)
            {
            }

            trigger OnAfterGetRecord()
            begin
                AccBal := 0;
                if SavingsAccounts.Get("Agent Applications Two".Account) then begin
                   SavingsAccounts.CalcFields(Balance);
                   AccBal := SavingsAccounts.Balance;
                end;
                /*SavingsAccountsled.RESET;
                SavingsAccountsled.SETRANGE("Customer No.","Agent Applications".Account);
                IF SavingsAccountsled.FIND('-') THEN
                  SavingsAccountsled.CALCSUMS(Amount);
                AccBal:=SavingsAccountsled.Amount;//*-1;*/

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

    trigger OnPreReport()
    begin
        CompanyInformation.Get;
        CompanyInformation.CalcFields(CompanyInformation.Picture);
    end;

    var
        AccBal: Decimal;
        SavingsAccountsled: Record "Savings Ledger Entry";
        CompanyInformation: Record "Company Information";
        SavingsAccounts: Record "Savings Accounts";
}
