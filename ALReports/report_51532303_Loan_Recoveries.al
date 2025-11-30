#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532303 "Loan Recoveries"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loan Recoveries.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Loans;Loans)
        {
            RequestFilterFields = Posted,"Outstanding Balance","Outstanding Interest","Loan Product Type","Date Filter";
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
            column(Picture;Company.Picture)
            {
            }
            column(Address;Company.Address)
            {
            }
            column(Company_Name;Company.Name)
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
            column(PrinciplePaid_Loans;Loans."Principle Paid")
            {
            }
            column(InterestPaid_Loans;Loans."Interest Paid")
            {
            }

            trigger OnAfterGetRecord()
            begin
                Loans.CalcFields("Principle Paid","Interest Paid");
                if (Loans."Principle Paid"=0) and (Loans."Interest Paid"=0) then
                  CurrReport.Skip;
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
        Company.Get;
        Company.CalcFields(Company.Picture);
    end;

    var
        ProductType: Text;
        MemberBiodata: Text;
        Company: Record "Company Information";
}
