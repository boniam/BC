#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532042 "AGM Attendance"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/AGM Attendance.rdlc';

    dataset
    {
        dataitem("Attendance Verification Detail";"Attendance Verification Detail")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(EntryNo_AttendanceVerificationDetail;"Attendance Verification Detail"."Entry No.")
            {
            }
            column(Name_AttendanceVerificationDetail;"Attendance Verification Detail".Name)
            {
            }
            column(AccountNo_AttendanceVerificationDetail;"Attendance Verification Detail"."Account No.")
            {
            }
            column(FarmNo_AttendanceVerificationDetail;"Attendance Verification Detail"."Farm No")
            {
            }
            column(Section_AttendanceVerificationDetail;"Attendance Verification Detail".Section)
            {
            }
            column(picture;CompanyInformation.Picture)
            {
            }
            column(email;CompanyInformation."E-Mail")
            {
            }
            column(name;CompanyInformation.Name)
            {
            }

            trigger OnPreDataItem()
            begin
                if  CompanyInformation.Get then CompanyInformation.CalcFields(Picture);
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
