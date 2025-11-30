#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532054 "ATM Applications Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/ATM Applications Report.rdlc';

    dataset
    {
        dataitem("ATM Applications";"ATM Applications")
        {
            DataItemTableView = where("Charge Code"=filter('ATM'));
            column(ReportForNavId_1; 1)
            {
            }
            column(RecruitedbyName_ATMApplications;"ATM Applications"."Recruited by Name")
            {
            }
            column(RecruitedByType_ATMApplications;"ATM Applications"."Recruited By Type")
            {
            }
            column(RecruitedBy_ATMApplications;"ATM Applications"."Recruited By")
            {
            }
            column(No_ATMApplications;"ATM Applications"."No.")
            {
            }
            column(AccountNo_ATMApplications;"ATM Applications"."Account No")
            {
            }
            column(BranchCode_ATMApplications;"ATM Applications"."Branch Code")
            {
            }
            column(AccountType_ATMApplications;"ATM Applications"."Account Type")
            {
            }
            column(AccountName_ATMApplications;"ATM Applications"."Account Name")
            {
            }
            column(ApplicationDate_ATMApplications;"ATM Applications"."Application Date")
            {
            }
            column(name;CompanyInformation.Name)
            {
            }
            column(picture;CompanyInformation.Picture)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CompanyInformation.CalcFields(Picture);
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
        CompanyInformation: Record "Company Information";
}
