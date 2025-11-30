#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532287 "Loans Repaid-Recovery Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Loans Repaid-Recovery Summary.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(CashierLoans;"Cashier Transactions")
        {
            DataItemTableView = where(Posted=const(true),"Transaction Type"=const('CRECEIPTS'));
            RequestFilterFields = "Date Posted";
            column(ReportForNavId_1; 1)
            {
            }
            column(AccountNo_CashierLoans;CashierLoans."Account No")
            {
            }
            column(No_CashierLoans;CashierLoans.No)
            {
            }
            column(MemberNo_CashierLoans;CashierLoans."Member No.")
            {
            }
            column(AccountName_CashierLoans;CashierLoans."Account Name")
            {
            }
            column(TransactionType_CashierLoans;CashierLoans."Transaction Type")
            {
            }
            column(ProductType_CashierLoans;CashierLoans."Product Type")
            {
            }
            column(TotalCashierLoans;TotalCashierLoans)
            {
            }
            dataitem(CashierLoanLines;"Cashier Transaction Lines")
            {
                DataItemLink = "Transaction No"=field(No);
                DataItemTableView = where("Transaction Type"=filter(Repayment|"Interest Paid"));
                column(ReportForNavId_9; 9)
                {
                }
                column(LoanNo_CashierLoanLines;CashierLoanLines."Loan No")
                {
                }
                column(Amount_CashierLoanLines;CashierLoanLines.Amount)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                CashierLoans.TestField("Date Posted");
                CashierTransactionLines.Reset;
                CashierTransactionLines.SetRange("Transaction No",CashierLoans.No);
                CashierTransactionLines.SetFilter("Transaction Type",'%1|%2',CashierTransactionLines."transaction type"::Repayment,CashierTransactionLines."transaction type"::"Interest Paid");
                if CashierTransactionLines.Find('-') then repeat
                  TotalCashierLoans+=CashierTransactionLines.Amount;
                until CashierTransactionLines.Next =0;
            end;
        }
        dataitem(MobileLoans;"M-PESA Transactions")
        {
            DataItemTableView = where("Transaction Type"=filter('Loan Repayment'),Posted=const(true));
            RequestFilterFields = "Date Posted";
            column(ReportForNavId_2; 2)
            {
            }
            column(TransactionDate_MobileLoans;MobileLoans."Transaction Date")
            {
            }
            column(DocumentNo_MobileLoans;MobileLoans."Document No.")
            {
            }
            column(AccountNo_MobileLoans;MobileLoans."Account No.")
            {
            }
            column(Description_MobileLoans;MobileLoans.Description)
            {
            }
            column(Amount_MobileLoans;MobileLoans.Amount)
            {
            }

            trigger OnAfterGetRecord()
            begin
                MobileLoans.TestField("Date Posted");
                MobileLoans.Reset;
                MobileLoans.SetRange("Document No.",MobileLoans."Document No.");
                MobileLoans.SetFilter(Messages,'%1','Successful');
            end;
        }
        dataitem(AgentLoans;"Agent Transactions Two")
        {
            DataItemTableView = where("Transaction Type"=filter(LoanRepayment),Posted=const(true));
            RequestFilterFields = "Date Posted";
            column(ReportForNavId_3; 3)
            {
            }
            column(TransactionDate_AgentLoans;AgentLoans."Transaction Date")
            {
            }
            column(DocumentNo_AgentLoans;AgentLoans."Document No.")
            {
            }
            column(AccountNo_AgentLoans;AgentLoans."Account No.")
            {
            }
            column(Description_AgentLoans;AgentLoans.Description)
            {
            }
            column(LoanNo_AgentLoans;AgentLoans."Loan No")
            {
            }
            column(Amount_AgentLoans;AgentLoans.Amount)
            {
            }

            trigger OnAfterGetRecord()
            begin
                AgentLoans.TestField("Date Posted");
            end;
        }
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
            dataitem(CreditLedgerEntry;"Credit Ledger Entry")
            {
                DataItemTableView = where("Document No."=const('AUTOREC'));
                column(ReportForNavId_35; 35)
                {
                }
                column(CustomerNo_CreditLedgerEntry;CreditLedgerEntry."Customer No.")
                {
                }
                column(PostingDate_CreditLedgerEntry;CreditLedgerEntry."Posting Date")
                {
                }
                column(Amount_CreditLedgerEntry;CreditLedgerEntry.Amount)
                {
                }
                column(LoanNo_CreditLedgerEntry;CreditLedgerEntry."Loan No")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                LoansTransferPaid.TestField("Transaction Date");
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        DateFilter: Date;
        TotalCashierLoans: Decimal;
        CashierTransactionLines: Record "Cashier Transaction Lines";
}
