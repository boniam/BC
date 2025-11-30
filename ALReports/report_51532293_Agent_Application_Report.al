#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532293 "Agent Application Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Agent Application Report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Agent Applications Two";"Agent Applications Two")
        {
            RequestFilterFields = "Agent Code","Customer ID No",Name;
            column(ReportForNavId_1; 1)
            {
            }
            column(AgentCode_AgentApplications;"Agent Applications Two"."Agent Code")
            {
            }
            column(DateEntered_AgentApplications;"Agent Applications Two"."Date Entered")
            {
            }
            column(DocumentSerialNo_AgentApplications;"Agent Applications Two"."Document Serial No")
            {
            }
            column(DocumentDate_AgentApplications;"Agent Applications Two"."Document Date")
            {
            }
            column(CustomerIDNo_AgentApplications;"Agent Applications Two"."Customer ID No")
            {
            }
            column(Name_AgentApplications;"Agent Applications Two".Name)
            {
            }
            column(MobileNo_AgentApplications;"Agent Applications Two"."Mobile No")
            {
            }
            column(ApprovalStatus_AgentApplications;"Agent Applications Two".Status)
            {
            }
            column(CompanyName;CompanyInfo.Name)
            {
            }
            column(CompanyAddress;CompanyInfo.Address)
            {
            }
            column(CompanyPhoneNumber;CompanyInfo."Phone No.")
            {
            }
            column(CompanyPicture;CompanyInfo.Picture)
            {
            }
            column("count";i)
            {
            }

            trigger OnAfterGetRecord()
            begin
                i += 1;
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
        CompanyInfo.Get;
        CompanyInfo.CalcFields(Picture);
    end;

    var
        CompanyInfo: Record "Company Information";
        i: Integer;
}
