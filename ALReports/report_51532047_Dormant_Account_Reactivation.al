#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532047 "Dormant Account Reactivation"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Dormant Account Reactivation.rdlc';

    dataset
    {
        dataitem("Reactivate/Deactivate Header";"Reactivate/Deactivate Header")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(IDNo_ReactivateDeactivateHeader;"Reactivate/Deactivate Header"."ID No.")
            {
            }
            column(MemberNo_ReactivateDeactivateHeader;"Reactivate/Deactivate Header"."Member No.")
            {
            }
            column(Status_ReactivateDeactivateHeader;"Reactivate/Deactivate Header".Status)
            {
            }
            column(AccountStatus_ReactivateDeactivateHeader;"Reactivate/Deactivate Header"."Account Status")
            {
            }
            column(PayrollStaffNoFarmNo_ReactivateDeactivateHeader;"Reactivate/Deactivate Header"."Payroll/Staff No./Farm No.")
            {
            }
            column(FirstName_ReactivateDeactivateHeader;"Reactivate/Deactivate Header"."First Name")
            {
            }
            column(SecondName_ReactivateDeactivateHeader;"Reactivate/Deactivate Header"."Second Name")
            {
            }
            column(LastName_ReactivateDeactivateHeader;"Reactivate/Deactivate Header"."Last Name")
            {
            }
            column(MemberSegment_ReactivateDeactivateHeader;"Reactivate/Deactivate Header"."Member Segment")
            {
            }
            column(AccountNo_ReactivateDeactivateHeader;"Reactivate/Deactivate Header"."Account No.")
            {
            }
            column(Name_ReactivateDeactivateHeader;"Reactivate/Deactivate Header".Name)
            {
            }
            column(name;CompanyInformation.Name)
            {
            }
            column(picture;CompanyInformation.Picture)
            {
            }
            column(AMT;AMT)
            {
            }

            trigger OnAfterGetRecord()
            begin
                SavingsLedgerEntry.Reset;
                SavingsLedgerEntry.SetRange("Customer No.","Reactivate/Deactivate Header"."Account No.");
                if SavingsLedgerEntry.Find('+') then begin
                  AMT:=Abs(SavingsLedgerEntry.Amount);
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
        if CompanyInformation.Get then CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        AMT: Decimal;
}
