#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532171 "Up-Process Variations"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Up-Process Variations.rdlc';

    dataset
    {
        dataitem("prPayroll Variations";"prPayroll Variations")
        {
            DataItemTableView = sorting("Transaction Type","Employee Code","Transaction Code","Reference No","Period Month","Period Year","Payroll Period");
            column(ReportForNavId_5357; 5357)
            {
            }
            column(FORMAT_TODAY_0_4_;Format(Today,0,4))
            {
            }
            column(COMPANYNAME;COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO;CurrReport.PageNo)
            {
            }
            column(USERID;UserId)
            {
            }
            column(prPayroll_Variations__Employee_Code_;"prPayroll Variations"."Employee Code")
            {
            }
            column(prPayroll_Variations__Transaction_Code_;"prPayroll Variations"."Transaction Code")
            {
            }
            column(prPayroll_Variations__Transaction_Name_;"prPayroll Variations"."Transaction Name")
            {
            }
            column(prPayroll_Variations_Amount;"prPayroll Variations".Amount)
            {
            }
            column(prPayroll_Variations_Balance;"prPayroll Variations".Balance)
            {
            }
            column(prPayroll_VariationsCaption;prPayroll_VariationsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            column(prPayroll_Variations__Employee_Code_Caption;"prPayroll Variations".FieldCaption("prPayroll Variations"."Employee Code"))
            {
            }
            column(prPayroll_Variations__Transaction_Code_Caption;"prPayroll Variations".FieldCaption("prPayroll Variations"."Transaction Code"))
            {
            }
            column(prPayroll_Variations__Transaction_Name_Caption;"prPayroll Variations".FieldCaption("prPayroll Variations"."Transaction Name"))
            {
            }
            column(prPayroll_Variations_AmountCaption;"prPayroll Variations".FieldCaption("prPayroll Variations".Amount))
            {
            }
            column(prPayroll_Variations_BalanceCaption;"prPayroll Variations".FieldCaption("prPayroll Variations".Balance))
            {
            }
            column(prPayroll_Variations_Transaction_Type;"prPayroll Variations"."Transaction Type")
            {
            }
            column(prPayroll_Variations_Reference_No;"prPayroll Variations"."Reference No")
            {
            }
            column(prPayroll_Variations_Period_Month;"prPayroll Variations"."Period Month")
            {
            }
            column(prPayroll_Variations_Period_Year;"prPayroll Variations"."Period Year")
            {
            }
            column(prPayroll_Variations_Payroll_Period;"prPayroll Variations"."Payroll Period")
            {
            }

            trigger OnAfterGetRecord()
            begin
                "prPayroll Variations".Processed:=false;
                "prPayroll Variations".Modify;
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
        prPayroll_VariationsCaptionLbl: label 'prPayroll Variations';
        CurrReport_PAGENOCaptionLbl: label 'Page';
}
