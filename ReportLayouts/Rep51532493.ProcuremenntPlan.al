report 51532516 "Procuremennt Plan"
{
    Caption = 'Procuremennt Plan';
    DefaultLayout = RDLC;
    RDLCLayout = '.alpackages/ReportLayouts/Procuremennt Plan.rdl';
    dataset
    {
        dataitem(WorkplanActivities; "Workplan Activities")
        {
            RequestFilterFields = "Budget Filter";

            column(Activity_Code; "Activity Code")
            {

            }
            column(Activity_Description; "Activity Description")
            {

            }
            column(Type; Type)
            {

            }
            column(Unit; "Unit of Measure")
            {

            }
            column(Quantity; Quantity)
            {

            }
            column(Amount_to_Transfer; "Amount to Transfer")
            {

            }
            column(Proc__Method_No_; "Proc. Method No.")
            {

            }
            column(PreqQualification; '')
            {

            }
            column(Prequalification; PrequalificationVar)
            {

            }
            // column("MonthofCriteriaApprbyBrd"; "Month of Criteria Appr by Brd")
            // {

            // }

            // column("MonthofBidInvitation"; "Month of Bid Invitation")
            // {

            // }
            // column("MonthofBidClosing"; "Month of Bid Closing")
            // {

            // }

            // column("MonthofBidOpeningEval"; "Month of Bid Opening/Eval")
            // {

            // }

            // column("MonthofBardAppAwardofBid"; "Month of Bard App/Award of Bid")
            // {

            // }
            column(Status; Status)
            {


            }
            column(FinancialYear; FinancialYear)
            {

            }
            trigger OnAfterGetRecord()
            begin
                // if Prequalification then
                //     PrequalificationVar := 'Yes'
                // else
                //     PrequalificationVar := 'No';


                FinancialYear := "Budget Filter";
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        PrequalificationVar, FinancialYear : Text;
}
