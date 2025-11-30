#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532270 "Cashier Transactions"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Cashier Transactions.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Cashier Transactions";"Cashier Transactions")
        {
            RequestFilterFields = No,"Account No",Type,Posted,"Transaction Date","Cheque Date","Expected Maturity Date",Cashier,"Global Dimension 2 Code","Global Dimension 1 Code","Transaction Type";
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
            column(TransType;"Cashier Transactions".Type)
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

            trigger OnAfterGetRecord()
            begin
                  UserSetup.Reset;
                  UserSetup.SetRange("User Name",UserId);
                  if UserSetup.Find('-') then begin
                  namez:=UserSetup."Full Name";
                  end;
                BankAccountLedgerEntry.Reset;
                BankAccountLedgerEntry.SetRange("Document No.","Cashier Transactions".No);
                BankAccountLedgerEntry.SetRange(Reversed,false);
                if not BankAccountLedgerEntry.Find('-') then
                  CurrReport.Skip;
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
        BankAccountLedgerEntry: Record "Bank Account Ledger Entry";
        UserSetup: Record User;
        namez: Text[100];
}
