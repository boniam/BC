#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532120 "PR Bank Summary"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/PR Bank Summary.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("HR Bank Summary";"HR Bank Summary")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(StaffNo_PRBankSummary;"HR Bank Summary"."Staff No.")
            {
            }
            column(Amount_PRBankSummary;"HR Bank Summary".Amount)
            {
            }
            column(PayrollPeriod_PRBankSummary;"HR Bank Summary"."Payroll Period")
            {
            }
            column(BranchCode_PRBankSummary;"HR Bank Summary"."Branch Code")
            {
            }
            column(BranchName_PRBankSummary;"HR Bank Summary"."Branch Name")
            {
            }
            column(BankCode_PRBankSummary;"HR Bank Summary"."Bank Code")
            {
            }
            column(BankName_PRBankSummary;"HR Bank Summary"."Bank Name")
            {
            }
            column(CompInfoName;CompInfo.Name)
            {
            }
            column(CompInfoAddress;CompInfo.Address)
            {
            }
            column(CompInfoCity;CompInfo.City)
            {
            }
            column(CompInfoPicture;CompInfo.Picture)
            {
            }
            column(CompInfoEMail;CompInfo."E-Mail")
            {
            }
            column(CompInfoHomePage;CompInfo."Home Page")
            {
            }
            column(Num;Num)
            {
            }
            column(StaffName;StaffName)
            {
            }

            trigger OnAfterGetRecord()
            begin
                UserSetup.Reset;
                UserSetup.SetRange(UserSetup."User ID",UserId);
                if UserSetup.Find('-') then
                  begin
                   if UserSetup."Allow Payroll"=false then
                     Error('You have no rights')
                    end;
                Num+=1;

                HREmp.Reset;
                if HREmp.Get("HR Bank Summary"."Staff No.") then
                begin
                    StaffName:=UpperCase(HREmp."Full Name");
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

    var
        CompInfo: Record "Company Information";
        Num: Decimal;
        StaffName: Text;
        HREmp: Record "HR Employees";
        UserSetup: Record "User Setup";
}
