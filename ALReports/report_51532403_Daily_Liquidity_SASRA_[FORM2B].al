#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532403 "Daily Liquidity SASRA [FORM2B]"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Daily Liquidity SASRA [FORM2B].rdlc';
    ProcessingOnly = false;
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Company Information"; "Company Information")
        {
            column(ReportForNavId_1120054000; 1120054000)
            {
            }
            column(Name_CompanyInformation; "Company Information".Name)
            {
            }
            column(ReceiptAmountcont; Receipt2 + thiss + ReceiptAmount)
            {
            }
            column(Asat; Asat)
            {
            }
            column(OpeningBankBalances; OpeningBankBalances)
            {
            }
            column(OpeningTreasuryBalances; OpeningTreasuryBalances)
            {
            }
            column(OpeningTillBalances; OpeningTillBalances)
            {
            }
            column(OpeningMobile; 505)
            {
            }
            column(OpeningFdrs; OpeningFdrs)
            {
            }
            column(DayDeposits; DayDeposits + agencytransaction + deposits + ChequeDepo)
            {
            }
            column(Loanreceipts; Loanreceipts)
            {
            }
            column(OtherDeposits; OtherDeposits)
            {
            }
            column(Daywithdrawals; mpesaatmwithdr + Daywithdrawals + agentwithdrawal)
            {
            }
            column(Cashpayments; Cashpayments)
            {
            }
            column(ClosingBankBalances; ClosingBankBalances)
            {
            }
            column(ClosingTreasuryBalances; ClosingTreasuryBalances)
            {
            }
            column(ClosingTillBalances; ClosingTillBalances)
            {
            }
            column(ClosingMobile; ClosingMobile)
            {
            }
            column(ClosingFdrs; ClosingFdrs)
            {
            }
            column(BOSADeposits; BOSADeposits)
            {
            }
            column(FOSADeposits; FOSADeposits)
            {
            }
            column(CashPayAmt; CashPayAmt)
            {
            }
            column(OtherCashReceipts; OtherCashReceipts)
            {
            }
            column(OtherCashpay; OtherCashpay)
            {
            }
            column(OpeningMobAmt; OpeningMobAmt)
            {
            }
            column(CashPaymentsotherthantoMembers; totpay + DayDeposits122)
            {
            }
            column(ReceiptAmountaa; ReceiptAmount)
            {
            }
            column(deposits; deposits)
            {
            }
            column(ChequeDepo; ChequeDepo)
            {
            }
            column(withrawals; withrawals)
            {
            }
            dataitem("<Cashier Transactions1>"; "Cashier Transactions")
            {
                column(ReportForNavId_13; 13)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    DayDeposits122 := 0;
                    CTRCHARGES12 := 0;
                    //not banked cheq
                    "<Cashier Transactions1>".Reset;
                    "<Cashier Transactions1>".SetRange(Posted, true);

                    //CashierTransactions.SETRANGE(
                    "<Cashier Transactions1>".SetFilter("Transaction Date", '%1..%2', ENDDATE12, Asat);
                    if "<Cashier Transactions1>".Find('-') then
                        repeat

                            checkifreversed.Reset;
                            checkifreversed.SetFilter(Reversed, 'FALSE');
                            checkifreversed.SetFilter("Posting Date", '%1..%2', ENDDATE12, Asat);

                            checkifreversed.SetRange("Document No.", "<Cashier Transactions1>".No);
                            if checkifreversed.Find('-') then
                                if "<Cashier Transactions1>".Type = "<Cashier Transactions1>".Type::"Cheque Deposit" then begin
                                    if "<Cashier Transactions1>"."Bank Status" = "<Cashier Transactions1>"."bank status"::Banked then DayDeposits122 += "<Cashier Transactions1>".Amount;
                                end;
                        until "<Cashier Transactions1>".Next = 0;
                    //MESSAGE('DONE%1',DayDeposits122);
                    //not banked
                    "<Cashier Transactions1>".Reset;
                    "<Cashier Transactions1>".SetRange(Posted, true);

                    //CashierTransactions.SETRANGE(
                    "<Cashier Transactions1>".SetFilter("Transaction Date", '%1..%2', ENDDATE12, Asat);
                    if "<Cashier Transactions1>".Find('-') then
                        repeat
                            /*CASE "<Cashier Transactions1>"."Transaction Type" OF
                              'CD': BEGIN
                                DayDeposits+=CashierTransactions.Amount;
                               END;
                              'SC': BEGIN
                                DayDeposits+=CashierTransactions.Amount;
                               END;
                              'SD': BEGIN

                                DayDeposits+=CashierTransactions.Amount;
                               END;*/
                            checkifreversed.Reset;
                            checkifreversed.SetRange(Reversed, false);
                            checkifreversed.SetFilter("Posting Date", '%1..%2', ENDDATE12, Asat);

                            checkifreversed.SetRange("Document No.", "<Cashier Transactions1>".No);
                            if checkifreversed.Find('-') then begin


                                case "<Cashier Transactions1>".Type of
                                    "<Cashier Transactions1>".Type::Other:
                                        thiss += "<Cashier Transactions1>".Amount;
                                    "<Cashier Transactions1>".Type::"Cheque Deposit":
                                        ChequeDepo += "<Cashier Transactions1>".Amount;
                                    "<Cashier Transactions1>".Type::"Cash Deposit":
                                        begin
                                            if "<Cashier Transactions1>"."Transaction Type" <> 'SC' then begin
                                                DayDeposits += "<Cashier Transactions1>".Amount;
                                                // DayDeposits:=DayDeposits+DayDeposits122;SC
                                            end;
                                        end;
                                end;
                            end;
                            case "<Cashier Transactions1>".Type of
                                // "<Cashier Transactions1>".Type::Other: thiss+="<Cashier Transactions1>".Amount;
                                "<Cashier Transactions1>".Type::"Cash Deposit":
                                    begin
                                        if ("<Cashier Transactions1>"."Transaction Type" = 'SC') then
                                            Receipt2 += "<Cashier Transactions1>".Amount;
                                    end;

                            end;

                            case "<Cashier Transactions1>".Type of

                                "<Cashier Transactions1>".Type::"Cash Withdrawal":
                                    begin
                                        if ("<Cashier Transactions1>"."Transaction Type" = 'CW') or//CW|BCW|GCW|BW|CWITHJD|CWITHBUS|CWG|MCW|ACW
                                           ("<Cashier Transactions1>"."Transaction Type" = 'BCW') or
                                           ("<Cashier Transactions1>"."Transaction Type" = 'GCW') or
                                           ("<Cashier Transactions1>"."Transaction Type" = 'BW') or
                                           ("<Cashier Transactions1>"."Transaction Type" = 'CWITHJD') or
                                           ("<Cashier Transactions1>"."Transaction Type" = 'CWITHBUS') or
                                           ("<Cashier Transactions1>"."Transaction Type" = 'CWG') or
                                           ("<Cashier Transactions1>"."Transaction Type" = 'MCW') or
                                           ("<Cashier Transactions1>"."Transaction Type" = 'ACW') then
                                            CTRCHARGES.Reset;
                                        CTRCHARGES.SetRange("Document No.", "<Cashier Transactions1>".No);
                                        CTRCHARGES.SetRange("Posting Date", "<Cashier Transactions1>"."Transaction Date");
                                        // CTRCHARGES.SETFILTER("Bal. Account Type",'<>%1',CTRCHARGES."Bal. Account Type"::"Bank Account");
                                        if CTRCHARGES.Find('-') then begin
                                            repeat
                                                CTRCHARGES12 += CTRCHARGES."Amount (LCY)";
                                            until CTRCHARGES.Next = 0;
                                        end;
                                        GLAccEntry.Reset;
                                        GLAccEntry.SetRange(Reversed, false);
                                        GLAccEntry.SetFilter("Posting Date", '%1..%2', ENDDATE12, Asat);
                                        GLAccEntry.SetRange("Document No.", "<Cashier Transactions1>".No);
                                        if GLAccEntry.Find('-') then begin
                                            Daywithdrawals += "<Cashier Transactions1>".Amount;
                                        end;
                                        // Daywithdrawals:=0;
                                    end;

                            end;
                        /*  CASE CashierTransactions.Type OF
                       CashierTransactions.Type::"Cheque Deposit": BEGIN
                       IF (CashierTransactions."Transaction Type" = 'CHEQUE') OR
                          (CashierTransactions."Transaction Type" = 'CHEQUE-BAK') OR
                          (CashierTransactions."Transaction Type" = 'CHEQUE-BUS') OR
                          (CashierTransactions."Transaction Type" = 'CHEQUE-GP') THEN BEGIN
                         REPEAT ChequeDepo+= CashierTransactions.Amount;
                         UNTIL CashierTransactions.NEXT = 0;
                         END;
                         //DayDeposits+= CashierTransactions.Amount;
                        END;

                   END; */
                        /*"<Cashier Transactions1>".Type::"Cheque Deposit": BEGIN
                              IF ("<Cashier Transactions1>"."Transaction Type" = 'CHEQUE') OR
                                 ("<Cashier Transactions1>"."Transaction Type" = 'CHEQUE-BAK) OR
                                 ("<Cashier Transactions1>"."Transaction Type" = 'CHEQUE-BUS') OR
                                 ("<Cashier Transactions1>"."Transaction Type" = 'CHEQUE-GP') OR
                                  ChequeDepo+= "<Cashier Transactions1>".Amount;
                            END;

                          END;*/
                        until "<Cashier Transactions1>".Next = 0;
                    //END;

                end;
            }

            trigger OnAfterGetRecord()
            var
                RegPrefix: Code[10];
                GLEntry: Record "G/L Entry";
                BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
                test: Decimal;
            begin


                //Normal Banks opening balance//DayDeposits+agencytransaction+deposits+ChequeDepo
                //Daywithdrawals+withrawals+agentwithdrawal
                mpesaatmwithdr := 0;
                OpeningBankBalances := 0;
                ATMTR12 := 0;
                Daywithdrawals := 0;
                agentwithdrawal := 0;
                CTRCHARGES12 := 0;
                totpay := 0;
                /**/
                OpeningBankBalances := 0;
                OpeningBankBalances1 := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningBankBalance11);
                GLAccount.SetFilter(GLAccount."Date Filter", '..%1', CalcDate('-1D', ENDDATE12/*,CALCDATE('-1D',Asat)*/));
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        OpeningBankBalances1 := OpeningBankBalances1 + GLAccount."Balance at Date";
                    until GLAccount.Next = 0;
                end;

                //...........
                OpeningBankBalances := OpeningBankBalances1 + OpeningBankBalances2;


                OpeningTreasuryBalances := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningTreasuryBalances1);
                GLAccount.SetFilter(GLAccount."Date Filter", '..%1', CalcDate('-1D', ENDDATE12)/*,CALCDATE('-1D',Asat)*/);
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        OpeningTreasuryBalances := OpeningTreasuryBalances + GLAccount."Balance at Date";
                    until GLAccount.Next = 0;
                end;

                //teller tills opening balance
                OpeningTillBalances := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningTillBalances1);
                GLAccount.SetFilter(GLAccount."Date Filter", '..%1', CalcDate('-1D', ENDDATE12)/*,CALCDATE('-1D',Asat)*/);
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        OpeningTillBalances += GLAccount."Balance at Date";
                    until GLAccount.Next = 0;
                end;

                //mobile banking float opening balance
                OpeningMobile := 0;
                OpeningMobAmt := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningMobile1);

                GLAccount.SetFilter(GLAccount."Date Filter", '..%1', CalcDate('-1D', ENDDATE12)/*,CALCDATE('-1D',Asat)*/);
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields("Balance at Date");
                        OpeningMobile += GLAccount."Balance at Date";
                        OpeningMobAmt := OpeningMobAmt + GLAccount."Balance at Date";
                    until GLAccount.Next = 0;
                end;
                //Placement with Banks (FDRs, Near Liquid Assets) opening balance
                OpeningFdrs := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningFdrs1);
                GLAccount.SetFilter(GLAccount."Date Filter", '..%1', CalcDate('-1D', ENDDATE12)/*,CALCDATE('-1D',Asat)*/);
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        OpeningFdrs := OpeningFdrs + GLAccount."Balance at Date";
                    until GLAccount.Next = 0;
                end;

                //Deposits from members
                checkifreversed.Reset;
                checkifreversed.SetFilter(Reversed, 'FALSE');
                checkifreversed.SetFilter("Posting Date", '%1', Asat);
                checkifreversed.SetFilter("Debit Amount", '>0');
                if checkifreversed.Find('-') then begin
                    DayDeposits := 0;
                    ChequeDepo := 0;
                    CashierTransactions.Reset;
                    CashierTransactions.SetRange(Posted, true);

                    //CashierTransactions.SETRANGE(
                    CashierTransactions.SetFilter("Transaction Date", '%1', Asat);
                    if CashierTransactions.Find('-') then
                        repeat
                            /*CASE CashierTransactions."Transaction Type" OF
                              'CD': BEGIN
                                DayDeposits+=CashierTransactions.Amount;
                               END;
                              'SC': BEGIN
                                DayDeposits+=CashierTransactions.Amount;
                               END;
                              'SD': BEGIN

                                DayDeposits+=CashierTransactions.Amount;
                               END;*/
                            checkifreversed.Reset;
                            checkifreversed.SetFilter(Reversed, 'FALSE');
                            checkifreversed.SetFilter("Posting Date", '%1', Asat);
                            //checkifreversed.SETFILTER("Debit Amount",'>0');
                            //checkifreversed.SETRANGE("Customer No.",CashierTransactions."Account No");
                            checkifreversed.SetRange("Posting Date", CashierTransactions."Transaction Date");
                            checkifreversed.SetRange("Document No.", CashierTransactions.No);
                            if checkifreversed.Find('-') then
                                /*CurrReport.SKIP;*/
                BankAccountLedgerEntry.Reset;
                            BankAccountLedgerEntry.SetRange("Document No.", CashierTransactions.No);
                            BankAccountLedgerEntry.SetRange(Reversed, false);
                            //IF NOT BankAccountLedgerEntry.FIND('-') THEN
                            //CurrReport.SKIP;

                            case CashierTransactions.Type of
                                CashierTransactions.Type::"Cash Deposit":
                                    begin
                                        if (CashierTransactions."Transaction Type" = 'ACD') or
                                           (CashierTransactions."Transaction Type" = 'BCD') or
                                           (CashierTransactions."Transaction Type" = 'GCD') or
                                           (CashierTransactions."Transaction Type" = 'MCD') or
                                           (CashierTransactions."Transaction Type" = 'BD') or
                                           (CashierTransactions."Transaction Type" = 'CD') or
                                           (CashierTransactions."Transaction Type" = 'CDBUS') or
                                           (CashierTransactions."Transaction Type" = 'CDEPJD') or
                                           (CashierTransactions."Transaction Type" = 'CDOS') then begin

                                            //DayDeposits+= CashierTransactions.Amount;
                                        end;

                                    end;
                                CashierTransactions.Type::Other:
                                    thiss += CashierTransactions.Amount;

                            end;
                        until CashierTransactions.Next = 0;
                end;

                /*  CASE CashierTransactions.Type OF
                 CashierTransactions.Type::"Cheque Deposit": BEGIN
                 IF (CashierTransactions."Transaction Type" = 'CHEQUE') OR
                    (CashierTransactions."Transaction Type" = 'CHEQUE-BAK') OR
                    (CashierTransactions."Transaction Type" = 'CHEQUE-BUS') OR
                    (CashierTransactions."Transaction Type" = 'CHEQUE-GP') THEN BEGIN
                   REPEAT ChequeDepo+= CashierTransactions.Amount;
                   UNTIL CashierTransactions.NEXT = 0;
                   END;
                   //DayDeposits+= CashierTransactions.Amount;
                  END;

             END; */

                //other day receipts
                OtherDeposits := 0;
                GLEntry.Reset;
                GLEntry.SetFilter(GLEntry."G/L Account No.", OtherDeposits1);
                GLEntry.SetFilter(GLEntry."Posting Date", '%1', Asat);
                //GLEntry.SETFILTER(GLEntry."External Document No.",'<>%1','');
                if GLEntry.FindSet then begin
                    repeat
                        OtherDeposits := OtherDeposits + GLEntry."Debit Amount";
                    until GLEntry.Next = 0;
                end;

                BankAccountLedgerEntry.Reset;
                BankAccountLedgerEntry.SetRange(BankAccountLedgerEntry.Description, 'Loan Issued- Normal Loan');
                BankAccountLedgerEntry.SetFilter(BankAccountLedgerEntry."Posting Date", '%1', Asat);
                if BankAccountLedgerEntry.FindFirst then begin
                    BankAccountLedgerEntry.CalcSums("Credit Amount (LCY)");
                    OtherDeposits += BankAccountLedgerEntry."Credit Amount (LCY)";
                end;

                Message('OtherDeposits %1', OtherDeposits);

                CashierTransactions.Reset;
                CashierTransactions.SetRange(Posted, true);
                CashierTransactions.SetFilter("Transaction Date", '%1', Asat);
                CashierTransactions.SetRange(Type, CashierTransactions.Type::"Credit Receipt");
                if CashierTransactions.Find('-') then
                    repeat
                        Loanreceipts += CashierTransactions.Amount;
                    until CashierTransactions.Next = 0;
                //AGENT DEPOSITS
                AgentTrans.Reset;
                AgentTrans.SetRange("Transaction Type", AgentTrans."transaction type"::LoanRepayment);
                AgentTrans.SetFilter("Transaction Date", '%1..%2', ENDDATE12, Asat);
                if AgentTrans.FindSet then
                    repeat
                        Loanreceipts += AgentTrans.Amount;
                    until AgentTrans.Next = 0;
                AgentTrans.Reset;
                AgentTrans.SetFilter("Transaction Type", 'Deposit|ShareDeposit');
                AgentTrans.SetFilter("Transaction Date", '%1..%2', ENDDATE12, Asat);
                if AgentTrans.FindSet then
                    repeat
                        GLEntry.Reset;
                        GLEntry.SetFilter("Posting Date", '%1..%2', ENDDATE12, Asat);
                        GLEntry.SetRange("Document No.", AgentTrans."Document No.");
                        GLEntry.SetRange(Reversed, false);
                        if GLEntry.Find('-') then begin
                            agencytransaction += AgentTrans.Amount;
                        end;
                    until AgentTrans.Next = 0;

                AgentTrans.Reset;
                AgentTrans.SetFilter("Transaction Type", 'Withdrawal');
                AgentTrans.SetFilter("Transaction Date", '%1..%2', ENDDATE12, Asat);
                if AgentTrans.FindSet then
                    repeat
                        GLEntry.Reset;
                        GLEntry.SetRange(Reversed, false);
                        GLEntry.SetFilter("Posting Date", '%1..%2', ENDDATE12, Asat);
                        GLEntry.SetRange("Document No.", AgentTrans."Document No.");
                        if GLEntry.Find('-') then begin
                            agentwithdrawal += AgentTrans.Amount;
                        end;
                    until AgentTrans.Next = 0;
                //Other cash receipts
                //OtherCashReceipts
                OtherCashReceipts := 0;
                SavingsLedgerEntry.Reset;
                SavingsLedgerEntry.SetFilter(SavingsLedgerEntry."Posting Date", '%1', Asat);
                SavingsLedgerEntry.SetFilter(SavingsLedgerEntry."Credit Amount (LCY)", '<>%1', 0);
                SavingsLedgerEntry.SetFilter(SavingsLedgerEntry.Description, '%1', 'Registration Fee');
                if SavingsLedgerEntry.FindSet then begin
                    SavingsLedgerEntry.CalcSums(SavingsLedgerEntry."Credit Amount (LCY)");
                    OtherCashReceipts := OtherCashReceipts + SavingsLedgerEntry."Credit Amount (LCY)";
                end;

                GLEntry.Reset;
                GLEntry.SetFilter(GLEntry."G/L Account No.", '%1', '400-000-402');
                GLEntry.SetFilter(GLEntry."Posting Date", '%1', Asat);
                if GLEntry.FindSet then begin
                    repeat
                        OtherCashReceipts := OtherCashReceipts + GLEntry."Credit Amount";
                    until GLEntry.Next = 0;
                end; //end OtherCashReceipts
                Message('OtherCashReceipts %1', OtherCashReceipts);

                //Otherdeposits
                Daywithdrawals := 0;
                ATMTransactions.Reset;
                ATMTransactions.SetRange("Posting Date", Asat);
                if ATMTransactions.Find('-') then begin
                    repeat
                        SavingsLedgerEntry.Reset;
                        SavingsLedgerEntry.SetRange("Customer No.", ATMTransactions."Account No");
                        SavingsLedgerEntry.SetRange("Posting Date", Asat);
                        SavingsLedgerEntry.SetFilter(Description, '%1|%2', '*Charges*', '*commission*');
                        if SavingsLedgerEntry.Find('-') then begin
                            repeat
                                CTRCHARGES12 += SavingsLedgerEntry."Amount (LCY)";
                            until SavingsLedgerEntry.Next = 0;
                        end;
                        ATMTR12 += ATMTransactions.Amount;
                    until ATMTransactions.Next = 0;
                end;
                GLEntry.Reset;
                GLEntry.SetFilter(GLEntry."G/L Account No.", DaywithdrawalsL);
                GLEntry.SetFilter(GLEntry."Posting Date", '%1', Asat);
                if GLEntry.FindSet then begin
                    repeat
                        OtherDeposits := OtherDeposits + GLEntry."Debit Amount";
                    until GLEntry.Next = 0;
                end;
                //DaywithdrawalsL
                //mpesaatmwith
                GLEntry.Reset;
                GLEntry.SetRange(Reversed, false);
                GLEntry.SetFilter(GLEntry."G/L Account No.", '400-000-412|400-000-416');
                GLEntry.SetFilter(GLEntry."Posting Date", '%1..%2', ENDDATE12, Asat);
                GLEntry.SetFilter(Amount, '<%1', 0);
                if GLEntry.FindSet then begin
                    repeat
                        mpesaatmwithdr += Abs(GLEntry.Amount);
                    until GLEntry.Next = 0;
                end;
                //mpesaatmwith
                /*Daywithdrawals:=0;
                GLAccount.RESET;
                GLAccount.SETFILTER(GLAccount."No.",DaywithdrawalsL);
                GLAccount.SETRANGE(GLAccount."Date Filter",Asat);
                IF GLAccount.FINDSET THEN BEGIN REPEAT
                  GLAccount.CALCFIELDS("Net Change");
                  Daywithdrawals:= Daywithdrawals+GLAccount."Net Change";
                  UNTIL GLAccount.NEXT = 0;
                END;
                */
                checkifreversed.Reset;
                checkifreversed.SetFilter(Reversed, 'FALSE');
                checkifreversed.SetFilter("Posting Date", '%1', Asat);
                checkifreversed.SetFilter("Debit Amount", '>0');
                if checkifreversed.Find('-') then begin
                    DayDeposits := 0;

                    CashierTransactions.Reset;
                    CashierTransactions.SetRange(Posted, true);
                    //CashierTransactions.CALCFIELDS(Amount);
                    //CashierTransactions.SETRANGE(
                    CashierTransactions.SetFilter("Transaction Date", '%1', Asat);
                    if CashierTransactions.Find('-') then
                        repeat
                            /*CASE CashierTransactions."Transaction Type" OF
                              'CD': BEGIN
                                DayDeposits+=CashierTransactions.Amount;
                               END;
                              'SC': BEGIN
                                DayDeposits+=CashierTransactions.Amount;
                               END;
                              'SD': BEGIN

                                DayDeposits+=CashierTransactions.Amount;
                               END;*/
                            checkifreversed.Reset;
                            checkifreversed.SetFilter(Reversed, 'FALSE');
                            checkifreversed.SetFilter("Posting Date", '%1', Asat);
                            //checkifreversed.SETFILTER("Debit Amount",'>0');
                            //checkifreversed.SETRANGE("Customer No.",CashierTransactions."Account No");
                            //checkifreversed.SETRANGE("Posting Date",CashierTransactions."Transaction Date");
                            checkifreversed.SetRange("Document No.", CashierTransactions.No);
                            if checkifreversed.Find('-') then
                                case CashierTransactions.Type of
                                    CashierTransactions.Type::"Cash Withdrawal":
                                        begin
                                            if (CashierTransactions."Transaction Type" = 'CW') or
                                               (CashierTransactions."Transaction Type" = 'BCW') or
                                               (CashierTransactions."Transaction Type" = 'GCW') or
                                               (CashierTransactions."Transaction Type" = 'BW') or
                                               (CashierTransactions."Transaction Type" = 'CWITHJD') or
                                               (CashierTransactions."Transaction Type" = 'CWITHBUS') or
                                               (CashierTransactions."Transaction Type" = 'CWG') or
                                               (CashierTransactions."Transaction Type" = 'MCW') or
                                               (CashierTransactions."Transaction Type" = 'ACW') then
                                                thisss += CashierTransactions.Amount;
                                        end;

                                    CashierTransactions.Type::Other:
                                        begin
                                            thiss += CashierTransactions.Amount;
                                        end;
                                end;
                        until CashierTransactions.Next = 0;
                end;
                Cashpayments := 0;
                CashPayAmt := 0;
                BankAccount.Reset;
                BankAccount.SetRange("Teller Type", BankAccount."teller type"::Cashier);
                if BankAccount.FindSet then begin
                    repeat
                        BankAccountLedgerEntry.Reset;
                        BankAccountLedgerEntry.SetRange("Bank Account No.", BankAccount."No.");
                        BankAccountLedgerEntry.SetFilter("Posting Date", '%1', Asat);
                        BankAccountLedgerEntry.SetRange(Reversed, false);
                        BankAccountLedgerEntry.SetFilter(Amount, '<%1', 0);
                        BankAccountLedgerEntry.SetFilter("Bal. Account No.", '=%1', '');
                        if BankAccountLedgerEntry.FindSet then
                            repeat
                                CashPayAmt += BankAccountLedgerEntry.Amount
until BankAccountLedgerEntry.Next = 0;
                    until BankAccount.Next = 0;
                end;

                CashierTransactions.Reset;
                CashierTransactions.SetRange(Posted, true);
                CashierTransactions.SetRange(Type, CashierTransactions.Type::"Cheque Deposit");
                CashierTransactions.SetFilter("Transaction Date", '%1', Asat);
                if CashierTransactions.Find('-') then
                    repeat
                        CashPayAmt += -1 * CashierTransactions.Amount;
                    until CashierTransactions.Next = 0;
                /**/
                TestDate := CalcDate('-1D +1D', Asat);
                //MESSAGE('date %1',TestDate);
                Cashpayments := 0;
                OpenCashpayments := 0;
                EndCashpayments := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", '%1', '40999');
                //GLAccount.SETFILTER(GLAccount."Date Filter",'..%1',CALCDATE('-1D +1D',Asat));
                GLAccount.SetFilter(GLAccount."Date Filter", '%1', TestDate);
                if GLAccount.FindSet then begin
                    //MESSAGE('No %1',GLAccount."Date Filter");
                    repeat
                        GLAccount.CalcFields(GLAccount."Debit Amount");
                        Cashpayments := Cashpayments + GLAccount."Debit Amount";
                    until GLAccount.Next = 0;
                end;

                /*OtherCashpayL*/
                OtherCashpay := 0;
                GLAccEntry.Reset;
                GLAccEntry.SetFilter(GLAccEntry."Posting Date", '%1', Asat);
                GLAccEntry.SetFilter(GLAccEntry."G/L Account No.", OtherCashpayL);
                GLAccEntry.SetFilter(GLAccEntry."Credit Amount", '<>%1', 0);
                if GLAccEntry.FindSet then begin
                    repeat
                        OtherCashpay := 0;//OtherCashpay+(GLAccEntry."Credit Amount");
                    until GLAccEntry.Next = 0;
                    Message('OTHER CASH %1', OtherCashpay); //ndetei Testing code
                end;

                ClosingBankBalances := 0;
                ClosingBankBalances1 := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningBankBalance11);
                GLAccount.SetFilter(GLAccount."Date Filter", '..%1', Asat/*,CALCDATE('-1D+1D',Asat)*/); //CALCDATE('-1D',Asat)
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        ClosingBankBalances1 := ClosingBankBalances1 + GLAccount."Balance at Date";
                    until GLAccount.Next = 0;
                end;

                //
                ClosingBankBalances := ClosingBankBalances1;

                //

                ClosingTreasuryBalances := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningTreasuryBalances1);
                GLAccount.SetFilter(GLAccount."Date Filter", '%1', Asat);
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        ClosingTreasuryBalances := (ClosingTreasuryBalances + GLAccount."Balance at Date");
                    until GLAccount.Next = 0;
                end;
                //teller tills closing balance
                ClosingTillBalances := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningTillBalances1);
                GLAccount.SetFilter(GLAccount."Date Filter", '..%1', Asat);
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        ClosingTillBalances += GLAccount."Balance at Date";
                    until GLAccount.Next = 0;
                end;
                //mobile banking float closing balance
                ClosingMobile := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningMobile1);
                GLAccount.SetFilter(GLAccount."Date Filter", '%1', Asat);
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields("Balance at Date");
                        ClosingMobile := ClosingMobile + GLAccount."Balance at Date";
                    until GLAccount.Next = 0;
                end;

                //Placement with Banks (FDRs, Near Liquid Assets) closing balance
                ClosingFdrs := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", OpeningFdrs1);
                GLAccount.SetFilter(GLAccount."Date Filter", '%1', Asat);
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        ClosingFdrs := ClosingFdrs + GLAccount."Balance at Date";
                    until GLAccount.Next = 0;
                end;


                //bosa deposits
                BOSADeposits := 0;
                BOSADeposits1 := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", BOSADeposits1L);
                GLAccount.SetFilter(GLAccount."Date Filter", '%1', CalcDate('-1D+1D', Asat));
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        BOSADeposits1 := BOSADeposits1 + (-1 * GLAccount."Balance at Date");
                    until GLAccount.Next = 0;
                end;


                //
                BOSADeposits := BOSADeposits1;

                //fosa deposits FOSADepositsL
                FOSADeposits := 0;
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", FOSADepositsL);
                GLAccount.SetFilter(GLAccount."Date Filter", '%1', CalcDate('-1D+1D', Asat));
                if GLAccount.FindSet then begin
                    repeat
                        GLAccount.CalcFields(GLAccount."Balance at Date");
                        FOSADeposits := FOSADeposits + (-1 * GLAccount."Balance at Date");
                    until GLAccount.Next = 0;
                end;
                // GLEntry.RESET;
                // GLEntry.SETRANGE(Reversed,FALSE);
                // GLEntry.SETFILTER("Posting Date",'%1',Asat);
                // IF GLEntry.FIND('-') THEN BEGIN REPEAT
                PaymentsHeader.Reset;
                PaymentsHeader.SetFilter(PaymentsHeader."Date Posted", '%1..%2', ENDDATE12, Asat);
                //PaymentsHeader.SETRANGE( "Global Dimension 1 Code",DimensionValue.Code);
                //PaymentsHeader.SETFILTER("Global Dimension 1 Code",'hq');
                //PaymentsHeader.SETRANGE("No.",GLEntry."Document No.");
                PaymentsHeader.SetRange(Posted, true);
                PaymentsHeader.SetFilter("Responsibility Center", '%1', 'TELLER');
                //PaymentsHeader.SETRANGE("Shortcut Dimension 2 Code",Section);
                if PaymentsHeader.FindSet then
                    repeat
                    begin
                        GLEntry.Reset;
                        GLEntry.SetRange(Reversed, false);
                        GLEntry.SetFilter("Posting Date", '%1..%2', ENDDATE12, Asat);
                        GLEntry.SetRange("Document No.", PaymentsHeader."No.");
                        if GLEntry.Find('-') then begin
                            PaymentsHeader.CalcFields("Total Net Amount");
                            totpay += PaymentsHeader."Total Net Amount";
                        end;
                    end;
                    until PaymentsHeader.Next = 0;
                //       UNTIL GLEntry.NEXT=0;
                //       END;
                ReceiptsHeader.Reset;
                ReceiptsHeader.SetFilter("Date Posted", '%1', Asat);
                ReceiptsHeader.SetFilter("Responsibility Center", 'TELLER');
                //ReceiptsHeader.SETRANGE("Shortcut Dimension 2 Code",DimensionValue.Code);
                ReceiptsHeader.SetRange(Posted, true);
                //ReceiptsHeader.SETRANGE("Shortcut Dimension 2 Code",DimensionValue.Code);
                //ReceiptsHeader.SETFILTER("Amount Recieved",'>0');
                if ReceiptsHeader.FindSet then
                    repeat
                        /*CASE ReceiptsHeader.Type OF
                          'Equity imprest': ReceiptAmounts[1]+=ReceiptsHeader."Amount Recieved";
                          'M-lainsha imprest': ReceiptAmounts[2]+=ReceiptsHeader."Amount Recieved";
                          'Mpesa imprest': ReceiptAmounts[3]+=ReceiptsHeader."Amount Recieved";
                          'Rent Payment': ReceiptAmounts[4]+=ReceiptsHeader."Amount Recieved";
                          'sales of airtime': ReceiptAmounts[5]+=ReceiptsHeader."Amount Recieved";
                          'sales of photocopy': ReceiptAmounts[6]+=ReceiptsHeader."Amount Recieved";
                          'Field cash collection': ReceiptAmounts[7]+=ReceiptsHeader."Amount Recieved";
                          'General receipts': ReceiptAmounts[8]+=ReceiptsHeader."Amount Recieved";
                          'Coop imprest' : ReceiptAmounts[9]+=ReceiptsHeader."Amount Recieved";
                          'Items disposal' : ReceiptAmounts[10]+=ReceiptsHeader."Amount Recieved";
                          'Marketing/Public relation' : CashierAmounts[11]+=ReceiptsHeader."Amount Recieved";
                          'Contigency' : CashierAmounts[12]+=ReceiptsHeader."Amount Recieved";

                        END;*/
                        if /*(ReceiptsHeader.Type='Contigency') OR
                  (ReceiptsHeader.Type='M-lainsha imprest') OR
                  (ReceiptsHeader.Type='Mpesa imprest') OR
                  (ReceiptsHeader.Type='Rent Payment') OR
                  (ReceiptsHeader.Type='sales of photocopy') OR
                
                  (ReceiptsHeader.Type='Coop imprest') OR
                  (ReceiptsHeader.Type='Items disposal')
                   OR
                  (ReceiptsHeader.Type='sales of airtime')
                   OR
                  (ReceiptsHeader.Type='General receipts')*/(ReceiptsHeader.Type <> 'Field cash collection') then begin
                            ReceiptAmountcont += ReceiptsHeader."Amount Recieved";
                        end;
                        if (ReceiptsHeader.Type = 'Co-op Refund') or //Co-op Refund|Equity Refund|M-lainsha Refund|Mpesa Refund|Rent Payment|Items disposal|sales of photocopy|General receipts|Contigency Refund
                        (ReceiptsHeader.Type = 'Equity Refund') or
                        (ReceiptsHeader.Type = 'M-Lainisha Refund') or
                        (ReceiptsHeader.Type = 'M-Pesa Refund') or
                        (ReceiptsHeader.Type = 'Rent Payment') or
                        (ReceiptsHeader.Type = 'Items disposal') or
                        (ReceiptsHeader.Type = 'Sales of Photocopy') or
                        (ReceiptsHeader.Type = 'General receipts') or
                        (ReceiptsHeader.Type = 'Contigency Refund') then begin
                            //ReceiptsHeader.CALCFIELDS("Amount Recieved");
                            ReceiptAmount += ReceiptsHeader."Amount Recieved";
                        end;
                    until ReceiptsHeader.Next = 0;
                //withrawals
                GLAccount.Reset;
                //GLAccount.SETFILTER
                GLAccount.SetFilter(GLAccount."No.", '400-000-416|400-000-410|400-000-418|400-000-412');
                GLAccount.SetFilter(GLAccount."Date Filter", '%1..%2', ENDDATE12, Asat);
                //GLAccount.SETFILTER(GLAccount."Date Filter",'..%1',CALCDATE('-1D+1D',Asat));400-000-402|400-000-416|400-000-412|500-100-310|500-100-303
                if GLAccount.FindSet then begin
                    repeat
                        GLEntry.Reset;
                        //GLEntry.SETFILTER(GLEntry."G/L Account No.",'%1', '400-000-402');
                        //GLEntry.SETFILTER("Source Code",'PAYMENTJNL|CASHRECJNL');
                        GLEntry.SetRange("G/L Account No.", GLAccount."No.");
                        GLEntry.SetFilter("G/L Account No.", '400-000-416|400-000-410|400-000-418|400-000-412');
                        GLEntry.SetFilter("Posting Date", '%1..%2', ENDDATE12, Asat);
                        //GLEntry.SETFILTER(Description,'<>%1','MPESA Corporate Charges');
                        GLEntry.SetFilter(Amount, '<0');
                        GLEntry.SetRange(Reversed, false);
                        GLEntry.SetFilter(GLEntry."Posting Date", '%1..%2', ENDDATE12, Asat);
                        if GLEntry."Source Code" <> 'PAYMENTJNL|CASHRECJNL' then begin
                            GLAccount.CalcFields(GLAccount."Credit Amount");
                            withrawals += GLAccount."Credit Amount";
                        end;
                    until GLAccount.Next = 0;
                end;
                //withrawals
                //deposits
                GLAccount.Reset;
                GLAccount.SetFilter(GLAccount."No.", '400-000-416|400-000-410|400-000-418');
                GLAccount.SetFilter(GLAccount."Date Filter", '%1..%2', ENDDATE12, Asat);
                //GLAccount.SETFILTER(GLAccount."Date Filter",'..%1',CALCDATE('-1D+1D',Asat));
                if GLAccount.FindSet then begin
                    repeat
                        GLEntry.Reset;
                        //GLEntry.SETFILTER(GLEntry."G/L Account No.",'%1', '400-000-402');
                        //GLEntry.SETFILTER("Source Code",'PAYMENTJNL|CASHRECJNL');
                        GLEntry.SetRange("G/L Account No.", GLAccount."No.");
                        GLEntry.SetFilter("G/L Account No.", '400-000-416|400-000-410|400-000-418');
                        //GLEntry.SETRANGE("Posting Date",GLAccount."Date Filter");
                        GLEntry.SetFilter(Amount, '>0');
                        GLEntry.SetRange(Reversed, false);
                        GLEntry.SetFilter(GLEntry."Posting Date", '%1..%2', Asat, ENDDATE12);
                        if GLEntry."Source Code" <> 'PAYMENTJNL|CASHRECJNL' then begin
                            GLAccount.CalcFields(GLAccount."Debit Amount");
                            deposits += GLAccount."Debit Amount";
                            //GLEntry.CALCFIELDS(Amount);
                            // deposits+=GLEntry.Amount;
                        end;
                    until GLAccount.Next = 0;
                end;
                //deposits
                /*GLEntry.SETRANGE("G/L Account No.",GLAccount."No.");
              GLEntry.SETFILTER("G/L Account No.",'400-000-416|400-000-410|400-000-418');
              GLEntry.SETRANGE("Posting Date",GLAccount."Date Filter");
              GLEntry.SETFILTER(Amount,'>0');
              GLEntry.SETRANGE(GLEntry."Posting Date", Asat);
              IF GLEntry."Source Code"<>'PAYMENTJNL|CASHRECJNL' THEN BEGIN
                  GLAccount.CALCFIELDS(GLAccount."Debit Amount");
                  deposits+=GLAccount."Debit Amount";
                 //GLEntry.CALCFIELDS(Amount);
                // deposits+=GLEntry.Amount;

                */

            end;

            trigger OnPreDataItem()
            begin
                //Daywithdrawals+agentwithdrawal+ATMTR12
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(ENDDATE12; ENDDATE12)
                    {
                        ApplicationArea = All;
                        Caption = 'Start Date';
                    }
                    field(Asat; Asat)
                    {
                        ApplicationArea = All;
                        Caption = 'End Date';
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

    trigger OnPostReport()
    begin
        Message('day %1 agent %2 depo %3 cheq %4', DayDeposits, agencytransaction, deposits, ChequeDepo);
    end;

    trigger OnPreReport()
    begin
        GLFilter := GLAccount.GetFilters;
        PeriodText := GLAccount.GetFilter("Date Filter");
    end;

    var
        Asat: Date;
        ReceiptAmountcont: Decimal;
        thisss: Decimal;
        ChequeDepo: Decimal;
        BankAccount: Record "Bank Account";
        OpeningBankBalances: Decimal;
        OpeningTreasuryBalances: Decimal;
        OpeningTillBalances: Decimal;
        OpeningMobile: Decimal;
        OpeningMobAmt: Decimal;
        GLAccount: Record "G/L Account";
        OpeningFdrs: Decimal;
        MemberLedgerEntry: Record "Savings Ledger Entry";
        Loanreceipts: Decimal;
        DayDeposits: Decimal;
        Vendor: Record Vendor;
        VendorLedgerEntry: Record "Detailed Vendor Ledg. Entry";
        OtherDeposits: Decimal;
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        Daywithdrawals: Decimal;
        OpenCashpayments: Decimal;
        Cashpayments: Decimal;
        EndCashpayments: Decimal;
        ClosingBankBalances: Decimal;
        ClosingTreasuryBalances: Decimal;
        ClosingTillBalances: Decimal;
        ClosingMobile: Decimal;
        ClosingFdrs: Decimal;
        BOSADeposits: Decimal;
        FOSADeposits: Decimal;
        TestDate: Date;
        GLFilter: Text;
        PeriodText: Text[30];
        BankLedgerEntry: Record "Bank Account Ledger Entry";
        CreditLedgerEntry: Record "Credit Ledger Entry";
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        CashPayAmt: Decimal;
        OtherCashReceipts: Decimal;
        BOSADeposits1: Decimal;
        BOSADeposits2: Decimal;
        OpeningBankBalances1: Decimal;
        OpeningBankBalances2: Decimal;
        ClosingBankBalances1: Decimal;
        ClosingBankBalances2: Decimal;
        OtherCashpay: Decimal;
        GLAccEntry: Record "G/L Entry";
        OpeningBankBalance11: label '400-000-301|400-000-302|400-000-303|400-000-416|400-000-406|400-000-408';
        OpeningBankBalance22: label '10920|10925';
        OpeningTreasuryBalances1: label '400-000-401';
        OpeningTillBalances1: label '400-000-405|400-000-407|400-000-409|400-000-403|400-000-402';
        OpeningMobile1: label '400-000-412|400-000-410|400-000-404|400-000-411|400-000-418';
        OpeningFdrs1: label '400-000-501|400-000-502';
        OtherDeposits1: label '''10914''';
        CashPayAmt1: label ' 400-000-402';
        Cashpayments1: label '''%1'',''40999''';
        BOSADeposits1L: label '500-100-304';
        DaywithdrawalsL: label '400-000-402|500-100-310|400-000-412|400-000-416';
        OtherCashpayL: label '400-000-402';
        FOSADepositsL: label '500-100-302|500-100-303|500-100-308|500-100-309|500-100-310';
        DayDepositsL: label '400-000-402|500-100-310|400-000-410|400-000-416|400-000-418';
        CashierTransactions: Record "Cashier Transactions";
        AgentTrans: Record "Agent Transactions Two";
        PaymentsHeader: Record "Payments Header";
        totpay: Decimal;
        ReceiptsHeader: Record "Receipts Header";
        ReceiptAmount: Decimal;
        deposits: Decimal;
        withrawals: Decimal;
        checkifreversed: Record "Savings Ledger Entry";
        depositss: Record "G/L Account";
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        agencytransaction: Decimal;
        thiss: Decimal;
        agentwithdrawal: Decimal;
        Receipt2: Decimal;
        ENDDATE12: Date;
        DayDeposits122: Decimal;
        ATMTransactions: Record "ATM Transactions";
        ATMTR12: Decimal;
        CTRCHARGES: Record "Savings Ledger Entry";
        CTRCHARGES12: Decimal;
        mpesaatmwithdr: Decimal;
}
