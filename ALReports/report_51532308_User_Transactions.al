#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532308 "User Transactions"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/User Transactions.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("User Setup"; "User Setup")
        {
            RequestFilterFields = "User ID", "Global Dimension 2 Code";
            column(ReportForNavId_26; 26)
            {
            }
            column(UserID_UserSetup; "User Setup"."User ID")
            {
            }
            column(ApproverID_UserSetup; "User Setup"."Approver ID")
            {
            }
            column(GlobalDimension1Code_UserSetup; "User Setup"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_UserSetup; "User Setup"."Global Dimension 2 Code")
            {
            }
            column(UnlimitedImprestSurrAmtAppr_UserSetup; "User Setup"."Unlimited ImprestSurr Amt Appr")
            {
            }
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(us; UserId)
            {
            }
            column(date; Format(Today, 0, 4))
            {
            }
            column(CompName; COMPANYNAME)
            {
            }
            column(sno; Sno)
            {
            }
            column(FromDate; FromDate)
            {
            }
            column(ToDate; ToDate)
            {
            }
            column(IssueToTeller; IssueToTeller)
            {
            }
            column(CashWithdrawals; CashWithdrawals)
            {
            }
            column(CashDeposits; CashDeposits)
            {
            }
            column(LoanRepayments; LoanRepayments)
            {
            }
            column(SavingsChequeDeposits; SavingsChequeDeposits)
            {
            }
            column(DebtorsChequeDeposits; DebtorsChequeDeposits)
            {
            }
            column(BankersCheques; BankersCheques)
            {
            }
            column(LipaNaMpesa; LipaNaMpesa)
            {
            }
            column(DebtorsCashDeposits; DebtorsCashDeposits)
            {
            }
            column(OtherDebtorsReceipts; OtherDebtorsReceipts)
            {
            }
            column(TheUser; TheUser)
            {
            }
            column(ReturnToTreasury; ReturnToTreasury)
            {
            }
            column(ImprestPayments; ImprestPayments)
            {
            }
            column(OtherPayments; PettyCashPayments)
            {
            }
            column(PaymentVouchers; PaymentVouchers)
            {
            }
            column(TotalTillBalance; TotalTillBalance)
            {
            }
            column(TotalTillAsAt; TotalTillAsAt)
            {
            }
            column(AsAt; Asat)
            {
            }
            column(CapturedLoans; CapturedLoans)
            {
            }
            column(TreasuryCashierTransactionsC; TreasuryCashierTransactionsCount)
            {
            }
            column(LoanAmount; LoanAmount)
            {
            }
            column(CashWithdrawalsCount; CashWithdrawalsCount)
            {
            }
            column(CashDepositsCount; CashDepositsCount)
            {
            }
            column(LoanRepaymentsCount; LoanRepaymentsCount)
            {
            }
            column(SavingsChequeDepositsCount; SavingsChequeDepositsCount)
            {
            }
            column(DebtorsChequeDepositsCount; DebtorsChequeDepositsCount)
            {
            }
            column(BankersChequesCount; BankersChequescount)
            {
            }
            column(LipaNaMpesaCount; LipaNaMpesaCount)
            {
            }
            column(DebtorsCashDepositsCount; DebtorsCashDepositsCount)
            {
            }
            column(OtherDebtorsReceiptsCount; OtherDebtorsReceiptsCount)
            {
            }
            column(ReturnToTreasuryCount; ReturnToTreasuryCount)
            {
            }
            column(ImprestPaymentsCount; ImprestPaymentsCount)
            {
            }
            column(OtherPaymentsCount; PettyCashPaymentsCount)
            {
            }
            column(PaymentVouchersCount; PaymentVouchersCount)
            {
            }
            dataitem(LoansR; Loans)
            {
                DataItemLink = "Captured By" = field("User ID");
                column(ReportForNavId_36; 36)
                {
                }
                column(LoanNo_LoansR; LoansR."Loan No.")
                {
                }
                column(ApplicationDate_LoansR; LoansR."Application Date")
                {
                }
                column(LoanProductType_LoansR; LoansR."Loan Product Type")
                {
                }
                column(MemberNo_LoansR; LoansR."Member No.")
                {
                }
                column(RequestedAmount_LoansR; LoansR."Requested Amount")
                {
                }
                column(ApprovedAmount_LoansR; LoansR."Approved Amount")
                {
                }
                column(Interest_LoansR; LoansR.Interest)
                {
                }
                column(MemberName_LoansR; LoansR."Member Name")
                {
                }
                column(Installments_LoansR; LoansR.Installments)
                {
                }
                column(DisbursementDate_LoansR; LoansR."Disbursement Date")
                {
                }
                column(OutstandingBalance_LoansR; LoansR."Outstanding Balance")
                {
                }
                column(OutstandingInterest_LoansR; LoansR."Outstanding Interest")
                {
                }
                column(GlobalDimension1Code_LoansR; LoansR."Global Dimension 1 Code")
                {
                }
                column(GlobalDimension2Code_LoansR; LoansR."Global Dimension 2 Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if (LoansR."Application Date" >= FromDate) and (LoansR."Application Date" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }
            dataitem(CashierTransactionsCW; "Cashier Transactions")
            {
                DataItemLink = Cashier = field("User ID");
                DataItemTableView = where(Type = filter("Cash Withdrawal"));
                column(ReportForNavId_64; 64)
                {
                }
                column(No_CashierTransactionsCW; CashierTransactionsCW.No)
                {
                }
                column(AccountNo_CashierTransactionsCW; CashierTransactionsCW."Account No")
                {
                }
                column(AccountName_CashierTransactionsCW; CashierTransactionsCW."Account Name")
                {
                }
                column(Amount_CashierTransactionsCW; CashierTransactionsCW.Amount)
                {
                }
                column(Cashier_CashierTransactionsCW; CashierTransactionsCW.Cashier)
                {
                }
                column(TransactionDate_CashierTransactionsCW; CashierTransactionsCW."Transaction Date")
                {
                }
                column(Posted_CashierTransactionsCW; CashierTransactionsCW.Posted)
                {
                }
                column(Type_CashierTransactionsCW; CashierTransactionsCW.Type)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if (CashierTransactionsCW."Transaction Date" >= FromDate) and (CashierTransactionsCW."Transaction Date" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }
            dataitem(CashierTransactionsCD; "Cashier Transactions")
            {
                DataItemLink = Cashier = field("User ID");
                DataItemTableView = where(Type = filter("Cash Deposit"));
                column(ReportForNavId_79; 79)
                {
                }
                column(No_CashierTransactionsCD; CashierTransactionsCD.No)
                {
                }
                column(AccountNo_CashierTransactionsCD; CashierTransactionsCD."Account No")
                {
                }
                column(AccountName_CashierTransactionsCD; CashierTransactionsCD."Account Name")
                {
                }
                column(Amount_CashierTransactionsCD; CashierTransactionsCD.Amount)
                {
                }
                column(Cashier_CashierTransactionsCD; CashierTransactionsCD.Cashier)
                {
                }
                column(TransactionDate_CashierTransactionsCD; CashierTransactionsCD."Transaction Date")
                {
                }
                column(Posted_CashierTransactionsCD; CashierTransactionsCD.Posted)
                {
                }
                column(Type_CashierTransactionsCD; CashierTransactionsCD.Type)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if (CashierTransactionsCD."Transaction Date" >= FromDate) and (CashierTransactionsCD."Transaction Date" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }
            dataitem(CashierTransactionsCHD; "Cashier Transactions")
            {
                DataItemLink = Cashier = field("User ID");
                DataItemTableView = where(Type = filter("Cheque Deposit"));
                column(ReportForNavId_87; 87)
                {
                }
                column(No_CashierTransactionsCHD; CashierTransactionsCHD.No)
                {
                }
                column(AccountNo_CashierTransactionsCHD; CashierTransactionsCHD."Account No")
                {
                }
                column(AccountName_CashierTransactionsCHD; CashierTransactionsCHD."Account Name")
                {
                }
                column(Amount_CashierTransactionsCHD; CashierTransactionsCHD.Amount)
                {
                }
                column(Cashier_CashierTransactionsCHD; CashierTransactionsCHD.Cashier)
                {
                }
                column(TransactionDate_CashierTransactionsCHD; CashierTransactionsCHD."Transaction Date")
                {
                }
                column(Posted_CashierTransactionsCHD; CashierTransactionsCHD.Posted)
                {
                }
                column(Type_CashierTransactionsCHD; CashierTransactionsCHD.Type)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if (CashierTransactionsCHD."Transaction Date" >= FromDate) and (CashierTransactionsCHD."Transaction Date" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }
            dataitem(CashierTransactionsCR; "Cashier Transactions")
            {
                DataItemLink = Cashier = field("User ID");
                DataItemTableView = where(Type = filter("Credit Receipt"));
                column(ReportForNavId_95; 95)
                {
                }
                column(No_CashierTransactionsCR; CashierTransactionsCR.No)
                {
                }
                column(AccountNo_CashierTransactionsCR; CashierTransactionsCR."Account No")
                {
                }
                column(AccountName_CashierTransactionsCR; CashierTransactionsCR."Account Name")
                {
                }
                column(Amount_CashierTransactionsCR; CashierTransactionsCR.Amount)
                {
                }
                column(Cashier_CashierTransactionsCR; CashierTransactionsCR.Cashier)
                {
                }
                column(TransactionDate_CashierTransactionsCR; CashierTransactionsCR."Transaction Date")
                {
                }
                column(Posted_CashierTransactionsCR; CashierTransactionsCR.Posted)
                {
                }
                column(Type_CashierTransactionsCR; CashierTransactionsCR.Type)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if (CashierTransactionsCR."Transaction Date" >= FromDate) and (CashierTransactionsCR."Transaction Date" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }
            dataitem("AccountTransfer Header"; "Account Transfer Header")
            {
                DataItemLink = "Created By" = field("User ID");
                column(ReportForNavId_100; 100)
                {
                }
                column(No_AccountTransferHeader; "AccountTransfer Header".No)
                {
                }
                column(TransactionDate_AccountTransferHeader; "AccountTransfer Header"."Transaction Date")
                {
                }
                column(TransactionType_AccountTransferHeader; "AccountTransfer Header"."Transaction Type")
                {
                }
                column(Posted_AccountTransferHeader; "AccountTransfer Header".Posted)
                {
                }
                column(Remarks_AccountTransferHeader; "AccountTransfer Header".Remarks)
                {
                }
                column(CreatedBy_AccountTransferHeader; "AccountTransfer Header"."Created By")
                {
                }
                column(GlobalDimension1Code_AccountTransferHeader; "AccountTransfer Header"."Global Dimension 1 Code")
                {
                }
                column(GlobalDimension2Code_AccountTransferHeader; "AccountTransfer Header"."Global Dimension 2 Code")
                {
                }
                column(TotalDebits_AccountTransferHeader; "AccountTransfer Header"."Total Debits")
                {
                }
                column(TotalCredits_AccountTransferHeader; "AccountTransfer Header"."Total Credits")
                {
                }
                column(MemberNo_AccountTransferHeader; "AccountTransfer Header"."Member No")
                {
                }
                column(TransferType_AccountTransferHeader; "AccountTransfer Header"."Transfer Type")
                {
                }

                trigger OnAfterGetRecord()
                begin

                    if ("AccountTransfer Header"."Transaction Date" >= FromDate) and ("AccountTransfer Header"."Transaction Date" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }
            dataitem("Payments Header"; "Payments Header")
            {
                DataItemLink = Cashier = field("User ID");
                DataItemTableView = where("Payment Type" = filter(Normal));
                column(ReportForNavId_105; 105)
                {
                }
                column(No_PaymentsHeader; "Payments Header"."No.")
                {
                }
                column(Date_PaymentsHeader; "Payments Header".Date)
                {
                }
                column(Payee_PaymentsHeader; "Payments Header".Payee)
                {
                }
                column(OnBehalfOf_PaymentsHeader; "Payments Header"."On Behalf Of")
                {
                }
                column(Posted_PaymentsHeader; "Payments Header".Posted)
                {
                }
                column(TotalPaymentAmount_PaymentsHeader; "Payments Header"."Total Payment Amount")
                {
                }
                column(PayMode_PaymentsHeader; "Payments Header"."Pay Mode")
                {
                }
                column(AccountNo_PaymentsHeader; "Payments Header"."Account No.")
                {
                }
                column(PaymentNarration_PaymentsHeader; "Payments Header"."Payment Narration")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if ("Payments Header"."Date Posted" >= FromDate) and ("Payments Header"."Date Posted" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }
            dataitem(PT; "Payments Header")
            {
                DataItemLink = Cashier = field("User ID");
                DataItemTableView = where("Payment Type" = filter("Petty Cash"));
                column(ReportForNavId_132; 132)
                {
                }
                column(No_PT; PT."No.")
                {
                }
                column(Date_PT; PT.Date)
                {
                }
                column(Payee_PT; PT.Payee)
                {
                }
                column(OnBehalfOf_PT; PT."On Behalf Of")
                {
                }
                column(Posted_PT; PT.Posted)
                {
                }
                column(TotalPaymentAmount_PT; PT."Total Payment Amount")
                {
                }
                column(PayMode_PT; PT."Pay Mode")
                {
                }
                column(AccountNo_PT; PT."Account No.")
                {
                }
                column(PaymentNarration_PT; PT."Payment Narration")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if (PT."Date Posted" >= FromDate) and (PT."Date Posted" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }
            dataitem(ReceiptS; "Receipts Header")
            {
                DataItemLink = Cashier = field("User ID");
                column(ReportForNavId_133; 133)
                {
                }
                column(No_ReceiptS; ReceiptS."No.")
                {
                }
                column(Date_ReceiptS; ReceiptS.Date)
                {
                }
                column(Cashier_ReceiptS; ReceiptS.Cashier)
                {
                }
                column(DatePosted_ReceiptS; ReceiptS."Date Posted")
                {
                }
                column(Posted_ReceiptS; ReceiptS.Posted)
                {
                }
                column(ReceivedFrom_ReceiptS; ReceiptS."Received From")
                {
                }
                column(AmountRecieved_ReceiptS; ReceiptS."Amount Recieved")
                {
                }
                column(TotalAmount_ReceiptS; ReceiptS."Total Amount")
                {
                }
                column(PostedBy_ReceiptS; ReceiptS."Posted By")
                {
                }

                trigger OnAfterGetRecord()
                begin

                    if (ReceiptS."Date Posted" >= FromDate) and (ReceiptS."Date Posted" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }
            dataitem("Salary Header"; "Salary Header")
            {
                DataItemLink = "Posted By" = field("User ID");
                column(ReportForNavId_143; 143)
                {
                }
                column(No_SalaryHeader; "Salary Header".No)
                {
                }
                column(DateEntered_SalaryHeader; "Salary Header"."Date Entered")
                {
                }
                column(Remarks_SalaryHeader; "Salary Header".Remarks)
                {
                }
                column(Postingdate_SalaryHeader; "Salary Header"."Posting date")
                {
                }
                column(AccountNo_SalaryHeader; "Salary Header"."Account No")
                {
                }
                column(Amount_SalaryHeader; "Salary Header".Amount)
                {
                }
                column(ScheduledAmount_SalaryHeader; "Salary Header"."Scheduled Amount")
                {
                }
                column(TotalCount_SalaryHeader; "Salary Header"."Total Count")
                {
                }
                column(AccountName_SalaryHeader; "Salary Header"."Account Name")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if ("Salary Header"."Date Entered" >= FromDate) and ("Salary Header"."Date Entered" <= ToDate) then
                        myint := 1 else
                        CurrReport.Skip;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                IssueToTeller := 0;
                ReturnToTreasury := 0;
                CashWithdrawals := 0;
                CashDeposits := 0;
                LoanRepayments := 0;
                SavingsChequeDeposits := 0;
                DebtorsChequeDeposits := 0;
                OtherDebtorsReceipts := 0;
                DebtorsCashDeposits := 0;
                LipaNaMpesa := 0;
                ImprestPayments := 0;
                PettyCashPayments := 0;
                PaymentVouchers := 0;

                IssueToTellerCount := 0;
                ReturnToTreasuryCount := 0;
                CashWithdrawalsCount := 0;
                CashDepositsCount := 0;
                LoanRepaymentsCount := 0;
                SavingsChequeDepositsCount := 0;
                DebtorsChequeDepositsCount := 0;
                OtherDebtorsReceiptsCount := 0;
                DebtorsCashDepositsCount := 0;
                LipaNaMpesaCount := 0;
                ImprestPaymentsCount := 0;
                PettyCashPaymentsCount := 0;
                PaymentVouchersCount := 0;
                BankersChequescount := 0;

                TotalTillBalance := 0;
                TotalTillAsAt := 0;
                CapturedLoans := 0;
                LoanAmount := 0;
                TreasuryCashierTransactionsCount := 0;
                Asat := '';
                UserSetup.Get(UserId);
                Asat := '..' + Format(ToDate);
                TheUser := "User Setup".GetFilters();
                if TheUser = '' then Error('Kindly specify the user');
                // IF UserSetup."User Privilege"<>UserSetup."User Privilege"::"1" THEN
                //  BEGIN
                //    //MESSAGE(TheUser);
                //    //MESSAGE(USERID);
                //    //IF TheUser<>USERID THEN ERROR('You can only check your own summary');
                //    END;
                TreasuryCashierTransactions.Reset;
                //TreasuryCashierTransactions.SETRANGE("Transaction Type",TreasuryCashierTransactions."Transaction Type"::"Issue To Teller");
                TreasuryCashierTransactions.SetRange("Received By", "User Setup"."User ID");
                TreasuryCashierTransactions.SetRange("Date Received", FromDate, ToDate);
                TreasuryCashierTransactions.SetRange(Posted, true);
                if TreasuryCashierTransactions.Find('-') then begin
                    repeat
                        BankAccountLedgerEntry.Reset;
                        BankAccountLedgerEntry.SetRange("Document No.", TreasuryCashierTransactions.No);
                        BankAccountLedgerEntry.SetRange(Reversed, false);
                        if BankAccountLedgerEntry.Find('-') then begin
                            //TreasuryCashierTransactions.CALCSUMS(Amount);
                            IssueToTeller += TreasuryCashierTransactions.Amount;
                            IssueToTellerCount += 1;
                            TreasuryCashierTransactionsCount += 1;
                        end;
                    until TreasuryCashierTransactions.Next = 0;
                end;

                Loans.Reset;
                //TreasuryCashierTransactions.SETRANGE("Transaction Type",TreasuryCashierTransactions."Transaction Type"::"Issue To Teller");
                Loans.SetRange("Captured By", "User Setup"."User ID");
                Loans.SetRange("Application Date", FromDate, ToDate);
                //Loans.SETRANGE(Posted,TRUE);
                if Loans.Find('-') then begin
                    repeat
                        LoanAmount += Loans."Approved Amount";
                        CapturedLoans += 1;
                    until Loans.Next = 0;
                end;


                CashierTransactions.Reset;
                CashierTransactions.SetRange(Cashier, "User Setup"."User ID");
                CashierTransactions.SetRange("Transaction Date", FromDate, ToDate);
                CashierTransactions.SetRange(Posted, true);
                CashierTransactions.SetRange(Type, CashierTransactions.Type::"Cash Withdrawal");
                if CashierTransactions.Find('-') then begin
                    BankAccountLedgerEntry.Reset;
                    BankAccountLedgerEntry.SetRange("Document No.", CashierTransactions.No);
                    BankAccountLedgerEntry.SetRange(Reversed, false);
                    if BankAccountLedgerEntry.Find('-') then begin
                        CashierTransactions.CalcSums(Amount);
                        CashWithdrawals := CashierTransactions.Amount;
                        CashWithdrawalsCount := CashierTransactions.Count;
                    end;
                end;

                CashierTransactions.Reset;
                CashierTransactions.SetRange(Cashier, "User Setup"."User ID");
                CashierTransactions.SetRange("Transaction Date", FromDate, ToDate);
                CashierTransactions.SetRange(Posted, true);
                CashierTransactions.SetRange(Type, CashierTransactions.Type::"Cash Deposit");
                if CashierTransactions.Find('-') then begin
                    BankAccountLedgerEntry.Reset;
                    BankAccountLedgerEntry.SetRange("Document No.", CashierTransactions.No);
                    BankAccountLedgerEntry.SetRange(Reversed, false);
                    if BankAccountLedgerEntry.Find('-') then begin
                        CashierTransactions.CalcSums(Amount);
                        CashDeposits := CashierTransactions.Amount;
                        CashDepositsCount := CashierTransactions.Count;
                    end;
                end;

                CashierTransactions.Reset;
                CashierTransactions.SetRange(Cashier, "User Setup"."User ID");
                CashierTransactions.SetRange(Posted, true);
                CashierTransactions.SetRange("Transaction Date", FromDate, ToDate);
                CashierTransactions.SetRange(Type, CashierTransactions.Type::"Credit Receipt");
                if CashierTransactions.Find('-') then begin
                    BankAccountLedgerEntry.Reset;
                    BankAccountLedgerEntry.SetRange("Document No.", CashierTransactions.No);
                    BankAccountLedgerEntry.SetRange(Reversed, false);
                    if BankAccountLedgerEntry.Find('-') then begin
                        CashierTransactions.CalcSums(Amount);
                        LoanRepayments := CashierTransactions.Amount;
                        LoanRepaymentsCount := CashierTransactions.Count;
                    end;
                end;
                CashierTransactions.Reset;
                CashierTransactions.SetRange(Cashier, "User Setup"."User ID");
                CashierTransactions.SetRange(Posted, true);
                CashierTransactions.SetRange("Transaction Date", FromDate, ToDate);
                CashierTransactions.SetRange(Type, CashierTransactions.Type::"Cheque Deposit");
                if CashierTransactions.Find('-') then begin
                    BankAccountLedgerEntry.Reset;
                    BankAccountLedgerEntry.SetRange("Document No.", CashierTransactions.No);
                    BankAccountLedgerEntry.SetRange(Reversed, false);
                    if BankAccountLedgerEntry.Find('-') then begin
                        CashierTransactions.CalcSums(Amount);
                        SavingsChequeDeposits := CashierTransactions.Amount;
                        SavingsChequeDepositsCount := CashierTransactions.Count;
                    end;
                end;

                CashierTransactions.Reset;
                CashierTransactions.SetRange(Cashier, "User Setup"."User ID");
                CashierTransactions.SetRange("Transaction Date", FromDate, ToDate);
                CashierTransactions.SetRange(Posted, true);
                CashierTransactions.SetRange(Type, CashierTransactions.Type::"Bankers Cheque");
                if CashierTransactions.Find('-') then begin
                    BankAccountLedgerEntry.Reset;
                    BankAccountLedgerEntry.SetRange("External Document No.", CashierTransactions.No);
                    BankAccountLedgerEntry.SetRange(Reversed, false);
                    if BankAccountLedgerEntry.Find('-') then begin
                        CashierTransactions.CalcSums(Amount);
                        BankersCheques := CashierTransactions.Amount;
                        BankersChequescount := CashierTransactions.Count;
                    end;
                end;
                ReceiptsHeader.Reset;
                ReceiptsHeader.SetRange(Posted, true);
                ReceiptsHeader.SetRange("Posted By", "User Setup"."User ID");
                ReceiptsHeader.SetRange("Date Posted", FromDate, ToDate);
                if ReceiptsHeader.Find('-') then begin
                    repeat
                        ReceiptLine.SetRange("Pay Mode", ReceiptLine."pay mode"::Cheque);
                        ReceiptLine.SetRange(No, ReceiptsHeader."No.");
                        if ReceiptLine.Find('-') then begin
                            BankAccountLedgerEntry.Reset;
                            BankAccountLedgerEntry.SetRange("Document No.", ReceiptLine."Cheque/Deposit Slip No");
                            BankAccountLedgerEntry.SetRange(Reversed, false);
                            if BankAccountLedgerEntry.Find('-') then begin
                                ReceiptLine.CalcSums(Amount);
                                DebtorsChequeDeposits := ReceiptLine.Amount;
                                DebtorsChequeDepositsCount += 1;
                            end;
                        end;
                    until ReceiptsHeader.Next = 0;
                end;


                ReceiptsHeader.Reset;
                ReceiptsHeader.SetRange(Posted, true);
                ReceiptsHeader.SetRange("Posted By", "User Setup"."User ID");
                ReceiptsHeader.SetRange("Date Posted", FromDate, ToDate);
                if ReceiptsHeader.Find('-') then begin
                    repeat
                        ReceiptLine.SetRange("Pay Mode", ReceiptLine."pay mode"::Cash);
                        ReceiptLine.SetRange(No, ReceiptsHeader."No.");
                        if ReceiptLine.Find('-') then begin
                            BankAccountLedgerEntry.Reset;
                            BankAccountLedgerEntry.SetRange("Document No.", ReceiptLine."Cheque/Deposit Slip No");
                            BankAccountLedgerEntry.SetRange(Reversed, false);
                            if BankAccountLedgerEntry.Find('-') then begin
                                ReceiptLine.CalcSums(Amount);
                                DebtorsCashDeposits := ReceiptLine.Amount;
                                DebtorsCashDepositsCount += 1;
                            end;
                        end;
                    until ReceiptsHeader.Next = 0;
                end;


                ReceiptsHeader.Reset;
                ReceiptsHeader.SetRange(Posted, true);
                ReceiptsHeader.SetRange("Posted By", "User Setup"."User ID");
                ReceiptsHeader.SetRange("Date Posted", FromDate, ToDate);
                if ReceiptsHeader.Find('-') then begin
                    repeat
                        ReceiptLine.SetRange("Pay Mode", ReceiptLine."pay mode"::PAYBILL);
                        ReceiptLine.SetRange(No, ReceiptsHeader."No.");
                        if ReceiptLine.Find('-') then begin
                            BankAccountLedgerEntry.Reset;
                            BankAccountLedgerEntry.SetRange("Document No.", ReceiptLine."Cheque/Deposit Slip No");
                            BankAccountLedgerEntry.SetRange(Reversed, false);
                            if BankAccountLedgerEntry.Find('-') then begin
                                ReceiptLine.CalcSums(Amount);
                                LipaNaMpesa := ReceiptLine.Amount;
                                LipaNaMpesaCount += 1;
                            end;
                        end;
                    until ReceiptsHeader.Next = 0;
                end;


                ReceiptsHeader.Reset;
                ReceiptsHeader.SetRange(Posted, true);
                ReceiptsHeader.SetRange("Posted By", "User Setup"."User ID");
                ReceiptsHeader.SetRange("Date Posted", FromDate, ToDate);
                if ReceiptsHeader.Find('-') then begin
                    repeat
                        ReceiptLine.SetFilter("Pay Mode", '<>%1|%2|%3', ReceiptLine."pay mode"::Cash, ReceiptLine."pay mode"::Cheque, ReceiptLine."pay mode"::PAYBILL);
                        ReceiptLine.SetRange(No, ReceiptsHeader."No.");
                        if ReceiptLine.Find('-') then begin
                            BankAccountLedgerEntry.Reset;
                            BankAccountLedgerEntry.SetRange("Document No.", ReceiptLine."Cheque/Deposit Slip No");
                            BankAccountLedgerEntry.SetRange(Reversed, false);
                            if BankAccountLedgerEntry.Find('-') then begin
                                ReceiptLine.CalcSums(Amount);
                                OtherDebtorsReceipts := ReceiptLine.Amount;
                                OtherDebtorsReceiptsCount += 1;
                            end;
                        end;
                    until ReceiptsHeader.Next = 0;
                end;
                TreasuryCashierTransactions.Reset;
                //TreasuryCashierTransactions.SETRANGE("Transaction Type",TreasuryCashierTransactions."Transaction Type"::"Issue To Teller");
                TreasuryCashierTransactions.SetRange("Issued By", "User Setup"."User ID");
                TreasuryCashierTransactions.SetRange("Date Issued", FromDate, ToDate);
                TreasuryCashierTransactions.SetRange(Posted, true);
                if TreasuryCashierTransactions.Find('-') then begin
                    repeat
                        BankAccountLedgerEntry.Reset;
                        BankAccountLedgerEntry.SetRange("Document No.", TreasuryCashierTransactions.No);
                        BankAccountLedgerEntry.SetRange(Reversed, false);
                        if BankAccountLedgerEntry.Find('-') then begin
                            //TreasuryCashierTransactions.CALCSUMS(Amount);
                            ReturnToTreasury += TreasuryCashierTransactions.Amount;
                            ReturnToTreasuryCount += 1;


                        end;
                    until TreasuryCashierTransactions.Next = 0;
                end;
                // IF BankingUserTemplate.GET("User Setup"."User ID") THEN BEGIN
                BankAccount.Reset;
                BankAccount.SetRange("No.", BankingUserTemplate."Default  Bank");
                if BankAccount.Find('-') then begin
                    BankAccount.CalcFields("Balance (LCY)");
                    TotalTillBalance := BankAccount."Balance (LCY)";
                end;
                InterBankTransfers.Reset;
                InterBankTransfers.SetRange("Posted By", "User Setup"."User ID");//"Paying Account",BankingUserTemplate."Default  Bank");
                InterBankTransfers.SetRange(Posted, true);
                InterBankTransfers.SetRange("Date Posted", FromDate, ToDate);
                if InterBankTransfers.Find('-') then begin
                    repeat
                        BankAccountLedgerEntry.Reset;
                        BankAccountLedgerEntry.SetRange("Document No.", InterBankTransfers.No);
                        BankAccountLedgerEntry.SetRange(Reversed, false);
                        if BankAccountLedgerEntry.Find('-') then begin
                            ImprestPayments += InterBankTransfers.Amount;
                            ImprestPaymentsCount += 1;
                        end;
                    until InterBankTransfers.Next = 0;
                end;
                // END;


                //IF BankingUserTemplate.GET("User Setup"."User ID") THEN BEGIN
                Asat := '..' + Format(ToDate);
                BankAccounts.Reset;
                BankAccounts.SetRange("No.", BankingUserTemplate."Default  Bank");
                BankAccounts.SetFilter("Date Filter", '..' + Format(ToDate));
                if BankAccounts.Find('-') then begin
                    BankAccounts.CalcFields("Balance at Date (LCY)");
                    TotalTillAsAt := BankAccounts."Balance at Date (LCY)";
                end;
                PaymentsHeader.Reset;
                PaymentsHeader.SetRange("Payment Type", PaymentsHeader."payment type"::"Petty Cash");
                PaymentsHeader.SetRange("Posted By", "User Setup"."User ID");//"Paying Bank Account",BankingUserTemplate."Default  Bank");
                PaymentsHeader.SetRange("Date Posted", FromDate, ToDate);
                PaymentsHeader.SetRange(Posted, true);
                if PaymentsHeader.Find('-') then begin
                    repeat
                        PaymentsHeader.CalcFields("Total Net Amount");
                        BankAccountLedgerEntry.Reset;
                        BankAccountLedgerEntry.SetRange("Document No.", PaymentsHeader."No.");
                        BankAccountLedgerEntry.SetRange(Reversed, false);
                        if BankAccountLedgerEntry.Find('-') then begin
                            PettyCashPayments += PaymentsHeader."Total Net Amount";
                            PettyCashPaymentsCount += 1;
                        end;
                    until PaymentsHeader.Next = 0;
                end;
                //  END;


                //IF BankingUserTemplate.GET("User Setup"."User ID") THEN BEGIN

                PaymentsHeader.Reset;
                PaymentsHeader.SetFilter("Payment Type", '<>%1', PaymentsHeader."payment type"::"Petty Cash");
                PaymentsHeader.SetRange("Posted By", "User Setup"."User ID");//"Paying Bank Account",BankingUserTemplate."Default  Bank");
                PaymentsHeader.SetRange(Posted, true);
                PaymentsHeader.SetRange("Date Posted", FromDate, ToDate);
                if PaymentsHeader.Find('-') then begin
                    repeat
                        PaymentsHeader.CalcFields("Total Payment Amount");
                        //MESSAGE(FORMat(PaymentsHeader."No."));
                        BankAccountLedgerEntry.Reset;
                        BankAccountLedgerEntry.SetRange("Document No.", PaymentsHeader."No.");
                        BankAccountLedgerEntry.SetRange(Reversed, false);
                        if BankAccountLedgerEntry.Find('-') then begin
                            PaymentVouchers += PaymentsHeader."Total Payment Amount";
                            PaymentVouchersCount += 1;
                        end;
                    until PaymentsHeader.Next = 0;
                end;
                // END;
            end;

            trigger OnPreDataItem()
            begin
                if FromDate = 0D then Error('Kindly specify the start date filter');
                if ToDate = 0D then Error('Kindly specify the end date filter');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("From Date"; FromDate)
                {
                    ApplicationArea = All;
                }
                field("To Date"; ToDate)
                {
                    ApplicationArea = All;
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

    var
        CompanyInfo: Record "Company Information";
        GD2: Code[20];
        GD2Name: Text;
        DimensionValue: Record "Dimension Value";
        Sno: Integer;
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        ProductName: Text;
        ProductFactory: Record "Product Factory";
        FromDate: Date;
        ToDate: Date;
        IssueToTeller: Decimal;
        ReturnToTreasury: Decimal;
        TreasuryCashierTransactions: Record "Treasury Cashier Transactions";
        CashierTransactions: Record "Cashier Transactions";
        CashWithdrawals: Decimal;
        CashDeposits: Decimal;
        LoanRepayments: Decimal;
        SavingsChequeDeposits: Decimal;
        DebtorsChequeDeposits: Decimal;
        BankersCheques: Decimal;
        ReceiptLine: Record "Receipt Line";
        ReceiptsHeader: Record "Receipts Header";
        DebtorsCashDeposits: Decimal;
        OtherDebtorsReceipts: Decimal;
        LipaNaMpesa: Decimal;
        TheUser: Text;
        InterBankTransfers: Record "InterBank Transfers";
        ImprestPayments: Decimal;
        BankingUserTemplate: Record "Banking User Template";
        PettyCashPayments: Decimal;
        PaymentVouchers: Decimal;
        PaymentsHeader: Record "Payments Header";
        TotalTillBalance: Decimal;
        BankAccount: Record "Bank Account";
        TotalTillAsAt: Decimal;
        Asat: Text;
        BankAccounts: Record "Bank Account";
        UserSetup: Record "User Setup";
        CapturedLoans: Integer;
        Loans: Record Loans;
        LoanAmount: Decimal;
        TreasuryCashierTransactionsCount: Integer;
        IssueToTellerCount: Integer;
        ReturnToTreasuryCount: Integer;
        CashWithdrawalsCount: Integer;
        CashDepositsCount: Integer;
        LoanRepaymentsCount: Integer;
        SavingsChequeDepositsCount: Integer;
        DebtorsChequeDepositsCount: Integer;
        OtherDebtorsReceiptsCount: Integer;
        DebtorsCashDepositsCount: Integer;
        LipaNaMpesaCount: Integer;
        ImprestPaymentsCount: Integer;
        PettyCashPaymentsCount: Integer;
        PaymentVouchersCount: Integer;
        BankersChequescount: Integer;
        myint: Integer;
}
