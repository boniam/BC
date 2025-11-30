#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532049 "M-Lainisha Auto-Penalty"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(Loans;Loans)
        {
            DataItemTableView = where("Loan Product Type"=filter('L17'),Posted=filter(true),"Outstanding Balance"=filter(>0));
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                PenaltyAmount:=0;
                Dim1:='';
                dim2:='';

                Members.Reset;
                Members.SetRange("No.",Loans."Member No.");
                if Members.Find('-') then begin
                    Dim1:=Members."Global Dimension 1 Code";
                    dim2:=Members."Global Dimension 2 Code";
                end;

                if Loans."Expected Date of Completion" = 0D then begin
                completionDate:= CalcDate(Format(Loans.Installments)+'M',Loans."Disbursement Date");
                end else
                completionDate:= Loans."Expected Date of Completion";
                //ERROR('End Date %1',completionDate);
                if Loans."Next Penalty Calc Date"=0D then begin
                Loans."Next Penalty Calc Date":=CalcDate('1M',Loans."Disbursement Date");
                              Loans.Modify;
                              end;
                if Loans."Loan Product Type" = 'L17' then begin
                    Loans.CalcFields("Outstanding Balance","Outstanding Interest");
                   if Date2dmy(Loans."Next Penalty Calc Date",1)=Date2dmy(Today,1)then begin  //UNCOMMENT ON JOB QUE AFTER RUN MANUALLY
                   // IF completionDate <= TODAY THEN BEGIN
                    //  IF {Loans."Next Penalty Calc Date"=0D) OR} (Loans."Outstanding Interest"=0) AND
                   //IF (Loans."Next Penalty Calc Date"<=TODAY) THEN BEGIN//COMMENT ON JOB QUE AFTER RUN MANUALLY
                          if ProdFact.Get(Loans."Loan Product Type") then begin

                              GenJournalLine.Reset;
                              GenJournalLine.SetRange("Journal Template Name",Jtemplate);
                              GenJournalLine.SetRange("Journal Batch Name",JBatch);
                              GenJournalLine.DeleteAll;

                              PenaltyAmount:=(8.5/100)*Loans."Outstanding Balance";

                                   LineNo:=LineNo+10000;
                                   GenJournalLine.Init;
                                   GenJournalLine."Journal Template Name":=Jtemplate;
                                   GenJournalLine."Journal Batch Name":=JBatch;
                                   GenJournalLine."Line No.":=LineNo;
                                   GenJournalLine."Posting Date":=Today;
                                   GenJournalLine.Description:='Rollover Fee Charged on '+Format(Today);
                                   GenJournalLine."Account Type":=GenJournalLine."account type"::Credit;
                                   GenJournalLine."Account No.":=Loans."Loan Account";
                                   GenJournalLine."Transaction Type":=GenJournalLine."transaction type"::"Interest Due";
                                   GenJournalLine.Validate(GenJournalLine."Account No.");
                                   GenJournalLine."Document No.":='Rollover Fee-'+Format(Loans."Loan No.",7);
                                   GenJournalLine."Shortcut Dimension 1 Code":=Dim1;
                                   GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                   GenJournalLine."Shortcut Dimension 2 Code":=dim2;
                                   GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                   GenJournalLine.Amount:=PenaltyAmount;
                                   GenJournalLine.Validate(GenJournalLine.Amount);
                                   GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                                   GenJournalLine."Bal. Account No.":=ProdFact."Loan Receivable Account[G/L]";
                                   GenJournalLine."Loan No":=Loans."Loan No.";
                                   if GenJournalLine.Amount<>0 then
                                   GenJournalLine.Insert;


                                   //Post New
                                  GenJournalLine.Reset;
                                  GenJournalLine.SetRange("Journal Template Name",Jtemplate);
                                  GenJournalLine.SetRange("Journal Batch Name",JBatch);
                                  if GenJournalLine.Find('-') then begin
                                  Codeunit.Run(Codeunit::"Gen. Jnl.-Post New",GenJournalLine);
                                  end;
                              Loans."Next Penalty Calc Date":=CalcDate('1M',Loans."Next Penalty Calc Date");
                              Loans.Modify;
                          end;
                        end;
                 //    END;
                 end;

                if Loans."Loan Product Type" = 'L10000' then begin
                Loans.CalcFields("Outstanding Balance");
                if completionDate < Today then begin
                  if (Loans."Next Penalty Calc Date"=0D) or (Loans."Next Penalty Calc Date"<=Today) then begin
                      if ProdFact.Get(Loans."Loan Product Type") then begin

                          GenJournalLine.Reset;
                          GenJournalLine.SetRange("Journal Template Name",Jtemplate);
                          GenJournalLine.SetRange("Journal Batch Name",JBatch);
                          GenJournalLine.DeleteAll;

                          PenaltyAmount:=(10/100)*Loans."Outstanding Balance";

                               LineNo:=LineNo+10000;
                               GenJournalLine.Init;
                               GenJournalLine."Journal Template Name":=Jtemplate;
                               GenJournalLine."Journal Batch Name":=JBatch;
                               GenJournalLine."Line No.":=LineNo;
                               GenJournalLine."Posting Date":=Today;
                               GenJournalLine.Description:='Penalty Charged on '+Format(Today);
                               GenJournalLine."Account Type":=GenJournalLine."account type"::Credit;
                               GenJournalLine."Account No.":=Loans."Loan Account";
                               GenJournalLine."Transaction Type":=GenJournalLine."transaction type"::"Interest Due";
                               GenJournalLine.Validate(GenJournalLine."Account No.");
                               GenJournalLine."Document No.":='Interest-'+Loans."Loan No.";
                               GenJournalLine."Shortcut Dimension 1 Code":=Dim1;
                               GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                               GenJournalLine."Shortcut Dimension 2 Code":=dim2;
                               GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                               GenJournalLine.Amount:=PenaltyAmount;
                               GenJournalLine.Validate(GenJournalLine.Amount);
                               GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
                               GenJournalLine."Bal. Account No.":=ProdFact."Loan Receivable Account[G/L]";
                               GenJournalLine."Loan No":=Loans."Loan No.";
                               if GenJournalLine.Amount<>0 then
                               GenJournalLine.Insert;


                               //Post New
                              GenJournalLine.Reset;
                              GenJournalLine.SetRange("Journal Template Name",Jtemplate);
                              GenJournalLine.SetRange("Journal Batch Name",JBatch);
                              if GenJournalLine.Find('-') then begin
                              Codeunit.Run(Codeunit::"Gen. Jnl.-Post New",GenJournalLine);
                              end;
                          Loans."Next Penalty Calc Date":=CalcDate('1M',Loans."Next Penalty Calc Date");
                          Loans.Modify;
                      end;
                    end;
                 end;

                end
            end;

            trigger OnPostDataItem()
            begin
                Message('DONE!!!');
            end;

            trigger OnPreDataItem()
            begin
                Temp.Get(UserId);
                
                /*Jtemplate:=Temp."Bills Template";JBatch:=Temp."Bills Batch";
                
                IF Jtemplate='' THEN
                  BEGIN
                    ERROR(NoTemplateErr);
                  END;
                IF JBatch='' THEN
                  BEGIN
                    ERROR(NoBatchErr)
                  END;*/
                
                Jtemplate:='GENERAL';
                JBatch:='DEFAULT';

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
        ProdFact: Record "Product Factory";
        GenBatches: Record "Gen. Journal Batch";
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        JBatch: Code[10];
        Jtemplate: Code[10];
        Temp: Record "Banking User Template";
        NoTemplateErr: label 'Ensure the Loans Template is set up in Cash Office Setup';
        NoBatchErr: label 'Ensure the Loans Batch is set up in the Cash Office Setup';
        GenJournalLine: Record "Gen. Journal Line";
        PenaltyAmount: Decimal;
        LineNo: Integer;
        Dim1: Code[20];
        dim2: Code[20];
        Members: Record Members;
        completionDate: Date;
}
