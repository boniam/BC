#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532262 "Agent Transaction Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Agent Transaction Report.rdlc';

    dataset
    {
        dataitem("Agent Transactions"; "Agent Transactions Two")
        {
            column(ReportForNavId_1; 1)
            {
            }
            column(Transaction_Date; "Agent Transactions"."Transaction Time")
            {
            }
            column(Agent_Code; "Agent Transactions"."Agent Code")
            {
            }
            column(Document_No; "Agent Transactions"."Document No.")
            {
            }
            column(Account_No; "Agent Transactions"."Account No.")
            {
            }
            column(Name; "Agent Transactions"."Account Name")
            {
            }
            column(Transaction_Type; "Agent Transactions"."Transaction Type")
            {
            }
            column(Description; "Agent Transactions".Description)
            {
            }
            column(Amount; "Agent Transactions".Amount)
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
