#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532218 "Dividend Posting"
{
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(Members; Members)
        {
            RequestFilterFields = "No.";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            var
                DividendpII: Codeunit DVII;
            begin
                intProgressI += 1;

                if (intProgressI >= NoOfRecsProgress) or (Time - TimeProgress > 1000) then begin
                    NoOfProgressed := NoOfProgressed + intProgressI;
                    diaProgress.Update(1, ROUND(NoOfProgressed / intProgressTotal * 10000, 1));
                    intProgressI := 0;
                    TimeProgress := Time;
                end;
                DividendpII.PostDiv(Members."No.", DocumentNo, ExtDocumentNo);
            end;

            trigger OnPostDataItem()
            var
                DividendpII: Codeunit "Dividend Process";
                Text001: label 'Successfully Processed.';
            begin
                diaProgress.Close;
                Message(MessageTxt);
            end;

            trigger OnPreDataItem()
            begin
                intProgressTotal := Members.Count;

                Temp.Get(UserId);
                Temp.TestField("Cashier Journal Template");
                Temp.TestField("Cashier Journal Batch");
                JBatch := Temp."Cashier Journal Batch";
                Jtemplate := Temp."Cashier Journal Template";
                GenJLine.SetRange("Journal Batch Name", JBatch);
                GenJLine.SetRange("Journal Template Name", Jtemplate);
                if GenJLine.Find('-') then
                    GenJLine.DeleteAll;

                intProgressI := 0;
                TimeProgress := Time;
                NoOfRecsProgress := intProgressTotal DIV 100;
                NoOfProgressed := 0;

                diaProgress.Open(DividendsPosting + '@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@', intProgress);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Posting Date:"; PostingDate)
                {
                    ApplicationArea = All;
                }
                field("Document No.:"; DocumentNo)
                {
                    ApplicationArea = All;
                }
                field("Ext Document No.:"; ExtDocumentNo)
                {
                    ApplicationArea = All;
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
        Temp: Record "Banking User Template";
        Jtemplate: Code[10];
        JBatch: Code[10];
        GenJLine: Record "Gen. Journal Line";
        PostingDate: Date;
        DocumentNo: Code[10];
        ExtDocumentNo: Code[10];
        MessageTxt: label 'Journal Created Successfully';
        intProgressTotal: Integer;
        diaProgress: Dialog;
        intProgressI: Integer;
        intProgress: Integer;
        TimeProgress: Time;
        NoOfProgressed: Integer;
        NoOfRecsProgress: Integer;
        DividendsPosting: label 'Dividends Posting';
}
