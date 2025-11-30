report 51532100 "Accounts Trans Exceeding Thres"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayouts/Accounts Trans Exceeding Thres.rdl';

    dataset
    {
        dataitem("Savings Ledger Entry"; "Savings Ledger Entry")
        {
            RequestFilterFields = Amount, "Posting Date";
            column(EntryNo; "Savings Ledger Entry"."Entry No.")
            {
            }
            column(AccountNo; "Savings Ledger Entry"."Customer No.")
            {
            }
            column(Pdate; "Savings Ledger Entry"."Posting Date")
            {
            }
            column(DocNo; "Savings Ledger Entry"."Document No.")
            {
            }
            column(Amount; "Savings Ledger Entry".Amount)
            {
            }
            column(UserID; "Savings Ledger Entry"."User ID")
            {
            }
            column(Reversed; "Savings Ledger Entry".Reversed)
            {
            }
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
}

