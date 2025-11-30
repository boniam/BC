#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532058 "Post rent"
{
    ProcessingOnly = true;
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Loans Interest";"Loans Interest")
        {
            DataItemTableView = where(Posted=const(false),"Interest Amount"=filter(>0));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                
                
                if "Loans Interest"."Interest Date"=0D then "Loans Interest"."Interest Date":=CalcDate('>',Today);
                //"Loans Interest"."Interest Date":=CALCDATE('>',"Loans Interest"."Interest Date");
                lineno:=0;
                temp.Get(UserId);
                
                jtemplate:=temp."Bills Template";jbatch:=temp."Bills Batch";
                
                if jtemplate='' then
                  begin
                    Error('No template found');
                  end;
                if jbatch='' then
                  begin
                    Error('No batch found')
                  end;
                   GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name",jtemplate);
                    GenJournalLine.SetRange("Journal Batch Name",jbatch);
                    GenJournalLine.DeleteAll;
                //Customer.RESET;
                //Customer.SETRANGE("No.","Loans Interest"."Account No");
                //IF Customer.FINDFIRST THEN BEGIN
                  LoansInterest1.Reset;
                  LoansInterest1.SetRange(No,"Loans Interest".No);
                  if LoansInterest1.Find('-') then begin
                  repeat
                  DateValue := Today;  // Example date
                //MonthName := FORMAT(DateValue,0,'<Month Text>');
                
                //ERROR('The month name is: %1', MonthName);
                
                 // MESSAGE('success');
                
                   lineno:=lineno+10;
                           GenJournalLine.Init;
                           GenJournalLine."Journal Template Name":=jtemplate;
                           GenJournalLine."Journal Batch Name":=jbatch;
                           GenJournalLine."Line No.":=lineno;
                           GenJournalLine."Posting Date":=LoansInterest1."Interest Date";//TODAY;//"Posting Date";
                           GenJournalLine.Description:='Rent Due '+LoansInterest1."Account No"+' '+Format("Loans Interest"."Interest Date",0,'<Month Text>');//Description;
                           GenJournalLine."Account Type":=LoansInterest1."Account Type";//GenJournalLine."Account Type"::Customer;
                           GenJournalLine."Account No.":=LoansInterest1."Account No";
                           GenJournalLine."Transaction Type":=GenJournalLine."transaction type"::Bills;
                           GenJournalLine.Validate(GenJournalLine."Account No.");
                           GenJournalLine."Document No.":='RENT DUE'+' '+Format("Loans Interest"."Interest Date",0,'<Month Text>');//+FORMAT(TODAY);//"Document No.";
                           //LoansInterest.CALCFIELDS(LoansInterest."Total Interest");
                           GenJournalLine."Shortcut Dimension 1 Code":=LoansInterest1."Shortcut Dimension 1 Code";
                           GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                           GenJournalLine."Shortcut Dimension 2 Code":="Loans Interest"."Shortcut Dimension 2 Code";
                           GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                           GenJournalLine.Amount:=LoansInterest1."Interest Amount";//LoansInterest."Total Interest";//LoansInterest."Interest Amount";
                           GenJournalLine.Validate(GenJournalLine.Amount);
                           GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                           GenJournalLine."Bal. Account No.":=LoansInterest1."Bal. Account No.";
                           GenJournalLine."Loan No":=LoansInterest1."Loan No.";
                           if GenJournalLine.Amount<>0 then
                           GenJournalLine.Insert;
                
                           /*  lineno:=lineno+10;for
                           GenJournalLine.INIT;
                           GenJournalLine."Journal Template Name":=jtemplate;
                           GenJournalLine."Journal Batch Name":=jbatch;
                           GenJournalLine."Line No.":=lineno;
                           GenJournalLine."Posting Date":=LoansInterest1."Interest Date";//TODAY;//"Posting Date";
                           GenJournalLine.Description:='Rent Due'+LoansInterest1."Account No"+' '+FORMAT(TODAY,0,'Month');//;//Description;
                           GenJournalLine."Account Type":=GenJournalLine."Account Type"::"G/L Account";
                           GenJournalLine."Account No.":='300-000-118';
                           GenJournalLine."Transaction Type":=GenJournalLine."Transaction Type"::Bills;
                           GenJournalLine.VALIDATE(GenJournalLine."Account No.");
                           GenJournalLine."Document No.":='RENT DUE'+' '+FORMAT(TODAY,0,'Month');//+FORMAT(TODAY);//"Document No.";
                           //LoansInterest.CALCFIELDS(LoansInterest."Total Interest");
                           GenJournalLine."Shortcut Dimension 1 Code":=LoansInterest1."Shortcut Dimension 1 Code";
                           GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                           GenJournalLine."Shortcut Dimension 2 Code":="Loans Interest"."Shortcut Dimension 2 Code";
                           GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                           GenJournalLine.Amount:=-LoansInterest1."Interest Amount";//LoansInterest."Total Interest";//LoansInterest."Interest Amount";
                           GenJournalLine.VALIDATE(GenJournalLine.Amount);
                           GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::"G/L Account";
                           GenJournalLine."Bal. Account No.":=LoansInterest1."Bal. Account No.";
                           GenJournalLine."Loan No":=LoansInterest1."Loan No.";
                           IF GenJournalLine.Amount<>0 THEN
                           GenJournalLine.INSERT;*/
                           until LoansInterest1.Next=0;
                         // UNTIL Customer.NEXT=0;
                    //PeriodicActivities.PostEntries2(LoansInterest);
                end;
                /* LoansInterest.RESET;
                LoansInterest.SETRANGE(No,'RENT DUE'+FORMAT(TODAY));//"Document No.");
                IF LoansInterest.FIND('-') THEN LoansInterest.DELETEALL;*/
                LoansInterest1.Reset;
                  LoansInterest1.SetRange(No,"Loans Interest".No);
                  if LoansInterest1.Find('-') then LoansInterest1.DeleteAll;//BEGIN
                

            end;

            trigger OnPreDataItem()
            begin
                lineno:=0;
                "Loans Interest".SetFilter("Loans Interest"."Interest Date",'>%1',"Loans Interest"."Interest Date");//,TODAY);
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

    trigger OnPreReport()
    begin
        lineno:=0;
    end;

    var
        InterestHeader: Record "Interest Header";
        PeriodicActivities: Codeunit "Periodic Activities";
        LoansInterest1: Record "Loans Interest";
        GenJournalLine: Record "Gen. Journal Line";
        lineno: Integer;
        temp: Record "Banking User Template";
        jbatch: Code[10];
        jtemplate: Code[10];
        Customer: Record Customer;
        LoansInterest: Record "Loans Interest";
        DateValue: Date;
        MonthName: Text;
}
