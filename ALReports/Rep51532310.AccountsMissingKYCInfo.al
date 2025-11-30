report 51532310 "Accounts Missing KYC Info"
{
    // version CD V1.0

    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayouts/Accounts Missing KYC Info.rdl';

    dataset
    {
        dataitem(SavingsAccounts; "Savings Accounts")
        {
            DataItemTableView = SORTING("Member No.");
            RequestFilterFields = "No.", "Product Type", "Registration Date", "Global Dimension 1 Code", "Global Dimension 2 Code", "FD Maturity Date", "ID No.", Name;
            column(CompanyInformation_Name; CompanyInformation.Name)
            {
            }
            column(CompanyInformation_Picture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyAddress)
            {
            }
            column(CompanyTelephone; CompanyTelephone)
            {
            }
            column(CommunicationOnline; CommunicationOnline)
            {
            }
            column(No_SavingsAccounts; SavingsAccounts."No.")
            {
            }
            column(Name_SavingsAccounts; SavingsAccounts.Name)
            {
            }
            column(GlobalDimension1Code_SavingsAccounts; SavingsAccounts."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_SavingsAccounts; SavingsAccounts."Global Dimension 2 Code")
            {
            }
            column(RegistrationDate_SavingsAccounts; SavingsAccounts."Registration Date")
            {
            }
            column(EmployerCode_SavingsAccounts; SavingsAccounts."Employer Code")
            {
            }
            column(ProductType_SavingsAccounts; SavingsAccounts."Product Type")
            {
            }
            column(ProductName_SavingsAccounts; SavingsAccounts."Product Name")
            {
            }
            column(MemberNo_SavingsAccounts; SavingsAccounts."Member No.")
            {
            }
            // column(PayrollStaffNo_SavingsAccounts; SavingsAccounts."Payroll/Staff No.")
            // {
            // }
            column(PhoneNo_SavingsAccounts; SavingsAccounts."Mobile Phone No")
            {
            }
            column(IDNumber_SavingsAccounts; SavingsAccounts."ID No.")
            {
            }
            column(BirthCertificateNo_SavingsAccounts; SavingsAccounts."Birth Certificate No.")
            {
            }
            column(SalespersonCode_SavingsAccounts; SavingsAccounts."Recruited By")
            {
            }
            column(CreatedBy_SavingsAccounts; SavingsAccounts."Created By")
            {
            }
            column(Source_SavingsAccounts; SavingsAccounts.Source)
            {
            }
            column(Status_SavingsAccounts; SavingsAccounts.Status)
            {
            }
            column(BalanceLCY_SavingsAccounts; SavingsAccounts."Balance (LCY)")
            {
            }
            column(SCount; SNo)
            {
            }
            column(MaturityDate; SavingsAccounts."FD Maturity Date")
            {
            }
            column(Blocked; SavingsAccounts.Blocked)
            {
            }

            trigger OnAfterGetRecord();
            begin
                //SavingsAccounts.SETCURRENTKEY(SavingsAccounts."Member No.");
                SNo += 1;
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

    trigger OnPreReport();
    begin
        IF CompanyInformation.GET THEN
            CompanyInformation.CALCFIELDS(CompanyInformation.Picture);
        CompanyAddress := CompanyInformation.Address + ' -Post Code: ' + CompanyInformation."Post Code" + ' -City:' + CompanyInformation.City + ' Region: ' + CompanyInformation."Country/Region Code";
        CompanyTelephone := 'Tel: ' + CompanyInformation."Phone No." + ' -Office Tel: ' + CompanyInformation."Phone No. 2";
        CommunicationOnline := 'E-mail: ' + CompanyInformation."E-Mail" + '- Website: ' + CompanyInformation."Home Page";

    end;

    var
        CompanyInformation: Record "Company Information";
        CompanyAddress: Text;
        CompanyTelephone: Text;
        CommunicationOnline: Text;
        SNo: Integer;
}

