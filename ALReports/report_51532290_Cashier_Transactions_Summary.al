#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532290 "Cashier Transactions Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Cashier Transactions Summary.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Cashier Transactions";"Cashier Transactions")
        {
            RequestFilterFields = Type,"Transaction Date",Cashier,"Global Dimension 2 Code","Global Dimension 1 Code","Transaction Type";
            column(ReportForNavId_1; 1)
            {
            }
            column(namez;namez)
            {
            }
            column(Picture;CompanyInfo.Picture)
            {
            }
            column(CurrReport_PAGENO;CurrReport.PageNo)
            {
            }
            column(us;UserId)
            {
            }
            column(date;Format(Today,0,4))
            {
            }
            column(CompName;COMPANYNAME)
            {
            }
            column(No;"Cashier Transactions".No)
            {
            }
            column(Acount;"Cashier Transactions"."Account No")
            {
            }
            column(TransType;"Cashier Transactions"."Transaction Type")
            {
            }
            column(TransDate;"Cashier Transactions"."Transaction Date")
            {
            }
            column(Amount;"Cashier Transactions".Amount)
            {
            }
            column(Cashier;"Cashier Transactions".Cashier)
            {
            }
            column(CheDate;"Cashier Transactions"."Cheque Date")
            {
            }
            column(CheqNo;"Cashier Transactions"."Cheque No")
            {
            }
            column(ExpectedMaturity;"Cashier Transactions"."Expected Maturity Date")
            {
            }
            column(BankerCheqNo;"Cashier Transactions"."Bankers Cheque No")
            {
            }
            column(Dim2;"Cashier Transactions"."Global Dimension 2 Code")
            {
            }
            column(Posti;"Cashier Transactions".Posted)
            {
            }
            column(GlobalDimension1Code_CashierTransactions;"Cashier Transactions"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_CashierTransactions;"Cashier Transactions"."Global Dimension 2 Code")
            {
            }
            column(GD2Name;GD2Name)
            {
            }
            column(TransactionType_CashierTransactions;"Cashier Transactions"."Transaction Type")
            {
            }
            column(TransTypes;"Cashier Transactions".Type)
            {
            }
            column(sno;Sno)
            {
            }

            trigger OnAfterGetRecord()
            begin
                  UserSetup.Reset;
                  UserSetup.SetRange("User Name",UserId);
                  if UserSetup.Find('-') then begin
                  namez:=UserSetup."Full Name";
                  end;
                  DimensionValue.Reset;
                  DimensionValue.SetRange(Code,"Cashier Transactions"."Global Dimension 2 Code");
                  if DimensionValue.Find('-') then begin
                  GD2Name:=DimensionValue.Name;
                end;
                Sno+=1;
                BankAccountLedgerEntry.Reset;
                BankAccountLedgerEntry.SetRange("Document No.","Cashier Transactions".No);
                BankAccountLedgerEntry.SetRange(Reversed,false);
                if not BankAccountLedgerEntry.Find('-') then
                  CurrReport.Skip;

                if "Cashier Transactions".Type = "Cashier Transactions".Type::Other then begin
                  GLEntry.Reset;
                  GLEntry.SetRange("Document No.", "Cashier Transactions".No);
                  if GLEntry.FindFirst then begin
                    GLEntry.CalcSums("Credit Amount");
                    Amt:= GLEntry."Credit Amount";
                    "Cashier Transactions".Amount:= Amt;
                  end;
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInfo.Get;
                CompanyInfo.CalcFields(CompanyInfo.Picture);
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

    var
        CompanyInfo: Record "Company Information";
        GD2: Code[20];
        GD2Name: Text;
        DimensionValue: Record "Dimension Value";
        Sno: Integer;
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        Amt: Decimal;
        GLEntry: Record "G/L Entry";
        UserSetup: Record User;
        namez: Text[100];
}
