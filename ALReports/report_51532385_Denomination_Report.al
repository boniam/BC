#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532385 "Denomination Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Denomination Report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Coinage;Coinage)
        {
            RequestFilterFields = No;
            column(ReportForNavId_1; 1)
            {
            }
            column(No_Coinage;Coinage.No)
            {
            }
            column(Code_Coinage;Coinage.Code)
            {
            }
            column(Description_Coinage;Coinage.Description)
            {
            }
            column(Type_Coinage;Coinage.Type)
            {
            }
            column(Value_Coinage;Coinage.Value)
            {
            }
            column(Quantity_Coinage;Coinage.Quantity)
            {
            }
            column(TotalAmount_Coinage;Coinage."Total Amount")
            {
            }
            column(NumberText_1_;NumberText[1])
            {
            }
            dataitem("Treasury Cashier Transactions";"Treasury Cashier Transactions")
            {
                DataItemLink = No=field(No);
                column(ReportForNavId_9; 9)
                {
                }
                column(TransactionDate_TreasuryCashierTransactions;"Treasury Cashier Transactions"."Transaction Date")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                Amount:= 0;
                Coinage1.Reset;
                Coinage1.SetRange(No,Coinage.No);
                if Coinage1.Find('-') then begin
                  Coinage1.CalcSums("Total Amount");
                  Amount+= Coinage1."Total Amount";
                end;


                CheckReport.InitTextVariable();
                CheckReport.FormatNoText(NumberText,Amount,'');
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
        CheckReport: Report Check;
        Amount: Decimal;
        NumberText: array [2] of Text[80];
        Coinage1: Record Coinage;
}
