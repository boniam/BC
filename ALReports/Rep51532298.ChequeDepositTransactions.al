report 51532298 "Cheque Deposit Transactions"
{
    // version CD V1.0

    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayouts/Cheque Deposit Transactions.rdl';

    dataset
    {
        dataitem("Cashier Transactions"; "Cashier Transactions")
        {
            DataItemTableView = WHERE(Type = FILTER("Cheque Deposit" | "Credit Cheque"));
            RequestFilterFields = No, "Account No", Type, Posted, "Transaction Date", "Cheque Date", "Expected Maturity Date";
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

