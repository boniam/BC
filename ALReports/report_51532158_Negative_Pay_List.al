#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532158 "Negative Pay List"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Negative Pay List.rdlc';

    dataset
    {
        dataitem("HR Employees";"HR Employees")
        {
            DataItemTableView = sorting("No.") where("Net Pay"=filter(<0));
            RequestFilterFields = "Current Month Filter";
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
            column(HR_Employee__No__;"HR Employees"."No.")
            {
            }
            column(First_Name___________Middle_Name___________Last_Name_;"HR Employees"."First Name" + ' ' + "HR Employees"."Middle Name" + ' ' + "HR Employees"."Last Name")
            {
            }
            column(HR_Employee__Department_Code_;"HR Employees"."Department Code")
            {
            }
            column(HR_Employee__Job_Title_;"HR Employees"."Job Title")
            {
            }
            column(HR_Employee__Net_Pay_;"HR Employees"."Net Pay")
            {
            }
            column(RCount;RCount)
            {
            }
            column(Negative_Pay_ListCaption;Negative_Pay_ListCaptionLbl)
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
            column(HR_Employee__Department_Code_Caption;"HR Employees".FieldCaption("HR Employees"."Department Code"))
            {
            }
            column(HR_Employee__Job_Title_Caption;"HR Employees".FieldCaption("HR Employees"."Job Title"))
            {
            }
            column(HR_Employee__Net_Pay_Caption;"HR Employees".FieldCaption("HR Employees"."Net Pay"))
            {
            }

            trigger OnAfterGetRecord()
            begin
                RCount:=RCount+1;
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
        CompanyInfo: Record "Company Information";
        Negative_Pay_ListCaptionLbl: label 'Negative Pay List';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        NamesCaptionLbl: label 'Names';
}
