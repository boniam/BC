#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532302 "Member Deposits Loan Analysis"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Member Deposits Loan Analysis.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Members; Members)
        {
            RequestFilterFields = "Global Dimension 1 Code", "Global Dimension 2 Code", "Employer Code", Status;
            column(ReportForNavId_1; 1)
            {
            }
            column(CompanyInformation_Name; CompanyInformation.Name)
            {
            }
            column(CompanyInformation_Picture; CompanyInformation.Picture)
            {
            }
            column(TotalLoans; TotalLoans)
            {
            }
            column(TotalDeposits; TotalDeposits)
            {
            }
            column(TotalInt; TotalInt)
            {
            }
            column(TotalShareSav; TotalShareSav)
            {
            }
            column(No_Members; Members."No.")
            {
            }
            column(Name_Members; Members.Name)
            {
            }
            column(GlobalDimension1Code_Members; Members."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_Members; Members."Global Dimension 2 Code")
            {
            }
            column(County_Members; Members.County)
            {
            }
            column(CustomerType_Members; Members."Customer Type")
            {
            }
            column(RegistrationDate_Members; Members."Registration Date")
            {
            }
            column(Status_Members; Members.Status)
            {
            }
            column(EmployerCode_Members; Members."Employer Code")
            {
            }
            column(DateofBirth_Members; Members."Date of Birth")
            {
            }
            column(PayrollStaffNo_Members; Members."Payroll/Staff No./Farm No.")
            {
            }
            column(IDNo_Members; Members."ID No.")
            {
            }
            column(MobilePhoneNo_Members; Members."Mobile Phone No")
            {
            }
            column(Gender_Members; Members.Gender)
            {
            }
            column(AccountCategory_Members; Members."Account Category")
            {
            }
            column(MemberSegment_Members; Members."Member Segment")
            {
            }
            column(MembershipType_Members; Members."Membership Type")
            {
            }
            column(AccountType_Members; Members."Account Type")
            {
            }
            column(PINNumber_Members; Members."P.I.N Number")
            {
            }
            column(Source_Members; Members.Source)
            {
            }
            column(MemberType_Members; Members."Member Type")
            {
            }
            column(MemberCategory_Members; Members."Member Category")
            {
            }
            column(ElectrolZone_Members; Members."Electrol Zone")
            {
            }
            column(Type_Members; Members.Type)
            {
            }
            column(OldMemberNo_Members; Members."Old Member No.")
            {
            }
            column(BuyingCentre_Members; Members."Buying Centre")
            {
            }
            column(BuyingCentreName_Members; Members."Buying Centre Name")
            {
            }
            column(Factory_Members; Members.Factory)
            {
            }
            column(FactoryName_Members; Members."Factory Name")
            {
            }
            dataitem(LoanTB; Loans)
            {
                DataItemLink = "Member No." = field("No.");
                RequestFilterFields = "Loans Category-SASRA";
                column(ReportForNavId_35; 35)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Loans.Reset;
                    Loans.SetRange("Loan No.", LoanTB."Loan No.");
                    Loans.SetFilter(Loans."Date Filter", DateFilter);
                    if Loans.Find('-') then begin
                        //REPEAT
                        Loans.CalcFields("Outstanding Balance", "Outstanding Bills", "Outstanding Interest");
                        TotalLoans += Loans."Outstanding Balance";
                        //UNTIL Loans.NEXT=0;
                    end;

                    Loans.Reset;
                    Loans.SetRange("Loan No.", LoanTB."Loan No.");
                    Loans.SetFilter(Loans."Date Filter", DateFilter);
                    //Loans.SETRANGE(Loans."Date Filter",CALCDATE('-1D',StartDate),CALCDATE('-1D',EndDate));
                    if Loans.Find('-') then begin
                        //REPEAT
                        Loans.CalcFields("Outstanding Balance", "Outstanding Bills", "Outstanding Interest");
                        TotalInt += Loans."Outstanding Interest";
                        //UNTIL Loans.NEXT=0;
                    end;

                    if (TotalLoans = 0) and (TotalInt = 0) then CurrReport.Skip;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if StartDate = 0D then StartDate := 20900101D;
                if EndDate = 0D then EndDate := 30501231D;

                TotalDeposits := 0;
                TotalLoans := 0;
                TotalInt := 0;
                TotalShareCapital := 0;
                TotalShareSav := 0;

                DateFilter := Format(StartDate) + '..' + Format(EndDate);
                /*Loans.RESET;
                Loans.SETRANGE("Member No.","No.");
                Loans.SETFILTER(Loans."Date Filter",DateFilter);
                IF Loans.FIND('-') THEN
                BEGIN
                  REPEAT
                Loans.CALCFIELDS("Outstanding Balance","Outstanding Bills","Outstanding Interest");
                  TotalLoans+=Loans."Outstanding Balance";
                  UNTIL Loans.NEXT=0;
                END;
                
                Loans.RESET;
                Loans.SETRANGE("Member No.","No.");
                Loans.SETFILTER(Loans."Date Filter",DateFilter);
                //Loans.SETRANGE(Loans."Date Filter",CALCDATE('-1D',StartDate),CALCDATE('-1D',EndDate));
                IF Loans.FIND('-') THEN
                BEGIN
                  REPEAT
                Loans.CALCFIELDS("Outstanding Balance","Outstanding Bills","Outstanding Interest");
                  TotalInt+=Loans."Outstanding Interest";
                  UNTIL Loans.NEXT=0;
                END;*/

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange("Member No.", Members."No.");
                SavingsAccounts.SetRange("Product Type", 'SAVINGS');
                SavingsAccounts.SetFilter(SavingsAccounts."Date Filter", DateFilter);
                //SavingsAccounts.SETRANGE(SavingsAccounts."Date Filter",CALCDATE('-1D',StartDate),CALCDATE('-1D',EndDate));
                if SavingsAccounts.Find('-') then begin
                    SavingsAccounts.CalcFields("Balance (LCY)");
                    TotalShareSav += SavingsAccounts."Balance (LCY)";
                end;

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange("Member No.", Members."No.");
                SavingsAccounts.SetRange("Product Category", SavingsAccounts."product category"::"Deposit Contribution");
                SavingsAccounts.SetFilter(SavingsAccounts."Date Filter", DateFilter);
                //SavingsAccounts.SETRANGE(SavingsAccounts."Date Filter",CALCDATE('-1D',StartDate),CALCDATE('-1D',EndDate));
                if SavingsAccounts.Find('-') then begin
                    SavingsAccounts.CalcFields("Balance (LCY)");
                    TotalDeposits += SavingsAccounts."Balance (LCY)";
                end;


                if (TotalDeposits = 0) /*AND (TotalLoans=0) AND (TotalInt=0)*/
                 and (TotalShareSav = 0) then
                    CurrReport.Skip;

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group("Date Filter")
                {
                    field("Start Date:"; StartDate)
                    {
                        ApplicationArea = All;
                    }
                    field("End Date:"; EndDate)
                    {
                        ApplicationArea = All;
                    }
                }
            }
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
        StartDate: Date;
        EndDate: Date;
        TotalInt: Decimal;
        DateFilter: Text;
        TotalShareSav: Decimal;
}
