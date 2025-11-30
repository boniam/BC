#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532053 "M-SACCO Applications Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/M-SACCO Applications Report.rdlc';

    dataset
    {
        dataitem("M-SACCO Applications";"M-SACCO Applications")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(RecruitedbyName_MSACCOApplications;"M-SACCO Applications"."Recruited by Name")
            {
            }
            column(RecruitedByType_MSACCOApplications;"M-SACCO Applications"."Recruited By Type")
            {
            }
            column(RecruitedBy_MSACCOApplications;"M-SACCO Applications"."Recruited By")
            {
            }
            column(No_MSACCOApplications;"M-SACCO Applications".No)
            {
            }
            column(DateEntered_MSACCOApplications;"M-SACCO Applications"."Date Entered")
            {
            }
            column(TimeEntered_MSACCOApplications;"M-SACCO Applications"."Time Entered")
            {
            }
            column(EnteredBy_MSACCOApplications;"M-SACCO Applications"."Entered By")
            {
            }
            column(DocumentSerialNo_MSACCOApplications;"M-SACCO Applications"."Document Serial No")
            {
            }
            column(DocumentDate_MSACCOApplications;"M-SACCO Applications"."Document Date")
            {
            }
            column(CustomerIDNo_MSACCOApplications;"M-SACCO Applications"."Customer ID No")
            {
            }
            column(CustomerName_MSACCOApplications;"M-SACCO Applications"."Customer Name")
            {
            }
            column(name;CompanyInformation.Name)
            {
            }
            column(picture;CompanyInformation.Picture)
            {
            }

            trigger OnAfterGetRecord()
            begin
                CompanyInformation.CalcFields(Picture);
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
        CompanyInformation: Record "Company Information";
}
