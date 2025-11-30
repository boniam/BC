report 51532369 "Most Accessed Account"
{
    DefaultLayout = RDLC;
    RDLCLayout = 'ReportLayouts/Most Accessed Account.rdl';

    dataset
    {
        dataitem(Savings; "Savings Accounts")
        {
            // column(EntNo; Savings."Entry No")
            // {
            // }
            // column(AccountNo; Savings."Account No")
            // {
            // }
            // column(AccountName; Savings."Account Name")
            // {
            // }
            column(ProdType; Savings."Product Type")
            {
            }
            // column("Count"; Savings."Occurence Count")
            // {
            // }

            trigger OnAfterGetRecord();
            begin
                //"SNo."+=1;
                //IF "SNo.">RecordCount THEN CurrReport.BREAK;
            end;

            // trigger OnPreDataItem();
            // begin
            //     Savings.SETCURRENTKEY("Occurence Count");
            //     Savings.SETASCENDING("Occurence Count", FALSE);
            // end;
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
                    Visible = false;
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
        //IF (RecordCount=0) THEN RecordCount:=20;
    end;

    var
        RecordCount: Integer;
        "SNo.": Integer;
}

