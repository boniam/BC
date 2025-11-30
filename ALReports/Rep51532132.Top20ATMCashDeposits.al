report 51532132 "Top 20 ATM Cash Deposits"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayouts/Top 20 ATM Cash Deposits.rdl';

    dataset
    {
        dataitem("ATM Transactions"; "ATM Transactions")
        {
            DataItemTableView = WHERE(Source = CONST(ATM));
            column(EntNo; "SNo.")
            {
            }
            column(DateTimee; "ATM Transactions"."Transaction Date")
            {
            }
            column(AccNo; "ATM Transactions"."Account No")
            {
            }
            column(AtAmount; "ATM Transactions".Amount)
            {
            }
            column(AtmNo; "ATM Transactions"."Account No")
            {
            }
            column(AtmLocation; "ATM Transactions"."Withdrawal Location")
            {
            }

            trigger OnAfterGetRecord();
            begin
                "SNo." += 1;
                IF "SNo." > RecordCount THEN CurrReport.BREAK;
            end;

            trigger OnPreDataItem();
            begin
                CLEAR("SNo.");
                "ATM Transactions".SETCURRENTKEY(Amount);
                "ATM Transactions".SETASCENDING(Amount, FALSE);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Records to Display"; RecordCount)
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

    trigger OnPreReport();
    begin
        IF (RecordCount = 0) THEN RecordCount := 20;
    end;

    var
        "SNo.": Integer;
        RecordCount: Integer;
}

