#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532148 "Employee List"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Employee List.rdlc';

    dataset
    {
        dataitem("HR Employees";"HR Employees")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = Status,"Status Change Date","Location/Division Code","Department Code","Cost Center Code","Salary Grade","Salary Notch/Step";
            column(ReportForNavId_8631; 8631)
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
            column(CompanyInfo_Picture;CompanyInfo.Picture)
            {
            }
            column(GETFILTERS;"HR Employees".GetFilters)
            {
            }
            column(HR_Employee__No__;"HR Employees"."No.")
            {
            }
            column(First_Name___________Middle_Name___________Last_Name_;"HR Employees"."First Name" + ' ' + "HR Employees"."Middle Name" + ' ' + "HR Employees"."Last Name")
            {
            }
            column(HR_Employee_Gender;"HR Employees".Gender)
            {
            }
            column(DeptName;DeptName)
            {
            }
            column(HR_Employee__Job_Title_;"HR Employees"."Job Title")
            {
            }
            column(HR_Employee_Status;"HR Employees".Status)
            {
            }
            column(HR_Employee__Status_Change_Date_;"HR Employees"."Status Change Date")
            {
            }
            column(RCount;RCount)
            {
            }
            column(Employee_ListCaption;Employee_ListCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            column(HR_Employee__No__Caption;"HR Employees".FieldCaption("HR Employees"."No."))
            {
            }
            column(NamesCaption;NamesCaptionLbl)
            {
            }
            column(HR_Employee_GenderCaption;"HR Employees".FieldCaption("HR Employees".Gender))
            {
            }
            column(DepartmentCaption;DepartmentCaptionLbl)
            {
            }
            column(HR_Employee__Job_Title_Caption;"HR Employees".FieldCaption("HR Employees"."Job Title"))
            {
            }
            column(HR_Employee_StatusCaption;"HR Employees".FieldCaption("HR Employees".Status))
            {
            }
            column(HR_Employee__Status_Change_Date_Caption;"HR Employees".FieldCaption("HR Employees"."Status Change Date"))
            {
            }

            trigger OnAfterGetRecord()
            begin
                RCount:=RCount+1;
                DeptName:='';

                DValue.Reset;
                DValue.SetRange(DValue."Dimension Code",'DEPARTMENT');
                DValue.SetRange(DValue.Code,"HR Employees"."Department Code");
                if DValue.Find('-') then
                DeptName:=DValue.Name;
            end;

            trigger OnPreDataItem()
            begin
                if CompanyInfo.Get() then
                CompanyInfo.CalcFields(CompanyInfo.Picture);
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
        RCount: Integer;
        DeptName: Text[200];
        DValue: Record "Dimension Value";
        CompanyInfo: Record "Company Information";
        Employee_ListCaptionLbl: label 'Employee List';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        NamesCaptionLbl: label 'Names';
        DepartmentCaptionLbl: label 'Department';
}
