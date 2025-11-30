#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532035 "Account Maintenance Fee"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Account Maintenance Fee.rdlc';

    dataset
    {
        dataitem("Savings Accounts";"Savings Accounts")
        {
            DataItemTableView = where("Product Type"=filter(<>'NWD'|'OLSAV'|'SC'));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if ("Savings Accounts"."Product Type" ='AGENCY') or ("Savings Accounts"."Product Type" ='FD') or("Savings Accounts"."Product Type" ='FP')
                  or("Savings Accounts"."Product Type" ='FPE') or("Savings Accounts"."Product Type" ='RFEE')or ("Savings Accounts"."Product Type" ='SC')
                  or ("Savings Accounts"."Product Type" ='NWD')or ("Savings Accounts"."Product Type" ='OLDSAV') then CurrReport.Skip;

                GeneralSetUp.Get();
                "Savings Accounts".CalcFields("Savings Accounts".Balance);
                 ProductFactory.Get("Savings Accounts"."Product Type");
                MinBal:=ProductFactory."Minimum Balance"+GeneralSetUp."Maintenance Fee Amt";
                if "Savings Accounts".Balance<MinBal then CurrReport.Skip;

                //Credit
                GenJournalLine.Init;

                GenJournalLine."Line No.":=GenJournalLine."Line No."+1000;
                GenJournalLine."Journal Batch Name":=JBatch;
                GenJournalLine."Journal Template Name":=Jtemplate;
                GenJournalLine."Posting Date":=Today;
                GenJournalLine."Document No.":='MaintenanceFee';
                GenJournalLine."Transaction Type":=GenJournalLine."transaction type"::" ";
                GenJournalLine.Amount:=(GeneralSetUp."Maintenance Fee Amt");
                GenJournalLine.Description:='Account Maintenance Fee';
                GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
                GenJournalLine."Account No.":="Savings Accounts"."No.";
                GenJournalLine.Validate("Account No.","Savings Accounts"."No.");
                GenJournalLine."Shortcut Dimension 1 Code":="Savings Accounts"."Global Dimension 1 Code";
                GenJournalLine.Validate("Shortcut Dimension 1 Code");
                GenJournalLine."Shortcut Dimension 2 Code":="Savings Accounts"."Global Dimension 2 Code";
                GenJournalLine.Validate("Shortcut Dimension 2 Code");
                if GenJournalLine.Amount<>0 then
                  GenJournalLine.Insert;
                //Debit
                GenJournalLine.Init;
                GenJournalLine."Line No.":=GenJournalLine."Line No."+1000;
                GenJournalLine."Journal Batch Name":=JBatch;
                GenJournalLine."Journal Template Name":=Jtemplate;
                GenJournalLine."Posting Date":=Today;
                GenJournalLine."Document No.":='MaintenanceFee';
                GenJournalLine."Transaction Type":=GenJournalLine."transaction type"::" ";
                GenJournalLine.Amount:=(GeneralSetUp."Maintenance Fee Amt"*-1);
                GenJournalLine.Description:='Posting Maintenance Fee';
                GenJournalLine."Account Type":=GenJournalLine."account type"::"G/L Account";
                GenJournalLine."Account No.":=GeneralSetUp."Maintenance Fee G/L";
                GenJournalLine.Validate("Account No.",GeneralSetUp."Maintenance Fee G/L");
                GenJournalLine."Shortcut Dimension 1 Code":="Savings Accounts"."Global Dimension 1 Code";
                GenJournalLine.Validate("Shortcut Dimension 1 Code");
                GenJournalLine."Shortcut Dimension 2 Code":="Savings Accounts"."Global Dimension 2 Code";
                GenJournalLine.Validate("Shortcut Dimension 2 Code");
                if GenJournalLine.Amount<>0 then
                  GenJournalLine.Insert;
            end;

            trigger OnPostDataItem()
            begin
                 GenJournalLine.Reset;
                 GenJournalLine.SetRange("Journal Template Name",Jtemplate);
                 GenJournalLine.SetRange("Journal Batch Name",JBatch);
                 if GenJournalLine.Find('-') then begin
                 Codeunit.Run(Codeunit::"Gen. Jnl.-Post New",GenJournalLine);
                 end;
            end;

            trigger OnPreDataItem()
            begin
                if ("Savings Accounts"."Product Type" ='AGENCY') or ("Savings Accounts"."Product Type" ='FD') or("Savings Accounts"."Product Type" ='FP')
                  or("Savings Accounts"."Product Type" ='FPE') then CurrReport.Skip;
                //"Savings Accounts".SETFILTER("Product Type",'<>%1','<>%2','<>%3','NWD','OLSAV','SC');
                Temp.Get(UserId);
                Jtemplate:=Temp."Transfer Journal Template";JBatch:=Temp."Transfer Journal Batch";
                GenJournalLine.Reset;
                GenJournalLine.SetRange(GenJournalLine."Journal Template Name",Jtemplate);
                GenJournalLine.SetRange(GenJournalLine."Journal Batch Name",JBatch);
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
        GeneralSetUp: Record "General Set-Up";
        Temp: Record "Banking User Template";
        Jtemplate: Code[10];
        JBatch: Code[10];
        MinBal: Decimal;
        ProductFactory: Record "Product Factory";
}
