#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532321 "Generate Loan Penalties"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Loans;Loans)
        {
            CalcFields = "Outstanding Balance","Outstanding Bills","Outstanding Interest";
            DataItemTableView = where("Outstanding Balance"=filter(>0),"Disbursement Date"=filter(<>''));
            RequestFilterFields = "Loan No.","Member No.","Loan Product Type","Outstanding Balance","Outstanding Bills","Outstanding Interest","Disbursement Date","Employer Code";
            column(ReportForNavId_4645; 4645)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if LoanType.Get(Loans."Loan Product Type") then
                  begin
                if LoanType."Compute Interest Due on Postin"=LoanType."compute interest due on postin"::"Full Period Interest" then
                  begin
                        if CalcDate(LoanType."Grace Period - Interest",Loans."Disbursement Date")<Today then
                      begin

                       CreditLedgerEntry.Reset;
                        CreditLedgerEntry.SetRange("Loan No",Loans."Loan No.");
                        CreditLedgerEntry.SetRange("Transaction Type",CreditLedgerEntry."transaction type"::"Interest Due");
                        CreditLedgerEntry.SetRange(Reversed,false);
                        CreditLedgerEntry.SetFilter(Amount,'>%1',0);
                        if CreditLedgerEntry.FindLast then
                          begin
                            if CalcDate(LoanType."Grace Period - Interest",CreditLedgerEntry."Posting Date") <=Today then
                              begin

                              DocNo:= Format(Today,0,'<Month Text>') +' - '+ Format(Date2dmy(Today,3));
                              Description:=CopyStr(('Loan Penalty -'+Format(Today,0,'<Month Text>') +' - '+ Format(Date2dmy(Today,3))),1,50);

                              CurrDate:=Today;
                              Loans.CalcFields(Loans."Outstanding Balance",Loans."Outstanding Bills",Loans."Outstanding Interest");

                              Principle:=0;
                              IntCharged:=0;
                              MonthDays:=0;
                              LoanAmount:=Loans."Approved Amount";
                              Loans.CalcFields(Loans."Outstanding Balance");

                              IntCharged:=ROUND(Loans."Outstanding Balance"*((LoanType."Interest Rate (Min.)"*3)/1200),0.01,'>');
                              //MESSAGE(FORMAT(IntCharged));
                              if IntCharged>0 then
                                begin
                                  //MESSAGE('ksksk %1',(CALCDATE(LoanType."Grace Period - Interest",Loans."Disbursement Date")));
                                  Temp.Get(UserId);
                //                Jtemplate:=Temp."Bills Template";JBatch:=Temp."Bills Batch";
                //                IF Jtemplate='' THEN
                //                  BEGIN
                //                    ERROR('Make sure that the banking bills template is set');
                //                  END;
                //                IF JBatch='' THEN
                //                  BEGIN
                //                    ERROR('Make sure that the banking bills batch is set')
                //                  END;
                //
                //              GenJournalLine.RESET;
                //              GenJournalLine.SETRANGE("Journal Template Name",Jtemplate);
                //              GenJournalLine.SETRANGE("Journal Batch Name",JBatch);
                //              GenJournalLine.DELETEALL;

                                     LineNo:=LineNo+10000;
                                     GenJournalLine.Init;
                                     GenJournalLine."Journal Template Name":=Jtemplate;
                                     GenJournalLine."Journal Batch Name":=JBatch;
                                     GenJournalLine."Line No.":=LineNo;
                                     GenJournalLine."Posting Date":=Today;
                                     GenJournalLine.Description:=Description;
                                     GenJournalLine."Account Type":=GenJournalLine."account type"::Credit;
                                     GenJournalLine."Account No.":=Loans."Loan Account";
                                     GenJournalLine."Transaction Type":=GenJournalLine."transaction type"::"Interest Due";
                                     GenJournalLine.Validate(GenJournalLine."Account No.");
                                     GenJournalLine."Document No.":=DocNo;
                                     GenJournalLine."Shortcut Dimension 1 Code":=Loans."Global Dimension 1 Code";
                                     GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                     GenJournalLine."Shortcut Dimension 2 Code":=Loans."Global Dimension 2 Code";
                                     GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                     GenJournalLine.Amount:=IntCharged;//LoansInterest."Total Interest";//LoansInterest."Interest Amount";
                                     GenJournalLine.Validate(GenJournalLine.Amount);
                                     GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                                     GenJournalLine."Bal. Account No.":=LoanType."Loan Interest Account [G/L]";
                                     GenJournalLine."Loan No":=Loans."Loan No.";
                                     if GenJournalLine.Amount<>0 then
                                     GenJournalLine.Insert;
                                end;
                              end;
                              end;
                      end;
                end;
                end;
            end;

            trigger OnPostDataItem()
            begin
                                     //Post New
                          GenJournalLine.Reset;
                          GenJournalLine.SetRange("Journal Template Name",Jtemplate);
                          GenJournalLine.SetRange("Journal Batch Name",JBatch);
                          if GenJournalLine.Find('-') then begin
                          Codeunit.Run(Codeunit::"Gen. Jnl.-Post New",GenJournalLine);
                          end;

                Message('Process Complete to %1, %2',Jtemplate,JBatch);
            end;

            trigger OnPreDataItem()
            begin
                      Temp.Get(UserId);
                      Jtemplate:=Temp."Bills Template";JBatch:=Temp."Bills Batch";
                                if Jtemplate='' then
                                  begin
                                    Error('Make sure that the banking bills template is set');
                                  end;
                                if JBatch='' then
                                  begin
                                    Error('Make sure that the banking bills batch is set')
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
        LoanType: Record "Product Factory";
        Gnljnline: Record "Gen. Journal Line";
        LineNo: Integer;
        DocNo: Code[20];
        PDate: Date;
        LoansCaptionLbl: label 'Loans';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        VarienceCaptionLbl: label 'Varience';
        "Document No.": Code[20];
        RecBuffer: Record "Interest Header";
        RecBuffLines: Record "Loans Interest";
        LoanAmount: Decimal;
        CustMember: Record "Credit Accounts";
        Text001: label 'Document No. Must be equal to No.';
        CurrDate: Date;
        FirstMonthDate: Date;
        CurrMonth: Date;
        MidDate: Date;
        EndDate: Date;
        LastMonthDate: Date;
        FirstDay: Date;
        FirstDate: Date;
        RecBuffers: Record "Interest Header";
        LoansInterest: Record "Loans Interest";
        IntCharged: Decimal;
        Principle: Decimal;
        SuspendedInterestAccounts: Record "Suspended Interest Accounts";
        MonthDays: Integer;
        InterestDuePeriod: Record "Interest Due Period";
        Description: Text;
        CreditLedgerEntry: Record "Credit Ledger Entry";
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        JBatch: Code[20];
        GenJournalLine: Record "Gen. Journal Line";
}
