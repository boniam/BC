#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532056 "prDeductions Report1"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/prDeductions Report1.rdlc';

    dataset
    {
        dataitem("PR Period Transactions"; "PR Period Transactions")
        {
            DataItemTableView = sorting("Group Order", "Transaction Code", "Period Month", "Period Year", Membership, "Reference No", "Department Code") where("Group Text" = filter('DEDUCTIONS'));
            RequestFilterFields = "Employee Code", "Transaction Code", "Payroll Period";
            column(ReportForNavId_7769; 7769)
            {
            }
            column(CI_Name; CI.Name)
            {
                IncludeCaption = true;
            }
            column(CI_Address; CI.Address)
            {
                IncludeCaption = true;
            }
            column(CI_Address2; CI."Address 2")
            {
                IncludeCaption = true;
            }
            column(CI_PhoneNo; CI."Phone No.")
            {
                IncludeCaption = true;
            }
            column(CI_Picture; CI.Picture)
            {
                IncludeCaption = true;
            }
            column(CI_City; CI.City)
            {
                IncludeCaption = true;
            }
            column(USERID; UserId)
            {
            }
            column(TODAY; Today)
            {
            }
            column(PeriodName; PeriodName)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column(CompanyInfo_Picture; CompanyInfo.Picture)
            {
            }
            column(prPeriod_Transactions__Group_Text_; "PR Period Transactions"."Group Text")
            {
            }
            column(prPeriod_Transactions_Amount; "PR Period Transactions".Amount * 2)
            {
            }
            column(prPeriod_Transactions__Transaction_Name_; "PR Period Transactions"."Transaction Name")
            {
            }
            column(TotalsAllowances; TotalsAllowances)
            {
            }
            column(TOTAL_ALLOWANCES_; 'TOTAL ALLOWANCES')
            {
            }
            column(Allowances_ReportCaption; Allowances_ReportCaptionLbl)
            {
            }
            column(User_Name_Caption; User_Name_CaptionLbl)
            {
            }
            column(Print_Date_Caption; Print_Date_CaptionLbl)
            {
            }
            column(Period_Caption; Period_CaptionLbl)
            {
            }
            column(Page_No_Caption; Page_No_CaptionLbl)
            {
            }
            column(Transaction_Name_Caption; Transaction_Name_CaptionLbl)
            {
            }
            column(Period_Amount_Caption; Period_Amount_CaptionLbl)
            {
            }
            column(Prepared_by_______________________________________Date_________________Caption; Prepared_by_______________________________________Date_________________CaptionLbl)
            {
            }
            column(Checked_by________________________________________Date_________________Caption; Checked_by________________________________________Date_________________CaptionLbl)
            {
            }
            column(Authorized_by____________________________________Date_________________Caption; Authorized_by____________________________________Date_________________CaptionLbl)
            {
            }
            column(Approved_by______________________________________Date_________________Caption; Approved_by______________________________________Date_________________CaptionLbl)
            {
            }
            column(prPeriod_Transactions_Employee_Code; "PR Period Transactions"."Employee Code")
            {
            }
            column(prPeriod_Transactions_Transaction_Code; "PR Period Transactions"."Transaction Code")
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
            column(prPeriod_Transactions_Group_Order; "PR Period Transactions"."Group Order")
            {
            }
            column(prPeriod_Transactions_Department_Code; "PR Period Transactions"."Department Code")
            {
            }
            column(EmployeeName; EmployeeName)
            {
            }
            column(Period; "PR Period Transactions"."Payroll Period")
            {
            }

            trigger OnAfterGetRecord()
            begin
                //"PR Period Transactions".SETRANGE("Payroll Period",SelectedPeriod);
                //"prPeriod Transactions".SETFILTER("Group Order",'=1|3');
                //"prPeriod Transactions".SETFILTER("prPeriod Transactions"."Sub Group Order",'=2');
                if "PR Period Transactions".Amount <= 0 then
                    CurrReport.Skip;

                if "PR Period Transactions"."Transaction Code" = 'TOT-DED' then
                    CurrReport.Skip;

                //IF "PR Period Transactions"."Payroll Period" <> SelectedPeriod THEN
                // CurrReport.SKIP;

                Employees.Reset;
                if Employees.Get("PR Period Transactions"."Employee Code") then
                    EmployeeName := Employees."First Name" + ' ' + Employees."Middle Name" + ' ' + Employees."Last Name"
                else
                    EmployeeName := ' ';
                if Employees.Status = Employees.Status::InActive then
                    CurrReport.Skip;
                if Employees."Contract Type" = 'PERMANENT' then //CONTRACTthen
                    if "PR Period Transactions"."Transaction Name" = 'Gratuity' then
                        CurrReport.Skip;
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
            area(content)
            {
                field(SelectedPeriod; SelectedPeriod)
                {
                    ApplicationArea = All;
                    Caption = 'Selected Period';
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
        Usersetup.Reset;
        Usersetup.SetRange(Usersetup."User ID", UserId);
        if Usersetup.Find('-') then begin
            if Usersetup."Allow Payroll" = false then
                Error('You have no rights')
        end
    end;

    trigger OnPreReport()
    begin
        //IF SelectedPeriod = 0D THEN ERROR('You must specify the period filter');

        objPeriod.Reset;
        objPeriod.SetRange(objPeriod."Date Opened", SelectedPeriod);
        if objPeriod.Find('-') then begin
            PeriodName := objPeriod."Period Name";
        end;


        if CI.Get() then
            CI.CalcFields(CI.Picture);
    end;

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        TotalFor: label 'Total for ';
        PeriodTrans: Record "PR Period Transactions";
        GroupOrder: label '3';
        objPeriod: Record "PR Payroll Periods";
        SelectedPeriod: Date;
        PeriodName: Text[30];
        CompanyInfo: Record "Company Information";
        TotalsAllowances: Decimal;
        Dept: Boolean;
        Allowances_ReportCaptionLbl: label 'Allowances Report';
        User_Name_CaptionLbl: label 'User Name:';
        Print_Date_CaptionLbl: label 'Print Date:';
        Period_CaptionLbl: label 'Period:';
        Page_No_CaptionLbl: label 'Page No:';
        Transaction_Name_CaptionLbl: label 'Transaction Name:';
        Period_Amount_CaptionLbl: label 'Period Amount:';
        Prepared_by_______________________________________Date_________________CaptionLbl: label 'Prepared byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..                 DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Checked_by________________________________________Date_________________CaptionLbl: label 'Checked byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..                   DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Authorized_by____________________________________Date_________________CaptionLbl: label 'Authorized byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..              DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Approved_by______________________________________Date_________________CaptionLbl: label 'Approved byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..                DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Employees: Record "HR Employees";
        EmployeeName: Text[100];
        CI: Record "Company Information";
        Usersetup: Record "User Setup";
}
