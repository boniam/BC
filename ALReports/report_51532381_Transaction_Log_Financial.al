#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532381 "Transaction Log Financial"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Transaction Log Financial.rdlc';

    dataset
    {
        dataitem("Cashier Transactions";"Cashier Transactions")
        {
            DataItemTableView = where(Posted=filter(true));
            RequestFilterFields = Cashier,No;
            column(ReportForNavId_1; 1)
            {
            }
            column(No_CashierTransactions;"Cashier Transactions".No)
            {
            }
            column(AccountNo_CashierTransactions;"Cashier Transactions"."Account No")
            {
            }
            column(AccountName_CashierTransactions;"Cashier Transactions"."Account Name")
            {
            }
            column(TransactionType_CashierTransactions;"Cashier Transactions"."Transaction Type")
            {
            }
            column(Amount_CashierTransactions;"Cashier Transactions".Amount)
            {
            }
            column(Cashier_CashierTransactions;"Cashier Transactions".Cashier)
            {
            }
            column(TransactionDate_CashierTransactions;"Cashier Transactions"."Transaction Date")
            {
            }
            column(TransactionTime_CashierTransactions;"Cashier Transactions"."Transaction Time")
            {
            }
            column(Posted_CashierTransactions;"Cashier Transactions".Posted)
            {
            }
            column(NoSeries_CashierTransactions;"Cashier Transactions"."No. Series")
            {
            }
            column(ProductType_CashierTransactions;"Cashier Transactions"."Product Type")
            {
            }
            column(ChequeType_CashierTransactions;"Cashier Transactions"."Cheque Type")
            {
            }
            column(ChequeNo_CashierTransactions;"Cashier Transactions"."Cheque No")
            {
            }
            column(ChequeDate_CashierTransactions;"Cashier Transactions"."Cheque Date")
            {
            }
            column(Payee_CashierTransactions;"Cashier Transactions".Payee)
            {
            }
            column(Remarks_CashierTransactions;"Cashier Transactions".Remarks)
            {
            }
            column(Type_CashierTransactions;"Cashier Transactions".Type)
            {
            }
            column(TransactionDescription_CashierTransactions;"Cashier Transactions"."Transaction Description")
            {
            }
            column(Status_CashierTransactions;"Cashier Transactions".Status)
            {
            }
            column(DatePosted_CashierTransactions;"Cashier Transactions"."Date Posted")
            {
            }
            column(TimePosted_CashierTransactions;"Cashier Transactions"."Time Posted")
            {
            }
            column(PostedBy_CashierTransactions;"Cashier Transactions"."Posted By")
            {
            }
            column(ExpectedMaturityDate_CashierTransactions;"Cashier Transactions"."Expected Maturity Date")
            {
            }
            column(CurrencyCode_CashierTransactions;"Cashier Transactions"."Currency Code")
            {
            }
            column(PostDated_CashierTransactions;"Cashier Transactions"."Post Dated")
            {
            }
            column(BookBalance_CashierTransactions;"Cashier Transactions"."Book Balance")
            {
            }
            column(Overdraft_CashierTransactions;"Cashier Transactions".Overdraft)
            {
            }
            column(ProtectedAccount_CashierTransactions;"Cashier Transactions"."Protected Account")
            {
            }
            column(MemberNo_CashierTransactions;"Cashier Transactions"."Member No.")
            {
            }
            column(BankedBy_CashierTransactions;"Cashier Transactions"."Banked By")
            {
            }
            column(DateBanked_CashierTransactions;"Cashier Transactions"."Date Banked")
            {
            }
            column(TimeBanked_CashierTransactions;"Cashier Transactions"."Time Banked")
            {
            }
            column(ClearedBy_CashierTransactions;"Cashier Transactions"."Cleared By")
            {
            }
            column(DateCleared_CashierTransactions;"Cashier Transactions"."Date Cleared")
            {
            }
            column(TimeCleared_CashierTransactions;"Cashier Transactions"."Time Cleared")
            {
            }
            column(IDNo_CashierTransactions;"Cashier Transactions"."ID No")
            {
            }
            column(BankAccount_CashierTransactions;"Cashier Transactions"."Bank Account")
            {
            }
            column(Printed_CashierTransactions;"Cashier Transactions".Printed)
            {
            }
            column(DateFilter_CashierTransactions;"Cashier Transactions"."Date Filter")
            {
            }
            column(AvailableBalance_CashierTransactions;"Cashier Transactions"."Available Balance")
            {
            }
            column(AttemptedSelfTransaction_CashierTransactions;"Cashier Transactions"."Attempted Self Transaction")
            {
            }
            column(ResponsibilityCenter_CashierTransactions;"Cashier Transactions"."Responsibility Center")
            {
            }
            column(ChangeLog_CashierTransactions;"Cashier Transactions"."Change Log")
            {
            }
            column(ChequeStatus_CashierTransactions;"Cashier Transactions"."Cheque Status")
            {
            }
            column(BankersChequeNo_CashierTransactions;"Cashier Transactions"."Bankers Cheque No")
            {
            }
            column(GlobalDimension1Code_CashierTransactions;"Cashier Transactions"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_CashierTransactions;"Cashier Transactions"."Global Dimension 2 Code")
            {
            }
            column(AllocatedAmount_CashierTransactions;"Cashier Transactions"."Allocated Amount")
            {
            }
            column(FingerPrintVerified_CashierTransactions;"Cashier Transactions"."FingerPrint Verified")
            {
            }
            column(SystemGeneratedGuid_CashierTransactions;"Cashier Transactions".SystemGeneratedGuid)
            {
            }
            column(Select_CashierTransactions;"Cashier Transactions".Select)
            {
            }
            column(DiscountingAmount_CashierTransactions;"Cashier Transactions"."Discounting Amount")
            {
            }
            column(DiscountedAmount_CashierTransactions;"Cashier Transactions"."Discounted Amount")
            {
            }
            column(ExpiryDate_CashierTransactions;"Cashier Transactions"."Expiry Date")
            {
            }
            column(SigningInstructions_CashierTransactions;"Cashier Transactions"."Signing Instructions")
            {
            }
            column(TillName_CashierTransactions;"Cashier Transactions"."Till Name")
            {
            }
            column(ProductCategory_CashierTransactions;"Cashier Transactions"."Product Category")
            {
            }
            column(TillCode_CashierTransactions;"Cashier Transactions"."Till Code")
            {
            }
            column(NewAccountBalance_CashierTransactions;"Cashier Transactions"."New Account Balance")
            {
            }
            column(EmployerCode_CashierTransactions;"Cashier Transactions"."Employer Code")
            {
            }
            column(Dublicate_CashierTransactions;"Cashier Transactions".Dublicate)
            {
            }
            column(ChequeIssueingBank_CashierTransactions;"Cashier Transactions"."Cheque Issueing Bank")
            {
            }
            column(ClearingCharge_CashierTransactions;"Cashier Transactions"."Clearing Charge")
            {
            }
            column(FingerPrintRegistered_CashierTransactions;"Cashier Transactions"."Finger Print Registered")
            {
            }
            column(CName;CompanyInformation.Name)
            {
            }
            column(CPic;CompanyInformation.Picture)
            {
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

    trigger OnPreReport()
    begin
        CompanyInformation.Get;
        CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";
}
