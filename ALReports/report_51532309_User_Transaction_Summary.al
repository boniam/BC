#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532309 "User Transaction Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/User Transaction Summary.rdlc';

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
                        ReceiptLine.SetRange("Pay Mode", ReceiptLine."pay mode"::"Deposit Slip");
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
                        ReceiptLine.SetFilter("Pay Mode", '<>%1|%2|%3', ReceiptLine."pay mode"::Cash, ReceiptLine."pay mode"::Cheque, ReceiptLine."pay mode"::"Deposit Slip");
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
}
