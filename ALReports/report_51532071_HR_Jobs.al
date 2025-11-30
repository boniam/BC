#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532071 "HR Jobs"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/HR Jobs.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("HR Jobs";"HR Jobs")
        {
            RequestFilterFields = "Job ID";
            column(ReportForNavId_9002; 9002)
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
            column(HR_Jobs_UserID;"HR Jobs".UserID)
            {
            }
            column(CI_Picture;CI.Picture)
            {
            }
            column(CI_Address;CI.Address)
            {
            }
            column(CI__Address_2______CI__Post_Code_;CI."Address 2"+' '+CI."Post Code")
            {
            }
            column(CI_City;CI.City)
            {
            }
            column(CI_PhoneNo;CI."Phone No.")
            {
            }
            column(HR_Jobs__Job_ID_;"HR Jobs"."Job ID")
            {
            }
            column(HR_Jobs__Job_Description_;"HR Jobs"."Job Description")
            {
            }
            column(HR_Jobs__No_of_Posts_;"HR Jobs"."No of Posts")
            {
            }
            column(HR_Jobs__Position_Reporting_to_;"HR Jobs"."Position Reporting to")
            {
            }
            column(HR_Jobs__Occupied_Positions_;"HR Jobs"."Occupied Positions")
            {
            }
            column(HR_Jobs__Vacant_Positions_;"HR Jobs"."Vacant Positions")
            {
            }
            column(HR_JobsCaption;HR_JobsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption;CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Job_StatisticsCaption;Job_StatisticsCaptionLbl)
            {
            }
            column(P_O__BoxCaption;P_O__BoxCaptionLbl)
            {
            }
            column(HR_Jobs__Job_ID_Caption;"HR Jobs".FieldCaption("HR Jobs"."Job ID"))
            {
            }
            column(HR_Jobs__Job_Description_Caption;"HR Jobs".FieldCaption("HR Jobs"."Job Description"))
            {
            }
            column(HR_Jobs__No_of_Posts_Caption;"HR Jobs".FieldCaption("HR Jobs"."No of Posts"))
            {
            }
            column(HR_Jobs__Position_Reporting_to_Caption;"HR Jobs".FieldCaption("HR Jobs"."Position Reporting to"))
            {
            }
            column(HR_Jobs__Occupied_Positions_Caption;"HR Jobs".FieldCaption("HR Jobs"."Occupied Positions"))
            {
            }
            column(HR_Jobs__Vacant_Positions_Caption;"HR Jobs".FieldCaption("HR Jobs"."Vacant Positions"))
            {
            }

            trigger OnAfterGetRecord()
            begin
                                 "HR Jobs".Validate("HR Jobs"."Vacant Positions");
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
        CI.Reset;
        CI.Get();
        CI.CalcFields(CI.Picture);
    end;

    var
        CI: Record "Company Information";
        HR_JobsCaptionLbl: label 'HR Jobs';
        CurrReport_PAGENOCaptionLbl: label 'Page';
        Job_StatisticsCaptionLbl: label 'HR Job Statistics';
        P_O__BoxCaptionLbl: label 'P.O. Box';
        MyUserID: Text;
        UserSetup: Record "User Setup";
}
