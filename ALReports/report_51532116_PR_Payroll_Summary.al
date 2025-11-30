#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532116 "PR Payroll Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/PR Payroll Summary.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("prTransaction Codes"; "prTransaction Codes")
        {
            DataItemTableView = sorting("Transaction Code") order(descending);
            RequestFilterFields = "Transaction Type", "Transaction Code";
            column(ReportForNavId_1; 1)
            {
            }
            column(TransactionCode_PRTransactionCodes; "prTransaction Codes"."Transaction Code")
            {
            }
            column(TransactionName_PRTransactionCodes; "prTransaction Codes"."Transaction Name")
            {
            }
            column(TransactionType_PRTransactionCodes; "prTransaction Codes"."Transaction Type")
            {
            }
            column(Amount; Amount)
            {
            }
            column(PeriodFilter; PeriodFilter)
            {
            }

            trigger OnAfterGetRecord()
            begin
                UserSetup.Reset;
                UserSetup.SetRange(UserSetup."User ID", UserId);
                if UserSetup.Find('-') then begin
                    if UserSetup."Allow Payroll" = false then
                        Error('You have no rights')
                end;
                Amount := 0;

                PRPeriodTrans.Reset;
                PRPeriodTrans.SetCurrentkey("Employee Code", "Transaction Code", "Period Month", "Period Year", Membership, "Reference No");
                PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", "prTransaction Codes"."Transaction Code");
                PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", PeriodFilter);
                if PRPeriodTrans.Find('-') then begin
                    PRPeriodTrans.CalcSums(PRPeriodTrans.Amount);
                    Amount := PRPeriodTrans.Amount;
                end;

                if Amount = 0 then CurrReport.Skip;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(PeriodFilter; PeriodFilter)
                {
                    ApplicationArea = All;
                    Caption = 'Period Filter';
                    TableRelation = "PR Payroll Periods";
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

    trigger OnInitReport()
    begin
        UserSetup.Reset;
        UserSetup.SetRange(UserSetup."User ID", UserId);
        if UserSetup.Find('-') then begin
            if UserSetup."Allow Payroll" = false then
                Error('You have no rights')
        end
    end;

    trigger OnPreReport()
    begin
        if PeriodFilter = 0D then Error('Please specify period filter');
    end;

    var
        PRPeriodTrans: Record "PR Period Transactions";
        PeriodFilter: Date;
        Amount: Decimal;
        UserSetup: Record "User Setup";
}
