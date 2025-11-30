#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532228 "Deposit To Shares Transfer"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Deposit To Shares Transfer.rdlc';
    UsageCategory = Tasks;

    dataset
    {
        dataitem(Members; Members)
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(SNo; SNo)
            {
            }
            column(No_Members; Members."No.")
            {
            }
            column(Name_Members; Members.Name)
            {
            }
            column(Amount; Amount[4])
            {
            }

            trigger OnAfterGetRecord()
            begin
                //IF "Member Category" = ''  THEN BEGIN
                if ProductFactory.Get(DepositProduct) then begin
                    MinDeposits := ProductFactory."Minimum Contribution";
                end;
                if ProductFactory.Get(ShareCapProduct) then begin
                    MinShares := ProductFactory."Minimum Contribution";
                end;
                /*END ELSE BEGIN
                  IF MemberCategory.GET("Member Category") THEN BEGIN
                    MinShares:=MemberCategory."Share Capital";//ProductFactory."Minimum Contribution";
                    END;
                  END;*/

                Amount[1] := 0;
                AccountNo[1] := '';
                DepositAccounts.Reset;
                DepositAccounts.SetFilter("Product Type", DepositProduct);
                DepositAccounts.SetRange("Member No.", Members."No.");
                if DepositAccounts.Find('-') then begin
                    DepositAccounts.CalcFields("Balance (LCY)");
                    if DepositAccounts."Balance (LCY)" > 0 then
                        Amount[1] := DepositAccounts."Balance (LCY)";
                    AccountNo[1] := DepositAccounts."No.";
                end;
                Amount[2] := 0;
                AccountNo[2] := '';
                Found := false;
                SharesAccounts.Reset;
                SharesAccounts.SetFilter("Product Type", ShareCapProduct);
                SharesAccounts.SetRange("Member No.", Members."No.");
                if SharesAccounts.Find('-') then begin
                    SharesAccounts.CalcFields("Balance (LCY)");
                    if SharesAccounts."Balance (LCY)" > 0 then
                        Amount[2] := SharesAccounts."Balance (LCY)";
                    AccountNo[2] := SharesAccounts."No.";
                    Found := true;
                end;

                if Found then begin
                    if Amount[2] >= MinShares then begin
                        CurrReport.Skip;
                    end else begin
                        Amount[3] := MinShares - Amount[2];
                        if Amount[1] > Amount[3] then
                            Amount[4] := Amount[3]
                        else
                            Amount[4] := Amount[3];
                    end;
                    if Amount[4] > TransferAmount then
                        Amount[4] := TransferAmount;

                    if Amount[4] > Amount[1] then
                        Amount[4] := Amount[1];
                    if Amount[4] < 0 then Amount[4] := 0;
                    if Amount[4] = 0 then CurrReport.Skip;
                    Temp.Get(UserId);
                    JTemplate := Temp."Cashier Journal Template";
                    JBatch := Temp."Cashier Journal Batch";

                    Description[1] := Desc1Txt + AccountNo[2];
                    Description[2] := Desc1Txt + AccountNo[1];

                    LineN += 1;
                    JournalPosting.PostJournal(JTemplate, JBatch, LineN, 6, DocumentNo, Description[1], Amount[4] * 1, AccountNo[1],/*TODAY*/AsAt, 0,
                                               '', '', Members."Global Dimension 1 Code", Members."Global Dimension 2 Code",/*'','',*/TransType, '', '', '', 0, '', 0);
                    LineN += 1;
                    JournalPosting.PostJournal(JTemplate, JBatch, LineN, 6, DocumentNo, Description[2], Amount[4] * -1, AccountNo[2],/*TODAY*/AsAt, 0,
                                               '', '', Members."Global Dimension 1 Code", Members."Global Dimension 2 Code",/*'','',*/TransType, '', '', '', 0, '', 0);
                end;

            end;

            trigger OnPostDataItem()
            begin
                //JournalPosting.CompletePosting(JTemplate,JBatch);
                Message('Entries transferred to Journal %1 and Batch %2', JTemplate, JBatch);
            end;

            trigger OnPreDataItem()
            begin
                if AsAt = 0D then
                    Error(DateErrorTxt);
                if DocumentNo = '' then Error('Kindly specify document No.');
                if DepositProduct = '' then
                    Error(DepositProductTxt);
                if ShareCapProduct = '' then
                    Error(ShareCapProductTxt);
                if TransferAmount <= 0 then Error('Kindly specify amount to transfer');
                Temp.Get(UserId);
                JTemplate := Temp."Cashier Journal Template";
                JBatch := Temp."Cashier Journal Batch";

                GenJournalLine.Reset;
                GenJournalLine.SetRange(GenJournalLine."Journal Template Name", JTemplate);
                GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", JBatch);
                GenJournalLine.DeleteAll;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Control5)
                {
                    field("Document No"; DocumentNo)
                    {
                        ApplicationArea = All;
                    }
                    field("As At :"; AsAt)
                    {
                        ApplicationArea = All;
                    }
                    field("Amount to transfer"; TransferAmount)
                    {
                        ApplicationArea = All;
                    }
                    grid(Control6)
                    {
                        GridLayout = Rows;
                        group(Control7)
                        {
                            field("From [Deposit] :"; DepositProduct)
                            {
                                ApplicationArea = All;
                                TableRelation = "Product Factory" where("Product Category" = filter("Deposit Contribution"));
                            }
                            field("To [ShareCapital] :"; ShareCapProduct)
                            {
                                ApplicationArea = All;
                                TableRelation = "Product Factory" where("Product Category" = filter("Share Capital"));
                            }
                        }
                    }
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

    var
        DepositProduct: Code[10];
        ShareCapProduct: Code[10];
        AsAt: Date;
        DateErrorTxt: label 'Date filter is missing.';
        SavingsAccounts: Record "Savings Accounts";
        ProductFactory: Record "Product Factory";
        MinDeposits: Decimal;
        MinShares: Decimal;
        MemberCategory: Record "Member Category";
        DepositAccounts: Record "Savings Accounts";
        Found: Boolean;
        SharesAccounts: Record "Savings Accounts";
        Amount: array[5] of Decimal;
        DepositProductTxt: label 'Specify Deposit Product From [Deposit]';
        ShareCapProductTxt: label 'Specify Share Capital Product To [ShareCapital]';
        Temp: Record "Banking User Template";
        JTemplate: Code[20];
        JBatch: Code[20];
        LineN: Integer;
        TransType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills,Appraisal;
        AccType: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        AccountNo: array[3] of Code[20];
        Description: array[3] of Text;
        JournalPosting: Codeunit "Journal Posting";
        JournalPostingSucc: Codeunit po;
        Desc1Txt: label 'Transfer to Share Capital :-';
        Desc2Txt: label 'Transfer from Deposit :-';
        GenJournalLine: Record "Gen. Journal Line";
        DocumentNo: Code[10];
        TransferAmount: Decimal;
        SNo: Integer;
}
