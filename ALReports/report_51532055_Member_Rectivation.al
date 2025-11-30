#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532055 "Member Rectivation"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Member Rectivation.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Reactivation logs1";"Reactivation logs1")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(Id_Reactivationlogs1;"Reactivation logs1".Id)
            {
            }
            column(Name_Reactivationlogs1;"Reactivation logs1".Name)
            {
            }
            column(MemberNo_Reactivationlogs1;"Reactivation logs1"."Member No.")
            {
            }
            column(ReactivatedByname_Reactivationlogs1;"Reactivation logs1"."Reactivated By name")
            {
            }
            column(ReactivatedByMemberNo_Reactivationlogs1;"Reactivation logs1"."Reactivated By userID")
            {
            }
            column(DateOfReactivation_Reactivationlogs1;"Reactivation logs1"."Date Of Reactivation")
            {
            }
            column(StaffNo_Reactivationlogs1;"Reactivation logs1"."Staff No.")
            {
            }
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
}
