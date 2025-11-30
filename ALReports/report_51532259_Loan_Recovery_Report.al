#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532259 "Loan Recovery Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loan Recovery Report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Loan Recovery Modes";"Loan Recovery Modes")
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Code";
            column(ReportForNavId_7; 7)
            {
            }
            column(Code_LoanRecoveryModes;"Loan Recovery Modes".Code)
            {
            }
            column(Description_LoanRecoveryModes;"Loan Recovery Modes".Description)
            {
            }
            dataitem(Loans;Loans)
            {
                DataItemLink = "Loan No."=field("Loan No.");
                DataItemTableView = where(Posted=const(true));
                column(ReportForNavId_1; 1)
                {
                }
                column(LoanNo_Loans;Loans."Loan No.")
                {
                }
                column(MemberNo_Loans;Loans."Member No.")
                {
                }
                column(ApprovedAmount_Loans;Loans."Approved Amount")
                {
                }
                column(MemberName_Loans;Loans."Member Name")
                {
                }
                column(DisbursementDate_Loans;Loans."Disbursement Date")
                {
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
}
