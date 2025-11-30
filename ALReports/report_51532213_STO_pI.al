#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532213 "STO pI"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/STO pI.rdlc';

    dataset
    {
        dataitem(StandingOrderHeader; "Standing Order Header")
        {
            column(ReportForNavId_1; 1)
            {
            }

            trigger OnAfterGetRecord()
            var
                STOpI: Codeunit "Gen. Jnl.-Post New";
            begin
                //TODO STOpI.STOProcess(StandingOrderHeader, NextRunDate);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Next Run Date:"; NextRunDate)
                {
                    ApplicationArea = All;
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        NextRunDate: Date;
}
