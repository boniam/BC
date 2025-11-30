#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532252 "Spouse Details"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Spouse Details.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Next of KIN";"Next of KIN")
        {
            DataItemTableView = where(Beneficiary=filter(true));
            RequestFilterFields = "Account No";
            column(ReportForNavId_1; 1)
            {
            }
            column(CName;Company.Name)
            {
            }
            column(CAddress;Company.Address)
            {
            }
            column(CPicture;Company.Picture)
            {
            }
            column(MemberNo;"Next of KIN"."Account No")
            {
            }
            column(MemberName;MemberName)
            {
            }
            column(MemberPayroll;MemberPayroll)
            {
            }
            column(SpauseName;"Next of KIN".Name)
            {
            }
            column(MobileNo;"Next of KIN".Telephone)
            {
            }
            column(Address;"Next of KIN".Address)
            {
            }
            column(Relation;"Next of KIN".Relationship)
            {
            }

            trigger OnAfterGetRecord()
            begin
                if Members.Get("Next of KIN"."Account No") then begin
                  MemberName:=Members.Name;
                  MemberPayroll:=Members."Payroll/Staff No./Farm No.";
                  end;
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
        Company.Get;
        Company.CalcFields(Picture);
    end;

    var
        MemberName: Text;
        MemberPayroll: Code[20];
        Company: Record "Company Information";
        Members: Record Members;
}
