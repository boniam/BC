#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532016 "Correct Interest Posted"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Correct Interest Posted.rdlc';

    dataset
    {
        dataitem("Journal Two";"Loans Interest")
        {
            RequestFilterFields = No,"Loan No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if "Journal Two".GetFilter("Journal Two".No)='' then Error('Specify No Filter');
                InterestHeader.Reset;
                InterestHeader.SetRange("No.","Journal Two".No);
                if InterestHeader.Find('-') then begin
                 if loantype.Get("Journal Two"."Loan Product type") then begin
                   if loantype."Loan Receivable Account[G/L]"<>"Journal Two"."Bal. Account No." then begin
                 LineNos+=1;
                 Journal.Init;
                 Journal."Journal Template Name":='GENERAL';
                 Journal."Journal Batch Name":='DEFAULT';
                 Journal."Line No.":=LineNos;
                 Journal."Account Type":=Journal."account type"::"G/L Account";
                 Journal."Account No.":="Journal Two"."Bal. Account No.";
                 Journal.Validate(Journal."Account No.");
                 Journal."Posting Date":=InterestHeader."Posting Date";
                   Journal."Document No.":='Corr-'+InterestHeader."Document No.";
                 Journal.Amount:="Journal Two"."Interest Bill";
                 Journal.Validate(Journal.Amount);
                 Journal.Description:=InterestHeader.Description+'-Corrections';
                 Journal."Shortcut Dimension 1 Code":="Journal Two"."Shortcut Dimension 1 Code";
                 Journal."Shortcut Dimension 2 Code":="Journal Two"."Shortcut Dimension 2 Code";
                 Journal.Validate(Journal."Shortcut Dimension 1 Code");
                 Journal.Validate(Journal."Shortcut Dimension 2 Code");
                 Journal."Bal. Account Type":=Journal."bal. account type"::"G/L Account";
                 Journal."Bal. Account No.":=loantype."Loan Receivable Account[G/L]";
                 //Journal."yes/no":="Journal Two"."yes/no";
                 if Journal.Amount<>0 then
                 Journal.Insert;

                 end;
                 end;
                 end;
            end;

            trigger OnPostDataItem()
            begin
                Message('Journal Entries Generated.');
            end;

            trigger OnPreDataItem()
            begin
                 Journal.Reset;
                 Journal.SetRange("Journal Template Name",'General');
                 Journal.SetRange("Journal Batch Name",'Default');
                 Journal.DeleteAll;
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
        Journal: Record "Gen. Journal Line";
        Mem: Record Members;
        LOANSAPP: Record Loans;
        loantype: Record "Product Factory";
        InterestHeader: Record "Interest Header";
        LineNos: Integer;
}
