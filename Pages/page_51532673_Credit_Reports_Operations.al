#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532673 "Credit Reports Operations"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup("Loan Reports")
            {

                actions
                {
                    action("Loan Register")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Loan Register";
                    }
                    action("Loan Approved Schedule")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Loan Approved Schedule";
                    }
                    action("Loan Guarators Reports")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Loan Guarators Reports";
                    }
                    action("Loan Recoveries")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Loan Recoveries";
                    }
                    action("Member Deposits Loan Analysis")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Member Deposits Loan Analysis";
                    }
                    action("Loan Guaranteed")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Loan Guaranteed";
                    }
                    action("SASRA Loan Categorization")
                    {
                        ApplicationArea = All;
                        RunObject = Report "SASRA Loan Categorization";
                    }
                    action("Loans Defaulter Aging - SASRA")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Loans Defaulter Aging - SASRA";
                    }
                    action("Loan Repayment Dues")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Loan Repayment Dues";
                    }
                    action("Loans Provisioning Summary")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Loans Provisioning Summary";
                    }
                }
            }
        }
    }

    actions
    {
    }
}

