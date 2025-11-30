#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532288 "Back office Repayments"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Back office Repayments.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(LoansTransferPaid;"Account Transfer Header")
        {
            DataItemTableView = where(Remarks=filter('Loan repayment'|'LOAN REPAYMENT'|'loan repayment'));
            RequestFilterFields = "Transaction Date";
            column(ReportForNavId_25; 25)
            {
            }
            column(TotalCredits_LoansTransferPaid;LoansTransferPaid."Total Credits")
            {
            }
            column(No_LoansTransferPaid;LoansTransferPaid.No)
            {
            }
            column(TransactionType_LoansTransferPaid;LoansTransferPaid."Transaction Type")
            {
            }
            column(Posted_LoansTransferPaid;LoansTransferPaid.Posted)
            {
            }
            column(TransactionDate_LoansTransferPaid;LoansTransferPaid."Transaction Date")
            {
            }
            column(Remarks_LoansTransferPaid;LoansTransferPaid.Remarks)
            {
            }
            column(Createdby_LoansTransferPaid;LoansTransferPaid."Created By")
            {
            }
            column(Authorizedby_LoansTransferPaid;LoansTransferPaid."Authorizer User ID")
            {
            }
            dataitem(AccountTransferDestination;"Account Transfer Destination")
            {
                DataItemLink = "No."=field(No);
                column(ReportForNavId_31; 31)
                {
                }
                column(DestinationLoanNo_AccountTransferDestination;AccountTransferDestination."Destination Loan No.")
                {
                }
                column(DestinantionAmount_AccountTransferAmount;AccountTransferDestination."Destination Amount")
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
