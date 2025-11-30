/// <summary>
/// Page Sacco Role Center (ID 51532004).
/// </summary>

page 51533007 "Sacco Role Center"
{
    Caption = 'Accountant', Comment = 'Use same translation as ''Profile Description'' (if applicable)';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            //TODO part(Control76; "Common Activity")
            // {
            //     ApplicationArea = Basic, Suite;
            // }
            // part(Control78; "Go To Power BI")
            // {
            //     ApplicationArea = Basic, Suite;
            // }
            part(Control99; "Finance Performance")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control1902304208; "Accountant Activities")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control123; "Team Member Activities")
            {
                ApplicationArea = Suite;
            }
            part(Control1907692008; "My Accounts")
            {
                ApplicationArea = Basic, Suite;
            }
            //TODO part(Control122; "Power BI Report Spinner Part")
            // {
            //     ApplicationArea = Basic, Suite;
            // }
            part(Control103; "Trailing Sales Orders Chart")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control106; "My Job Queue")
            {
                ApplicationArea = Basic, Suite;
                Visible = false;
            }
            part(Control9; "Help And Chart Wrapper")
            {
                /*AccessByPermission = TableData "Assisted Setup" = R;
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the view of your business assistance';*/
            }
            part(Control100; "Cash Flow Forecast Chart")
            {
                ApplicationArea = Basic, Suite;
            }
            part(Control108; "Report Inbox Part")
            {
                AccessByPermission = TableData "Report Inbox" = IMD;
                ApplicationArea = Basic, Suite;
            }
            systempart(Control1901377608; MyNotes)
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }

    actions
    {
        area(reporting)
        {

            group("Customers and Vendors")
            {
                Caption = 'Customers and Vendors';
                action("Aged Accounts &Receivable")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Aged Accounts &Receivable';
                    Image = "Report";
                    RunObject = Report "Aged Accounts Receivable";

                    ToolTip = 'View an overview of when your receivables from customers are due or overdue (divided into four periods). You must specify the date you want aging calculated from and the length of the period that each column will contain data for.';
                }
                action("Aged Accounts Pa&yable")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Aged Accounts Pa&yable';
                    Image = "Report";
                    RunObject = Report "Aged Accounts Payable";
                    ToolTip = 'View an overview of when your payables to vendors are due or overdue (divided into four periods). You must specify the date you want aging calculated from and the length of the period that each column will contain data for.';
                }
                action("Reconcile Cus&t. and Vend. Accs")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Reconcile Cus&t. and Vend. Accs';
                    Image = "Report";
                    RunObject = Report "Reconcile Cust. and Vend. Accs";
                    ToolTip = 'View if a certain general ledger account reconciles the balance on a certain date for the corresponding posting group. The report shows the accounts that are included in the reconciliation with the general ledger balance and the customer or the vendor ledger balance for each account and shows any differences between the general ledger balance and the customer or vendor ledger balance.';
                }
            }

        }
        area(embedding)
        {
            action("Chart of Accounts")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Chart of Accounts';
                RunObject = Page "Chart of Accounts";
                ToolTip = 'Open the chart of accounts.';
            }
            action("Bank Accounts")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Bank Accounts';
                Image = BankAccount;
                RunObject = Page "Bank Account List";
                ToolTip = 'View or set up detailed information about your bank account, such as which currency to use, the format of bank files that you import and export as electronic payments, and the numbering of checks.';
            }
            // action("Bank Recon")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Caption = 'Bank Reconciliation';
            //     Image = Reconcile;
            //     RunObject = Page "Bank Acc. Reconciliation List";

            // }
            // action("Bank Recon Manual")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Caption = 'Bank Reconciliation- Manual';
            //     Image = Reconcile;
            //     RunObject = Page "Bank Acc. Recon List 2015";

            // }
            action("Bank Recon")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Bank Reconciliation - Auto';
                Image = Reconcile;
                RunObject = Page "Bank Acc. Reconciliation List";
            }
            action("Bank Recon Manual")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Bank Reconciliation - Manual';
                Image = Reconcile;
                RunObject = Page "Bank Acc. Recon List 2015";
            }

            action(Customers)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Debtors';
                Image = Customer;
                RunObject = Page "Customer List";
                ToolTip = 'View or edit detailed information for the customers that you trade with. From each customer card, you can open related information, such as sales statistics and ongoing orders, and you can define special prices and line discounts that you grant if certain conditions are met.';
            }
            action(Vendors)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Creditors';
                Image = Vendor;
                RunObject = Page "Vendor List";
                ToolTip = 'View or edit detailed information for the vendors that you trade with. From each vendor card, you can open related information, such as purchase statistics and ongoing orders, and you can define special prices and line discounts that the vendor grants you if certain conditions are met.';
            }
            action(VendorsBalance)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Vendor List";
                RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
                ToolTip = 'View a summary of the bank account balance in different periods.';
            }
            // action("Purchase Orders")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Caption = 'Purchase Orders';
            //     RunObject = Page "Purchase Order List";
            //     ToolTip = 'Create purchase orders to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase orders dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase orders allow partial receipts, unlike with purchase invoices, and enable drop shipment directly from your vendor to your customer. Purchase orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
            // }
            action(CustomersBalance)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Balance';
                Image = Balance;
                RunObject = Page "Customer List";
                RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
                ToolTip = 'View a summary of the bank account balance in different periods.';
            }
            // action("Incoming Documents")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Caption = 'Incoming Documents';
            //     Image = Documents;
            //     RunObject = Page "Incoming Documents";
            //     ToolTip = 'Handle incoming documents, such as vendor invoices in PDF or as image files, that you can manually or automatically convert to document records, such as purchase invoices. The external files that represent incoming documents can be attached at any process stage, including to posted documents and to the resulting vendor, customer, and general ledger entries.';
            // }
            action(FixedAssets)
            {
                Caption = 'Fixed Asset';
                RunObject = page "Fixed Asset List";
                ApplicationArea = All;
            }
            action(InventorySetup)
            {
                Caption = 'Inventory Setup';
                RunObject = Page "Inventory Setup";
                ApplicationArea = All;
            }
            action("Purchase Invoices")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Purchase Invoices';
                Image = Invoice;
                RunObject = Page "Purchase Invoices";
                ToolTip = 'Create purchase invoices to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase invoices dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase invoices can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
            }
            // action("EC Sales List")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Caption = 'EC Sales List';
            //     RunObject = Page "EC Sales List Reports";
            //     ToolTip = 'Calculate VAT amounts from sales, and submit the amounts to a tax authority.';
            // }
            // action("VAT Returns")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Caption = 'VAT Returns';
            //     RunObject = Page "VAT Report List";
            //     ToolTip = 'Prepare the VAT Return report so you can submit VAT amounts to a tax authority.';
            // }
            action(Budgets)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Budgets';
                RunObject = Page "G/L Budget Names";
                ToolTip = 'View or edit estimated amounts for a range of accounting periods.';
            }
            // action("VAT Statements")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Caption = 'VAT Statements';
            //     Image = VATStatement;
            //     RunObject = Page "VAT Statement Names";
            //     ToolTip = 'View a statement of posted VAT amounts, calculate your VAT settlement amount for a certain period, such as a quarter, and prepare to send the settlement to the tax authorities.';
            // }
            // action(Intrastat)
            // {
            //     ApplicationArea = Basic, Suite;
            //     Caption = 'Intrastat';
            //     RunObject = Page "Intrastat Jnl. Batches";
            //     ToolTip = 'Report your trade with other EU countries/regions for Intrastat reporting.';
            // }

            action(Vendor)
            {
                Caption = 'Vendor';
                ApplicationArea = All;
                RunObject = Page "Vendor List";
            }
            action(GeneralJournal)
            {
                Caption = 'General Journal';
                ApplicationArea = All;
                RunObject = Page "General Journal";
            }
            action(CalDepreciation)
            {
                Caption = 'Calculate Depreciation';
                ApplicationArea = All;
                RunObject = Report "Calculate Depreciation";
            }
            action(AccPeriods)
            {
                Caption = 'Accounting Periods';
                ApplicationArea = All;
                RunObject = Page "Accounting Periods";
            }
            action(CloseIncomeStmt)
            {
                Caption = 'Close Income Statement';
                ApplicationArea = All;
                RunObject = Report "Close Income Statement";
            }
        }
        area(sections)
        {
            group("Home")
            {
                Caption = 'Home';

                action("Chart of Accounts - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Chart of Accounts';
                    RunObject = Page "Chart of Accounts";
                    ToolTip = 'Open the chart of accounts.';
                }
                action("Bank Accounts - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Bank Accounts';
                    Image = BankAccount;
                    RunObject = Page "Bank Account List";
                    ToolTip = 'View or set up detailed information about your bank account, such as which currency to use, the format of bank files that you import and export as electronic payments, and the numbering of checks.';
                }
                action("Bank Recon - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Bank Reconciliation';
                    Image = Reconcile;
                    RunObject = Page "Bank Acc. Reconciliation List";

                }
                action("Customers - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Debtors';
                    Image = Customer;
                    RunObject = Page "Customer List";
                    ToolTip = 'View or edit detailed information for the customers that you trade with. From each customer card, you can open related information, such as sales statistics and ongoing orders, and you can define special prices and line discounts that you grant if certain conditions are met.';
                }
                action("Vendors - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Creditors';
                    Image = Vendor;
                    RunObject = Page "Vendor List";
                    ToolTip = 'View or edit detailed information for the vendors that you trade with. From each vendor card, you can open related information, such as purchase statistics and ongoing orders, and you can define special prices and line discounts that the vendor grants you if certain conditions are met.';
                }
                action("VendorsBalance - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Balance';
                    Image = Balance;
                    RunObject = Page "Vendor List";
                    RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
                    ToolTip = 'View a summary of the bank account balance in different periods.';
                }
                // action("Purchase Orders - Home")
                // {
                //     ApplicationArea = Basic, Suite;
                //     Caption = 'Purchase Orders';
                //     RunObject = Page "Purchase Order List";
                //     ToolTip = 'Create purchase orders to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase orders dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase orders allow partial receipts, unlike with purchase invoices, and enable drop shipment directly from your vendor to your customer. Purchase orders can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
                // }
                action("CustomersBalance - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Balance';
                    Image = Balance;
                    RunObject = Page "Customer List";
                    RunPageView = WHERE("Balance (LCY)" = FILTER(<> 0));
                    ToolTip = 'View a summary of the bank account balance in different periods.';
                }
                action("FixedAssets - Home")
                {
                    Caption = 'Fixed Asset';
                    RunObject = page "Fixed Asset List";
                    ApplicationArea = All;
                }
                action("InventorySetup - Home")
                {
                    Caption = 'Inventory Setup';
                    RunObject = Page "Inventory Setup";
                    ApplicationArea = All;
                }
                action("Purchase Invoices - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Purchase Invoices';
                    Image = Invoice;
                    RunObject = Page "Purchase Invoices";
                    ToolTip = 'Create purchase invoices to mirror sales documents that vendors send to you. This enables you to record the cost of purchases and to track accounts payable. Posting purchase invoices dynamically updates inventory levels so that you can minimize inventory costs and provide better customer service. Purchase invoices can be created automatically from PDF or image files from your vendors by using the Incoming Documents feature.';
                }
                action("Budgets - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Budgets';
                    RunObject = Page "G/L Budget Names";
                    ToolTip = 'View or edit estimated amounts for a range of accounting periods.';
                }
                action("Vendor - Home")
                {
                    Caption = 'Vendor';
                    ApplicationArea = All;
                    RunObject = Page "Vendor List";
                }
                action("GeneralJournal - Home")
                {
                    Caption = 'General Journal';
                    ApplicationArea = All;
                    RunObject = Page "General Journal";
                }
                action("CalDepreciation - Home")
                {
                    Caption = 'Calculate Depreciation';
                    ApplicationArea = All;
                    RunObject = Report "Calculate Depreciation";
                }
                action("AccPeriods - Home")
                {
                    Caption = 'Accounting Periods';
                    ApplicationArea = All;
                    RunObject = Page "Accounting Periods";
                }
                action("CloseIncomeStmt - Home")
                {
                    Caption = 'Close Income Statement';
                    ApplicationArea = All;
                    RunObject = Report "Close Income Statement";
                }
                action("BudgetaryControl - Home")
                {
                    Caption = 'Budgetary Control Setup';
                    RunObject = Page "Budgetary Control Setup";
                    ApplicationArea = All;
                }
                action("Sales Invoices - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Invoices';
                    Image = Order;
                    RunObject = Page "Sales Invoice";
                    ToolTip = 'Open the list of sales invoices.';
                }
                action("Posted Sales Invoices - Home")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Invoices";
                    ToolTip = 'Open the list of posted sales invoices.';
                }

            }

            group("Funds Management")
            {
                group(Receiptsgrp)
                {
                    action(Receipts)
                    {
                        Caption = 'Receipts List';
                        RunObject = Page "Receipts List";
                        ApplicationArea = All;
                    }
                    action(PostedReceipts)
                    {
                        Caption = 'Posted Receipts List';
                        RunObject = Page "Posted Receipt List";
                        ApplicationArea = All;
                    }
                }
                // group(JVs)
                // {
                //     action(JvList)
                //     {
                //         Caption = 'Journal Voucher List';
                //         RunObject = Page "JV List";
                //         ApplicationArea = All;
                //     }
                //     action(PostedJVList)
                //     {
                //         Caption = 'Posted Journal Voucher List';
                //         RunObject = Page "Posted JV List";
                //         ApplicationArea = All;
                //     }
                // }
                group(Payments)
                {
                    Caption = 'Payment Vouchers';
                    action(PaymentVoucher)
                    {
                        Caption = 'Payment Voucher List';
                        RunObject = Page "Payment Vouchers List";
                        ApplicationArea = All;
                    }
                    action(PostedPaymentVoucher)
                    {
                        Caption = 'Posted Payment Voucher List';
                        RunObject = Page "Posted Payment Vouchers List";
                        ApplicationArea = All;
                    }


                }
                group(PaymentVoucherBoardG)
                {
                    Caption = 'Payment Voucher Board';

                    action(BoardPaymentVoucher)
                    {
                        Caption = 'Board Payment Voucher List';
                        RunObject = Page "Payment Voucher Board List";
                        ApplicationArea = All;
                    }
                    action(PostedBoardPaymentVoucher)
                    {
                        Caption = 'Posted Board Payment Voucher List';
                        RunObject = Page "Posted Payment Voucher Board L";
                        ApplicationArea = All;
                    }
                    action(BoardPaymentSummary)
                    {
                        Caption = 'Board Payment Summary';
                        RunObject = Report "Board Payment Voucher";
                        ApplicationArea = All;
                    }
                }
                action(PettyCash)
                {
                    Caption = 'Petty Cash Voucher List';
                    RunObject = Page "Petty Cash Vouchers List";
                    ApplicationArea = All;
                }
                action(StaffClaim)
                {
                    Caption = 'Staff Claims';
                    RunObject = Page "Staff Claims List";
                    ApplicationArea = All;
                }
                action(Imprests)
                {
                    Caption = 'Imprest Voucher List';
                    RunObject = Page "Imprest List";
                    ApplicationArea = All;
                }

                // action(PostedImprestList)
                // {
                //     Caption = 'Posted Imprest List';
                //     RunObject = Page POSTED 
                //     ApplicationArea = All;
                // }

                action(ImprestSurrender)
                {
                    Caption = 'Imprest Surrender List';
                    RunObject = Page "Imprest Surrender List";
                    ApplicationArea = All;
                }
                group(BankListInt)
                {
                    Caption = 'Inter-Bank';
                    action(InterBank)
                    {
                        Caption = 'Interbank List';
                        RunObject = Page "InterBank Transfers List";
                        ApplicationArea = All;
                    }
                    action(InterBankPosted)
                    {
                        Caption = 'Posted Interbank List';
                        RunObject = Page "Posted Account Interest Header";
                        // ApplicationArea = All;
                    }
                }
                group(Fundreports)
                {
                    // action(Fundsreports)
                    // {
                    //     Caption = 'Votebook Report';
                    //     RunObject = report "Activity GL VoteBook1";
                    //     ApplicationArea = All;
                    // }
                }

                action(Transfers)
                {
                    Caption = 'Account Transfers';
                    RunObject = Page "Account Transfer List";
                    ApplicationArea = All;
                }
                action(PostedTransfers)
                {
                    Caption = 'Posted Account Transfers';
                    RunObject = Page "Posted Account Interest List";
                    ApplicationArea = All;
                }


            }
            group(MemberReports)
            {
                Caption = 'Membership Reports';

                action(NonExistingSavAcc)
                {
                    Caption = 'Member Non Existing Accounts';
                    //TODO RunObject = report "Check Non Existing Accounts";
                    ApplicationArea = All;
                }
                action(WithdrawalNotice)
                {
                    Caption = 'Withdrawal Notice';
                    //RunObject = report
                    ApplicationArea = All;
                }


                action(MembAppRep)
                {
                    Caption = 'Member Application';
                    RunObject = report "Member Application Register";
                    ApplicationArea = All;
                }
                action(RecruiterComm)
                {
                    Caption = 'Recruiter Commission';
                    //TODO RunObject = report "Recruiter Commissions";
                    ApplicationArea = All;
                }
                action(AccAppRep)
                {
                    Caption = 'Member Register';
                    RunObject = report "Member Register";
                    ApplicationArea = All;
                }
                action(R001)
                {
                    Caption = 'Member Statement';
                    RunObject = report "Member Statement";
                    ApplicationArea = All;
                }
                action(R002)
                {
                    Caption = 'Membership Closure';
                    RunObject = report "Membership Closure Report";
                    ApplicationArea = All;
                }
                action(AccAppReport)
                {
                    Caption = 'Account Application Register';
                    RunObject = report "Accounts Application Register";
                    ApplicationArea = All;
                }
                action(SavingsReg)
                {
                    Caption = 'Savings Register';
                    RunObject = report "Savings Register";
                    ApplicationArea = All;
                }
                action(CredReg)
                {
                    Caption = 'Credit Register';
                    RunObject = report "Loan Register";
                    ApplicationArea = All;
                }
                action(Accbal)
                {
                    Caption = 'Account Balances';
                    RunObject = report "Account Balances";
                    ApplicationArea = All;
                }
                action(AccTra)
                {
                    Caption = 'Account Transfers';
                    RunObject = report "Account  Transfer Report";
                    ApplicationArea = All;
                }
                action(R003)
                {
                    Caption = 'Election Reports';
                    //TODO  RunObject = report "Elections Report";
                    ApplicationArea = All;
                }
                action(R004)
                {
                    Caption = 'Member Age Report';
                    //TODO RunObject = report "Member Age Report";
                    ApplicationArea = All;
                }
                // action(R007)
                // {
                //     Caption = 'Member Waiting Bay Report';
                //     RunObject = report "Member Waiting Bay";
                //     ApplicationArea = All;
                // }
                action(R008)
                {
                    Caption = 'InActive Members Report';
                    //TODO   RunObject = report "InActive Members Report";
                    ApplicationArea = All;
                }
                action(R009)
                {
                    Caption = 'Member Rejoining Report';
                    RunObject = report "Member Rectivation";
                    ApplicationArea = All;
                }

                action(R010)
                {
                    Caption = 'Member Application Approval Report';
                    //TODO RunObject = report "Members Approval Report";
                    ApplicationArea = All;
                }
                action(R011)
                {
                    Caption = 'Generate Dormant Members Report';
                    RunObject = report "Generate Dormant Accounts";
                    ApplicationArea = All;
                }


                action(R005)
                {
                    Caption = 'Member Shares Report';
                    RunObject = report "Member Deposits Loan Analysis";
                    ApplicationArea = All;
                }
                // action(R006)
                // {
                //     Caption = 'Debtors Card Report';
                //     RunObject = report "Debtors Card Report";
                //     ApplicationArea = All;
                // }
                action(R012)
                {
                    Caption = 'Active Members Report';
                    RunObject = report "Member Register";
                    ApplicationArea = All;
                }
                action(R013)
                {
                    Caption = 'Member Combined Balances';
                    //TODO RunObject = report "Member Combined Balances";
                    ApplicationArea = All;
                }
                action(R014)
                {
                    Caption = 'Member Details Report';
                    RunObject = report "Member Analysis Report";
                    ApplicationArea = All;
                }
                action(R017)
                {
                    Caption = 'Member Listing';
                    //TODO  RunObject = report "Member Listing";
                    ApplicationArea = All;
                }
                action(R015)
                {
                    Caption = 'Accounts Status Report';
                    RunObject = report "Account Balances";
                    ApplicationArea = All;
                }
                action(R016)
                {
                    Caption = 'Account Balances Report';
                    RunObject = report "Account Balances";
                    ApplicationArea = All;
                }
                action(R018)
                {
                    Caption = 'Next of Kin Report';
                    //TODO RunObject = report "Next Of Kin Report";
                    ApplicationArea = All;
                }
                action("Remove Unwanted Entries")
                {
                    Caption = 'Remove Unwanted Entries';
                    // TODO RunObject = report "Remove Unwanted Entries";
                    ApplicationArea = All;
                }
                action("Regenerate Repayment")
                {
                    Caption = 'Regenerate Repayment Schedules';
                    RunObject = report "Loan Repayment Schedule";
                    ApplicationArea = All;
                }

                action(DepositProgression)
                {
                    Caption = 'Deposit Progression';
                    //TODO   RunObject = report "Deposit Progression";
                    ApplicationArea = All;
                }
                action(SharesProgression)
                {
                    Caption = 'Shares Progression';
                    //TODO  RunObject = report "Shares Progression";
                    ApplicationArea = All;
                }
                action(MemberContact)
                {
                    Caption = 'Member Contact';
                    //TODO RunObject = report "Member Contact";
                    ApplicationArea = All;
                }
                action(ModifyCreditLedgerEntry)
                {
                    Caption = 'Modify Credit Ledger Entry';
                    //TODO  RunObject = report "Modify Credit Ledger Entry";
                    ApplicationArea = All;
                }
                action(DeleteMember)
                {
                    Caption = 'Delete Member';
                    //TODO  RunObject = report "Delete Duplicate Members";
                    ApplicationArea = All;
                }
                action(ChangeMemberNo)
                {
                    Caption = 'Change Member';
                    //TODO RunObject = report "Change Member No";
                    ApplicationArea = All;
                }
                action(ModifyGL)
                {
                    Caption = 'Modify G/L';
                    //TODO RunObject = xmlport "Edit GLEntry";
                    ApplicationArea = all;
                }
                action(ApprovalStatus)
                {
                    Caption = 'Approval Entry Report';
                    //TODO RunObject = report "Approval Entries Report";
                    ApplicationArea = all;
                }


            }
            group(AML)
            {
                Caption = 'Anti-Money Laundering';
                action(AML01)
                {
                     RunObject = report "Accounts Trans Exceeding Thres";
                    ApplicationArea = All;
                    Caption = 'Accounts Exceeding Threshold';
                }
                action(AML02)
                {
                      RunObject = report "Accounts Trans Exceeding Thres";
                    ApplicationArea = All;
                    Caption = 'Accounts Exceeding Threshold';
                }
                action(AML03)
                {
                    RunObject = report "Large Cash Transactions";
                    ApplicationArea = All;
                    Caption = 'Large Cash Transactions';
                }
                action(AML04)
                {
                      RunObject = report "Top 20 ATM Cash Deposits";
                    ApplicationArea = All;
                    Caption = 'TOP 20 ATM Cash Deposits';
                }
                action(AML05)
                {
                      RunObject = report "ATM Cash Deposits";
                    ApplicationArea = All;
                    Caption = 'ATM Cash Deposits Below Reporting Threshold';
                }
                action(AML06)
                {
                      RunObject = report "Cheque Deposit Transactions";
                    ApplicationArea = All;
                    Caption = 'Large Cheque Transactions';
                }
                action(AML07)
                {
                     RunObject = report "Accounts Missing KYC Info";
                    ApplicationArea = All;
                    Caption = 'Accounts Missing KYC Info';
                }
                action(AML08)
                {
                    //TODO  RunObject = report "Cash Activity as per thresh";
                    ApplicationArea = All;
                    Caption = 'Cash Activity As Per Threshhold';
                }
                action(AML09)
                {
                      RunObject = report "Most Accessed Account";
                    Caption = 'Most Accessed Accounts';
                    ApplicationArea = All;
                }
                action(AML10)
                {
                    //TODO RunObject = report "Savings Accounts Access log";
                    Caption = 'Savings Accounts Access Log';
                    ApplicationArea = All;
                }
                action(AML11)
                {
                    RunObject = report "Member Account Analytics";
                    Caption = 'Member Account Analytics';
                    ApplicationArea = All;
                }

            }
            group(Members)
            {
                Caption = 'Membership';
                action(MemberApp)
                {
                    Caption = 'Member Application Single';
                    RunObject = Page "Member Application Single List";
                    ApplicationArea = All;
                }

                action(MemberAppGrp)
                {
                    Caption = 'Member Application Group';
                    RunObject = Page "Member Application Group List";
                    ApplicationArea = All;
                }

                action(MemberAppGrpCRM)
                {
                    Caption = 'Member Application Group - CRM';
                    //TODO RunObject = Page "Member Application Group CRM";
                    ApplicationArea = All;
                }
                action(MemberJoint)
                {
                    ApplicationArea = All;
                    Caption = 'Member Application Joint';
                    RunObject = Page "Member Application Joint List";
                }
                action(memberSingle)
                {
                    Caption = 'Member Single';
                    RunObject = Page "Member Single List";
                    ApplicationArea = All;
                }
                action(MemberGroup)
                {
                    Caption = 'Member Group';
                    RunObject = page "Member Group List";
                    ApplicationArea = All;
                }
                action(MembersJoint)
                {
                    Caption = 'Member Joint';
                    RunObject = page "Member Joint List";
                    ApplicationArea = All;
                }

                action(MsaccoApp)
                {
                    Caption = 'M-Sacco Application';
                    RunObject = Page "Mpesa Applications List";
                    ApplicationArea = All;
                }
                action(memberDormant)
                {
                    Caption = 'Dormant Members List';
                    //TODO RunObject = Page "Dormant Members List";
                    ApplicationArea = All;
                }
                // action(MemberGrp)
                // {
                //     Caption = 'Member Group';
                //     RunObject = Page "Member Group List";
                //     ApplicationArea = All;
                // }
                action(MemberJnt)
                {
                    Caption = 'Member Joint';
                    RunObject = Page "Member Joint List";
                    ApplicationArea = All;
                }
                // action(Memberwaiting)
                // {
                //     Caption = 'Member Waiting Bay';
                //     RunObject = Page "Members Waiting Bay";
                //     ApplicationArea = All;

                // }

                action(SavAccApp)
                {
                    Caption = 'Savings Account Application';
                    RunObject = Page "Savings Account Application";
                    ApplicationArea = All;
                }
                // action(SavAccAppPortal)
                // {
                //     Caption = 'Savings Account Application Portal';
                //     RunObject = Page "Savings Acc App Portal";
                //     //RunPageView = where(Source = const(Web));
                //     ApplicationArea = All;
                // }

                action(WithNotice)
                {

                    Caption = 'Member Withdrawal Notice';
                    RunObject = Page "Member withdrawal Notice List";
                    ApplicationArea = All;
                }
                action(Membclosure)
                {

                    Caption = 'Membership Closure';
                    RunObject = Page "Membership Closure List";
                    ApplicationArea = All;
                }
                action(PostedMembclosure)
                {

                    Caption = 'Posted Membership Closure';
                    //TODO  RunObject = Page "Posted Membership Closure List";
                    ApplicationArea = All;
                }

                action(SavAccount)
                {
                    Caption = 'Savings Accounts';
                    RunObject = Page "Savings Account List";
                    ApplicationArea = All;
                }
                action(CreditAccount)
                {
                    Caption = 'Credit Accounts';
                    RunObject = Page "Credit Accounts List";
                    ApplicationArea = All;
                }
                action(MembChange)
                {
                    Caption = 'Member Changes';
                    RunObject = Page "Member Change List";
                    ApplicationArea = All;
                }
                action(PortalMembChange)
                {
                    Caption = 'Member Changes Portal';
                    //TODO  RunObject = Page "Portal Member Change List";
                    ApplicationArea = All;
                }
                action(MembGrpChange)
                {
                    Caption = 'Member Group Changes';
                    //TODO   // RunObject = Page "Member Group Change List";
                    ApplicationArea = All;
                }
                action(MemberRejoin)
                {
                    Caption = 'Member Rejoining';
                    //TODO   RunObject = Page "Member Rejoining List";
                    ApplicationArea = All;
                }

                action(SavingsChanges)
                {
                    Caption = 'Savings Changes';
                    //TODO  RunObject = Page "Savings Account Changes";
                    ApplicationArea = All;
                }

                action(PortalSavingsChanges)
                {
                    Caption = 'Savings Changes Portal';
                    //TODO  RunObject = Page "Portal Savings Account Changes";
                    ApplicationArea = All;
                }

                action(PostedMembChanges)
                {
                    Caption = 'Posted Member Changes';
                    //TODO RunObject = Page POSTED MEMBER CHANGES;
                    ApplicationArea = All;
                }
                action(MembReg)
                {
                    Caption = 'Member Register';
                    RunObject = report "Member Register";
                    ApplicationArea = All;
                }
                action(DepositandBBFArrearsManual)
                {
                    Caption = 'Trigger Deposit and BBF Arrears';
                    //TODO RunObject = Report "Deposit and BBF Arrears-Manual";
                    ApplicationArea = All;
                }


            }
            // group(BankingReports)
            // {
            //     Caption = 'Banking Reports';



            //     action(STORegReport)
            //     {
            //         Caption = 'Standing Order Register';
            //         RunObject = report "Standing Order Register";
            //         ApplicationArea = All;
            //     }
            //     action(STOReport)
            //     {
            //         Caption = 'Standing Orders';
            //         RunObject = report "Standing Order";
            //         ApplicationArea = All;
            //     }
            //     action(STOProcess)
            //     {
            //         Caption = 'Standing Order Processing';
            //         RunObject = report "Standing Order Processing";
            //         ApplicationArea = All;

            //     }

            //     action(fdxrep)
            //     {
            //         Caption = 'Fixed Deposit List';
            //         RunObject = report "Fixed Deposit List";
            //         ApplicationArea = All;
            //     }
            //     action(AvaBal)
            //     {
            //         Caption = 'Available Balance Report';
            //         RunObject = report "Available Balance Report";
            //         ApplicationArea = All;
            //     }
            //     action(SchemeProg)
            //     {
            //         Caption = 'Scheme Progression';
            //         RunObject = report "Scheme Progression Report";
            //         ApplicationArea = All;
            //     }


            //     //     action(EODReportII)
            //     //     {
            //     //         Caption = 'EOD Report';
            //     //         RunObject = report "EOD Report";
            //     //         ApplicationArea = All;
            //     //     }
            //     //     action(TellerAllowanceReport)
            //     //     {
            //     //         Caption = 'Teller Allowance Report';
            //     //         RunObject = report "Teller Allowance Report";
            //     //         ApplicationArea = All;
            //     //     }
            //     //     action(TellerSummaryBuffer)
            //     //     {
            //     //         Caption = 'Teller Summary Buffer';
            //     //         RunObject = report "Teller Summary Buffer";
            //     //         ApplicationArea = All;
            //     //     }
            //     //     action(Br00001)
            //     //     {
            //     //         Caption = 'Cashier Report';
            //     //         RunObject = report "Cashier Report-New.";
            //     //         ApplicationArea = All;
            //     //     }
            //     //     action(Br00002)
            //     //     {
            //     //         Caption = 'Daily Cashier Summary';
            //     //         RunObject = report "Daily Cashier Summary";
            //     //         ApplicationArea = All;
            //     //     }
            //     //     action(Br00003)
            //     //     {
            //     //         Caption = 'Daily Cashier Summary-2';
            //     //         RunObject = report "Daily Cashier Summary 2";
            //     //         ApplicationArea = All;
            //     //     }
            //     // }

            // }


            group(CreditReports)
            {
                Caption = 'Credit Reports';

                group("Credit Reports")
                {

                    action("Loan DefaultersList-Redifined")
                    {
                        Caption = 'Loan DefaultersList-Redefined';
                        RunObject = report "Loans Defaulter Aging - SASRA";
                        ApplicationArea = All;
                    }

                    action(L001)
                    {
                        Caption = 'Loan Register';
                        RunObject = report "Loan Register";
                        ApplicationArea = All;
                    }

                    action(LoanIssuedByDate)
                    {
                        Caption = 'Loan Issued';
                        //TODO   RunObject = report "Loan Issued By Date";
                        ApplicationArea = All;
                    }

                    action(LoanRegisterNotPosted)
                    {
                        Caption = 'Loan Register - Not Posted';
                        //TODO  RunObject = report "Loan Register - Not Posted";
                        ApplicationArea = All;
                    }
                    action(CollateralRegisterNew)
                    {
                        ApplicationArea = All;
                        Caption = 'Collateral Register';
                        //TODO   RunObject = report "Collateral Register";
                    }

                    action(GuarantorCommandRelease)
                    {
                        ApplicationArea = All;
                        Caption = 'Guarantor Committment and Release Amount';
                        //TODO  RunObject = report "Guarantor Comm. and Release";
                    }

                    action(CalculateAvailableShares)
                    {
                        ApplicationArea = All;
                        Caption = 'Calculate Available Shares';
                        Image = Customer;
                        //TODO  RunObject = Report "Calculate Available Shares";
                        Visible = false;

                    }

                    action(LoanGuaranteedBal)
                    {
                        Caption = 'Loan Guaranteed Bal';
                        //TODO RunObject = report "Loan Guaranteed Bal";
                        ApplicationArea = All;
                    }

                    action(CreditStatement)
                    {
                        Caption = 'Credit Statement';
                        RunObject = report "Credit Statement";
                        ApplicationArea = All;
                    }



                    action(DetailedLoanGuarantorsReport)
                    {
                        Caption = 'Loans Guaranteed Per Society';
                        //TODO RunObject = report "DetailedLoan Guarantors Report";
                        ApplicationArea = All;
                    }



                    action(L002)
                    {
                        Caption = 'Loan Movement Report';
                        //TODO RunObject = report "Loan Movement Report";
                        ApplicationArea = All;
                        Visible = false;
                    }
                    action(L003)
                    {
                        Caption = 'Loan Approved Schedule';
                        RunObject = report "Loan Approved Schedule";
                        ApplicationArea = All;
                    }
                    action(L004)
                    {
                        Caption = 'Loan Guarantors Report';
                        RunObject = report "Loan Guarators Reports";
                        ApplicationArea = All;
                    }
                    action(L020)
                    {
                        Caption = 'Loans Guaranteed Report';
                        RunObject = report "Loan Guaranteed";
                        ApplicationArea = All;
                    }

                    action(L005)
                    {
                        Caption = 'SASRA Loan Categorization';
                        RunObject = report "SASRA Loan Categorization";
                        ApplicationArea = All;
                    }
                    action(L006)
                    {
                        Caption = 'Loan Defaulter Aging';
                        RunObject = report "Loans Defaulter Aging - SASRA";
                        ApplicationArea = All;
                    }
                    action(L007)
                    {
                        Caption = 'Loans Repayment Dues';
                        RunObject = report "Loan Repayment Dues";
                        ApplicationArea = All;
                    }
                    action(L008)
                    {
                        Caption = 'Loans Provisioning Summary';
                        RunObject = report "Loans Provisioning Summary";
                        ApplicationArea = All;
                    }
                    action(L009)
                    {
                        Caption = 'Loans Cleared Early';
                        RunObject = report "Loans Cleared Early";
                        ApplicationArea = All;
                    }
                    action(L010)
                    {
                        Caption = 'External Clearance from Loans';
                        //TODO   RunObject = report "External Clearance From Loans";
                        ApplicationArea = All;
                    }
                    action(L011)
                    {
                        Caption = 'Share Capital Listing';
                        //TODO   RunObject = report "Share Capital Listing Report";
                        ApplicationArea = All;
                    }
                    action(L012)
                    {
                        Caption = 'Scheme Loan Listing';
                        //TODO  RunObject = report "Scheme Loan Listing";
                        ApplicationArea = All;
                    }
                    action(L013)
                    {
                        Caption = 'Loans Cease Report';
                        //TODO RunObject = report "Loans Cease Report";
                        ApplicationArea = All;
                    }
                    action(L014)
                    {
                        Caption = 'Scheme Progression Report';
                        //TODO   RunObject = report "Scheme Progression Report";
                        ApplicationArea = All;
                    }
                    action(L015)
                    {
                        Caption = 'Partial Loan Disbursement';
                        //TODO   RunObject = report "Partial Loan Disbursements";
                        ApplicationArea = All;
                    }
                    action(L016)
                    {
                        Caption = 'Debtors Report';
                        //TODO   RunObject = report "Debtors Report";
                        ApplicationArea = All;
                    }
                    action(L017)
                    {
                        Caption = 'Defaulters With FOSA Balances';
                        //TODO   RunObject = report "Defaulters with FOSA Balances";
                        ApplicationArea = All;
                    }
                    action(L018)
                    {
                        Caption = 'Loan Defaulter List';
                        //TODO   RunObject = report "Loan Defaulter List";
                        ApplicationArea = All;
                    }
                    action(L019)
                    {
                        Caption = 'Members Without Loans List';
                        //TODO  RunObject = report "Members Without Loans List";
                        ApplicationArea = All;
                    }
                    action(L021)
                    {
                        Caption = 'Loans Rejected Report';
                        //TODO  RunObject = report "Loans Rejected Report";
                        ApplicationArea = All;
                    }

                    action(L022)
                    {
                        Caption = 'Gen. Loan Ageing BOSA';
                        //TODO RunObject = report "Gen. Loan Ageing BOSA";
                        ApplicationArea = All;
                        Visible = false;
                    }
                    action(L023)
                    {
                        Caption = 'Guarantor Replacement Report';
                        //TODO RunObject = report "Guarantor Replacement Report";
                        Visible = false;
                        ApplicationArea = All;
                    }
                    action(L024)
                    {
                        Caption = 'Collateral Register';
                        RunObject = report "Collateral Register Report";
                        ApplicationArea = All;
                    }

                    action(L025)
                    {
                        Caption = 'Charge Prepayment Account';
                        //TODO RunObject = report "Charge Prepaiment Account";
                        ApplicationArea = All;
                        Visible = false;
                    }



                }
            }

            // group(LeaveReimbursement)
            // {
            //     Caption = 'Leave Reimbursement';
            //     action(LeaveReimbursementAll)
            //     {
            //         Caption = 'Leave Reimbursements';
            //         RunObject = Page "HR Leave Reimbursment List";
            //         ApplicationArea = All;
            //     }
            //     action(LeaveReimbursementApproved)
            //     {
            //         Caption = 'Approved Leave Reimbursements';
            //         RunObject = Page "HR Approved Leave Reimbursmts";
            //         ApplicationArea = All;
            //     }
            // }

            group(Banking)
            {
                Caption = 'Lien Management';
                action(CashierTrans)
                {

                    Caption = 'Lien Transactions';
                    RunObject = Page "Cashier Transactions List";
                    ApplicationArea = All;
                }
                action(PostedCashierTrans)
                {

                    Caption = 'Posted Lien Transactions';
                    RunObject = Page "Posted Cashier Trans List";
                    ApplicationArea = All;
                }




                group(CReports)
                {
                    Caption = 'Lien Transaction Reports';
                    group(TreasCash)
                    {
                        Caption = 'Treasury and Lien Reports';
                        action(CashierTransReport)
                        {
                            Caption = 'Lien Transactions';
                            RunObject = report "Cashier Transactions";
                            ApplicationArea = All;
                        }
                        action(TellerDailySummaryReport)
                        {
                            Caption = 'Teller Daily Summary Report';
                            RunObject = report "Tellers Cash Report-TCR";
                            ApplicationArea = All;
                        }
                    }
                }
            }

            // action(IncomeProcesing)
            // {

            //     Caption = 'Salary List';
            //     RunObject = Page "Salary Lists";
            //     ApplicationArea = All;
            // }
            // action(PostedIncomeProcesing)
            // {

            //     Caption = 'Posted Salary List';
            //     RunObject = Page "Posted Salary Lists";
            //     ApplicationArea = All;
            // }

            // group(STOProcessing)
            // {
            //     Caption = 'Standing Order Processing';
            //     action(STO)
            //     {
            //         Caption = 'Standing Orders';
            //         RunObject = Page "Standing Order List";
            //         ApplicationArea = All;
            //     }
            //     action(STOReg)
            //     {
            //         Caption = 'Standing Order Register';
            //         RunObject = Page "Standing Order Register List";
            //         ApplicationArea = All;
            //     }
            //     action(STOControl)
            //     {
            //         Caption = 'Standing Order Control';
            //         RunObject = Page "Standing Order Control List";
            //         ApplicationArea = All;
            //     }
            //     action(StoProcessingRep)
            //     {
            //         Caption = 'Standing Order Processing';
            //         RunObject = report "Standing Order Processing";
            //         ApplicationArea = All;
            //     }
            // }
            // action(Transfers)
            // {
            //     Caption = 'Account Transfers';
            //     RunObject = Page "Account Transfer List";
            //     ApplicationArea = All;
            // }
            // action(PostedTransfers)
            // {
            //     Caption = 'Posted Account Transfers';
            //     RunObject = Page "Posted Account Transfer List";
            //     ApplicationArea = All;
            // }
            // group(ATMManagement)
            // {
            //     Caption = 'ATM Management';
            //     action(ATMApp)
            //     {
            //         Caption = 'ATM Application';
            //         RunObject = Page "ATM Application List";
            //         ApplicationArea = All;
            //     }
            //     action(ATMAppWeb)
            //     {
            //         Caption = 'ATM Application Portal';
            //         RunObject = Page "ATM Application Portal";
            //         ApplicationArea = All;
            //     }
            //     action(ATMLink)
            //     {
            //         Caption = 'ATM Linking';
            //         RunObject = Page "ATM Linking Application List";
            //         ApplicationArea = All;
            //     }
            //     action(ATMAppd)
            //     {
            //         Caption = 'Approved ATM Application';
            //         RunObject = Page "Approved ATM Application List";
            //         ApplicationArea = All;
            //     }
            //     action(ATMLinkd)
            //     {
            //         Caption = 'Approved ATM Linking';
            //         RunObject = Page "Approved ATM Linking List";
            //         ApplicationArea = All;
            //     }
            //     group(AtmReports)
            //     {
            //         action(AtmReport)
            //         {
            //             Caption = 'Atm Report';
            //             RunObject = Report "ATM Report";
            //             ApplicationArea = All;

            //         }
            //         action(AtmCardReport)
            //         {
            //             Caption = 'Atm Card Report';
            //             RunObject = Report "Atm Card Report";
            //             ApplicationArea = All;

            //         }
            //     }
            // }
            group(SInterestManangement)
            {
                Caption = 'Savings Interest Management';
                action(SavingsInterest)
                {
                    Caption = 'Savings Interest List';
                    RunObject = Page "Account Interest List";
                    ApplicationArea = All;
                }
                action(PostedSavingsInterest)
                {
                    Caption = 'Posted Savings Interest List';
                    RunObject = Page "Posted Account Interest List";
                    ApplicationArea = All;
                }
                action(EndYearSavingsInterest)
                {
                    Caption = 'End Year Savings Interest List';
                    RunObject = Page "End Year Interest List";
                    ApplicationArea = All;
                }
                action(PostedEndYearSavingsInterest)
                {
                    Caption = 'Posted End Year Savings Interest List';
                    RunObject = Page "Posted End Year Interest List";
                    ApplicationArea = All;
                }
            }
            // group(chequeManagement)
            // {
            //     Caption = 'Cheque Management';
            //     action(BankCheques)
            //     {
            //         Caption = 'Cheque Book Application List';
            //         RunObject = Page "Cheque Book Application List";
            //         ApplicationArea = All;
            //     }
            //     action(ChequeReceipt)
            //     {
            //         Caption = 'Cheque Receipt List';
            //         RunObject = Page "Cheque Receipts List";
            //         ApplicationArea = All;
            //     }
            //     action(BankersChequeApp)
            //     {
            //         Caption = 'Bankers Cheque Application';
            //         RunObject = Page "Bankers Application List";
            //         ApplicationArea = All;
            //     }
            //     /* action(OverDraft)
            //      {
            //          Caption = 'Over Draft Authorization';
            //          RunObject = Page "Over Draft Authorisation List";
            //          ApplicationArea = All;
            //      }
            //      action(OverDraftInt)
            //      {
            //          Caption = 'Over Draft Interest Posting';
            //          RunObject = Report "Post Overdraft Interest";
            //          ApplicationArea = All;
            //      }*/
            //     group(ChequeSetups)
            //     {
            //         action(ChequeSetup)
            //         {
            //             Caption = 'Cheque Set-Up';
            //             RunObject = Page "Cheque Set Up";
            //             ApplicationArea = All;
            //         }
            //     }
            // }
            // action(ChequeClearance)
            // {
            //     Caption = 'Cheque Clearance';
            //     RunObject = Page "Cheque Clearance";
            //     ApplicationArea = All;
            // }
            // group("EFT/RTGS")
            // {
            //     action(EFT)
            //     {
            //         Caption = 'EFT transfer list';
            //         RunObject = Page "EFT Transfer List";
            //         ApplicationArea = All;

            //     }
            //     action(EFTP)
            //     {
            //         Caption = 'Posted EFT transfer list';
            //         RunObject = Page "Posted EFT Transfer List";
            //         ApplicationArea = All;

            //     }
            // }
            group("EFT/RTGS")
            {
                action(EFT)
                {
                    Caption = 'EFT transfer list';
                    RunObject = Page "EFT Transfer List";
                    ApplicationArea = All;

                }
                action(EFTP)
                {
                    Caption = 'Posted EFT transfer list';
                    RunObject = Page "Posted EFT Transfer List";
                    ApplicationArea = All;

                }
            }

            group(FixedDeposit)
            {
                Caption = 'Fixed Deposit Processing';
                action(FDXList)
                {
                    Caption = 'Fixed Deposit Type list';
                    RunObject = Page "Fixed Deposit Type List";
                    ApplicationArea = All;

                }
                action(FdNotif)
                {
                    Caption = 'Fixed Deposits Notification List';
                    RunObject = Page "Fixed Deposit Notification Lis";
                    ApplicationArea = All;
                }
                action(FDXProcess)
                {
                    Caption = 'Process Fixed Deposits';
                    RunObject = report "Process Fixed Deposit";
                    ApplicationArea = All;

                }
                action(FixedDepositList)
                {
                    Caption = 'Fixed Deposit List';
                    RunObject = report "Process Fixed Deposit";
                    ApplicationArea = All;
                }

            }
            // group(OD)
            // {
            //     Caption = 'Overdraft Authorization';
            //     action(ODList)
            //     {
            //         Caption = 'Overdraft Authorization list';
            //         RunObject = Page "Over Draft Authorisation List";
            //         ApplicationArea = All;


            //     }
            //     action(OverDraftInt)
            //     {
            //         Caption = 'Over Draft Interest Posting';
            //         RunObject = Report "Post Overdraft Interest";
            //         ApplicationArea = All;
            //     }
            // }

            // }
            group(Loans)
            {
                Caption = 'Credit Management';


                group(LoanApplication)
                {
                    Caption = 'Loans';
                    action(LoanApp)
                    {

                        Caption = 'Loan Application List';
                        RunObject = Page "Loan Application List";
                        ApplicationArea = All;
                    }
                    action(LoanAppraisal)
                    {

                        Caption = 'Loan Appraisal List';
                        RunObject = Page "Loan Application List";
                        ApplicationArea = All;
                    }
                    action(LoanPendingApp)
                    {

                        Caption = 'Loan Appraisal- Pending Approval List';
                        //TODO RunObject = Page "LoanApplication-Pending Appr.";
                        ApplicationArea = All;
                    }
                    action(LoansWaitingBay)
                    {

                        Caption = 'Approved Loan List';
                        //TODO RunObject = Page "Loans Waiting Bay";
                        ApplicationArea = All;

                    }
                    action(LoansDeferred)
                    {

                        Caption = 'Deferred Loans  List';
                        //TODO RunObject = Page "LoanApplication List -Deferred";
                        ApplicationArea = All;
                    }
                    action(LoanRejected)
                    {
                        Caption = 'Loans Rejected';
                        //TODO RunObject = Page "Loans Rejected List";
                        ApplicationArea = All;
                    }
                    action(LoanCalc)
                    {

                        Caption = 'Loan Calculator';
                        RunObject = Page "Loan Calculator";
                        ApplicationArea = All;
                    }
                    action(LoanAppWeb)
                    {

                        Caption = 'Loan Application Portal';
                        RunObject = Page "Online Loan Application";
                        ApplicationArea = All;
                    }
                    action(LoanAppCRM)
                    {

                        Caption = 'Loan Application CRM';
                        RunObject = Page "Online Loan Application";//
                        ApplicationArea = All;
                    }

                    action(LoanPosted)
                    {

                        Caption = 'Loans Posted';
                        RunObject = Page "Loan Posted List";
                        ApplicationArea = All;
                    }

                }




                group(Batches)
                {
                    Caption = 'Batches';
                    action(LoanDisb)
                    {

                        Caption = 'Loan Batches';
                        RunObject = Page "Loan Disbursement List";
                        ApplicationArea = All;
                    }
                    action(LoanDisbP)
                    {
                        Caption = 'Posted Loan Batch';
                        RunObject = Page "Loan Disbursement Header";
                        ApplicationArea = All;
                    }
                }

                group(Collateral)
                {
                    Caption = 'Collateral';
                    action(CollateralReg)
                    {

                        Caption = 'Collateral Register';
                        RunObject = Page "Collateral Register - List";
                        ApplicationArea = All;
                    }



                    action(CollateralReturnRequestList)
                    {

                        Caption = 'Collateral Return Request List';
                        RunObject = Page "Collateral Collection - List";
                        ApplicationArea = All;
                    }


                    action(CollateralCollection)
                    {

                        Caption = 'Collateral Collection';
                        RunObject = Page "Collateral Collection - List";
                        ApplicationArea = All;
                    }
                }

                group(LoanResch)
                {
                    Caption = 'Loan Rescheduling';
                    action(LoanREschd)
                    {
                        Caption = 'Loan Rescheduling';
                        RunObject = page "Loan Rescheduling List";
                        ApplicationArea = All;
                    }
                    action(LoanReschdule)
                    {
                        Caption = 'Loans Rescheduled';
                        RunObject = page "Loan Rescheduling List";
                        ApplicationArea = All;
                    }

                }
                group(RecoveryModes)
                {
                    Caption = 'Other Recovery Modes';
                    action(Cash)
                    {
                        Caption = 'Other Recoveries-Cash';
                        //TODO RunObject = Page "Other Recoveries-Cash";
                        ApplicationArea = All;
                    }
                    action(DirectDebit)
                    {
                        Caption = 'Other Recoveries -Direct Debit';
                        //TODO RunObject = Page "Other Recoveries -Direct Debit";
                        ApplicationArea = All;
                    }
                    action(OtherRecoveriesSTO)
                    {
                        Caption = 'Other Recoveries-STO';
                        //TODO RunObject = Page "Other Recoveries-STO";
                        ApplicationArea = All;
                    }
                    action(MultipleRecoveryModes)
                    {
                        Caption = 'Multiple Recovery Modes';
                        //TODO RunObject = Page "Multiple Recovery Modes";
                        ApplicationArea = All;
                    }
                }
                group(DefaulterNotices)
                {
                    Caption = 'Defaulter Notices';

                    action(FirstNotice)
                    {
                        Caption = 'Defaulter First Notices';
                        //TODO RunObject = page "Defaulter First Notices";
                        ApplicationArea = All;
                    }

                    action(SecondNotice)
                    {
                        Caption = 'Defaulter Second Notices';
                        //TODO RunObject = page "Defaulter Second Notice";
                        ApplicationArea = All;
                    }

                    action(ThirdNotice)
                    {
                        Caption = 'Defaulter Third Notices';
                        //TODO RunObject = page "Defaulter Third Notice";
                        ApplicationArea = All;
                    }
                    action(ForthNotice)
                    {
                        Caption = 'Attachments';
                        //TODO RunObject = page "Defaulter Fourth Notice";
                        ApplicationArea = All;
                    }
                    action(BulkNotices)
                    {
                        Caption = 'Defaulters';
                        //TODO RunObject = page "Bulk Defaulter Notices";
                        ApplicationArea = All;
                    }

                }
                group(DefaulterActvities)
                {
                    Caption = 'Defaulter Activities';
                    action(DefaulterSms)
                    {
                        Caption = 'Defaulter SMS Buffer';
                        //TODO RunObject = page "Defaulter SMS Buffer";
                        ApplicationArea = All;
                    }
                }
                group(GuaShip)
                {
                    Caption = 'Guarantor Substitution';
                    action(Guarship)
                    {
                        Caption = 'Guarantor Substitution';
                        RunObject = page "Guarantor Subsitution List";
                        ApplicationArea = All;
                    }

                    action(GuarshipRelease)
                    {
                        Caption = 'Guarantor Release';
                        //TODO RunObject = page "Guarantor Release List";
                        ApplicationArea = All;
                    }

                }
                action(RegenerateSch)
                {
                    Caption = 'Regenerate Repayment Schedule';
                    RunObject = report "Loan Repayment Schedule";
                    ApplicationArea = All;
                }

                action(RegenerateSchInstl)
                {
                    Caption = 'Regenerate Repayment Schedule by Installments';
                    //TODE RunObject = report "regenerate sch by installments";
                    ApplicationArea = All;
                }
                action(MepipReport)
                {
                    Caption = 'MEPIP Schedule Report';
                    //TODO RunObject = report "Mepip Report";
                    ApplicationArea = All;
                    Visible = false;
                }
                action(EFTReport)
                {
                    Caption = 'EFT Report';
                    //TODO RunObject = report "EFT Transfer Report";
                    ApplicationArea = All;
                }
                action(MobileWalletReport)
                {
                    Caption = 'Mobile Wallet Report';
                    // RunObject = report "Mobile Wallet Report";
                    ApplicationArea = All;
                }

                group(Report)
                {
                    action(L1001)
                    {
                        Caption = 'Loans Cleared Early';
                        RunObject = report "Loans Cleared Early";
                        ApplicationArea = All;
                    }
                    action(L1002)
                    {
                        Caption = 'Loan Repayment Dues';
                        RunObject = report "Loan Repayment Dues";
                        ApplicationArea = All;
                    }
                    action(L1003)
                    {
                        Caption = 'Loan Excise Ducty Report';
                        //TODO RunObject = report "Loan Stamp Duty";
                        ApplicationArea = All;
                    }
                    action(OtherRecoveriesReport)
                    {
                        Caption = 'Mode Of Payment and Other Recoveries Report';
                        //TODO RunObject = report "Other Recoveries Report";
                        ApplicationArea = All;
                    }
                    action(LoanWriteOffReport)
                    {
                        Caption = 'Loan Write-Off Report';
                        // RunObject = report "Loan Write-Off Report";
                        ApplicationArea = All;
                    }


                    action(L1004)
                    {
                        Caption = 'Loan Register';
                        RunObject = report "Loan Register";
                        ApplicationArea = All;
                    }
                    action(L1009)
                    {
                        Caption = 'Loans Variance Report';
                        RunObject = report "Loans Variance Report";
                        ApplicationArea = All;
                    }
                    action(L1020)
                    {
                        Caption = 'Loan Defaulter List';
                        //RunObject = report "Loan Defaulters List";
                        RunObject = report "Loans Defaulter Aging - SASRA";
                        ApplicationArea = All;
                    }
                    action(L1006)
                    {
                        Caption = 'Loan Defaulter Aging - NEW';
                        // RunObject = report "LoansDefaulterAging-SASRANew";
                        //TODO RunObject = report "Loans Temp Table Report";
                        ApplicationArea = All;
                    }
                    action(L1007)
                    {
                        Caption = 'Loan Issued';
                        // RunObject = report "Loan Issued By Date";
                        ApplicationArea = All;
                    }
                    action(SavingsStatementNew)
                    {
                        Caption = 'Savings Statement';
                        RunObject = report "Savings Statement";
                        ApplicationArea = All;
                    }
                    action(MemberLoanStatementII)

                    {
                        Caption = 'Member Loan Statement ';
                        RunObject = report "Member Loan Statement";
                        ApplicationArea = All;
                    }
                    action(L11020)
                    {
                        Caption = 'Loans Guaranteed Report';
                        RunObject = report "Loan Guaranteed";
                        ApplicationArea = All;
                    }
                    action(L11004)
                    {
                        Caption = 'Loan Guarantors Report';
                        RunObject = report "Loan Guarators Reports";
                        ApplicationArea = All;
                    }
                    action(CollateralRegisterNew2)
                    {
                        ApplicationArea = All;
                        Caption = 'Collateral Register';
                        RunObject = report "Collateral Register Report";
                    }
                    action(OutofTermsLoa)
                    {
                        ApplicationArea = All;
                        Caption = 'Out of Terms Loan';
                        // RunObject = report "Out of Terms Loan";
                    }
                    action(AnnualDepositContribution)
                    {
                        ApplicationArea = All;
                        Caption = 'Annual Deposit Contribution';
                        //TODO RunObject = report "Annual Deposit Contribution";
                    }
                    action(L0026)
                    {
                        Caption = 'Loan Analysis Report';
                        RunObject = report "Member Deposits Loan Analysis";
                        ApplicationArea = All;
                    }
                    action(LoanBalanceSummary)
                    {
                        ApplicationArea = All;
                        Caption = 'Loan Balance Summary';
                        //TODO RunObject = report "Loan Balance Summary";
                    }
                    action("LoanDefaultersListRedifined")
                    {
                        Caption = 'Loan DefaultersList-Redifined';
                        //TODO RunObject = report "Loan DefaultersList-Redifined";
                        ApplicationArea = All;
                    }


                    action("Member Share Committment")
                    {
                        Caption = 'Member Share Committment';
                        // RunObject = report "Member Share Committment";
                        ApplicationArea = All;
                    }



                    action("SASRA Loan Categorization")
                    {
                        Caption = 'SASRA Loan Categorization';
                        RunObject = report "SASRA Loan Categorization";
                        ApplicationArea = All;
                    }
                    action("Loans Provisioning Summary")
                    {
                        Caption = 'Loans Provisioning Summary';
                        RunObject = report "Loans Provisioning Summary";
                        ApplicationArea = All;
                    }
                    action("Loan SASRA Category Detail")
                    {
                        ApplicationArea = All;
                        Caption = 'Loan SASRA Category Detail';
                        RunObject = report "Loans Defaulter Aging - SASRA";
                    }

                    action("Insider Lending Return")
                    {
                        Caption = 'Insider Lending Return';
                        RunObject = report "Insider Lending Report";
                        ApplicationArea = All;
                    }
                }

            }
            group("Member Activity Reports")
            {
                Caption = 'Member Activity Reports';

                action("Dividends To Deposits Transfer")
                {
                    Caption = 'Dividends To Deposits Transfer';
                    ApplicationArea = All;
                    RunObject = Report "Dividend Generation";
                }
            }
            group(CreditSetup)
            {
                Caption = 'Credit Setup';

                group(MemberRegistration)
                {
                    Caption = 'Member On-Boarding';
                    action(ProfessionList)
                    {
                        Caption = 'Profession List';
                        //TODO RunObject = Page "Profession List";
                        ApplicationArea = All;

                    }
                    action(SpecialityList)
                    {
                        Caption = 'Speciality List';
                        // RunObject = Page "Speciality List";
                        ApplicationArea = All;

                    }
                    action(StatusChangeReasons)
                    {
                        ApplicationArea = All;
                        Caption = 'Status Change Reasons';
                        // RunObject = Page "Status Change Reasons";
                    }
                    action(MemberDepartmentList)
                    {
                        Caption = 'Member Department List';
                        //TODO RunObject = Page "Member Department List";
                        ApplicationArea = All;
                    }

                }
                group(Notification)
                {
                    Caption = 'Notification Tempaltes';
                    action(BaloziTemps)
                    {

                        Caption = 'Balozi Templates';
                        // RunObject = Page "Balozi Templates";
                        ApplicationArea = All;

                    }
                }
                action(GenSetup)
                {

                    Caption = 'General Setup';
                    // RunObject = Page "General Setup List";
                    ApplicationArea = All;
                }

                action(MemberNoSeries)
                {

                    Caption = 'Member No Series';
                    RunObject = Page "Member Nos. Series";
                    ApplicationArea = All;
                }


                action(MemberCat)
                {

                    Caption = 'Member Category';
                    RunObject = Page "Member Category";
                    ApplicationArea = All;
                }
                action(ProductFactory)
                {

                    Caption = 'Product Factory';
                    RunObject = Page "Product Factory List";
                    ApplicationArea = All;
                }
                action(LoanReschedulingSASRASetup)
                {
                    Caption = 'Loan Rescheduling SASRA Setup';
                    RunObject = Page "Loan Rescheduling";
                    ApplicationArea = All;
                }

                action(DelinquentLoanSetup)
                {
                    Caption = 'Delinquent Loan Setup';
                    // RunObject = Page "Delinquent Loan Setup";
                    ApplicationArea = All;
                }

                action(DividendSetup)
                {

                    Caption = 'Dividend Setup';
                    RunObject = Page "Dividend Setup";
                    ApplicationArea = All;
                }
                action(LoanSecSetup)
                {

                    Caption = 'Loan Security Setup';
                    RunObject = Page "Loan Securities Set-Up";
                    ApplicationArea = All;
                }
                // action(DepositContibution)
                // {
                //     Caption = 'Deposit Contribution By Loan Balance';
                //     RunObject = page "Loan Deposit Contribution";
                //     ApplicationArea = All;
                // }
                action(RejReason)
                {
                    Caption = 'Rejection Reasons List';
                    // RunObject = Page "Loan Rejection Reasons";
                    ApplicationArea = All;
                }
                action(DefReason)
                {
                    Caption = 'Deferral Reasons List';
                    // RunObject = Page "Loan Deferral Reasons";
                    ApplicationArea = All;
                }
                action(ColReason)
                {
                    Caption = 'Collateral Rejection Reasons List';
                    // RunObject = Page "Collateral Rejection Reasons";
                    ApplicationArea = All;
                }
                action(withdrawReason)
                {
                    Caption = 'Member Withdrawal Reasons';
                    // RunObject = Page "Member Withdrawal Reasons";
                    ApplicationArea = All;
                }
                action(InterestDuePerio)
                {

                    Caption = 'Interest Due Period';
                    RunObject = Page "Interest Due Periods";
                    ApplicationArea = All;
                }
                // action(FDSetup)
                // {
                //     Caption = 'Fixed Deposit Types';
                //     RunObject = Page "Fixed deposit type list";
                //     ApplicationArea = all;
                // }
                action(TieredGrps)
                {
                    Caption = 'Tiered Charges';
                    RunObject = Page "Tiered Charges List";
                    ApplicationArea = All;
                }
                // action(DenomSetUp)
                // {
                //     Caption = 'Denomination Set-Up';
                //     RunObject = Page "Denominations";
                //     ApplicationArea = All;
                // }
                // action(ChqTypes)
                // {
                //     Caption = 'Cheque Types';
                //     RunObject = Page "Cheque Types";
                //     ApplicationArea = All;
                // }
                action(ApplicationDocs)
                {
                    Caption = 'Application Documents Set-Up';
                    RunObject = Page "Application Document Setup";
                    ApplicationArea = All;
                }
                // group(DIOCESE)
                // {
                //     Caption = 'Diocese/Parish/Jumuiya';
                //     action(Dioceses)
                //     {
                //         Caption = 'Diocese';
                //         RunObject = page "Diocese";
                //         ApplicationArea = all;
                //     }
                //     action(Parish)
                //     {
                //         Caption = 'Parish';
                //         RunObject = page "Parish";
                //         ApplicationArea = all;
                //     }
                //     action(Jumuiya)
                //     {
                //         Caption = 'Jumuiya';
                //         RunObject = page "Jumuiya";
                //         ApplicationArea = all;
                //     }

                // }
                group(SASRASETUPS)
                {
                    Caption = 'Sasra Setups';
                    action(SASRAMAIN)
                    {
                        Caption = 'Sasra Main Sector';
                        RunObject = page "SASRA Main Sector";
                        ApplicationArea = All;
                    }
                    action(SASRAPRE)
                    {
                        Caption = 'Sasra Sub Sector I.';
                        RunObject = page "SASRA Sub Sector I";
                        ApplicationArea = All;
                    }
                    action(SASRASUB)
                    {
                        Caption = 'Sasra Sub Sector II.';
                        RunObject = page "SASRA Sub Sector II";
                        ApplicationArea = All;
                    }
                    action(Sectoral)
                    {
                        Caption = 'Sectoral Classification';
                        // RunObject = page "Sectoral Classification";
                        ApplicationArea = All;
                    }
                }


            }
            //CRB Details:
            group(CRBActivities)
            {
                Caption = 'CRB Activities';
                action(FetchDetails)
                {
                    Caption = 'Fetch Information';
                    RunObject = report "CRB Listiing";
                    ApplicationArea = All;
                }
                action(FetchedDetails)
                {
                    Caption = 'Fetched CRB Details';
                    // RunObject = page "Fetched CRB Details";
                    ApplicationArea = All;
                }
                action(SubmittedInfo)
                {
                    Caption = 'Submitted Information';
                    // RunObject = page "Submitted CRB Information";
                    ApplicationArea = All;
                }
                action(ReferenceCode)
                {
                    Caption = 'Reference Code';
                    // RunObject = Page "Reference Codes List";
                    ApplicationArea = All;

                }
                group("CRB Reports")
                {
                    action("Fetched CRB Reports")
                    {
                        Caption = 'Fetched CRB Reports';
                        // RunObject = report "Fetched CRB Details";
                        ApplicationArea = All;
                    }
                }
            }
            //CRB group:
            group(CreditPeriodic)
            {
                Caption = 'Periodic Activities';

                action(DividendProcess)
                {

                    Caption = 'Dividend Progression';
                    RunObject = Page "Dividend Progression";
                    ApplicationArea = All;
                }

                group(LoanRec)
                {
                    Caption = 'Loan Recovery';

                    action(LoanRecovery)
                    {

                        Caption = 'Loan Defaulter Recovery List';
                        // RunObject = Page "Loan Defaulter Recovery List";
                        ApplicationArea = All;
                    }

                    action(LoanRecoveryPosted)
                    {

                        Caption = 'Completed Loan Defaulter Recovery List';
                        // RunObject = Page "Defaulter Recovery - Compled";
                        ApplicationArea = All;
                    }
                }


                group(LoanOffS)
                {
                    Caption = 'Loan Offset';
                    action(LoanClearance)
                    {

                        Caption = 'Loan Offset';
                        // RunObject = Page "Loan Clearance List";
                        ApplicationArea = All;
                    }
                    action(PostedLoanClearance)
                    {

                        Caption = 'Posted Loan Offset';
                        // RunObject = Page "Posted Loan Clearance List";
                        ApplicationArea = All;
                    }
                }

                action(LoanWriteOff)
                {

                    Caption = 'Loan WriteOff';
                    // RunObject = Page "Loan Write Off List";
                    ApplicationArea = All;
                }
                action(action022)
                {
                    Caption = 'Loan FollowUp';
                    ApplicationArea = Basic, Suite;
                    // RunObject = page "Loan Follow Up List";
                }
                group(GurantorRefund)
                {
                    Caption = 'Guarantor Refund';
                    action(action23)
                    {
                        Caption = 'Guarantor Refund List';
                        ApplicationArea = All;
                        // RunObject = page "Guarantor Refund List";
                    }

                    action(action24)
                    {
                        Caption = 'Posted Guarantor Refund List';
                        ApplicationArea = All;
                        // RunObject = page "Posted Guarantor Refund List";
                    }
                }

                group(CRBManual)
                {
                    Caption = 'CRB Manual';

                    action(CRBMainData)
                    {
                        Caption = 'CRB Main Data';
                        ApplicationArea = All;
                        RunObject = page "DCS CRB Data";
                    }

                    action(CRBMainDataReport)
                    {
                        Caption = 'CRB Main Data - Report';
                        ApplicationArea = All;
                        RunObject = Report "CRB Listiing";
                    }
                }



                action(InterestBill)
                {

                    Caption = 'Interest Billing';
                    //    RunObject = Page "Interest Header List";
                    RunObject = Page "Interest Header List";
                    ApplicationArea = All;
                }

                action(PostedInterestBill)
                {

                    Caption = 'Posted Interest Billing';
                    RunObject = Page "Posted Account Interest List";
                    ApplicationArea = All;
                }
                group(InterestWaiver)
                {
                    Caption = 'Interest Waiver';

                    action(InterestWaiverList)
                    {
                        Caption = 'Interest Waiver List';
                        // RunObject = Page "Interest Waiver List";
                        ApplicationArea = All;
                    }

                    action(PostedInterestWaiverList)
                    {
                        Caption = 'Posted Interest Waiver List';
                        // RunObject = Page "Posted Interest Waiver List";
                        ApplicationArea = All;
                    }

                }

                group(ReinstateInterest)
                {
                    Caption = 'Reinstate Interest';

                    action(ReinstateInterestList)
                    {
                        Caption = 'Reinstate Interest List';
                        // RunObject = Page "Reinstate Interest List";
                        ApplicationArea = All;
                    }

                    action(ReinstateInterestPosted)
                    {
                        Caption = 'Reinstated Interest List';
                        // RunObject = Page "Reinstate Interest List-Posted";
                        ApplicationArea = All;
                    }

                }
                // Posted Interest Waiver List"

                // action(EmployerBulkSalary)
                // {
                //     Caption = 'Employer Bulk Salary/Checkoff';
                //     ApplicationArea = All;
                //     RunObject = page "Employer Salary/Checkoff List";
                // }
                // action(EmployerSalaryReport)
                // {
                //     Caption = 'Employer  Salary/Checkoff Report';
                //     ApplicationArea = All;
                //     RunObject = Report "Employer Salary/Checkoff Repor";
                // }
                action(CheckoffAdvc)
                {
                    Caption = 'Allotment Advice';
                    RunObject = Page "Checkoff Advice List";
                    ApplicationArea = All;
                }
                action(CheckoffHead)
                {
                    Caption = 'Allotment Header List';
                    RunObject = Page "Checkoff Header List";
                    ApplicationArea = All;
                }
                action(PostedCheckoffHead)
                {
                    Caption = 'Posted Allotment Header List';
                    RunObject = Page "Checkoff Header List";
                    ApplicationArea = All;
                }
                action(CheckoffVariance)
                {
                    Caption = 'Checkoff Variance';
                    RunObject = Report "Checkoff Advice Variance";
                    ApplicationArea = All;
                }
                action(DormantCheckoff)
                {
                    Caption = 'Dormant Deposits Allotment';
                    // RunObject = page "Dormant Deposits Checkoff List";
                    ApplicationArea = All;
                }
                action(PostedDormantCheckoff)
                {
                    Caption = 'Posted Dormant Deposits Allotment';
                    // RunObject = page PostedDormantCheckoffList;
                    ApplicationArea = All;
                }


            }
            group(Dividends)
            {
                Caption = 'Dividends Processing';
                group(Setups)
                {
                    action(DividendsSetup)
                    {
                        Caption = 'Dividends Setup';
                        RunObject = Page "Dividend Setup";
                        ApplicationArea = All;

                    }
                }
                action(DividendGeneration)
                {
                    Caption = 'Dividends Generation';
                    RunObject = report "Dividend Generation";
                    ApplicationArea = All;
                }
                action(DividendPosting)
                {
                    Caption = 'Dividends Posting';
                    RunObject = report "Dividend Posting";
                    ApplicationArea = All;
                }

                action(DividendSimulation)
                {
                    Caption = 'Dividends Simulation';
                    RunObject = Page "Dividend Simulation Header";
                    ApplicationArea = All;
                }
                action(DividendsProgression)
                {
                    Caption = 'Dividends Progression';
                    RunObject = page "Dividend Progression";
                    ApplicationArea = All;
                }
                action(DividendsPosting)
                {
                    Caption = 'Dividends Posting Buffer';
                    RunObject = page "Dividend Posting Buffer";
                    ApplicationArea = All;
                }
                action(DividendSlip)
                {
                    Caption = 'Dividends Slip';
                    RunObject = report "Dividend Slip";
                    ApplicationArea = All;
                }
                action(DividendStatement)
                {
                    Caption = 'Dividends Statement';
                    RunObject = report "Dividend Statement";
                    ApplicationArea = All;
                }



            }
            group(Insurance)
            {
                Caption = 'Benevolent Fund Management';

                action(InsuranceClaim)
                {
                    Caption = 'Benevolent Claim List';
                    // RunObject = page "Insurance Claim List";
                    ApplicationArea = All;
                }
                action(InsuranceClaimPosted)
                {
                    Caption = 'Posted Benevolent Claim';
                    // RunObject = page "Posted Insurance Claim List";
                    ApplicationArea = All;
                }
            }
            // group(BBFDelegates)
            // {
            //     Caption = 'Delegates / BBF';
            //     group(BBF)
            //     {
            //         action(BBFRequisition)
            //         {

            //             Caption = 'BBF Requisition';
            //             RunObject = Page "BBF Requisation Header List";
            //             ApplicationArea = All;
            //         }
            //         action(BBFClaim)
            //         {

            //             Caption = 'BBF Claims';
            //             RunObject = Page "Benevolent Claim List";
            //             ApplicationArea = All;
            //         }
            //         action(BBFEntiltlement)
            //         {

            //             Caption = 'BBF Entitlement';
            //             RunObject = Page "BBF Entitlement";
            //             ApplicationArea = All;
            //         }

            //     }
            //     group(Delegates)
            //     {
            //         /*action(DelegatesRegion)
            //         {

            //             Caption = 'Delegates Regions';
            //             RunObject = Page "Delegates Region";
            //             ApplicationArea = All;
            //         }*/
            //         action(DelegatesTariff)
            //         {

            //             Caption = 'Delegates Tariffs';
            //             RunObject = Page "Delegate Tariffs";
            //             ApplicationArea = All;
            //         }
            //         action(DelegatesArchdiocese)
            //         {

            //             Caption = 'Archidiocese Setup';
            //             RunObject = Page "Archdiocese Setup";
            //             ApplicationArea = All;
            //         }
            //         group(delegategrpApp)
            //         {
            //             Caption = 'Delegates Group Application';
            //             action(DelegateGroupApp)
            //             {

            //                 Caption = 'Delegates Group Application';
            //                 RunObject = Page "Delegate Group App Lists";
            //                 ApplicationArea = All;
            //             }
            //             action(DelegateGroupAppApproved)
            //             {

            //                 Caption = 'Approved Delegates Group Application';
            //                 RunObject = Page "Delegate Group App Approved";
            //                 ApplicationArea = All;
            //             }
            //         }
            //         action(DelegateGroup)
            //         {

            //             Caption = 'Delegates Groups';
            //             RunObject = Page "Delegate Group Lists";
            //             ApplicationArea = All;
            //         }
            //         action(DelegateRetire)
            //         {

            //             Caption = 'Delegates Changes';
            //             RunObject = Page "Delegate Group Retire List";
            //             ApplicationArea = All;
            //         }
            //         action(DelegateMeeting)
            //         {

            //             Caption = 'Delegates Meetings';
            //             RunObject = Page "Delegates Meeting List";
            //             ApplicationArea = All;
            //         }
            //         action(DelegatePayment)
            //         {

            //             Caption = 'Delegates Payments';
            //             RunObject = Page "Delegates Payment List";
            //             ApplicationArea = All;
            //         }
            //         action(ElectoralZone)
            //         {

            //             Caption = 'Electoral Zone';
            //             RunObject = Page "Electoral Zone Setup";
            //             ApplicationArea = All;
            //         }
            //         group(DelegateReports)
            //         {
            //             action(DelegateList)
            //             {
            //                 Caption = 'Delegates List';
            //                 RunObject = report "Delegates List";
            //                 ApplicationArea = All;
            //             }
            //             action(DelegatePaymentList)
            //             {
            //                 Caption = 'Delegates Payment List';
            //                 RunObject = report "Delegates Payment  List";
            //                 ApplicationArea = All;
            //             }
            //         }

            //     }

            // }

            group("Funds Management Setup")
            {
                action(CashSetup)
                {
                    Caption = 'Cash Office Setup';
                    RunObject = Page "Cash Office Setup";
                    ApplicationArea = All;
                }

                action(CashOffTemplate)
                {
                    Caption = 'Cash Office User Template';
                    RunObject = Page "Cash Office User Template";
                    ApplicationArea = All;
                }
                action(BankingUserSetup)
                {
                    Caption = 'Banking User Template';
                    RunObject = Page "Banking User Setup";
                    ApplicationArea = All;
                }
                action(BankingNoSetup)
                {
                    Caption = 'Banking No Template';
                    RunObject = Page "Banking No Setup";
                    ApplicationArea = All;
                }
                action(TransacType)
                {
                    Caption = 'Transaction Types';
                    RunObject = Page "Transaction Types List";
                    ApplicationArea = All;
                }
                action(ReceiptTypes)
                {
                    Caption = 'Receipt Types';
                    // RunObject = Page "Receipt Types";
                    RunObject = Page "Receipt and Payment Types List";
                    RunPageView = WHERE(Type = const(Receipt));
                    ApplicationArea = All;
                }
                action(PaymentTypes)
                {
                    Caption = 'Payment Types';
                    // RunObject = Page "Payment Types";
                    RunObject = Page "Receipt and Payment Types List";
                    RunPageView = WHERE(Type = const(Payment));
                    ApplicationArea = All;
                }
                action(ImprestTypes)
                {
                    Caption = 'Imprest Types';
                    RunObject = Page "Imprest Types";
                    ApplicationArea = All;
                }
                action(tariffCodes)
                {
                    Caption = 'Tariff Codes';
                    RunObject = Page "Tariff Code s";
                    ApplicationArea = All;
                }
                action(ResponsibilityC)
                {
                    Caption = 'Responsibility Centers';
                    RunObject = Page "Responsibility Center ListBR";
                    ApplicationArea = All;
                }
                action(PrepaymentBandingList)
                {
                    Caption = 'Prepayment Banding';
                    // RunObject = Page "Prepayment Banding List";
                    ApplicationArea = All;
                }
                group("Board Setups")
                {
                    action(BoardCommittee)
                    {
                        Caption = 'Board Committee';
                        // RunObject = Page "Board Committee";
                        ApplicationArea = All;
                    }
                    action(BoardMembers)
                    {
                        Caption = 'Board Members';
                        RunObject = Page "prBoard employee list";
                        ApplicationArea = All;
                    }
                    action(BoardAllowances)
                    {
                        Caption = 'Board Allowance Set-Up';
                        RunObject = Page "prBoard Earning";
                        ApplicationArea = All;
                    }
                }


            }

            group("Human Resource")
            {
                group(Recruitment)
                {
                    action(EmpRequisition)
                    {
                        Caption = 'HR Employee Requisition';
                        RunObject = Page "HR Employee Requisitions List";
                        ApplicationArea = All;
                    }
                    action(JobApp)
                    {
                        Caption = 'HR Job Applications';
                        RunObject = Page "HR Job Applications List";
                        ApplicationArea = All;
                    }
                    action(RequisitionsPendingList)
                    {
                        Caption = 'HR Employee Requisitions Pending List';
                        RunObject = Page "BBF Requisation Header List";
                        ApplicationArea = All;
                    }
                    action(RequisitionsApprovedList)
                    {
                        Caption = 'HR Employee Requisitions Approved List';
                        RunObject = Page "HR Employee Requisitions List";
                        ApplicationArea = All;
                    }
                    action(HRShortlist)
                    {
                        Caption = 'HR Shortlisting List';
                        RunObject = Page "HR Shortlisting List";
                        ApplicationArea = All;
                        Visible = false;
                    }
                    action(Applicants)
                    {
                        Caption = 'Qualified Applicants';
                        RunObject = Page "HR Job Applicants Qualified Ca";
                        ApplicationArea = All;
                        Visible = false;
                    }
                    action(QualifiedApplicants)
                    {
                        Caption = 'UnQualified Applicants';
                        RunObject = Page "HR Applicants UnQualified L";
                        ApplicationArea = All;
                        Visible = false;
                    }
                }
                action(HRLeavePlanner)
                {
                    Caption = 'HR Leave Planner';
                    RunObject = Page "HR Leave Planner List";
                    ApplicationArea = All;
                }
                action(Jobs)
                {
                    Caption = 'HR Jobs List';
                    RunObject = Page "HR Jobs List";
                    ApplicationArea = All;
                }
                action(HREmployeeconfirmation)
                {
                    Caption = 'HR Employee confirmation';
                    RunObject = Page "HR Employee confirmation";
                    ApplicationArea = All;
                }
                group(Employeess)
                {
                    Caption = 'Employees 👩‍💼';
                    action(NewEmployees)
                    {
                        Caption = 'New Employees List';
                        RunObject = Page "HR Employee List - New";
                        ApplicationArea = All;
                    }
                    action(PendingEmployees)
                    {
                        Caption = 'Pending Approval Employees List';
                        RunObject = Page "HR Employee List - Active";
                        ApplicationArea = All;
                    }
                    action(Employees)
                    {
                        Caption = 'Active Employees List';
                        RunObject = Page "HR Employee List - Active";
                        ApplicationArea = All;
                    }
                    action(InternsEmp)
                    {
                        Caption = 'Interns List';
                        RunObject = Page "HR Interns List";
                        ApplicationArea = All;
                    }
                    action(CasualEmp)
                    {
                        Caption = 'Casual Employees List';
                        RunObject = Page "HR Employee-List (Casuals) App";
                        ApplicationArea = All;
                    }
                    action(InterdictedEmployees)
                    {
                        Caption = 'Interdicted Employees List';
                        // RunObject = Page "Interdicted Employees";
                        ApplicationArea = All;
                    }
                    // action(InactiveEmp)
                    // {
                    //     Caption = 'Inactive Employees List';
                    //     RunObject = Page "HR Employees List - Inactive";
                    //     ApplicationArea = All;
                    // }
                }
                // action(Employees)
                // {
                //     Caption = 'Active Employees List';
                //     RunObject = Page "HR Employee List - Active";
                //     ApplicationArea = All;
                // }
                // action(InternsEmp)
                // {
                //     Caption = 'Interns List';
                //     RunObject = Page "HR Interns List";
                //     ApplicationArea = All;
                // }
                // action(CasualEmp)
                // {
                //     Caption = 'Casual Employees List';
                //     RunObject = Page "HR Casual Employees List";
                //     ApplicationArea = All;
                // }
                action(LeaveAdj)
                {
                    Caption = 'Leave Adjustment Journal';
                    RunObject = Page "HR Leave Journal Lines";
                    ApplicationArea = All;
                }
                action(LeaveNotice)
                {
                    Caption = 'HR Leave Notice List';
                    ApplicationArea = Basic, Suite;
                    // RunObject = page "HR Leave Notice List";
                }
                // action(Leave)
                // {
                //     Caption = 'Leave Application';
                //     RunObject = Page "HR Leave Applications List";
                //     ApplicationArea = All;
                // }
                // action(Leavee)
                // {
                //     Caption = 'Leave Reimbursment';
                //     RunObject = Page "HR Leave Reimbursment Card";
                //     ApplicationArea = All;
                // }
                // action(Leaveee)
                // {
                //     Caption = 'Leave Allowance';
                //     RunObject = Page "Leave Allowances";
                //     ApplicationArea = All;
                // }
                // action(Leaveeee)
                // {
                //     Caption = 'Leave Allowancee';
                //     RunObject = Page "Leave Allowancess";
                //     ApplicationArea = All;
                // }
                // action(LeaveAllowancesApproved)
                // {
                //     Caption = 'Approved Leave Allowances';
                //     RunObject = Page "Leave Allowances - Approved";
                //     ApplicationArea = All;
                // }
                group(LeaveReimbursement)
                {
                    Caption = 'Leave Reimbursement';
                    action(LeaveReimbursementAll)
                    {
                        Caption = 'Leave Reimbursements';
                        RunObject = Page "HR Leave Reimbursment List";
                        ApplicationArea = All;
                    }
                    action(LeaveReimbursementApproved)
                    {
                        Caption = 'Approved Leave Reimbursements';
                        // RunObject = Page "HR Approved Leave Reimbursmts";
                        ApplicationArea = All;
                    }
                }
                group(LeaveAllowances)
                {
                    Caption = 'Leave Allowances';
                    action(Leaveeee)
                    {
                        Caption = 'Leave Allowancee';
                        RunObject = Page "Leave Allowances";
                        ApplicationArea = All;
                    }
                    action(LeaveAllowancesApproved)
                    {
                        Caption = 'Approved Leave Allowances';
                        // RunObject = Page "Leave Allowances - Approved";
                        ApplicationArea = All;
                    }
                }
                group(LeaveApplications)
                {
                    Caption = 'Leave Applications';
                    action(LeaveApplicationsList)
                    {
                        Caption = 'All Leave Applications';
                        RunObject = Page "HR Leave Applications List";
                        ApplicationArea = All;
                    }

                    action("Leave Application - PENDING")
                    {
                        Caption = 'Leave Application - Pending';
                        RunObject = Page "HR Leave Applications List";
                        ApplicationArea = All;
                    }

                    action(LeaveApplicationsApproved)
                    {
                        Caption = 'Approved Leave Applications';
                        RunObject = Page "HR Leave Applications List";
                        ApplicationArea = All;
                    }
                    action(LeaveApplicationsPosted)
                    {
                        Caption = 'Posted Leave Applications';
                        // RunObject = Page "HR Leave Applications Posted";
                        ApplicationArea = All;
                    }
                }
                group(trnng)
                {
                    Caption = 'Training';
                    action(trainingneed)
                    {
                        Caption = 'HR Training Needs List';
                        RunObject = Page "HR Training Needs List";
                        ApplicationArea = All;
                    }
                    action(training)
                    {
                        Caption = 'HR Training Application List';
                        RunObject = Page "HR Training Application List";
                        ApplicationArea = All;
                    }
                }
                group(Appraisal)
                {
                    action(BSCLIst)
                    {
                        Caption = 'HR BSC Targets';
                        RunObject = Page "HR BSC List Targets-Supervisor";
                        ApplicationArea = All;
                    }
                    action(BSCLIstSuper)
                    {
                        Caption = 'HR BSC Quarter 1';
                        RunObject = Page "HR BSC List Qaurter 1";
                        ApplicationArea = All;
                    }
                    action(BSCLIstReview)
                    {
                        Caption = 'HR BSC List Review';
                        RunObject = Page "HR BSC List Review";
                        ApplicationArea = All;
                    }
                    action(BSCLIstQ3)
                    {
                        Caption = 'HR BSC Quarter 3';
                        RunObject = Page "HR BSC List Qaurter 3";
                        ApplicationArea = All;
                    }
                    action(BSCLIstQEndYr)
                    {
                        Caption = 'HR BSC List End Year';
                        RunObject = Page "HR BSC List End Year";
                        ApplicationArea = All;
                    }
                    action(BSCLIstClosed)
                    {
                        Caption = 'HR BSC List Closed';
                        RunObject = Page "HR BSC List Closed";
                        ApplicationArea = All;
                    }
                }
                group(Disciplinary)
                {
                    action(DisciplinaryCaseEnd)
                    {
                        Caption = 'HR Disciplinary List';
                        RunObject = Page "HR Disciplinary Cases List N";
                        ApplicationArea = All;
                    }
                }
                action(hrexit)
                {
                    Caption = 'Employee Separation';
                    RunObject = Page "HR Exit Interview list";
                    ApplicationArea = All;
                }
                action(professionalBody)
                {
                    Caption = 'Professional Body';
                    RunObject = Page "HR Professional Bodies List";
                    ApplicationArea = All;
                }
                group(PayrollProcessing)
                {
                    action(Payroll)
                    {
                        Caption = 'PR Salary List';
                        RunObject = Page "PR Salary List (ALL)";
                        ApplicationArea = All;
                    }
                    action(TranferToJournal)
                    {
                        Caption = 'Transfer To Journal';
                        RunObject = report "PR Transfer To Journal";
                        ApplicationArea = All;
                    }
                    action(TranferToJournalNet)
                    {
                        Caption = 'Transfer To Journal Net Pay';
                        RunObject = report "PR Transfer To Journal";
                        ApplicationArea = All;
                    }
                    action(GenJournal)
                    {
                        Caption = 'Salary Journal';
                        RunObject = page "General Journal";
                        ApplicationArea = All;
                    }
                }
                group(HrReports)
                {
                    Caption = 'HR Reports';
                    action("HR Jobs")
                    {
                        Caption = 'HR Jobs';
                        RunObject = report "HR Jobs";
                        ApplicationArea = All;
                    }

                    action("HR Job Occupants")
                    {
                        Caption = 'HR Job Occupants';
                        RunObject = report "HR Job Occupants";
                        ApplicationArea = All;
                    }

                    action("HR Jobs (Vacant)")
                    {
                        Caption = 'HR Jobs (Vacant)';
                        RunObject = report "HR Jobs (Vacant)";
                        ApplicationArea = All;
                    }

                    action("HR Jobs (Occupied)")
                    {
                        Caption = 'HR Jobs (Occupied)';
                        RunObject = report "HR Jobs (Occupied)";
                        ApplicationArea = All;
                    }

                    action("HR Job Responsibilities")
                    {
                        Caption = 'HR Job Responsibilities';
                        RunObject = report "HR Job Responsibilities";
                        ApplicationArea = All;
                    }
                    action("HR Job Requirements")
                    {
                        Caption = 'HR Job Requirements';
                        RunObject = report "HR Job Requirements";
                        ApplicationArea = All;
                    }
                    action("HR Employee List")
                    {
                        Caption = 'HR Employee List';
                        RunObject = report "HR Employee List";
                        ApplicationArea = All;
                    }
                    action("HR Employees Statistics")
                    {
                        Caption = 'HR Employees Statistics';
                        RunObject = report "HR Employees Statistics";
                        ApplicationArea = All;
                    }
                    action("Debt Recovery")
                    {
                        Caption = 'HR Job card';
                        RunObject = report "HR Jobs";
                        ApplicationArea = All;
                    }
                }

                group(PayrollReports)
                {
                    action(PR001)
                    {
                        Caption = 'Bank Summary';
                        RunObject = report "PR Bank Summary";
                        ApplicationArea = All;
                    }
                    action(COOP)
                    {
                        Caption = 'COOP Bank Summary';
                        // RunObject = report "Coop Bank Bulk";
                        ApplicationArea = All;
                    }
                    action(NCBA)
                    {
                        Caption = 'NCB Bank Summary';
                        // RunObject = report "CBA RTGS Loans";
                        ApplicationArea = All;
                    }
                    action(PR002)
                    {
                        Caption = 'Basic Pay';
                        // RunObject = report "PrBasic Pay";
                        ApplicationArea = All;
                    }
                    action(PR003)
                    {
                        Caption = 'NSSF';
                        RunObject = report prNSSF;
                        ApplicationArea = All;
                    }
                    action(PR004)
                    {
                        Caption = 'PR SHIF';
                        RunObject = report "PR NHIF";
                        ApplicationArea = All;
                    }
                    action(PR005)
                    {
                        Caption = 'PAYE SCHEDULE';
                        RunObject = report "prPaye Report";
                        ApplicationArea = All;
                    }
                    action("prBasicPay")
                    {
                        Caption = 'PR 1/3 Basic Pay';
                        RunObject = report "pr1/3 Basic Pay";
                        ApplicationArea = All;
                    }
                    action("Fringe benefit")
                    {
                        Caption = 'Fringe benefit';
                        // RunObject = report "Fridge benefit";
                        ApplicationArea = All;
                    }

                    action(PR006)
                    {
                        Caption = 'Deductions Report';
                        RunObject = report "prDeductions Report";
                        ApplicationArea = All;
                    }
                    action(PR007)
                    {
                        Caption = 'Allowances Report';
                        RunObject = report "prAllowances Report";
                        ApplicationArea = All;
                    }
                    action(PR008)
                    {
                        Caption = 'Net Pay';
                        RunObject = report prUpdateNetPay;
                        ApplicationArea = All;
                    }
                    action(PR009)
                    {
                        Caption = 'Pension Report';
                        RunObject = report "prStaff Pension Contribution";
                        ApplicationArea = All;
                    }
                    action(PR010)
                    {
                        Caption = 'Bank Payments';
                        RunObject = report "PR Bank Summary";
                        ApplicationArea = All;
                    }
                    action(PR011)
                    {
                        Caption = 'Payroll Summary Analysis';
                        RunObject = report "Payroll Summary Detailed";
                        ApplicationArea = All;
                    }
                    action(PR012)
                    {
                        Caption = 'PR P9';
                        RunObject = report P9;
                        ApplicationArea = All;
                    }
                    action(PR013)
                    {
                        Caption = 'PR P10';
                        RunObject = report P10;
                        ApplicationArea = All;
                    }
                    action("PR P.A.Y.E")
                    {
                        Caption = 'PR P.A.Y.E Report';
                        RunObject = report "prPaye Report-redeployed";
                        ApplicationArea = All;
                    }
                    action("Email Payslip")
                    {
                        Caption = 'Email Payslip';
                        RunObject = report "Email Payslips PDF";
                        ApplicationArea = All;
                    }
                }


            }
            group("HR & Payroll Setup")
            {
                action(HRSetup)
                {
                    Caption = 'HR Setup';
                    RunObject = Page "HR Setup";
                    ApplicationArea = All;
                }
                action(HRLookup)
                {
                    Caption = 'HR Lookup';
                    RunObject = Page "HR Lookup Values List";
                    ApplicationArea = All;
                }
                action(HRJobQualifications)
                {
                    Caption = 'HR Job Qualifications';
                    RunObject = Page "HR Job Qualifications";
                    ApplicationArea = All;
                }
                action(HRCalender)
                {
                    Caption = 'HR Leave Calendar';
                    RunObject = Page "HR Leave Calendar List";
                    ApplicationArea = All;
                }
                action(AppraisalPeriod)
                {
                    Caption = 'HR Appraisal Period';
                    RunObject = Page "HR Appraisal Period Setup";
                    ApplicationArea = All;
                }
                action(StatusChange)
                {
                    Caption = 'Status Change Permission';
                    // RunObject = Page "Status Change Permissions";
                    ApplicationArea = All;
                }
                action(BankCodeStructur)
                {
                    Caption = 'Bank Code Structure';
                    RunObject = Page "Bank Code Structure";
                    ApplicationArea = All;
                }
                action(PRBanks)
                {
                    Caption = 'PR Banks';
                    RunObject = Page "PR Bank Accounts";
                    ApplicationArea = All;
                }
                action(LeaveTypes)
                {
                    Caption = 'Leave Types';
                    RunObject = Page "HR Leave Types";
                    ApplicationArea = All;
                }
                action(LeaveAllowance)
                {
                    Caption = 'Leave Allowances';
                    RunObject = Page "Leave Allowances";
                    ApplicationArea = All;
                }
                action(HRLeaveJournalTemplate)
                {
                    Caption = 'HR Leave Journal Template';
                    RunObject = Page "HR Leave Jnl. Template List";
                    ApplicationArea = All;
                }

                group(PayrollSetup)
                {
                    action(TransCode)
                    {
                        Caption = 'Transaction Code';
                        RunObject = Page "PR Transaction Codes List";
                        ApplicationArea = All;
                    }

                    action(PayrollUserSetup)
                    {
                        Caption = 'Payroll User Setup';
                        RunObject = Page "Payroll Setup";
                        ApplicationArea = All;
                    }


                    action(NSSF)
                    {
                        Caption = 'NSSF Setup';
                        RunObject = Page "prNSSF List";
                        ApplicationArea = All;
                        Visible = false;
                    }
                    action(NewNSSFModelSetup)
                    {
                        Caption = 'New NSSF Setup';
                        // RunObject = Page "New NSSF Model Setup";
                        ApplicationArea = All;

                    }
                    action(SHA)
                    {
                        Caption = 'SHA Setup';
                        // RunObject = Page "SHA Set-Up";
                        ApplicationArea = All;
                    }
                    action(nhif)
                    {
                        Caption = 'NHIF Setup';
                        RunObject = Page "prNHIF SetUp";
                        ApplicationArea = All;
                        Visible = false;

                    }
                    action(PAYE)
                    {
                        Caption = 'PAYE Setup';
                        RunObject = Page "prP.A.Y.E Setup";
                        ApplicationArea = All;
                    }
                    action(PayrollPeriod)
                    {
                        Caption = 'Payroll Periods';
                        RunObject = Page "PR Payroll Periods";
                        ApplicationArea = All;
                    }
                    action(RatesCeilings)
                    {
                        Caption = 'Rates And Ceilings';
                        RunObject = Page "PR Rates & Ceilings";
                        ApplicationArea = All;
                    }
                    action(SalaryGrades)
                    {
                        Caption = 'Salary Grades';
                        RunObject = Page "Salary Grades List";
                        ApplicationArea = All;
                    }
                    action(EmployeePostingGrp)
                    {
                        Caption = 'Employee Posting Group';
                        RunObject = Page "prEmployee Posting Group";
                        ApplicationArea = All;
                    }
                }


            }

            group(Procurement)

            {
                group(ProcurementPlanG)
                {
                    Caption = 'Procurement Plan';
                    action(ProcMethod)
                    {
                        Caption = 'Procurement Methods';
                        RunObject = Page "Procurement Methods List";
                        ApplicationArea = All;
                    }
                    action(Workplan)
                    {
                        Caption = 'Procurement Plan';
                        RunObject = Page "Workplan List";
                        ApplicationArea = All;
                    }
                    action(ConsWorkplan)
                    {
                        Caption = 'Consolidated Procurement Plan';
                        // RunObject = Page "Consolidated Proc Activities";
                        ApplicationArea = All;
                    }
                    action(ConvertWorkplanBudget)
                    {
                        Caption = 'Convert Workplan to Budget';
                        RunObject = report "W/P Convert Workplan to Budget";
                        ApplicationArea = All;
                    }
                    action(WorkplanBudget)
                    {
                        Caption = 'Workplan Budget';
                        RunObject = Page "Budget Workplan";
                        ApplicationArea = All;
                    }

                }
                group(RequisitionG)
                {
                    Caption = 'Requisition';
                    action(InternalRequisitions)
                    {
                        Caption = 'Purchase Requisition';
                        RunObject = Page "Purchase Requisitions";
                        ApplicationArea = All;
                    }
                    action(PurRequisitionPendingApproval)
                    {
                        Caption = 'Purchase Requisition Pending Approval';
                        RunObject = Page "Released Purchase Requisitions";
                        ApplicationArea = All;
                    }


                    action(RPurchaseRequisitions)
                    {
                        Caption = 'Released Purchase Requisitions';
                        RunObject = Page "Released Purchase Requisitions";
                        ApplicationArea = All;
                    }

                }
                group(QuotationG)
                {
                    Caption = 'Quotation';
                    action(RFQ)
                    {
                        Caption = 'Request For Quotation';
                        RunObject = Page "RFQ List";
                        ApplicationArea = All;
                    }
                    action(RRFQLisstt)
                    {
                        Caption = 'Released Request For Quotation';
                        // RunObject = Page "Released RFQ List";
                        ApplicationArea = All;
                    }

                }
                group(QuotationAnalysisG)
                {
                    Caption = 'Quotation Analysis';


                    action(TenderCommitteActivities)
                    {
                        Caption = 'Tender Committe Activities';
                        // RunObject = Page "Tender Committee List";
                        ApplicationArea = All;
                    }
                    action(quoteanalysis)
                    {
                        Caption = 'Quotation Analysis';
                        // RunObject = Page "Quotation Analysis List";
                        ApplicationArea = All;
                    }
                }
                group(PurchaseG)
                {
                    Caption = 'Purchase';

                    action(PurchaseQuotes)
                    {
                        Caption = 'Purchase Quotes';
                        RunObject = Page "Purchase Quotes";
                        ApplicationArea = All;
                    }
                    action(PurchaseOrder)
                    {
                        Caption = 'Purchase Orders';
                        RunObject = Page "Purchase Order List";
                        ApplicationArea = All;
                    }
                    action(PurchaseCreditMemo)
                    {
                        Caption = 'Purchase Credit Memo';
                        RunObject = Page "Purchase Credit Memo";

                        ApplicationArea = All;
                    }
                    action(PurchaseInvoice)
                    {
                        Caption = 'Purchase Invoices';
                        RunObject = Page "Purchase Invoices";
                        ApplicationArea = All;
                    }
                    action(PurchInspection)
                    {
                        Caption = 'Purchase Inspection';
                        // RunObject = page "Purchase Inspection list";
                        ApplicationArea = All;
                    }
                    action(Commitment)
                    {
                        Caption = 'Commitments';
                        // RunObject = page Coimmitments;
                        ApplicationArea = All;
                    }

                }
                group(InventoryG)
                {
                    Caption = 'Inventory';
                    action(StoreRequisition)
                    {
                        Caption = 'Store Requisitions';
                        RunObject = Page "Store Requisitions List";
                        ApplicationArea = All;
                    }

                    action(StoreRequisitionPendingApp)
                    {
                        Caption = 'Store Requisitions- Pending Approval';
                        RunObject = Page "Store Requisitions List";
                        ApplicationArea = All;
                    }
                    action(StoreRequisitionApproved)
                    {
                        Caption = 'Store Requisitions- Approved';
                        RunObject = Page "Released Store Requisitions Li";
                        ApplicationArea = All;
                    }

                    action(PostedStoreRequisition)
                    {
                        Caption = 'Posted Store Requisitions';
                        RunObject = Page "Posted Store Requisitions List";
                        ApplicationArea = All;
                    }
                    action(PhysInventoryJournal)
                    {
                        Caption = 'Physical Inventory Journal"';
                        RunObject = page "Phys. Inventory Journal";

                        ApplicationArea = All;
                    }
                }
                group(ItemsG)
                {
                    Caption = 'Items';

                    action(ItemsList)
                    {
                        RunObject = page "Item List";
                        ApplicationArea = all;
                        Caption = 'Item List';
                    }
                    action(ItemsJournal)
                    {
                        Caption = 'Item Journal';
                        RunObject = page "Item Journal";
                        ApplicationArea = All;
                    }


                }

                action(AllVendors)
                {
                    Caption = 'Vendors';
                    RunObject = page "Vendor List";
                    ApplicationArea = All;
                }
                action(FixedAssets1)
                {
                    Caption = 'Fixed Assets';
                    RunObject = page "Fixed Asset List";
                    ApplicationArea = All;
                }

                group(rocurementMethods)
                {
                    Caption = 'Procurement Methods';
                }
                action(Opentender)
                {
                    Caption = 'Open Tender List';
                    // RunObject = Page "Open Tendering List";
                    ApplicationArea = All;
                }
                action(DirectProc)
                {
                    Caption = 'Direct Procurement List';
                    // RunObject = Page "Direct Procurement List";
                    ApplicationArea = All;
                }
                action(Restricted)
                {
                    Caption = 'Restricted Procurement List';
                    // RunObject = Page "Restricted Tendering List";
                    ApplicationArea = All;
                }


                group(ProcReports)
                {
                    Caption = 'Procurement reports';

                    action(ProcurementPlan)
                    {
                        // RunObject = report "Procurement plan  Report";
                        ApplicationArea = all;
                        Caption = 'Procurement Plan';
                        Visible = false;
                    }
                    action(InventoryValuation)
                    {
                        RunObject = report "Inventory Valuation";
                        ApplicationArea = all;
                        Caption = 'Inventory Valuation';
                    }
                    action(InventoryAvailability)
                    {
                        RunObject = report "Inventory Availability";
                        ApplicationArea = all;
                        Caption = 'Inventory Availability';
                    }
                    action("VendorItemPurchases")
                    {
                        RunObject = report "Vendor/Item Purchases";
                        ApplicationArea = all;
                        Caption = 'Vendor/Item Purchases';
                    }
                    action("Inventory - Vendor Purchases")
                    {
                        RunObject = report "Inventory - Vendor Purchases";
                        ApplicationArea = all;
                        Caption = 'Inventory - Vendor Purchases';
                    }
                    action(DepartmentalConsumptionReport)
                    {
                        // RunObject = report "Dep Consumption Report 2";
                        ApplicationArea = all;
                        Caption = 'Departmental Consumption Report';
                    }
                    action(StockledgerandControlcardxReport)
                    {
                        // RunObject = report "Stock ledger and Control cardx";
                        ApplicationArea = all;
                        Caption = 'Item Register Custom';
                    }
                    action("Procuremennt Plan")
                    {
                        // RunObject = report "Procuremennt Plan";
                        ApplicationArea = all;
                        Caption = 'Procuremennt Plan';
                    }

                    action("Payment Status Report")
                    {
                        // RunObject = report "Payment Status Report";
                        ApplicationArea = all;
                        Caption = 'Payment Status Report';
                    }



                }
                group(History)
                {
                    Caption = 'History';

                    action(PostedPurchaseInvoice)
                    {
                        Caption = 'Posted Purchase Invoice';
                        RunObject = Page "Posted Purchase Invoices";
                        ApplicationArea = All;
                    }

                    action(PostedPurchaseReceipt)
                    {
                        Caption = 'Posted Purchase Receipt';
                        RunObject = Page "Posted Purchase Receipts";
                        ApplicationArea = All;
                    }
                    action(PostedPurchaseCreditMemos)
                    {
                        Caption = 'Posted Purchase Credit Memos';
                        RunObject = Page "Posted Purchase Credit Memos";
                        ApplicationArea = All;
                    }

                    action(PurchaseQuoteArchive)
                    {
                        Caption = 'Purchase Quote Archive';
                        RunObject = Page "Purchase Quote Archives";
                        ApplicationArea = All;
                    }
                    action(PurchaseOrderArchives)
                    {
                        Caption = 'Purchase Order Archives';
                        RunObject = Page "Purchase Order Archives";
                        ApplicationArea = All;
                    }

                }

                group(ProcurementSetups)
                {
                    Caption = 'Setups';

                    action(VendorCategories)
                    {
                        Caption = 'Vendor Categories';
                        // RunObject = Page "Vendor Categories";
                        ApplicationArea = All;
                    }
                }

            }
            group("G/L Reports")
            {
                Caption = 'G/L Reports';
                action("&G/L Trial Balance")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&G/L Trial Balance';
                    Image = "Report";
                    RunObject = Report "Trial Balance";
                    ToolTip = 'View, print, or send a report that shows the balances for the general ledger accounts, including the debits and credits. You can use this report to ensure accurate accounting practices.';
                }
                action("&Dimension Detail")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Dimension Detail';
                    Image = "Report";
                    RunObject = Report "Dimensions - Detail";
                    ToolTip = 'View, print, or send a report that shows the balances for the general ledger accounts, including the debits and credits. You can use this report to ensure accurate accounting practices.';
                }
                action("&Dimension Total")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Dimension Total';
                    Image = "Report";
                    RunObject = Report "Dimensions - Total";
                    ToolTip = 'View, print, or send a report that shows the balances for the general ledger accounts, including the debits and credits. You can use this report to ensure accurate accounting practices.';
                }
                action("&Consolidated TB")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Consolidated Trial Balance';
                    Image = "Report";
                    RunObject = Report "Consolidated Trial Balance";
                    ToolTip = 'View, print, or send a report that shows the balances for the general ledger accounts, including the debits and credits. You can use this report to ensure accurate accounting practices.';
                }
                action("&Bank Detail Trial Balance")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Bank Detail Trial Balance';
                    Image = "Report";
                    RunObject = Report "Bank Acc. - Detail Trial Bal.";
                    ToolTip = 'View, print, or send a report that shows a detailed trial balance for selected bank accounts. You can use the report at the close of an accounting period or fiscal year.';
                }
                action("&Account Schedule")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Account Schedule';
                    Image = "Report";
                    RunObject = Report "Account Schedule";
                    ToolTip = 'Open an account schedule to analyze figures in general ledger accounts or to compare general ledger entries with general ledger budget entries.';
                }
                action("Bu&dget")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Bu&dget';
                    Image = "Report";
                    RunObject = Report Budget;
                    ToolTip = 'View or edit estimated amounts for a range of accounting periods.';
                }
                action("Trial Bala&nce/Budget")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Trial Bala&nce/Budget';
                    Image = "Report";
                    RunObject = Report "Trial Balance/Budget";
                    ToolTip = 'View a trial balance in comparison to a budget. You can choose to see a trial balance for selected dimensions. You can use the report at the close of an accounting period or fiscal year.';
                }
                action("Trial Balance by &Period")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Trial Balance by &Period';
                    Image = "Report";
                    RunObject = Report "Trial Balance by Period";
                    ToolTip = 'Show the opening balance by general ledger account, the movements in the selected period of month, quarter, or year, and the resulting closing balance.';
                }
                action("&Fiscal Year Balance")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Fiscal Year Balance';
                    Image = "Report";
                    RunObject = Report "Fiscal Year Balance";
                    ToolTip = 'View, print, or send a report that shows balance sheet movements for selected periods. The report shows the closing balance by the end of the previous fiscal year for the selected ledger accounts. It also shows the fiscal year until this date, the fiscal year by the end of the selected period, and the balance by the end of the selected period, excluding the closing entries. The report can be used at the close of an accounting period or fiscal year.';
                }
                action("Balance Comp. - Prev. Y&ear")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Balance Comp. - Prev. Y&ear';
                    Image = "Report";
                    RunObject = Report "Balance Comp. - Prev. Year";
                    ToolTip = 'View a report that shows your company''s assets, liabilities, and equity compared to the previous year.';
                }
                action("&Closing Trial Balance")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = '&Closing Trial Balance';
                    Image = "Report";
                    RunObject = Report "Closing Trial Balance";
                    ToolTip = 'View, print, or send a report that shows this year''s and last year''s figures as an ordinary trial balance. The closing of the income statement accounts is posted at the end of a fiscal year. The report can be used in connection with closing a fiscal year.';
                }
                action("Dimensions - Total")
                {
                    ApplicationArea = Dimensions;
                    Caption = 'Dimensions - Total';
                    Image = "Report";
                    RunObject = Report "Dimensions - Total";
                    ToolTip = 'View how dimensions or dimension sets are used on entries based on total amounts over a specified period and for a specified analysis view.';
                }
            }
            // group(Eprocurement)
            // {
            //     Caption = 'E-Procurement';
            //     action(SupplierReg)
            //     {
            //         Caption = 'Supplier Registration';
            //         RunObject = Page "Etender Supplier List";
            //         ApplicationArea = All;
            //     }
            //     action(EtenderDocSet)
            //     {
            //         Caption = 'Etender Document Setup';
            //         RunObject = Page "E-Tender Document Setup";
            //         ApplicationArea = All;
            //     }
            //     action(RFPEvaluation)
            //     {
            //         Caption = 'Mandatory Evaluation List';
            //         RunObject = Page "RFP Evaluation List";
            //         ApplicationArea = All;
            //     }
            //     action(TechEvaluation)
            //     {
            //         Caption = 'Technical Evaluation List';
            //         RunObject = Page "Technical Evaluation List";
            //         ApplicationArea = All;
            //     }
            //     action(FinEvaluation)
            //     {
            //         Caption = 'Financial Evaluation List';
            //         RunObject = Page "Financial Evaluation List";
            //         ApplicationArea = All;
            //     }
            //     action(Opentender)
            //     {
            //         Caption = 'Open Tender List';
            //         RunObject = Page "Open Tendering List";
            //         ApplicationArea = All;
            //     }
            //     action(DirectProc)
            //     {
            //         Caption = 'Direct Procurement List';
            //         RunObject = Page "Direct Procurement List";
            //         ApplicationArea = All;
            //     }
            //     action(Restricted)
            //     {
            //         Caption = 'Restricted Procurement List';
            //         RunObject = Page "Restricted Tendering List";
            //         ApplicationArea = All;
            //     }
            //     action(RFP)
            //     {
            //         Caption = 'RFP List';
            //         RunObject = Page "RFP Tendering List";
            //         ApplicationArea = All;
            //     }
            // }
            // // 
            // group(ProcSetup)
            // {
            //     Caption = 'Procurement Setup';
            //     action(InventoryPostingGrp)
            //     {
            //         Caption = 'Inventory Posting Group';
            //         RunObject = Page "Inventory Posting Groups";
            //         ApplicationArea = All;
            //     }
            //     action(GenBusPost)
            //     {
            //         Caption = 'Gen. Bus. Posting Group';
            //         RunObject = Page "Gen. Business Posting Groups";
            //         ApplicationArea = All;
            //     }
            //     action(GenProdPost)
            //     {
            //         Caption = 'Gen. Prod. Posting Group';
            //         RunObject = Page "Gen. Product Posting Groups";
            //         ApplicationArea = All;
            //     }
            //     action(InventorySetup)
            //     {
            //         Caption = 'Inventory Setup';
            //         RunObject = Page "Inventory Setup";
            //         ApplicationArea = All;
            //     }
            //     action(PurchPayables)
            //     {
            //         Caption = 'Purchases & Payables Setup';
            //         RunObject = Page "Purchases & Payables Setup";
            //         ApplicationArea = All;
            //     }
            //     action(BudgetaryControl)
            //     {
            //         Caption = 'Budgetary Control Setup';
            //         RunObject = Page "Budgetary Control Setup";
            //         ApplicationArea = All;
            //     }
            //     action(OpenngComm)
            //     {
            //         Caption = 'Tender Committee';
            //         RunObject = Page "Tender Committee List";
            //         ApplicationArea = All;
            //     }



            // }
            // group(Marketing)
            // {
            //     Caption = 'Marketing';
            //     action(ContactUnit)
            //     {
            //         Caption = 'Contact Unit List';
            //         RunObject = Page "Contact Unit List";
            //         ApplicationArea = All;
            //     }
            //     action(Visitation)
            //     {
            //         Caption = 'Member Visitation List';
            //         RunObject = Page "Member Visitation List";
            //         ApplicationArea = All;
            //     }
            //     group(FieldOfficer)
            //     {
            //         action(FieldOfficerForm)
            //         {
            //             Caption = 'Field Officer Form';
            //             RunObject = Page "Field Officer Form List";
            //             ApplicationArea = All;
            //         }
            //         action(FieldOfficerFormHOD)
            //         {
            //             Caption = 'Field Officer Form HOD';
            //             RunObject = Page "Field Officer HOD";
            //             ApplicationArea = All;
            //         }
            //     }

            //     action(CampaignSchedule)
            //     {
            //         Caption = 'Campaign Schedule';
            //         RunObject = Page "Campaign Schedule List";
            //         ApplicationArea = All;
            //     }
            //     action(ImprestReq)
            //     {
            //         Caption = 'Imprest Voucher List';
            //         RunObject = Page "Imprest Vouchers List";
            //         ApplicationArea = All;
            //     }
            //     action(ImprestSur)
            //     {
            //         Caption = 'Imprest Surrender List';
            //         RunObject = Page "Imprest Surrender List";
            //         ApplicationArea = All;
            //     }
            //     action(StoreReq)
            //     {
            //         Caption = 'Store Requisition List';
            //         RunObject = Page "Store Requisitions List";
            //         ApplicationArea = All;
            //     }
            //     action(StoreReqP)
            //     {
            //         Caption = 'Posted Store Requisition List';
            //         RunObject = Page "Posted Store Requisitions List";
            //         ApplicationArea = All;
            //     }
            //     action(MemberWaitingBay)
            //     {
            //         Caption = 'Member Waiting Bay';
            //         RunObject = Page "Members Waiting Bay";
            //         ApplicationArea = All;
            //     }


            // }
            group("Reports Under Development")
            {
                Caption = 'Reports Under Development';
                group(Membership)
                {


                    action(FreqOfMemLoanAppIn5Yrs)
                    {
                        // RunObject = Report "FreqOfMemLoanAppIn5Yrs";
                        ApplicationArea = all;
                        Caption = 'Frequency Of Mem Loans Appliend In 5 Yrs';
                    }
                    action(FreqTypeOfLoanAppIn5Yrs)
                    {
                        // RunObject = Report "FreqTypeOfLoanAppIn5Yrs";
                        ApplicationArea = all;
                        Caption = 'Loan Type Frequency Over Past 5 Years';
                    }
                    action(MemberBalanceReport)
                    {
                        // RunObject = Report "MemberBalanceReport";
                        ApplicationArea = all;
                        Caption = 'Member Balance Report';
                    }
                    action(MemberCategoriesReport)
                    {
                        // RunObject = Report MemberscategoriesReport;
                        ApplicationArea = all;
                        Caption = 'Member Categories Report';
                    }


                    action("Member Status Report")
                    {
                        // RunObject = Report "Member Status Report";
                        ApplicationArea = all;
                        Caption = 'Member Status Report';
                    }
                    action("Members With Loans")
                    {
                        // RunObject = Report "Members With Loans";
                        ApplicationArea = all;
                        Caption = 'Members With Loans';
                    }
                    action("Members with Loans Report")
                    {
                        // RunObject = Report "Members with Loans Report";
                        ApplicationArea = all;
                        Caption = 'Members with Loans Report';
                    }
                    action("Member Titles Report")
                    {
                        // RunObject = Report "Member Titles Report";
                        ApplicationArea = all;
                        Caption = 'Member Titles Report';
                    }
                    action("Member Types Report")
                    {
                        // RunObject = Report "Member Types Report";
                        ApplicationArea = all;
                        Caption = 'Member Types Report';
                    }

                    action("Dormant Members Report")
                    {
                        // RunObject = Report "Dormant Members Report";
                        ApplicationArea = all;
                        Caption = 'Dormant Members Report';
                    }

                    action("Dormant Member Per Schema")
                    {
                        // RunObject = Report "Dormant Member Per Schema";
                        ApplicationArea = all;
                        Caption = 'Dormant Member Per Schema';
                    }
                    action("Share Balances")
                    {
                        // RunObject = Report "Share Balances";
                        ApplicationArea = all;
                        Caption = 'Share Balances';
                    }


                    action("Members With One Loan")
                    {
                        // RunObject = Report "Members With One Loan";
                        ApplicationArea = all;
                        Caption = 'Members With One Loan';
                    }
                    action("Tax Exempted Members")
                    {
                        // RunObject = Report "Tax Exempted Members";
                        ApplicationArea = all;
                        Caption = 'Tax Exempted Members';
                    }

                    action("Members With Special Loans")
                    {
                        // RunObject = Report "Members With Special Loans";
                        ApplicationArea = all;
                        Caption = 'Members With Special Loans';
                    }
                    action("Company Scheme Balances")
                    {
                        // RunObject = Report "Company Scheme Balances";
                        ApplicationArea = all;
                        Caption = 'Company Scheme Balances';
                    }
                    action("PendingLoansAfter_TurningAge60")
                    {
                        // RunObject = Report "PendingLoansAfter_TurningAge60";
                        ApplicationArea = all;
                        Caption = 'Pending Loans After Turning Age 60';
                    }
                    action("MembersLoans_Above Age 60")
                    {
                        // RunObject = Report "MembersLoans_Above Age 60";
                        ApplicationArea = all;
                        Caption = 'Members Loans Above Age 60';
                    }
                    action("Report of Members without Loan")
                    {
                        // RunObject = Report "Report of Members without Loan";
                        ApplicationArea = all;
                        Caption = 'Report of Members without Loan';
                    }
                    action("Member Designation Report 2")
                    {
                        // RunObject = Report "Member Designation Report 2";
                        ApplicationArea = all;
                        Caption = 'Member Designation Report';
                    }
                    action("Report of Members without Loan 2")
                    {
                        // RunObject = Report "Report of Members without Loan";
                        ApplicationArea = all;
                        Caption = 'Report of Members without Loan 2';
                    }
                    action("Terms of Service Report")
                    {
                        // RunObject = Report "Terms of Service Report";
                        ApplicationArea = all;
                        Caption = 'Terms of Service Report';
                    }
                    action("Membership Summary")
                    {
                        // RunObject = Report "Membership Summary";
                        ApplicationArea = all;
                        Caption = 'Membership Summary';
                    }
                    action(MembersBalancesReport)
                    {
                        // RunObject = Report "MembersBalancesReport";
                        ApplicationArea = all;
                        Caption = 'Members Balances Report';
                    }
                    action(MemberscategoriesReport)
                    {
                        // RunObject = Report "MemberscategoriesReport";
                        ApplicationArea = all;
                        Caption = 'Members Categories Report';
                    }
                    action(MemLoanAppIn5Yrs)
                    {
                        // RunObject = Report "MemLoanAppIn5Yrs";
                        ApplicationArea = all;
                        Caption = 'Members Loan Application In 5 Years';
                    }
                }
                group(Credit)
                {
                    action(ShareLoansInterestBalances)
                    {
                        // RunObject = Report "ShareLoansInterestBalances";
                        ApplicationArea = all;
                        Caption = 'Share Loans Interest Balances';
                    }
                    action("Collateral Register Report")
                    {
                        RunObject = Report "Collateral Register Report";
                        ApplicationArea = all;
                        Caption = 'Collateral Register Report';
                    }
                    action("Lien Register")
                    {
                        // RunObject = Report "Lien Register";
                        ApplicationArea = all;
                        Caption = 'Lien Register';
                    }


                    action("Combined Deposit Shares Loans")
                    {
                        // RunObject = Report "Combined Deposit Shares Loans";
                        ApplicationArea = all;
                        Caption = 'Combined Deposit Shares Loans';
                    }
                    action("Combined Loan Balances")
                    {
                        // RunObject = Report "Combined Loan Balances";
                        ApplicationArea = all;
                        Caption = 'Combined Loan Balances';
                    }

                    action("Combined Loan Type Balances")
                    {
                        // RunObject = Report "Combined Loan Type Balances";
                        ApplicationArea = all;
                        Caption = 'Combined Loan Type Balances';
                    }
                    action(PARSummary)
                    {
                        RunObject = Report "Loans Provisioning Summary";
                        ApplicationArea = all;
                        Caption = 'PAR % Summary';
                    }

                    action("CRB DATA- Individual Consumer")
                    {
                        // RunObject = Report "CRB DATA- Individual Consumer";
                        ApplicationArea = all;
                        Caption = 'CRB DATA- Individual Consumer';
                    }
                    action("Disbursement Report")
                    {
                        // RunObject = Report "Disbursement Report";
                        ApplicationArea = all;
                        Caption = 'Disbursement Report';

                    }
                    action("Loan Repayment Report")
                    {
                        RunObject = Report "Loans Repaid-Recovery Summary";
                        ApplicationArea = all;
                        Caption = 'Loan Repayment Report';

                    }

                    action("Director Balances")
                    {
                        // RunObject = Report "Director Balances2";
                        ApplicationArea = all;
                        Caption = 'Director Balances';
                    }
                    action(FreqOfMemLoanAppIn5Yrs1)
                    {
                        // RunObject = Report "FreqOfMemLoanAppIn5Yrs";
                        ApplicationArea = all;
                        Caption = 'FreqOfMemLoanAppIn5Yrs';
                    }
                    action("FreqTypeOfLoanAppIn5Yrs2")
                    {
                        // RunObject = Report "FreqTypeOfLoanAppIn5Yrs";
                        ApplicationArea = all;
                        Caption = 'FreqTypeOfLoanAppIn5Yrs';
                    }
                    action(L02991)
                    {
                        Caption = 'Loan Declined Report';
                        // RunObject = report "Loans Rejected Report";
                        ApplicationArea = All;
                    }
                    action("Guarantor Refund Report")
                    {
                        // RunObject = Report "Guarantor Refund Report";
                        ApplicationArea = all;
                        Caption = 'Guarantor Refund Report';
                    }
                    action("Guarantor Substitution Report")
                    {
                        // RunObject = Report "Guarantor Substitution Report";
                        ApplicationArea = all;
                        Caption = 'Guarantor Substitution Report';
                    }
                    action("Interest analysis")
                    {
                        // RunObject = Report "Interest analysis";
                        ApplicationArea = all;
                        Caption = 'Interest analysis';
                    }
                    action("Inter Guarantorship Report")
                    {
                        // RunObject = Report "Inter Guarantorship Report";
                        ApplicationArea = all;
                        Caption = 'Inter Guarantorship Report';
                        Visible = false;
                    }
                    action("Inter Guarantorship With Dep")
                    {
                        // RunObject = Report "Inter Guarantorship With Dep";
                        ApplicationArea = all;
                        Caption = 'Inter Guarantorship With Dep';
                    }
                    action("KEMRI FEB 2025")
                    {
                        // RunObject = Report "KEMRI FEB 2025";
                        ApplicationArea = all;
                        Caption = 'KEMRI FEB 2025';
                    }
                    action("Loan Balances Report")
                    {
                        // RunObject = Report "Loan Balances Report";
                        ApplicationArea = all;
                        Caption = 'Loan Balances Report';
                    }
                    action("Loan Debit vs Credit Analysis")
                    {
                        // RunObject = Report "Loan Debit vs Credit Analysis";
                        ApplicationArea = all;
                        Caption = 'Loan Debit vs Credit Analysis';
                    }
                    action("Loan Defaulter 2 Report")
                    {
                        // RunObject = Report "Loan Defaulter 2 Report";
                        ApplicationArea = all;
                        Caption = 'Loan Defaulter 2 Report';
                    }
                    action("Loans Paid Report")
                    {
                        // RunObject = Report "Loans Paid Report";
                        ApplicationArea = all;
                        Caption = 'Loans Paid Report';
                    }
                    action("Loans Recovery Report")
                    {
                        // RunObject = Report "Loans Recovery Report";
                        ApplicationArea = all;
                        Caption = 'Loans Recovery Report';
                    }
                    action("Loans Without Salary Report")
                    {
                        // RunObject = Report "Loans Without Salary Report";
                        ApplicationArea = all;
                        Caption = 'Loans Without Salary Report';
                    }
                    action("Loans Underpaid Report")
                    {
                        // RunObject = Report "Loans Underpaid Report";
                        ApplicationArea = all;
                        Caption = 'Loans Underpaid Report';
                    }
                    action(MemberBalanceReport2)
                    {
                        // RunObject = Report "MemberBalanceReport";
                        ApplicationArea = all;
                        Caption = 'Member Balance Report';
                    }
                    action(MemberCategoriesReport3)
                    {
                        // RunObject = Report "MemberCategoriesReport";
                        ApplicationArea = all;
                        Caption = 'Member Categories Report';
                    }
                    action("Monthly Cleared Loans")
                    {
                        // RunObject = Report "Monthly Cleared Loans";
                        ApplicationArea = all;
                        Caption = 'Monthly Cleared Loans';
                    }
                    action("Monthly Loan RepaymentAnalysis")
                    {
                        // RunObject = Report "Monthly Loan RepaymentAnalysis";
                        ApplicationArea = all;
                        Caption = 'Monthly Loan RepaymentAnalysis';
                    }

                    action("Guarantor Transfer Report")
                    {
                        // RunObject = Report "Guarantor Transfer Report";
                        ApplicationArea = all;
                        Caption = 'Guarantor Transfer Report';
                    }
                    action("E-Statement Member Statement")
                    {
                        // RunObject = Report "E-Statement Member Statement";
                        ApplicationArea = all;
                        Caption = 'E-Statement Member Statement';
                    }
                    action(MonthlyLoanUnderPayment_Report)
                    {
                        // RunObject = Report "MonthlyLoanUnderPayment_Report";
                        ApplicationArea = all;
                        Caption = 'Monthly Loan Under Payment Report';
                    }
                    action("Reshcedule Loan Report")
                    {
                        // RunObject = Report "Reshcedule Loan Report";
                        ApplicationArea = all;
                        Caption = 'Reshcedule Loan Report';
                        Visible = false;
                    }
                    action("Loan Recovery Report")
                    {
                        RunObject = Report "Loan Recovery Report";
                        ApplicationArea = all;
                        Caption = 'Loan Recovery Report';
                    }

                    action("Loan Expected Vs Recieved")
                    {
                        // RunObject = Report "Loan Expected Vs Recieved";
                        ApplicationArea = all;
                        Caption = 'Loan Expected Vs Recieved';
                    }

                    action("Loan Arreas")
                    {
                        RunObject = Report "Loans Variance Report";
                        ApplicationArea = all;
                        Caption = 'Loan Arreas';
                    }
                    action("Loans Insurance Report")
                    {
                        // RunObject = Report "Loans Insurance Report";
                        ApplicationArea = all;
                        Caption = 'Loans Insurance Report';
                    }
                    action("Insider Lending Report")
                    {
                        RunObject = Report "Insider Lending Report";
                        ApplicationArea = all;
                        Caption = 'Insider Lending Report';
                    }
                    action(MonthlyLoanReport)
                    {
                        // RunObject = Report "MonthlyLoanReport";
                        ApplicationArea = all;
                        Caption = 'Monthly Loan Report';
                    }
                    action("Loan Ageing Report")
                    {
                        RunObject = Report "SASRA Loan Categorization";
                        ApplicationArea = all;
                        Caption = 'Loan Ageing Report';
                    }
                    action(KK_of_BalozibyproductReport)
                    {
                        // RunObject = Report "Customer Checkoff Report";
                        ApplicationArea = all;
                        Caption = 'Customer Checkoff Report';
                    }
                    action("Loans Deposit Age Salary")
                    {
                        // RunObject = Report "Loan Deposit Age Salary ";
                        ApplicationArea = all;
                        Caption = 'Loans Deposit Age Salary';
                    }
                    action("Loans and Interest Balances")
                    {
                        // RunObject = Report "Loans and Interest Balances";
                        ApplicationArea = all;
                        Caption = 'Loans and Interest Balances';
                    }
                    action("MCASH Loan Analysis")
                    {
                        // RunObject = Report "MCASH Loan Analysis";
                        ApplicationArea = all;
                        Caption = 'MCASH Loan Analysis';
                    }
                    action("Posted Loans")
                    {
                        // RunObject = Report "Posted Loans";
                        ApplicationArea = all;
                        Caption = 'Posted Loans';
                    }
                    action("Checkoff Analysis Monthly")
                    {
                        // RunObject = Report "Checkoff Analysis Monthly";
                        ApplicationArea = all;
                        Caption = 'Checkoff Analysis Monthly';
                    }
                    action("Expected vs Received Analysis")
                    {
                        // RunObject = Report "Expected vs Received Analysis";
                        ApplicationArea = all;
                        Caption = 'Expected vs Received Analysis';
                        Visible = false;
                    }
                    action("Individual Loan Balances")
                    {
                        // RunObject = Report "Individual Loan Balances";
                        ApplicationArea = all;
                        Caption = 'Individual Loan Balances';
                    }
                    action(Interguarantorship)
                    {
                        // RunObject = Report "Interguarantorship";
                        ApplicationArea = all;
                        Caption = 'Inter Guarantorship Report';
                    }
                    action("Det. Individual Loan Balances")
                    {
                        // RunObject = Report "Det. Individual Loan Balances";
                        ApplicationArea = all;
                        Caption = 'Det. Individual Loan Balances';
                    }
                    action("Loan Collateral")
                    {
                        // RunObject = Report "Loan Collateral";
                        ApplicationArea = all;
                        Caption = 'Loan Collateral';
                    }

                    action(LoanPortFolioReport)
                    {
                        // RunObject = Report "LoanPortFolioReport";
                        ApplicationArea = all;
                        Caption = 'Loan Port Folio Report';
                    }
                    action("TypeOfLoanAppIn5Yrs")
                    {
                        // RunObject = Report "TypeOfLoanAppIn5Yrs";
                        ApplicationArea = all;
                        Caption = 'Type Of Loan App In 5 Yrs';
                    }
                    action(LoanTypeReport)
                    {
                        // RunObject = Report "LoanTypeReport";
                        ApplicationArea = all;
                        Caption = 'Loan Type Report';
                    }
                    action(LoanAnalysisReport)
                    {
                        // RunObject = Report "LoanAnalysisReport";
                        ApplicationArea = all;
                        Caption = 'Loan Analysis Report';
                    }
                    action(LoansPaidForByGuarantors)
                    {
                        // RunObject = Report "LoansPaidForByGuarantors";
                        ApplicationArea = all;
                        Caption = 'Loans Paid For By Guarantors';
                    }
                    action(LoansPerProduct)
                    {
                        // RunObject = Report "LoansPerProduct";
                        ApplicationArea = all;
                        Caption = 'Loans Per Product';
                    }
                    action("LoansTwo-ThirdsReport")
                    {
                        // RunObject = Report "LoansTwo-ThirdsReport";
                        ApplicationArea = all;
                        Caption = 'Loans Two-Thirds Report';
                    }
                    action("LoansWithCollateralsOrSecu")
                    {
                        // RunObject = Report "LoansWithCollateralsOrSecu";
                        ApplicationArea = all;
                        Caption = 'Loans With Collaterals Or Securities';
                    }
                    action("LoansWithoutRepayment")
                    {
                        // RunObject = Report "LoansWithoutRepayment";
                        ApplicationArea = all;
                        Caption = 'Loans Without Repayment';
                    }
                    action("LoanUnderpaymentMonthlyReport")
                    {
                        // RunObject = Report "LoanUnderpaymentMonthlyReport";
                        ApplicationArea = all;
                        Caption = 'Loan Underpayment Monthly Report';
                    }

                    action(LoanAnalysisReportCBS)
                    {
                        // RunObject = Report "LoanAnalysisReportCBS";
                        ApplicationArea = all;
                        Caption = 'Loan Analysis Report CBS';
                    }

                    action(LoansBridgedReport)
                    {
                        // RunObject = Report "LoansBridgedReport";
                        ApplicationArea = all;
                        Caption = 'Loans Bridged Report';
                    }
                    action(LoansInTheFutureReport)
                    {
                        // RunObject = Report "LoansInTheFutureReport";
                        ApplicationArea = all;
                        Caption = 'Loans In The Future Report';
                    }
                    action("BBF Claim Register")
                    {
                        // RunObject = Report "BBF Claim Register";
                        ApplicationArea = all;
                        Caption = 'BBF Claim Register';
                    }
                    action("Columnar Member Balances")
                    {
                        // RunObject = Report "Columnar Member Balances";
                        ApplicationArea = all;
                        Caption = 'Columnar Member Balances';
                    }
                    action("Reserved Special Loan Report")
                    {
                        // RunObject = Report "Reserved Special Loan Report";
                        ApplicationArea = all;
                        Caption = 'Reserved Special Loan Report';
                    }
                    action("Self Guaranteed/Unguaranteed")
                    {
                        // RunObject = Report "Self Guaranteed/Unguaranteed";
                        ApplicationArea = all;
                        Caption = 'Self Guaranteed/Unguaranteed';
                    }
                    action("Members Without Loans")
                    {
                        // RunObject = Report "Members Without Loans";
                        ApplicationArea = all;
                        Caption = 'Members Without Loans';
                    }
                    action("Unguaranteed Loan Analysis")
                    {
                        // RunObject = Report "Unguaranteed Loan Analysis";
                        ApplicationArea = all;
                        Caption = 'Unguaranteed Loan Analysis';
                    }
                    action("Alert external debt collectors")
                    {
                        // RunObject = Report "Alert external debt collectors";
                        ApplicationArea = all;
                        Caption = 'Alert external debt collectors';
                    }
                    action("Alert on Loan Arrears")
                    {
                        // RunObject = Report "Alert on Loan Arrears";
                        ApplicationArea = all;
                        Caption = 'Alert on Loan Arrears';
                    }
                    action("Alert to Guarantor upon Refund")
                    {
                        // RunObject = Report "Alert to Guarantor upon Refund";
                        ApplicationArea = all;
                        Caption = 'Alert to Guarantor upon Refund';
                    }
                    action("Default Alert to Guarantor")
                    {
                        // RunObject = Report "Default Alert to Guarantor";
                        ApplicationArea = all;
                        Caption = 'Default Alert to Guarantor';
                    }
                    action("Loan Recovery Alert")
                    {
                        // RunObject = Report "Loan Recovery Alert";
                        ApplicationArea = all;
                        Caption = 'Loan Recovery Alert';
                    }
                    action("Loan Recovery Notice")
                    {
                        // RunObject = Report "Loan Recovery Notice";
                        ApplicationArea = all;
                        Caption = 'Loan Recovery Notice';
                    }
                    action("Transfer Alert to Member")
                    {
                        // RunObject = Report "Transfer Alert to Member";
                        ApplicationArea = all;
                        Caption = 'Transfer Alert to Member';
                    }
                    action("Loan Product Performance Summ.")
                    {
                        // RunObject = Report "Loan Product Performance Summ.";
                        ApplicationArea = all;
                        Caption = 'Loan Product Performance Summary';
                    }
                    action(RescheduledLoans)
                    {
                        // RunObject = Report "Rescheduled Loans";
                        ApplicationArea = all;
                        Caption = 'Rescheduled Loans';
                    }
                    action(AgencyLoanperf)
                    {
                        // RunObject = Report "Agency Loan Perf Summary";
                        ApplicationArea = all;
                        Caption = 'Agency Loan Perforance Summary';
                    }
                    action(CombinedLoanBalwithInt)
                    {
                        // RunObject = Report "Combined Loan Bal with Int";
                        ApplicationArea = all;
                        Caption = 'Combined Loan Balances with Interest';
                    }

                }



            }
            group(EChannels)
            {
                Caption = 'E-Channels';
                action(SMS)
                {
                    Caption = 'SMS';
                    RunObject = Page "Sms Messages";
                    ApplicationArea = All;
                }
                action(EMAILS)
                {
                    Caption = 'EMAILS';
                    // RunObject = Page "EMAILS";
                    ApplicationArea = All;
                }

                group(MSACCOAPPSREG)
                {
                    Caption = 'M-SACCO Applications';
                    action(MSACCOAPPS)
                    {
                        Caption = 'M-Sacco Applications';
                        RunObject = Page "Mpesa Applications List";
                        ApplicationArea = All;
                    }
                    action(ApprovedMsaccoApp)
                    {
                        Caption = 'Approved M-Sacco Applications';
                        RunObject = Page "M-SACCO Applications";
                        ApplicationArea = All;
                    }
                    action(MSACCOAPPSWEB)
                    {
                        Caption = 'M-Sacco Applications Portal';
                        RunObject = Page "Mpesa Applications List";
                        // RunPageView = where("Online Registration" = const(true));
                        ApplicationArea = All;
                    }

                    action(MSACCOREG)
                    {
                        Caption = 'M-SACCO Virtual Registrations';
                        RunObject = Page "M-SACCO Virtual Registrations";
                        ApplicationArea = All;
                    }
                    action(WithdrawalLimits)
                    {
                        Caption = 'M-SACCO Withdrawal Limits';
                        // RunObject = Page "MSACCO Withdrawal Limits";
                        ApplicationArea = All;
                    }

                    action(MSACCOPaybillKeywords)
                    {
                        Caption = 'M-SACCO Paybill Keywords';
                        RunObject = Page "Msacco Paybill Keywords List";
                        ApplicationArea = All;
                    }

                }
                group(ShareTransfer)
                {
                    Caption = 'Share Transfer';

                    action(SharePurchaseTransferList)
                    {
                        Caption = 'Share Purchase Transfer List';
                        // RunObject = Page "Share Purchase Transfer List";
                        ApplicationArea = All;
                    }

                    action(PostedShareTransferList)
                    {
                        Caption = 'Posted Share Transfer List';
                        // RunObject = Page "Posted Share Transfer List";
                        ApplicationArea = All;
                    }

                }
                group(FloatedShares)
                {
                    Caption = 'Floated Shares';

                    group(SharesFloated)
                    {
                        action(FloatedSharesListOpen)
                        {
                            Caption = 'Floated Shares List -Open';
                            // RunObject = Page "Floated Shares List";
                            ApplicationArea = All;
                        }
                        action(FloatedSharesListPendingApproval)
                        {
                            Caption = 'Floated Shares List -Pending Approval';
                            // RunObject = Page "Floated Shares Pending";
                            ApplicationArea = All;
                        }
                        action(FloatedSharesListApproved)
                        {
                            Caption = 'Floated Shares List -Approved';
                            // RunObject = Page "Floated Shares Approved";
                            ApplicationArea = All;
                        }
                        action(FloatedSharesListRejected)
                        {
                            Caption = 'Floated Shares List -Rejected';
                            // RunObject = Page "Floated Shares Rejected";
                            ApplicationArea = All;
                        }
                        action(FloatedSharesListPosted)
                        {
                            Caption = 'Floated Shares List -Posted';
                            // RunObject = Page "Floated Shares List";
                            ApplicationArea = All;
                        }


                    }
                    group(SharesBidding)
                    {
                        action(SharesBiddingListOpen)
                        {
                            Caption = 'Shares Bidding List -Open';
                            // RunObject = Page "Shares Bidding List";
                            ApplicationArea = All;
                        }
                        action(SharesBiddingListPendingApproval)
                        {
                            Caption = 'Shares Bidding List -Pending Approval';
                            // RunObject = Page "Shares Bidding Pending";
                            ApplicationArea = All;
                        }
                        action(SharesBiddingListApproved)
                        {
                            Caption = 'Shares Bidding List - Approved';
                            // RunObject = Page "Shares Bidding Approved";
                            ApplicationArea = All;
                        }
                        action(SharesBiddingListRejected)
                        {
                            Caption = 'Shares Bidding List -Rejected';
                            // RunObject = Page "Shares Bidding Rejected";
                            ApplicationArea = All;
                        }
                        action(SharesBiddingList)
                        {
                            Caption = 'Shares Bidding List - Posted';
                            // RunObject = Page "Shares Bidding Posted";
                            ApplicationArea = All;
                        }

                    }




                    action(ShareTradingSetup)
                    {
                        Caption = 'Share Trading Setup';
                        // RunObject = Page "Share Trading Setup";
                        ApplicationArea = All;
                    }

                }
                group(MSACCOTRANS)
                {
                    Caption = 'Msacco Transactions';
                    action(MPESACHANGE)
                    {
                        Caption = 'M-Pesa Change List';
                        RunObject = Page "Mpesa Changes List";
                        ApplicationArea = All;

                    }
                    action(MPESATRANSS)
                    {
                        Caption = 'M-Pesa Transactions';
                        ApplicationArea = All;
                        RunObject = Page "Mpesa Transactions List";
                    }
                    action(MsaccoLoans)
                    {
                        Caption = 'M-sacco Loans';
                        ApplicationArea = All;
                        RunObject = Page "Msacco Loans";
                    }

                }
                action(PINCHANGE)
                {
                    Caption = 'M-Sacco PIN Change';
                    RunObject = page "Change MPESA PIN List";
                    ApplicationArea = All;

                }

                group(Setup)
                {

                    action("M-SACCO Account Setup")
                    {
                        Caption = 'M-SACCO Account Setup';
                        // RunObject = page "M-SACCO Account Setup";
                        ApplicationArea = All;

                    }
                    action("M-Cash Cash Graduation List")
                    {
                        Caption = 'M-Cash Cash Graduation List';
                        // RunObject = page "M-Cash Cash Graduation List";
                        ApplicationArea = All;

                    }

                    action("M-Cash Reminder Set-Up")
                    {
                        Caption = 'M-Cash Reminder Set-Up';
                        // RunObject = page "M-Cash Reminder Set-Up";
                        ApplicationArea = All;

                    }

                    action("MSACCO Blacklist Register")
                    {
                        Caption = 'MSACCO Blacklist Register';
                        // RunObject = page "MSACCO Blacklist Register";
                        ApplicationArea = All;

                    }



                    action(DMSInt)
                    {
                        Caption = 'DMS Integration';
                        // RunObject = page "DMS Integration";
                        ApplicationArea = All;

                    }
                    action(EDMSSetup)
                    {
                        Caption = 'EDMS Set-Up';
                        RunObject = page EDMS;
                        ApplicationArea = All;
                    }
                    action(AttachmentModuleMapping)
                    {
                        Caption = 'Attachment Module Mapping';
                        // RunObject = page "Attachment Module Mapping";
                        ApplicationArea = All;
                    }
                }
                group("Tap Cash Penalty Logs")
                {
                    action("Tap Cash Pen Logs")
                    {
                        Caption = 'Tap Cash Penalty Logs';
                        // RunObject = page "Tap Cash Penalty Logs";
                        ApplicationArea = All;

                    }
                }
            }
            group(InternetBanking)
            {
                Caption = 'Internet Banking';
                action(OnlineLoans)
                {
                    Caption = 'Online Loans';
                    RunObject = Page "Online Loans";
                    ApplicationArea = All;
                }
                action(OnlineTrans)
                {
                    Caption = 'Online Transactions';
                    // RunObject = Page "Online Transactions";
                    ApplicationArea = All;
                }
                action(RecentNews)
                {
                    Caption = 'Portal News List';
                    // RunObject = Page "Portal News List";
                    ApplicationArea = All;
                }
            }
            group(Action172)
            {
                Caption = 'Finance';
                Image = Journals;
                ToolTip = 'Collect and make payments, prepare statements, and reconcile bank accounts.';
                action("General Journals")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'General Journals';
                    Image = Journal;
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(General),
                                        Recurring = CONST(false));
                    ToolTip = 'Post financial transactions directly to general ledger accounts and other accounts, such as bank, customer, vendor, and employee accounts. Posting with a general journal always creates entries on general ledger accounts. This is true even when, for example, you post a journal line to a customer account, because an entry is posted to a general ledger receivables account through a posting group.';
                }

                action("Recurring General Journals")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Recurring General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(General),
                                        Recurring = CONST(true));
                    ToolTip = 'Define how to post transactions that recur with few or no changes to general ledger, bank, customer, vendor, or fixed asset accounts';
                }

                action(PurchaseJournals)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Purchase Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Purchases),
                                        Recurring = CONST(false));
                    ToolTip = 'Post any purchase-related transaction directly to a vendor, bank, or general ledger account instead of using dedicated documents. You can post all types of financial purchase transactions, including payments, refunds, and finance charge amounts. Note that you cannot post item quantities with a purchase journal.';
                }
                action(SalesJournals)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Sales Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Sales),
                                        Recurring = CONST(false));
                    ToolTip = 'Post any sales-related transaction directly to a customer, bank, or general ledger account instead of using dedicated documents. You can post all types of financial sales transactions, including payments, refunds, and finance charge amounts. Note that you cannot post item quantities with a sales journal.';
                }
                action(ICGeneralJournals)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'IC General Journals';
                    RunObject = Page "General Journal Batches";
                    RunPageView = WHERE("Template Type" = CONST(Intercompany),
                                        Recurring = CONST(false));
                    ToolTip = 'Post intercompany transactions. IC general journal lines must contain either an IC partner account or a customer or vendor account that has been assigned an intercompany partner code.';
                }
                action(Action1102601002)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Intrastat Journals';
                    Image = "Report";
                    // RunObject = Page "Intrastat Jnl. Batches";
                    ToolTip = 'Summarize the value of your purchases and sales with business partners in the EU for statistical purposes and prepare to send it to the relevant authority.';
                }
            }

            group("Posted Documents")
            {
                Caption = 'Posted Documents';
                Image = FiledPosted;
                ToolTip = 'View the posting history for sales, shipments, and inventory.';
                action("Posted Sales Invoices")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Invoices';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Invoices";
                    ToolTip = 'Open the list of posted sales invoices.';
                }
                action("Posted Sales Credit Memos")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Sales Credit Memos';
                    Image = PostedOrder;
                    RunObject = Page "Posted Sales Credit Memos";
                    ToolTip = 'Open the list of posted sales credit memos.';
                }
                action("Posted Purchase Invoices")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Purchase Invoices';
                    RunObject = Page "Posted Purchase Invoices";
                    ToolTip = 'Open the list of posted purchase invoices.';
                }
                action("Posted Purchase Credit Memos")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Posted Purchase Credit Memos';
                    RunObject = Page "Posted Purchase Credit Memos";
                    ToolTip = 'Open the list of posted purchase credit memos.';
                }
                action("Issued Reminders")
                {
                    ApplicationArea = Suite;
                    Caption = 'Issued Reminders';
                    Image = OrderReminder;
                    RunObject = Page "Issued Reminder List";
                    ToolTip = 'Open the list of issued reminders.';
                }
                action("Issued Fin. Charge Memos")
                {
                    ApplicationArea = Suite;
                    Caption = 'Issued Fin. Charge Memos';
                    Image = PostedMemo;
                    RunObject = Page "Issued Fin. Charge Memo List";
                    ToolTip = 'Open the list of issued finance charge memos.';
                }
                action("G/L Registers")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'G/L Registers';
                    Image = GLRegisters;
                    RunObject = Page "G/L Registers";
                    ToolTip = 'View auditing details for all general ledger entries. Every time an entry is posted, a register is created in which you can see the first and last number of its entries in order to document when entries were posted.';
                }
                action("Cost Accounting Registers")
                {
                    ApplicationArea = CostAccounting;
                    Caption = 'Cost Accounting Registers';
                    RunObject = Page "Cost Registers";
                    ToolTip = 'View auditing details for all cost accounting entries. Every time an entry is posted, a register is created in which you can see the first and last number of its entries in order to document when entries were posted.';
                }
                action("Cost Accounting Budget Registers")
                {
                    ApplicationArea = CostAccounting;
                    Caption = 'Cost Accounting Budget Registers';
                    RunObject = Page "Cost Budget Registers";
                    ToolTip = 'View auditing details for all cost accounting budget entries. Every time an entry is posted, a register is created in which you can see the first and last number of its entries in order to document when entries were posted.';
                }
            }

            group(Administration)
            {
                Caption = 'Administration';
                Image = Administration;
                ToolTip = 'Set up accounting periods, payments terms, and other core financial areas.';
                action(Action38)
                {
                    ApplicationArea = Suite;
                    Caption = 'Currencies';
                    Image = Currency;
                    RunObject = Page Currencies;
                    ToolTip = 'View the different currencies that you trade in or update the exchange rates by getting the latest rates from an external service provider.';
                }
                action(Action144)
                {
                    ApplicationArea = BasicHR;
                    Caption = 'Employees';
                    RunObject = Page "Employee List";
                    ToolTip = 'Manage employees'' details and related information, such as qualifications and pictures, or register and analyze employee absence. Keeping up-to-date records about your employees simplifies personnel tasks. For example, if an employee''s address changes, you register this on the employee card.';
                }
                action("Accounting Periods")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Accounting Periods';
                    Image = AccountingPeriods;
                    RunObject = Page "Accounting Periods";
                    ToolTip = 'Set up the number of accounting periods, such as 12 monthly periods, within the fiscal year and specify which period is the start of the new fiscal year.';
                }
                action("Number Series")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Number Series';
                    RunObject = Page "No. Series";
                    ToolTip = 'View or edit the number series that are used to organize transactions';
                }
                action(Action116)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'G/L Account Categories';
                    RunObject = Page "G/L Account Categories";
                    ToolTip = 'Personalize the structure of your financial statements by mapping general ledger accounts to account categories. You can create category groups by indenting subcategories under them. Each grouping shows a total balance. When you choose the Generate Account Schedules action, the account schedules for the underlying financial reports are updated. The next time you run one of these reports, such as the balance statement, new totals and subentries are added, based on your changes.';
                }
                action("Bank Account Posting Groups")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Bank Account Posting Groups';
                    RunObject = Page "Bank Account Posting Groups";
                    ToolTip = 'Set up posting groups, so that payments in and out of each bank account are posted to the specified general ledger account.';
                }
            }
            group("Self-Service")
            {
                Caption = 'Self-Service';
                Image = HumanResources;
                ToolTip = 'Manage your time sheets and assignments.';
                // action("Time Sheets")
                // {
                //     ApplicationArea = Suite;
                //     Caption = 'Time Sheets';
                //     RunObject = Page "Time Sheet List";
                //     ToolTip = 'Enable resources to register time. When approved, if approval is required, time sheet entries can be posted to the relevant job journal or resource journal as part of project progress reporting. To save setup time and to ensure data correctness, you can copy job planning lines into time sheets.';
                // }
            }
            group(Audit)
            {
                Caption = 'Internal Audit';
                Image = Administration;
                action("File Movement")
                {
                    Caption = 'File Movement';
                    ApplicationArea = All;
                    // RunObject = page "Files Header";
                }
                action("AccountingPeriods")
                {
                    Caption = 'Accounting Periods';
                    ApplicationArea = All;
                    RunObject = page "Accounting Periods";
                }
                action("Policy Parameters")
                {
                    Caption = 'Policy Parameters';
                    ApplicationArea = All;
                    RunObject = page "HR Lookup Values List";
                }
                action(ProdFactory)
                {
                    Caption = 'Product Factory';
                    ApplicationArea = All;
                    RunObject = page "Product Factory List";
                }
                action(EmployerInformation)
                {
                    Caption = 'Employer Information';
                    ApplicationArea = All;
                    RunObject = page "Customer List";
                    RunPageLink = "Account Type" = const(Employer);
                }
                action(MemberCategory)
                {
                    Caption = 'Member Category';
                    ApplicationArea = All;
                    RunObject = page "Member Category";

                }
                action(ChangeLog)
                {
                    Caption = 'Change Log';
                    ApplicationArea = All;
                    RunObject = page "Change Log Entries";
                }
                action(ChangeSetup)
                {
                    Caption = 'Change Log Setup';
                    ApplicationArea = All;
                    RunObject = page "Change Log Setup";
                }
                group(AuditReports)
                {
                    Caption = 'Audit Reports';
                    action("Time Registers")
                    {
                        Caption = 'Time Registers';
                        ApplicationArea = All;
                        RunObject = page "User Time Registers";

                    }
                    action("Permission Sets")
                    {
                        Caption = 'Permission Sets';
                        ApplicationArea = All;
                        RunObject = page "Permission Set List";
                    }
                    action("Permission Sets By User")
                    {
                        Caption = 'Permission Set By User';
                        ApplicationArea = All;
                        RunObject = page "Permission Set by User";
                    }
                    action("Account Schedules")
                    {
                        Caption = 'Account Schedules';
                        ApplicationArea = All;
                        RunObject = page "Account Schedule";
                    }
                    action("Dimensions")
                    {
                        Caption = 'Dimensions';
                        ApplicationArea = All;
                        RunObject = page "Dimension List";

                    }
                    action(Workflows)
                    {
                        Caption = 'Workflows';
                        ApplicationArea = All;
                        RunObject = page Workflow;
                    }
                    action(GLRegisters)
                    {
                        Caption = 'G/L Registers';
                        ApplicationArea = All;
                        RunObject = page "G/L Registers";
                    }
                    action(MemberCombinedBalances)
                    {
                        Caption = 'Member Combined Balances';
                        ApplicationArea = All;
                        // RunObject = report "Member Combined Balances";
                    }
                    action(LoanAgingAnalysis)
                    {
                        Caption = 'Loan Aging Analysis-SASRA';
                        ApplicationArea = All;
                        RunObject = report "Loans Defaulter Aging - SASRA";

                    }
                    action(LoanAgingSummary)
                    {
                        Caption = 'Loan Aging Summary';
                        ApplicationArea = All;
                        RunObject = report "Loans Defaulter Aging - SASRA";
                    }
                    action(LoanProvisioningSummary)
                    {
                        Caption = 'Loan Provisioning Summary';
                        ApplicationArea = All;
                        RunObject = report "Loans Provisioning Summary";
                    }
                    action(FaRegister)
                    {
                        ApplicationArea = All;
                        Caption = 'Fixed Asset Register';
                        RunObject = report "Fixed Asset  Register";


                    }
                    action(CollateralRegister)
                    {
                        ApplicationArea = All;
                        Caption = 'Collateral Register';
                        RunObject = report "Collateral Register Report";
                    }
                    action(EOD)
                    {
                        ApplicationArea = All;
                        Caption = 'End of day Report';
                        // RunObject = report "End Of Day Report";
                    }
                    action(EODReport)
                    {
                        ApplicationArea = All;
                        Caption = 'End of Day Report Balozi';
                        // RunObject = report "EOD Report";
                    }
                    action(GuarantorShipReport)
                    {
                        ApplicationArea = All;
                        Caption = 'GuarantorShip Report';
                        RunObject = report "Loan Guarators Reports";
                    }
                    action(PayrollPosting)
                    {
                        ApplicationArea = All;
                        Caption = 'Payroll Posting and Reconciliations Report';
                        RunObject = report "Customer - Trial Balance";
                    }
                }

            }
            group("Board Management")
            {
                Caption = 'Board Management';

                group("Board Meetings")
                {
                    Caption = 'Board Meetings';
                    action("Meeting List")
                    {
                        ApplicationArea = All;
                        Caption = 'Meeting List';
                        // RunObject = Page "Meeting List";
                    }
                    action("Approved Meeting List")
                    {
                        ApplicationArea = All;
                        Caption = 'Approved Meeting List';
                        // RunObject = Page "Approved Meeting List";
                    }
                    // action("Posted Meeting List")
                    // {
                    //     ApplicationArea = All;
                    //     Caption = 'Posted Meeting List';
                    //     RunObject = Page "Posted Meeting List";
                    // }
                }

                group("Calendar & Notifications")
                {
                    Caption = 'Calendar & Notifications';
                    action("Calendar Events")
                    {
                        ApplicationArea = All;
                        Caption = 'Calendar Events';
                        // RunObject = Page "Calendar Event List";
                        Image = Calendar;
                    }
                    action("Notifications Inbox")
                    {
                        ApplicationArea = All;
                        Caption = 'Notifications Inbox';
                        // RunObject = Page "Notifications Inbox";
                        Image = Email;
                    }
                }

                group("Board Performance Management")
                {
                    Caption = 'Board Performance Management';

                    action(BoardAppraisalList)
                    {
                        ApplicationArea = All;
                        Caption = 'Board Appraisal List';
                        // RunObject = Page "Board Appraisal List";
                    }
                    action(ApprovedBoardAppraisalList)
                    {
                        ApplicationArea = All;
                        Caption = 'Approved Board Appraisal List';
                        // RunObject = Page "Approved Board Appraisal List";
                    }
                    action(PostedBoardAppraisalList)
                    {
                        ApplicationArea = All;
                        Caption = 'Posted Board Appraisal List';
                        // RunObject = Page "Posted Board Appraisal List";
                    }
                }

                group("Board Management Setups")
                {
                    action(BoardAppraisalPeriodSetup)
                    {
                        ApplicationArea = All;
                        Caption = 'Board Appraisal Period Setup';
                        // RunObject = Page "Board Appraisal Period Setup";
                    }
                }
            }
            group(SetupAndExtensions)
            {
                Caption = 'Setup & Extensions';
                Image = Setup;
                ToolTip = 'Overview and change system and application settings, and manage extensions and services';
                action("Assisted Setup")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Assisted Setup';
                    Image = QuestionaireSetup;
                    RunObject = Page "Assisted Setup";
                    ToolTip = 'Set up core functionality such as sales tax, sending documents as email, and approval workflow by running through a few pages that guide you through the information.';
                }

                action("Service Connections")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Service Connections';
                    Image = ServiceTasks;
                    RunObject = Page "Service Connections";
                    ToolTip = 'Enable and configure external services, such as exchange rate updates, Microsoft Social Engagement, and electronic bank integration.';
                }
                action(Extensions)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Extensions';
                    Image = NonStockItemSetup;
                    RunObject = Page "Extension Management";
                    ToolTip = 'Install Extensions for greater functionality of the system.';
                }
            }
        }

    }
}