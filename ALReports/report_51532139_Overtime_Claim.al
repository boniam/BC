#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532139 "Overtime Claim"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Overtime Claim.rdlc';

    dataset
    {
        dataitem("Payroll Variations";"Payroll Variations")
        {
            DataItemTableView = sorting("Employee Code");
            RequestFilterFields = "Employee Code";
            column(ReportForNavId_9162; 9162)
            {
            }
            column(FORMAT_TODAY_0_4_;Format(Today,0,4))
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
            column(Payroll_Variations__Employee_Code_;"Payroll Variations"."Employee Code")
            {
            }
            column(Payroll_Variations__Payroll_Period_;"Payroll Variations"."Payroll Period")
            {
            }
            column(Payroll_Variations__Effective_Date_;"Payroll Variations"."Effective Date")
            {
            }
            column(Names;Names)
            {
            }
            column(Payroll_Variations__Hrs_Worked_;"Payroll Variations"."Hrs Worked")
            {
            }
            column(Payroll_Variations__Overtime_Type_;"Payroll Variations"."Overtime Type")
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Overtime_Claim_DetailsCaption;Overtime_Claim_DetailsCaptionLbl)
            {
            }
            column(Payroll_Variations__Employee_Code_Caption;"Payroll Variations".FieldCaption("Payroll Variations"."Employee Code"))
            {
            }
            column(Payroll_Variations__Payroll_Period_Caption;"Payroll Variations".FieldCaption("Payroll Variations"."Payroll Period"))
            {
            }
            column(Payroll_Variations__Effective_Date_Caption;"Payroll Variations".FieldCaption("Payroll Variations"."Effective Date"))
            {
            }
            column(NamesCaption;NamesCaptionLbl)
            {
            }
            column(Payroll_Variations__Hrs_Worked_Caption;"Payroll Variations".FieldCaption("Payroll Variations"."Hrs Worked"))
            {
            }
            column(Payroll_Variations__Overtime_Type_Caption;"Payroll Variations".FieldCaption("Payroll Variations"."Overtime Type"))
            {
            }
            column(Approved_by______________________________________Date_________________Caption;Approved_by______________________________________Date_________________CaptionLbl)
            {
            }
            column(Authorized_by____________________________________Date_________________Caption;Authorized_by____________________________________Date_________________CaptionLbl)
            {
            }
            column(Checked_by________________________________________Date_________________Caption;Checked_by________________________________________Date_________________CaptionLbl)
            {
            }
            column(Prepared_by_______________________________________Date_________________Caption;Prepared_by_______________________________________Date_________________CaptionLbl)
            {
            }

            trigger OnAfterGetRecord()
            begin
                    Names:='';
                    if "Hr-Employee".Get("Payroll Variations"."Employee Code") then
                      Names:="Hr-Employee"."First Name"+' '+"Hr-Employee"."Middle Name"+' '+"Hr-Employee"."Last Name";
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := "Payroll Variations".FieldNo("Payroll Variations"."Employee Code");
                "Payroll Variations".SetRange("Payroll Variations".Type, "Payroll Variations".Type::"Overtime Claim")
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
        CompanyInfo: Record "Company Information";
        "Hr-Employee": Record "HR Employees";
        Names: Text[100];
        CurrReport_PAGENOCaptionLbl: label 'Page';
        Overtime_Claim_DetailsCaptionLbl: label 'Overtime Claim Details';
        NamesCaptionLbl: label 'Names';
        Approved_by______________________________________Date_________________CaptionLbl: label 'Approved byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..                DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Authorized_by____________________________________Date_________________CaptionLbl: label 'Authorized byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..              DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Checked_by________________________________________Date_________________CaptionLbl: label 'Checked byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..                   DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
        Prepared_by_______________________________________Date_________________CaptionLbl: label 'Prepared byÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ..                 DateÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁÁ';
}
