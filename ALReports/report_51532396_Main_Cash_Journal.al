#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532396 "Main Cash Journal"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Main Cash Journal.rdlc';

    dataset
    {
        dataitem(GLEntry; "G/L Entry")
        {
            RequestFilterFields = "Posting Date", "G/L Account No.";
            column(ReportForNavId_25; 25)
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
            column(MemDepoAmt; MemDepoAmt)
            {
            }
            column(FieldCashCollAmt; FieldCashCollAmt)
            {
            }
            column(UnWithDepoAmt; UnWithDepoAmt)
            {
            }
            column(SaccoSharesAmt; SaccoSharesAmt)
            {
            }
            column(LoanRepAmt; LoanRepAmt)
            {
            }
            column(LoanRecAmt; LoanRecAmt)
            {
            }
            column(LoanAppAmt; LoanAppAmt)
            {
            }
            column(CopCurrDbt; CopCurrDbt)
            {
            }
            column(CopCurrCrd; CopCurrCrd)
            {
            }
            column(KCBCurrDbt; KCBCurrDbt)
            {
            }
            column(KCBCurrCrd; KCBCurrCrd)
            {
            }
            column(EquityCurrDbt; EquityCurrDbt)
            {
            }
            column(EquityCurrCrd; EquityCurrCrd)
            {
            }
            column(MFloatDbt; MFloatDbt)
            {
            }
            column(MFloatCrd; MFloatCrd)
            {
            }
            column(EquityFloatDbt; EquityFloatDbt)
            {
            }
            column(EquityFloatCrd; EquityFloatCrd)
            {
            }
            column(CoopFLoatDbt; CoopFLoatDbt)
            {
            }
            column(CoopFLoatCrd; CoopFLoatCrd)
            {
            }
            column(UniTrustFLoatDbt; UniTrustFLoatDbt)
            {
            }
            column(UniTrustFLoatCrd; UniTrustFLoatCrd)
            {
            }
            column(MImprestDbt; MImprestDbt)
            {
            }
            column(MImprestCrd; MImprestCrd)
            {
            }
            column(EquityImprestDbt; EquityImprestDbt)
            {
            }
            column(EquityImprestCrd; EquityImprestCrd)
            {
            }
            column(CoopImprestDbt; CoopImprestDbt)
            {
            }
            column(CoopImprestCrd; CoopImprestCrd)
            {
            }
            column(PettyImprestDbt; PettyImprestDbt)
            {
            }
            column(PettyImprestCrd; PettyImprestCrd)
            {
            }

            trigger OnAfterGetRecord()
            begin
                MemDepoAmt := 0;
                FieldCashCollAmt := 0;
                UnWithDepoAmt := 0;
                SaccoSharesAmt := 0;
                LoanRepAmt := 0;
                LoanRecAmt := 0;
                LoanAppAmt := 0;
                BankCheckAmt := 0;
                PettyCashAmt := 0;
                MSavWithAmt := 0;
                MpesaFloatAmt := 0;
                MBankingFloaAmt := 0;
                DownPayAmt := 0;

                CopCurrDbt := 0;
                KCBCurrDbt := 0;
                EquityCurrDbt := 0;
                CopCurrCrd := 0;
                KCBCurrCrd := 0;
                EquityCurrCrd := 0;

                MFloatDbt := 0;
                MFloatCrd := 0;
                EquityFloatDbt := 0;
                EquityFloatCrd := 0;
                CoopFLoatDbt := 0;
                CoopFLoatCrd := 0;
                UniTrustFLoatDbt := 0;
                UniTrustFLoatCrd := 0;

                MImprestDbt := 0;
                MImprestCrd := 0;
                EquityImprestDbt := 0;
                EquityImprestCrd := 0;
                CoopImprestDbt := 0;
                CoopImprestCrd := 0;
                PettyImprestDbt := 0;
                PettyImprestCrd := 0;
                /*DimensionValue.RESET;
                DimensionValue.SETRANGE(Code,"Cashier Transactions"."Global Dimension 2 Code");
                IF DimensionValue.FIND('-') THEN BEGIN
                GD2Name:=DimensionValue.Name;
              END;*/

                Sno += 1;
                /*BankAccountLedgerEntry.RESET;
                BankAccountLedgerEntry.SETRANGE("Document No.","Cashier Transactions".No);
                BankAccountLedgerEntry.SETRANGE(Reversed,FALSE);
                IF NOT BankAccountLedgerEntry.FIND('-') THEN
                  CurrReport.SKIP;*/

                CashierTransactions.Reset;
                CashierTransactions.SetRange(No, 'CTRANS99968');
                //CashierTransactions.SETRANGE(CashierTransactions.Type,CashierTransactions.Type::"Cash Deposit");
                CashierTransactions.SetRange("Transaction Date",/*GLEntry."Posting Date"*/PDate);
                if CashierTransactions.Find() then begin
                    CashierTransactions.CalcSums(Amount);
                    MemDepoAmt += CashierTransactions.Amount;
                end;

                /*CashierTransactions.RESET;
                CashierTransactions.SETRANGE(Type,CashierTransactions.Type::"Cash Withdrawal");
                CashierTransactions.SETRANGE("Transaction Date",GLEntry."Posting Date");
                IF CashierTransactions.FIND() THEN BEGIN
                  CashierTransactions.CALCSUMS(Amount);
                  MSavWithAmt+= CashierTransactions.Amount;
                END;
                
                CashierTransactions.RESET;//loan repa
                CashierTransactions.SETFILTER(Type,'%1|%2',CashierTransactions.Type::"Credit Receipt",CashierTransactions.Type::"Credit Cheque");
                CashierTransactions.SETRANGE("Transaction Date",GLEntry."Posting Date");
                IF CashierTransactions.FIND() THEN BEGIN
                  CashierTransactions.CALCSUMS(Amount);
                  LoanRepAmt+= CashierTransactions.Amount;
                END;
                
                GLEntries.RESET; //petty cash
                GLEntries.SETRANGE("G/L Account No.",'400-000-403');
                GLEntries.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries.FIND() THEN BEGIN
                  PettyCashAmt+= GLEntries."Credit Amount";
                END;
                
                
                GLEntries.RESET; //mbanking cash
                GLEntries.SETRANGE("G/L Account No.",'400-000-411');
                GLEntries.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries.FIND() THEN BEGIN
                  GLEntries.CALCSUMS("Debit Amount");
                  MBankingFloaAmt+= GLEntries."Debit Amount";
                END;
                
                GLEntries.RESET; //mpesa float
                GLEntries.SETRANGE("G/L Account No.",'400-000-404');
                GLEntries.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries.FIND() THEN BEGIN
                  GLEntries.CALCSUMS("Debit Amount");
                  MpesaFloatAmt+= GLEntries."Debit Amount";
                END;
                //********************************Banks**************************
                GLEntries.RESET; //coop currr
                GLEntries.SETRANGE("G/L Account No.",'400-000-301');
                GLEntries.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries.FIND() THEN BEGIN
                  GLEntries.CALCSUMS("Debit Amount");
                  CopCurrDbt+= GLEntries."Debit Amount";
                END;
                
                GLEntries.RESET; //coop currr
                GLEntries.SETRANGE("G/L Account No.",'400-000-301');
                GLEntries.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries.FIND() THEN BEGIN
                  GLEntries.CALCSUMS("Credit Amount");
                  CopCurrCrd+= GLEntries."Credit Amount";
                END;
                
                GLEntries.RESET; //kcb currr
                GLEntries.SETRANGE("G/L Account No.",'400-000-303');
                GLEntries.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries.FIND() THEN BEGIN
                  GLEntries.CALCSUMS("Debit Amount");
                  KCBCurrDbt+= GLEntries."Debit Amount";
                END;
                
                GLEntries.RESET; //kcb currr
                GLEntries.SETRANGE("G/L Account No.",'400-000-303');
                GLEntries.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries.FIND() THEN BEGIN
                  GLEntries.CALCSUMS("Credit Amount");
                  KCBCurrCrd+= GLEntries."Credit Amount";
                END;
                
                GLEntries.RESET; //equity currr
                GLEntries.SETRANGE("G/L Account No.",'400-000-302');
                GLEntries.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries.FIND() THEN BEGIN
                  GLEntries.CALCSUMS("Credit Amount");
                  EquityCurrDbt+= GLEntries."Credit Amount";
                END;
                GLEntries.RESET; //equity currr
                GLEntries.SETRANGE("G/L Account No.",'400-000-302');
                GLEntries.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries.FIND() THEN BEGIN
                  GLEntries.CALCSUMS("Credit Amount");
                  EquityCurrCrd+= GLEntries."Credit Amount";
                END;
                
                GLEntries2.RESET; //mpesa impre
                GLEntries2.SETRANGE("G/L Account No.",'400-000-405');
                GLEntries2.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries2.FIND() THEN BEGIN
                  GLEntries2.CALCSUMS("Debit Amount");
                  MImprestDbt+= GLEntries2."Debit Amount";
                END;
                GLEntries2.RESET; //mpesa impre
                GLEntries2.SETRANGE("G/L Account No.",'400-000-405');
                GLEntries2.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries2.FIND() THEN BEGIN
                  GLEntries2.CALCSUMS("Credit Amount");
                  MImprestCrd+= GLEntries2."Credit Amount";
                END;
                
                GLEntries2.RESET; //mpesa impre
                GLEntries2.SETRANGE("G/L Account No.",'400-000-407');
                GLEntries2.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries2.FIND() THEN BEGIN
                  GLEntries2.CALCSUMS("Debit Amount");
                  EquityImprestDbt+= GLEntries2."Debit Amount";
                END;
                GLEntries2.RESET; //mpesa impre
                GLEntries2.SETRANGE("G/L Account No.",'400-000-407');
                GLEntries2.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries2.FIND() THEN BEGIN
                  GLEntries2.CALCSUMS("Credit Amount");
                  EquityImprestCrd+= GLEntries2."Credit Amount";
                END;
                GLEntries2.RESET; //mpesa impre
                GLEntries2.SETRANGE("G/L Account No.",'400-000-409');
                GLEntries2.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries2.FIND() THEN BEGIN
                  GLEntries2.CALCSUMS("Debit Amount");
                  CoopImprestDbt+= GLEntries2."Debit Amount";
                END;
                GLEntries2.RESET; //mpesa impre
                GLEntries2.SETRANGE("G/L Account No.",'400-000-409');
                GLEntries2.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries2.FIND() THEN BEGIN
                  GLEntries2.CALCSUMS("Credit Amount");
                  CoopImprestCrd+= GLEntries2."Credit Amount";
                END;
                GLEntries2.RESET; //mpesa impre
                GLEntries2.SETRANGE("G/L Account No.",'400-000-403');
                GLEntries2.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries2.FIND() THEN BEGIN
                  GLEntries2.CALCSUMS("Debit Amount");
                  PettyImprestDbt+= GLEntries2."Debit Amount";
                END;
                GLEntries2.RESET; //mpesa impre
                GLEntries2.SETRANGE("G/L Account No.",'400-000-403');
                GLEntries2.SETRANGE("Posting Date",GLEntry."Posting Date");
                IF GLEntries2.FIND() THEN BEGIN
                  GLEntries2.CALCSUMS("Credit Amount");
                  PettyImprestCrd+= GLEntries2."Credit Amount";
                END;
                */

            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo.Get;
                CompanyInfo.CalcFields(CompanyInfo.Picture);
                if PDate = 0D then
                    PDate := Today;

                GLEntry.SetRange("Posting Date", PDate);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(PDate; PDate)
                {
                    ApplicationArea = All;
                    Caption = 'Posting Date';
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
        PDate: Date;
        GD2: Code[20];
        GD2Name: Text;
        DimensionValue: Record "Dimension Value";
        Sno: Integer;
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        GLEntries: Record "G/L Entry";
        GLEntries2: Record "G/L Entry";
        CashierTransactions: Record "Cashier Transactions";
        MemDepoAmt: Decimal;
        FieldCashCollAmt: Decimal;
        UnWithDepoAmt: Decimal;
        SaccoSharesAmt: Decimal;
        LoanRepAmt: Decimal;
        LoanRecAmt: Decimal;
        LoanAppAmt: Decimal;
        "*****************************************Receipts*************************************************": Integer;
        BankCheckAmt: Decimal;
        PettyCashAmt: Decimal;
        MSavWithAmt: Decimal;
        MpesaFloatAmt: Decimal;
        MBankingFloaAmt: Decimal;
        DownPayAmt: Decimal;
        "*******************************************banks*********************************************": Integer;
        CopCurrDbt: Decimal;
        KCBCurrDbt: Decimal;
        EquityCurrDbt: Decimal;
        CopCurrCrd: Decimal;
        KCBCurrCrd: Decimal;
        EquityCurrCrd: Decimal;
        "*******************************************Floats*********************************************": Integer;
        MFloatDbt: Decimal;
        MFloatCrd: Decimal;
        EquityFloatDbt: Decimal;
        EquityFloatCrd: Decimal;
        CoopFLoatDbt: Decimal;
        CoopFLoatCrd: Decimal;
        UniTrustFLoatDbt: Decimal;
        UniTrustFLoatCrd: Decimal;
        "*******************************************Imprest*********************************************": Integer;
        MImprestDbt: Decimal;
        MImprestCrd: Decimal;
        EquityImprestDbt: Decimal;
        EquityImprestCrd: Decimal;
        CoopImprestDbt: Decimal;
        CoopImprestCrd: Decimal;
        PettyImprestDbt: Decimal;
        PettyImprestCrd: Decimal;
}
