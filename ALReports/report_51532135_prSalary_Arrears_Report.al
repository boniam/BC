#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532135 "prSalary Arrears Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/prSalary Arrears Report.rdlc';

    dataset
    {
        dataitem("prSalary Arrears";"prSalary Arrears")
        {
            DataItemTableView = sorting("Employee Code","Period Month","Period Year");
            RequestFilterFields = "Employee Code";
            column(ReportForNavId_4749; 4749)
            {
            }
            column(CompanyInfo_Picture;CompanyInfo.Picture)
            {
            }
            column(USERID;UserId)
            {
            }
            column(TODAY;Today)
            {
            }
            column(CurrReport_PAGENO;CurrReport.PageNo)
            {
            }
            column(prSalary_Arrears__Employee_Code_;"prSalary Arrears"."Employee Code")
            {
            }
            column(Names;Names)
            {
            }
            column(prSalary_Arrears__Employee_Code__Control1102756011;"prSalary Arrears"."Employee Code")
            {
            }
            column(prSalary_Arrears__Transaction_Code_;"prSalary Arrears"."Transaction Code")
            {
            }
            column(prSalary_Arrears__Start_Date_;"prSalary Arrears"."Start Date")
            {
            }
            column(prSalary_Arrears__End_Date_;"prSalary Arrears"."End Date")
            {
            }
            column(prSalary_Arrears__Salary_Arrears_;"prSalary Arrears"."Salary Arrears")
            {
            }
            column(prSalary_Arrears__PAYE_Arrears_;"prSalary Arrears"."PAYE Arrears")
            {
            }
            column(prSalary_Arrears__Period_Month_;"prSalary Arrears"."Period Month")
            {
            }
            column(prSalary_Arrears__Period_Year_;"prSalary Arrears"."Period Year")
            {
            }
            column(prSalary_Arrears__Current_Basic_;"prSalary Arrears"."Current Basic")
            {
            }
            column(prSalary_Arrears__Payroll_Period_;"prSalary Arrears"."Payroll Period")
            {
            }
            column(TOTALS_;'TOTALS')
            {
            }
            column(prSalary_Arrears__Salary_Arrears__Control1102756041;"prSalary Arrears"."Salary Arrears")
            {
            }
            column(prSalary_Arrears__PAYE_Arrears__Control1102756042;"prSalary Arrears"."PAYE Arrears")
            {
            }
            column(prSalary_Arrears__Current_Basic__Control1102756043;"prSalary Arrears"."Current Basic")
            {
            }
            column(User_Name_Caption;User_Name_CaptionLbl)
            {
            }
            column(Print_Date_Caption;Print_Date_CaptionLbl)
            {
            }
            column(Page_No_Caption;Page_No_CaptionLbl)
            {
            }
            column(Salary_ArrearsCaption;Salary_ArrearsCaptionLbl)
            {
            }
            column(prSalary_Arrears__Employee_Code__Control1102756011Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."Employee Code"))
            {
            }
            column(prSalary_Arrears__Transaction_Code_Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."Transaction Code"))
            {
            }
            column(prSalary_Arrears__Start_Date_Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."Start Date"))
            {
            }
            column(prSalary_Arrears__End_Date_Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."End Date"))
            {
            }
            column(prSalary_Arrears__Salary_Arrears_Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."Salary Arrears"))
            {
            }
            column(prSalary_Arrears__PAYE_Arrears_Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."PAYE Arrears"))
            {
            }
            column(prSalary_Arrears__Period_Month_Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."Period Month"))
            {
            }
            column(prSalary_Arrears__Period_Year_Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."Period Year"))
            {
            }
            column(prSalary_Arrears__Current_Basic_Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."Current Basic"))
            {
            }
            column(prSalary_Arrears__Payroll_Period_Caption;"prSalary Arrears".FieldCaption("prSalary Arrears"."Payroll Period"))
            {
            }
            column(Prepared_by_______________________________________Date_________________Caption;Prepared_by_______________________________________Date_________________CaptionLbl)
            {
            }
            column(Checked_by________________________________________Date_________________Caption;Checked_by________________________________________Date_________________CaptionLbl)
            {
            }
            column(Authorized_by____________________________________Date_________________Caption;Authorized_by____________________________________Date_________________CaptionLbl)
            {
            }
            column(Approved_by______________________________________Date_________________Caption;Approved_by______________________________________Date_________________CaptionLbl)
            {
            }

            trigger OnPreDataItem()
            begin
                LastFieldNo := "prSalary Arrears".FieldNo("prSalary Arrears"."Employee Code");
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
        if CompanyInfo.Get() then
        CompanyInfo.CalcFields(CompanyInfo.Picture);
    end;

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        TotalFor: label 'Total for ';
        HrEmp: Record "HR Employees";
        Names: Text[100];
        CompanyInfo: Record "Company Information";
        User_Name_CaptionLbl: label 'User Name:';
        Print_Date_CaptionLbl: label 'Print Date:';
        Page_No_CaptionLbl: label 'Page No:';
        Salary_ArrearsCaptionLbl: label 'Salary Arrears';
        Prepared_by_______________________________________Date_________________CaptionLbl: label 'Prepared byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..                 DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Checked_by________________________________________Date_________________CaptionLbl: label 'Checked byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..                   DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Authorized_by____________________________________Date_________________CaptionLbl: label 'Authorized byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..              DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Approved_by______________________________________Date_________________CaptionLbl: label 'Approved byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..                DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
}
