#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532301 "Member Analysis Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Member Analysis Report.rdlc';

    dataset
    {
        dataitem(Members;Members)
        {
            RequestFilterFields = "Global Dimension 1 Code","Global Dimension 2 Code","Employer Code",Status;
            column(ReportForNavId_1; 1)
            {
            }
            column(CompanyInformation_Name;CompanyInformation.Name)
            {
            }
            column(CompanyInformation_Picture;CompanyInformation.Picture)
            {
            }
            column(TotalLoans;TotalLoans)
            {
            }
            column(TotalDeposits;TotalDeposits)
            {
            }
            column(No_Members;Members."No.")
            {
            }
            column(Name_Members;Members.Name)
            {
            }
            column(GlobalDimension1Code_Members;Members."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_Members;Members."Global Dimension 2 Code")
            {
            }
            column(County_Members;Members.County)
            {
            }
            column(CustomerType_Members;Members."Customer Type")
            {
            }
            column(RegistrationDate_Members;Members."Registration Date")
            {
            }
            column(Status_Members;Members.Status)
            {
            }
            column(EmployerCode_Members;Members."Employer Code")
            {
            }
            column(DateofBirth_Members;Members."Date of Birth")
            {
            }
            column(PayrollStaffNo_Members;Members."Payroll/Staff No./Farm No.")
            {
            }
            column(IDNo_Members;Members."ID No.")
            {
            }
            column(MobilePhoneNo_Members;Members."Mobile Phone No")
            {
            }
            column(Gender_Members;Members.Gender)
            {
            }
            column(AccountCategory_Members;Members."Account Category")
            {
            }
            column(MemberSegment_Members;Members."Member Segment")
            {
            }
            column(MembershipType_Members;Members."Membership Type")
            {
            }
            column(AccountType_Members;Members."Account Type")
            {
            }
            column(PINNumber_Members;Members."P.I.N Number")
            {
            }
            column(Source_Members;Members.Source)
            {
            }
            column(MemberType_Members;Members."Member Type")
            {
            }
            column(MemberCategory_Members;Members."Member Category")
            {
            }
            column(ElectrolZone_Members;Members."Electrol Zone")
            {
            }
            column(Type_Members;Members.Type)
            {
            }
            column(OldMemberNo_Members;Members."Old Member No.")
            {
            }
            column(BuyingCentre_Members;Members."Buying Centre")
            {
            }
            column(BuyingCentreName_Members;Members."Buying Centre Name")
            {
            }
            column(Factory_Members;Members.Factory)
            {
            }
            column(FactoryName_Members;Members."Factory Name")
            {
            }

            trigger OnAfterGetRecord()
            begin
                TotalDeposits:=0;
                TotalLoans:=0;
                TotalShareCapital:=0;
                Loans.Reset;
                Loans.SetRange("Member No.",Members."No.");
                if Loans.Find('-') then
                begin
                Loans.CalcFields("Outstanding Balance","Outstanding Bills","Outstanding Interest");
                  TotalLoans+=Loans."Outstanding Balance";
                end;

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange("Member No.",Members."No.");
                SavingsAccounts.SetRange("Product Category",SavingsAccounts."product category"::"Deposit Contribution");
                if SavingsAccounts.Find('-') then
                  begin
                //    ProductFactory.RESET;
                //    ProductFactory.SETRANGE("Product ID",SavingsAccounts."Product Type");
                //    ProductFactory.SETRANGE("Product Category",ProductFactory."Product Category"::"Deposit Contribution");
                //    IF ProductFactory.FIND('-') THEN
                //      BEGIN
                    //    MESSAGE(SavingsAccounts."No.");
                        SavingsAccounts.CalcFields("Balance (LCY)");
                        TotalDeposits+=SavingsAccounts."Balance (LCY)";
                //        END;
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

    trigger OnPreReport()
    begin
        CompanyInformation.Get;
          CompanyInformation.CalcFields(CompanyInformation.Picture);
    end;

    var
        Loans: Record Loans;
        SavingsAccounts: Record "Savings Accounts";
        ProductFactory: Record "Product Factory";
        TotalLoans: Decimal;
        TotalDeposits: Decimal;
        TotalShareCapital: Decimal;
        CompanyInformation: Record "Company Information";
}
