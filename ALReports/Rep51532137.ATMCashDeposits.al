report 51532137 "ATM Cash Deposits"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayouts/ATM Cash Deposits.rdl';

    dataset
    {
        dataitem("ATM Transactions"; "ATM Transactions")
        {
            DataItemTableView = WHERE(Source = CONST(ATM),
                                      Amount = FILTER(< 0),
                                      Reversed = CONST(false));
            column(EntryNo; "ATM Transactions"."Entry No")
            {
            }
            column(Pdate; "ATM Transactions"."Posting Date")
            {
            }
            column(AccountNo; "ATM Transactions"."Account No")
            {
            }
            column(AccountName; AccountName)
            {
            }
            column(Amount; "ATM Transactions".Amount)
            {
            }
            column(ATMCardNo; "ATM Transactions"."ATM Card No")
            {
            }
            column(CardName; CardName)
            {
            }

            trigger OnAfterGetRecord();
            begin
                AccountName := '';

                Account.RESET;
                Account.SETRANGE(Account."No.", "Account No");
                IF Account.FIND('-') THEN BEGIN
                    AccountName := Account.Name;
                END //ELSE
                //CurrReport.SKIP;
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
        Account: Record "Savings Accounts";
        AccountName: Text[80];
        CardName: Text[80];
        ATMLinking: Record "ATM Linking Applications";
}

