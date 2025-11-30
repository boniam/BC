#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532051 "Calculate savings Interest"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Savings Accounts";"Savings Accounts")
        {
            CalcFields = Balance,"Balance (LCY)","Net Change","Net Change (LCY)";
            DataItemTableView = where("Product Type"=filter('LENGO'|'JD'),Balance=filter(>1.000));
            RequestFilterFields = "No.";
            RequestFilterHeading = 'Account';
            column(ReportForNavId_1102755000; 1102755000)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //ERROR('stop');
                //SETRANGE("FD Maturity Date",TODAY);
                if CalcDate('CM',Today)= Today then begin
                //IF "Savings Accounts"."FD Maturity Date"=TODAY THEN BEGIN
                GenSetup.Get;
                ProductFactory.Get("Savings Accounts"."Product Type");
                ProductFactory.TestField("Interest Payable Account");
                ProductFactory.TestField("Withholding Tax Account");
                case "Savings Accounts"."FD Maturity Instructions" of
                //  "Savings Accounts"."FD Maturity Instructions"::" ":
                //    EXIT;
                  "Savings Accounts"."fd maturity instructions"::" ":
                  begin
                    LiquidateInterest();
                    WithholdingTax();
                  //  LiquidatePrinciple();
                    TransferPrincipleToFixedDeposit();
                    "Savings Accounts"."Fixed Deposit Status" := "Savings Accounts"."fixed deposit status"::Active;
                    "Savings Accounts".Modify;
                  end;
                  "Savings Accounts"."fd maturity instructions"::"Renew Principal":
                  begin
                    LiquidateInterest();
                    WithholdingTax();
                    "Savings Accounts"."Fixed Deposit Status" := "Savings Accounts"."fixed deposit status"::Active;
                    "Savings Accounts".Modify;
                  end;
                  "Savings Accounts"."fd maturity instructions"::"Transfer all to Savings":
                  begin
                    LiquidateInterest();
                    WithholdingTax();
                   // LiquidatePrinciple();
                    "Savings Accounts"."Fixed Deposit Status" := "Savings Accounts"."fixed deposit status"::Matured;
                    "Savings Accounts".Modify;
                  end;
                end; //JournalPosting.CompletePosting(JournalTemplate,JournalBatch);// JournalPosting.CompletePosting(Jtemplate,JBatch);
                //END;
                // IF AccruedInt<>0 THEN BEGIN
                // JournalPosting.CompletePosting(JournalTemplate,JournalBatch);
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

    trigger OnPostReport()
    begin

        JournalTemplate := 'GENERAL';
        JournalBatch := 'DEFAULT';
        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name",JournalTemplate);
        GenJournalLine.SetRange("Journal Batch Name",JournalBatch);
        if GenJournalLine.Find('-') then begin
          repeat
          Codeunit.Run(Codeunit::"Gen. Jnl.-Post New",GenJournalLine);
        //JournalPosting.CompletePosting(JournalTemplate,JournalBatch);
        until GenJournalLine.Next=0;
          end;
        Message('Completed successfully');
    end;

    trigger OnPreReport()
    begin
        JournalTemplate := 'GENERAL';
        JournalBatch := 'DEFAULT';

        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name",JournalTemplate);
        GenJournalLine.SetRange("Journal Batch Name",JournalBatch);
        GenJournalLine.DeleteAll;

        DocNo := 'INT_EARNED';
        PostingDate := Today;
        //new now
    end;

    var
        GenJournalLine: Record "Gen. Journal Line";
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        ProductFactory: Record "Product Factory";
        LineNo: Integer;
        GenSetup: Record "General Set-Up";
        PostingDate: Date;
        DocNo: Code[20];
        JournalTemplate: Text;
        JournalBatch: Text;
        JournalPosting: Codeunit "Journal Posting";

    local procedure AccruedInt(): Decimal
    var
        FDInterestCalculationRules: Record "FD Interest Calculation Rules";
    begin
        // IF "Savings Accounts"."Neg. Interest Rate" <> 0 THEN
        //  EXIT(
        //  "Savings Accounts"."Net Change (LCY)" * "Savings Accounts"."Neg. Interest Rate"/100 * 1/12);
        //
        // FDInterestCalculationRules.RESET;
        // FDInterestCalculationRules.SETRANGE(FDInterestCalculationRules.Code,"Savings Accounts"."Fixed Deposit Type");
        // FDInterestCalculationRules.SETFILTER(FDInterestCalculationRules."Minimum Amount",'<=%1',"Savings Accounts"."Net Change (LCY)");
        // FDInterestCalculationRules.SETFILTER(FDInterestCalculationRules."Maximum Amount",'>=%1',"Savings Accounts"."Net Change (LCY)");
        // FDInterestCalculationRules.FINDSET;
        //  EXIT(
        //  "Savings Accounts"."Net Change (LCY)" * FDInterestCalculationRules."Interest Rate"/100 * 1/12);
          if ProductFactory.Get("Savings Accounts"."Product Type") then exit("Savings Accounts".Balance*ProductFactory."Interest Rate (Min.)"/100*1/12);
    end;

    local procedure IntLineNo(): Integer
    begin
        LineNo:=LineNo+10000;
        exit(LineNo);
    end;

    local procedure LiquidateInterest()
    begin

        GenJournalLine.Init;
        GenJournalLine."Journal Template Name":=JournalTemplate;
        GenJournalLine."Line No.":=IntLineNo;
        GenJournalLine."Journal Batch Name":=JournalBatch;
        GenJournalLine."Document No.":=DocNo;
        GenJournalLine."External Document No.":="Savings Accounts"."No.";
        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
        GenJournalLine."Account No.":="Savings Accounts"."No.";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=Today;
        GenJournalLine.Description:="Savings Accounts"."Product Type"+' Interest-'+"Savings Accounts"."No.";
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=-(AccruedInt);
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":=ProductFactory."Interest Payable Account";
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine.Amount<>0 then
        GenJournalLine.Insert;
    end;

    local procedure WithholdingTax()
    begin
        GenJournalLine.Init;
        GenJournalLine."Journal Template Name":=JournalTemplate;
        GenJournalLine."Line No.":=IntLineNo;
        GenJournalLine."Journal Batch Name":=JournalBatch;
        GenJournalLine."Document No.":=DocNo;
        GenJournalLine."External Document No.":="Savings Accounts"."No.";
        GenJournalLine."Account Type":=GenJournalLine."account type"::Savings;
        GenJournalLine."Account No.":="Savings Accounts"."No.";
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=Today;
        GenJournalLine.Description:='W/Tax on '+"Savings Accounts"."Product Type"+' Int-'+"Savings Accounts"."No.";
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Amount:=AccruedInt * 15/100;//AccruedInt * ProductFactory."WithHolding Tax"/100;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Bal. Account Type":=GenJournalLine."bal. account type"::"G/L Account";
        GenJournalLine."Bal. Account No.":=ProductFactory."Withholding Tax Account";
        GenJournalLine."Shortcut Dimension 1 Code":="Savings Accounts"."Global Dimension 1 Code";
        GenJournalLine."Shortcut Dimension 2 Code":="Savings Accounts"."Global Dimension 2 Code";
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        if GenJournalLine.Amount<>0 then
        GenJournalLine.Insert;
    end;

    local procedure LiquidatePrinciple()
    begin
        /*GenJournalLine.INIT;
        GenJournalLine."Journal Template Name":=JournalTemplate;
        GenJournalLine."Line No.":=IntLineNo;
        GenJournalLine."Journal Batch Name":=JournalBatch;
        GenJournalLine."Document No.":=DocNo;
        GenJournalLine."External Document No.":="Savings Accounts"."No.";
        GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
        GenJournalLine."Account No.":="Savings Accounts"."No.";
        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=TODAY;
        GenJournalLine.Description:='Lengo Principal-'+"Savings Accounts"."No.";
        GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
        GenJournalLine.Amount:= "Savings Accounts"."Net Change (LCY)";
        GenJournalLine.VALIDATE(GenJournalLine.Amount);
        GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::Savings;
        GenJournalLine."Bal. Account No.":="Savings Accounts"."No.";
        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
        IF GenJournalLine.Amount<>0 THEN
        GenJournalLine.INSERT;
        */

    end;

    local procedure TransferPrincipleToFixedDeposit()
    begin
        /*GenJournalLine.INIT;
        GenJournalLine."Journal Template Name":=JournalTemplate;
        GenJournalLine."Line No.":=IntLineNo;
        GenJournalLine."Journal Batch Name":=JournalBatch;
        GenJournalLine."Document No.":=DocNo;
        GenJournalLine."External Document No.":="Savings Accounts"."No.";
        GenJournalLine."Account Type":=GenJournalLine."Account Type"::Savings;
        GenJournalLine."Account No.":="Savings Accounts"."No.";
        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
        GenJournalLine."Posting Date":=TODAY;
        GenJournalLine.Description:='Lengo Principal-'+"Savings Accounts"."No.";
        GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
        GenJournalLine.Amount:= ABS("Savings Accounts"."Net Change (LCY)") + (AccruedInt);
        GenJournalLine.VALIDATE(GenJournalLine.Amount);
        GenJournalLine."Bal. Account Type":=GenJournalLine."Bal. Account Type"::Savings;
        GenJournalLine."Bal. Account No.":="Savings Accounts"."No.";
        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
        IF GenJournalLine.Amount<>0 THEN
        GenJournalLine.INSERT;
        */

    end;
}
