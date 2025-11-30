#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532026 "Offset Out Bills"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Offset Out Bills.rdlc';

    dataset
    {
        dataitem(Loans;Loans)
        {
            CalcFields = "Outstanding Bills";
            DataItemTableView = where("Outstanding Balance"=const(0),"Outstanding Interest"=const(0),"Outstanding Bills"=filter(>0));
            RequestFilterFields = "Loan No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if ProdF.Get(Loans."Loan Product Type") then
                
                LineNo:=LineNo+10000;
                POSTJOURNAL.PostJournal(Jtemplate,JBatch,LineNo,Optionsaccounts::Credit,'OFFSETBILLS','Bill Offset '+Loans."Loan No.",-Loans."Outstanding Bills"
                        ,Loans."Loan Account",Today,Optionsaccounts::"G/L Account",'',''
                        ,Loans."Global Dimension 1 Code"/*FORMAT(Loans.Source)*/,Loans."Global Dimension 2 Code"
                        ,Optiontransactiontypes::Bills,Loans."Loan No.",'','',0,'',0);
                
                LineNo:=LineNo+10000;
                POSTJOURNAL.PostJournal(Jtemplate,JBatch,LineNo,Optionsaccounts::"G/L Account",'OFFSETBILLS','Bill Offset '+Loans."Loan No.",Loans."Outstanding Bills"
                        ,ProdF."Bill Account Paid",Today,Optionsaccounts::"G/L Account",'',''
                        ,Loans."Global Dimension 1 Code"/*FORMAT(Loans.Source)*/,Loans."Global Dimension 2 Code"
                        ,Optiontransactiontypes::" ",'','','',0,'',0);
                // complete posting
                POSTJOURNAL.LinesCompletePosting(Jtemplate,JBatch);

            end;

            trigger OnPostDataItem()
            begin
                // complete posting
                Message('Done Posting')
            end;

            trigger OnPreDataItem()
            begin
                //start posting
                Temp.Get(UserId);
                Jtemplate:=Temp."Loans Template";JBatch:=Temp."Loans Batch";
                if Jtemplate='' then
                  begin
                    Error('Ensure the Loans Template is set up in Banking User Setup');
                  end;
                if JBatch='' then
                  begin
                    Error('Ensure the Loans Batch is set up in Banking User Setup')
                  end;

                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name",Jtemplate);
                GenJournalLine.SetRange("Journal Batch Name",JBatch);
                GenJournalLine.DeleteAll;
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
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        POSTJOURNAL: Codeunit "Journal Posting";
        OptionTransactionTypes: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        OptionsAccounts: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        ProdF: Record "Product Factory";
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        JBatch: Code[20];
}
