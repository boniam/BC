#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532108 "Separation report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Separation report.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("HR Employees";"HR Employees")
        {
            RequestFilterFields = "Termination Grounds","Date Of Leaving the Company","Global Dimension 2 Code";
            column(ReportForNavId_1000000000; 1000000000)
            {
            }
            column(PF_No;"HR Employees"."No.")
            {
            }
            column(Fname;"HR Employees"."First Name")
            {
            }
            column(Mname;"HR Employees"."Middle Name")
            {
            }
            column(Lname;"HR Employees"."Last Name")
            {
            }
            column(Termination_Ground;"HR Employees"."Termination Grounds")
            {
            }
            column(Leaving_Date;"HR Employees"."Date Of Leaving the Company")
            {
            }
            column(Station;"HR Employees"."Department Code")
            {
            }
            column(No;no)
            {
            }
            column(pageNo;CurrReport.PageNo)
            {
            }
            column(today;Today)
            {
            }
            column(User;UserId)
            {
            }
            column(Company_Picture;CompanyInfo.Picture)
            {
            }
            column(StatName;StaName)
            {
            }

            trigger OnAfterGetRecord()
            begin
                   no:=no+1;



                 Station.Reset;
                 Station.SetRange(Station.Code, "HR Employees"."Department Code");
                 if Station.Find('-') then
                  StaName:=Station.Name;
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

        no:=0;
    end;

    var
        "Termination Ground": Option " ",Resignation,Dismissal,Retirement,Deceased,Termination,"Retirement(Medical Grounds)",Desertion,Other;
        Termination: Text;
        no: Integer;
        CompanyInfo: Record "Company Information";
        Station: Record "Dimension Value";
        StaName: Text;
        Clear: Text;
        text: label 'Yes';
        Notext: label 'No';
}
