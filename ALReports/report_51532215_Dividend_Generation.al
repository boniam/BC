#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532215 "Dividend Generation"
{
    ProcessingOnly = true;
    UsageCategory = Tasks;

    dataset
    {
        dataitem(Members;Members)
        {
            RequestFilterFields = "No.","Employer Code","Global Dimension 2 Code";
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            begin
                intProgressI +=1;

                if (intProgressI >= NoOfRecsProgress) or (Time - TimeProgress > 1000) then begin
                  NoOfProgressed := NoOfProgressed + intProgressI;
                  diaProgress.Update(1,ROUND(NoOfProgressed / intProgressTotal * 10000,1));
                  intProgressI := 0;
                  TimeProgress := Time;
                end;

                DividendProcess.generateDivdendsNew(Members."No.");
            end;

            trigger OnPostDataItem()
            begin
                diaProgress.Close;
            end;

            trigger OnPreDataItem()
            begin
                intProgressTotal :=Members.Count;

                intProgressI := 0;
                TimeProgress := Time;
                NoOfRecsProgress := intProgressTotal DIV 100;
                NoOfProgressed := 0;

                 diaProgress.Open(GeneratingDividends+'@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@',intProgress);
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
    var
        DividendProcess: Codeunit "Dividend Process";
        Members: Record Members;
    begin
        //MESSAGE(Text001);
    end;

    trigger OnPreReport()
    var
        DividendProcess: Codeunit "Dividend Process";
        SavingsAccounts: Record "Savings Accounts";
    begin
    end;

    var
        Text001: label 'Successfully Processed.';
        GeneratingDividends: label 'Generating Dividends';
        DividendProcess: Codeunit "Dividend Process";
        intProgressTotal: Integer;
        diaProgress: Dialog;
        intProgressI: Integer;
        intProgress: Integer;
        TimeProgress: Time;
        NoOfProgressed: Integer;
        NoOfRecsProgress: Integer;
}
