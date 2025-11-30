report 51532101 "Large Cash Transactions"
{
    // version CD V1.0

    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayouts/Large Cash Transactions.rdl';

    dataset
    {
        dataitem("Cashier Transactions"; "Cashier Transactions")
        {
            DataItemTableView = WHERE(Type = FILTER("Cash Deposit" | "Cash Withdrawal" | "Credit Receipt"));
            RequestFilterFields = No, "Account No", Type, Posted, "Transaction Date";
            column(Picture; CompanyInfo.Picture)
            {
            }
            column(us; USERID)
            {
            }
            column(date; FORMAT(TODAY, 0, 4))
            {
            }
            column(CompName; COMPANYNAME)
            {
            }
            column(No; "Cashier Transactions".No)
            {
            }
            column(Acount; "Cashier Transactions"."Account No")
            {
            }
            column(TransType; "Cashier Transactions".Type)
            {
            }
            column(TransDate; "Cashier Transactions"."Transaction Date")
            {
            }
            column(Amount; "Cashier Transactions".Amount)
            {
            }
            column(Cashier; "Cashier Transactions".Cashier)
            {
            }
            column(CheDate; "Cashier Transactions"."Cheque Date")
            {
            }
            column(CheqNo; "Cashier Transactions"."Cheque No")
            {
            }
            column(ExpectedMaturity; "Cashier Transactions"."Expected Maturity Date")
            {
            }
            column(BankerCheqNo; "Cashier Transactions"."Bankers Cheque No")
            {
            }
            column(Dim2; "Cashier Transactions"."Global Dimension 2 Code")
            {
            }
            column(Posti; "Cashier Transactions".Posted)
            {
            }

            trigger OnAfterGetRecord();
            begin
                "SNo." += 1;
                IF "SNo." > RecordCount THEN CurrReport.BREAK;
            end;

            trigger OnPreDataItem();
            begin
                CompanyInfo.GET;
                CompanyInfo.CALCFIELDS(CompanyInfo.Picture);


                "Cashier Transactions".SETCURRENTKEY(Amount);
                "Cashier Transactions".SETASCENDING(Amount, FALSE);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(RecordCount; RecordCount)
                {
                    Caption = 'Records to Display';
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

    trigger OnPreReport();
    begin
        IF (RecordCount = 0) THEN RecordCount := 20;
    end;

    var
        CompanyInfo: Record "Company Information";
        SavingsAcc: Record "Savings Accounts";
        "SNo.": Integer;
        RecordCount: Integer;
}

