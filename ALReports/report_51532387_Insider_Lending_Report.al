#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532387 "Insider Lending Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Insider Lending Report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("<Members1>";Members)
        {
            DataItemTableView = where(insider=filter(true));
            column(ReportForNavId_24; 24)
            {
            }
            dataitem(Loans;Loans)
            {
                DataItemLink = "Member No."=field("No.");
                DataItemTableView = where("Outstanding Balance"=filter(>0));
                RequestFilterFields = Posted,"Outstanding Balance","Outstanding Interest","Loan Product Type","Date Filter","Disbursement Date";
                column(ReportForNavId_1; 1)
                {
                }
                column(LoanNo_Loans;Loans."Loan No.")
                {
                }
                column(ApplicationDate_Loans;Loans."Application Date")
                {
                }
                column(LoanProductType_Loans;Loans."Loan Product Type")
                {
                }
                column(LoanProductTypeName_Loans;Loans."Loan Product Type Name")
                {
                }
                column(MemberNo_Loans;Loans."Member No.")
                {
                }
                column(MemberName_Loans;Loans."Member Name")
                {
                }
                column(Installemnt;Loans.Installments)
                {
                }
                column(RequestedAmount;Loans."Requested Amount")
                {
                }
                column(ApprovedAmount;Loans."Approved Amount")
                {
                }
                column(OutBal;Loans."Outstanding Balance")
                {
                }
                column(OutInt;Loans."Outstanding Interest")
                {
                }
                column(OutBill;Loans."Outstanding Bills")
                {
                }
                column(TotalDeposits;TotalDeposits)
                {
                }
                column(DisbursementDate_Loans;Loans."Disbursement Date")
                {
                }
                column(Installments_Loans;Loans.Installments)
                {
                }
                column(RepaymentFrequency_Loans;Loans."Repayment Frequency")
                {
                }
                column(StaffNoFarmNo;Loans."Staff No")
                {
                }
                column(AmountToDisburse_Loans;Loans."Amount To Disburse")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    
                    SavingsAccounts.Reset;
                    SavingsAccounts.SetRange("Member No.","<Members1>"."No.");
                    SavingsAccounts.SetRange("Member No.",Loans."Member No.");
                    SavingsAccounts.SetRange("Product Type",'SAVINGS');
                    //SavingsAccounts.SETFILTER(SavingsAccounts."Date Filter",DateFilter);
                    //SavingsAccounts.SETRANGE(SavingsAccounts."Date Filter",CALCDATE('-1D',StartDate),CALCDATE('-1D',EndDate));
                    if SavingsAccounts.Find('-') then
                      begin
                            SavingsAccounts.CalcFields("Balance (LCY)");
                            //TotalShareSav+=SavingsAccounts."Balance (LCY)";
                        end;
                    
                    SavingsAccounts.Reset;
                    SavingsAccounts.SetRange("Member No.","<Members1>"."No.");
                    SavingsAccounts.SetRange("Product Category",SavingsAccounts."product category"::"Deposit Contribution");
                    SavingsAccounts.SetRange("Member No.",Loans."Member No.");
                    //SavingsAccounts.SETFILTER(SavingsAccounts."Date Filter",DateFilter);
                    //SavingsAccounts.SETRANGE(SavingsAccounts."Date Filter",CALCDATE('-1D',StartDate),CALCDATE('-1D',EndDate));
                    if SavingsAccounts.Find('-') then
                      begin
                            SavingsAccounts.CalcFields("Balance (LCY)");
                            TotalDeposits:=SavingsAccounts."Balance (LCY)";
                        end;
                    
                    
                    if (TotalDeposits=0) /*AND (TotalLoans=0) AND (TotalInt=0)*/
                      then
                     //AND (TotalShareSav=0)THEN
                      CurrReport.Skip;

                end;
            }
            dataitem(Members;Members)
            {
                DataItemLink = "No."=field("No.");
                DataItemTableView = where(insider=filter(true));
                column(ReportForNavId_19; 19)
                {
                }
                column(IDNo_Members;Members."ID No.")
                {
                }
                column(Dob_Members;Members."Date of Birth")
                {
                }
            }
            dataitem("Company Information";"Company Information")
            {
                column(ReportForNavId_22; 22)
                {
                }
                column(company_Name;"Company Information".Name)
                {
                }
                column(Address;"Company Information".Address)
                {
                }
                column(Picture;"Company Information".Picture)
                {
                }
            }
            dataitem("Savings Accounts";"Savings Accounts")
            {
                DataItemLink = "Mobile No."=field("No.");
                DataItemTableView = where("Product Type"=filter('NWD'));
                column(ReportForNavId_25; 25)
                {
                }
                column(BalanceLCY_SavingsAccounts;"Savings Accounts"."Balance (LCY)")
                {
                    AutoCalcField = true;
                }
            }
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
        TotalDeposits: Decimal;
}
