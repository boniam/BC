#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532263 "Agent Application"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem("Agent Applications"; "Agent Applications Two")
        {
            DataItemTableView = sorting("Agent Code") order(ascending);
            // RequestFilterFields = "Agent Code","Approval Status","Date Entered";
            column(ReportForNavId_1; 1)
            {
            }
            column(Agent_Code; "Agent Applications"."Agent Code")
            {
            }
            column(Name; "Agent Applications".Name)
            {
            }
            column(Account; "Agent Applications".Account)
            {
            }
            column(Mobile_Number; "Agent Applications"."Mobile No")
            {
            }
            column(D_O_B; "Agent Applications"."Date of Birth")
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
