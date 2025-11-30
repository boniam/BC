#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532027 "Change Dimensions Wrongly"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Change Dimensions Wrongly.rdlc';

    dataset
    {
        dataitem("G/LEntry"; "G/L Entry")
        {
            // DataItemTableView = where("External Document No."=const('LN0012'),"Posting Date"=filter(08;
            RequestFilterFields = "Source No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Loans.Reset;
                Loans.SetRange("Loan Account", "G/LEntry"."Source No.");
                Loans.SetRange("Global Dimension 1 Code", 'CIAGIINI');
                Loans.SetFilter("Outstanding Balance", '>0');
                if Loans.Find('-') then begin
                    "G/LEntry"."Global Dimension 1 Code" := 'CIAGIINI';
                    "G/LEntry".Modify;
                end;
            end;
        }
        dataitem(BankAccountLedgerEntry; "Bank Account Ledger Entry")
        {
            DataItemTableView = where("Bank Account No." = const('TELL0016'), "External Document No." = const('LN0012'));
            RequestFilterFields = "Document No.";
            column(ReportForNavId_2; 2)
            {
            }

            trigger OnAfterGetRecord()
            begin
                tempStr := ConvertStr(BankAccountLedgerEntry.Description, ':', ',');
                tempStringExt := SelectStr(2, tempStr);
                tempStringExt := DelChr(tempStringExt, '=', ' ');

                Loans.Reset;
                Loans.SetRange(Loans."Loan No.", tempStringExt);
                Loans.SetRange(Loans."Global Dimension 1 Code", 'CIAGIINI');
                if Loans.Find('-') then begin
                    //BankAccountLedgerEntry."Global Dimension 1 Code":= 'CIAGIINI';
                    //BankAccountLedgerEntry.MODIFY;
                end;
            end;
        }
        dataitem(CreditLedgerEntry; "Credit Ledger Entry")
        {
            //TODO DataItemTableView = where("External Document No."=const('LN0012'),"Posting Date"=filter(08;
            column(ReportForNavId_3; 3)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Loans.Reset;
                Loans.SetRange(Loans."Loan No.", CreditLedgerEntry."Loan No");
                Loans.SetRange(Loans."Global Dimension 1 Code", 'CIAGIINI');
                if Loans.Find('-') then begin
                    CreditLedgerEntry."Global Dimension 1 Code" := 'CIAGIINI';
                    CreditLedgerEntry.Modify;
                end;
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
        Loans: Record Loans;
        tempStr: Text;
        tempStringExt: Text;
}

