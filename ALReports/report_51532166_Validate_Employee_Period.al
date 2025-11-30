#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532166 "Validate Employee Period"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Validate Employee Period.rdlc';

    dataset
    {
        dataitem("PR Period Transactions"; "PR Period Transactions")
        {
            RequestFilterFields = "Payroll Period";
            column(ReportForNavId_7769; 7769)
            {
            }
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(USERID; UserId)
            {
            }
            column(prPeriod_Transactions__Employee_Code_; "PR Period Transactions"."Employee Code")
            {
            }
            column(prPeriod_Transactions__Transaction_Code_; "PR Period Transactions"."Transaction Code")
            {
            }
            column(prPeriod_Transactions__Transaction_Name_; "PR Period Transactions"."Transaction Name")
            {
            }
            column(prPeriod_Transactions_Amount; "PR Period Transactions".Amount)
            {
            }
            column(prEmployee_TransactionsCaption; prEmployee_TransactionsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(prPeriod_Transactions__Employee_Code_Caption; "PR Period Transactions".FieldCaption("PR Period Transactions"."Employee Code"))
            {
            }
            column(prPeriod_Transactions__Transaction_Code_Caption; "PR Period Transactions".FieldCaption("PR Period Transactions"."Transaction Code"))
            {
            }
            column(prPeriod_Transactions__Transaction_Name_Caption; "PR Period Transactions".FieldCaption("PR Period Transactions"."Transaction Name"))
            {
            }
            column(prPeriod_Transactions_AmountCaption; "PR Period Transactions".FieldCaption("PR Period Transactions".Amount))
            {
            }
            column(prPeriod_Transactions_Period_Month; "PR Period Transactions"."Period Month")
            {
            }
            column(prPeriod_Transactions_Period_Year; "PR Period Transactions"."Period Year")
            {
            }
            column(prPeriod_Transactions_Membership; "PR Period Transactions".Membership)
            {
            }
            column(prPeriod_Transactions_Reference_No; "PR Period Transactions"."Reference No")
            {
            }

            trigger OnAfterGetRecord()
            begin
                /*
                HREmployee.RESET;
                HREmployee.SETRANGE(HREmployee."No.","prEmployee Transactions"."Employee Code");
                IF HREmployee.FIND('-') THEN BEGIN
                IF HREmployee.Status <> HREmployee.Status::Normal THEN
                "prEmployee Transactions".DELETE;
                END ELSE BEGIN
                "prEmployee Transactions".DELETE;
                END;
                
                IF Trans.GET("prEmployee Transactions"."Transaction Code") THEN BEGIN
                //"prEmployee Transactions"."Transaction Name":=Trans."Transaction Name";
                //"prEmployee Transactions".MODIFY;
                IF "prEmployee Transactions".Balance <> 0 THEN BEGIN
                
                IF AdjustRunningBal = AdjustRunningBal::"Increase 1 Installment" THEN BEGIN
                IF Trans."Transaction Type" = Trans."Transaction Type"::Income THEN
                "prEmployee Transactions".Balance:="prEmployee Transactions".Balance+"prEmployee Transactions".Amount
                ELSE
                "prEmployee Transactions".Balance:="prEmployee Transactions".Balance-"prEmployee Transactions".Amount;
                
                "prEmployee Transactions".MODIFY;
                END;
                
                
                IF AdjustRunningBal = AdjustRunningBal::"Reduce 1 Installment" THEN BEGIN
                IF Trans."Transaction Type" = Trans."Transaction Type"::Income THEN
                "prEmployee Transactions".Balance:="prEmployee Transactions".Balance-"prEmployee Transactions".Amount
                ELSE
                "prEmployee Transactions".Balance:="prEmployee Transactions".Balance+"prEmployee Transactions".Amount;
                "prEmployee Transactions".MODIFY;
                
                END;
                
                END;
                IF Trans.Pension = TRUE THEN BEGIN
                "prEmployee Transactions"."Employer Amount":="prEmployee Transactions".Amount;
                "prEmployee Transactions"."Employer Balance":="prEmployee Transactions".Balance;
                "prEmployee Transactions".MODIFY;
                END;
                END;
                */
                if Trans.Get("PR Period Transactions"."Transaction Code") = false then
                    Error('%1 %2', "PR Period Transactions"."Employee Code", "PR Period Transactions"."Transaction Code");
                HREmployee.Reset;
                HREmployee.SetRange(HREmployee."No.", "PR Period Transactions"."Employee Code");
                if HREmployee.Find('-') = false then
                    Error('%1 %2', "PR Period Transactions"."Employee Code", "PR Period Transactions"."Transaction Code");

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
        HREmployee: Record "HR Employees";
        AdjustRunningBal: Option " ","Reduce 1 Installment","Increase 1 Installment";
        Trans: Record "prTransaction Codes";
        prEmployee_TransactionsCaptionLbl: label 'prEmployee Transactions';
        CurrReport_PAGENOCaptionLbl: label 'Page';
}
