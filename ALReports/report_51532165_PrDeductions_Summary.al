#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532165 "PrDeductions Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/PrDeductions Summary.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("PR Period Transactions";"PR Period Transactions")
        {
            DataItemTableView = sorting("Group Order","Transaction Code","Period Month","Period Year");
            RequestFilterFields = "Payroll Period";
            column(ReportForNavId_1; 1)
            {
            }
            column(EmployeeCode_PRPeriodTransactions;"PR Period Transactions"."Employee Code")
            {
            }
            column(TransactionCode_PRPeriodTransactions;"PR Period Transactions"."Transaction Code")
            {
            }
            column(GroupText_PRPeriodTransactions;"PR Period Transactions"."Group Text")
            {
            }
            column(TransactionName_PRPeriodTransactions;"PR Period Transactions"."Transaction Name")
            {
            }
            column(Amount_PRPeriodTransactions;"PR Period Transactions".Amount)
            {
            }
            column(Balance_PRPeriodTransactions;"PR Period Transactions".Balance)
            {
            }
            column(OriginalAmount_PRPeriodTransactions;"PR Period Transactions"."Original Amount")
            {
            }
            column(GroupOrder_PRPeriodTransactions;"PR Period Transactions"."Group Order")
            {
            }
            column(SubGroupOrder_PRPeriodTransactions;"PR Period Transactions"."Sub Group Order")
            {
            }
            column(PeriodMonth_PRPeriodTransactions;"PR Period Transactions"."Period Month")
            {
            }
            column(PeriodYear_PRPeriodTransactions;"PR Period Transactions"."Period Year")
            {
            }
            column(PeriodFilter_PRPeriodTransactions;"PR Period Transactions"."Period Filter")
            {
            }
            column(PayrollPeriod_PRPeriodTransactions;"PR Period Transactions"."Payroll Period")
            {
            }
            column(LastFieldNo;LastFieldNo)
            {
            }
            column(FooterPrinted;FooterPrinted)
            {
            }
            column(PeriodName;PeriodName)
            {
            }
            column(SelectedPeriod;SelectedPeriod)
            {
            }
            column(Picture;CompanyInfo.Picture)
            {
            }
            column(TotalsAllowances;TotalsAllowances)
            {
            }
            column(TotalFor;TotalFor)
            {
            }
            column(GroupOrder;GroupOrder)
            {
            }

            trigger OnAfterGetRecord()
            begin

                UserSetup.Reset;
                UserSetup.SetRange(UserSetup."User ID",UserId);
                if UserSetup.Find('-') then
                  begin
                   if UserSetup."Allow Payroll"=false then
                     Error('You have no rights')
                    end;

                //Get the staff details (header)
                objEmp.SetRange(objEmp."No.","PR Period Transactions"."Employee Code");
                if objEmp.Find('-') then
                begin
                   strEmpName:=objEmp."Last Name"+' '+objEmp."First Name"+' '+objEmp."Middle Name";

                end;

                "PR Period Transactions".SetRange("Payroll Period",SelectedPeriod);

                "PR Period Transactions".SetFilter("Group Order",'=7|=8');

                if ("PR Period Transactions".Amount<=0) or ("PR Period Transactions"."Transaction Code"='TOT-DED') or ("PR Period Transactions"."Group Order"=1) then
                begin
                 GrandTotal:=GrandTotal+0;
                 CurrReport.Skip;
                end;

                GrandTotal:=GrandTotal+"PR Period Transactions".Amount;
                GrandBalance:=GrandBalance+"PR Period Transactions".Balance;
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := "PR Period Transactions".FieldNo("PR Period Transactions"."Period Year");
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

        SelectedPeriod:="PR Period Transactions".GetRangeMin("Payroll Period");
        objPeriod.Reset;
        objPeriod.SetRange(objPeriod."Date Opened",SelectedPeriod);
        if objPeriod.Find('-') then
        begin
            PeriodName:=objPeriod."Period Name";
        end;

        CompanyInfo.Reset;
        CompanyInfo.Get();
        CompanyInfo.CalcFields(CompanyInfo.Picture)
    end;

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        PeriodTrans: Record "PR Period Transactions";
        objPeriod: Record "PR Payroll Periods";
        SelectedPeriod: Date;
        PeriodName: Text[30];
        CompanyInfo: Record "Company Information";
        TotalsAllowances: Decimal;
        TotalFor: label 'Total for ';
        GroupOrder: label '3';
        GrandTotal: Decimal;
        strEmpName: Text[100];
        objEmp: Record "HR Employees";
        GrandBalance: Decimal;
        NSSF: Code[30];
        UserSetup: Record "User Setup";
}
