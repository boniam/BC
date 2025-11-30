#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532671 "Loan Process Operations"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup("Loan Processing")
            {

                actions
                {
                    action("Loan Application")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Loan Application List";
                    }
                    action("Loan Disbursement")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Loan Disbursement List";
                        RunPageView = where(Posted = const(false));
                    }
                    action("Collateral Register - List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Collateral Register - List";
                    }
                }
            }
            cuegroup("Loans Processed")
            {

                actions
                {
                    action("Posted Loans")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Loan Posted List";
                    }
                    action("Posted Loan Disbursements")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Loan Disbursement List";
                        RunPageView = where(Posted = const(true));
                    }
                }
            }
        }
    }

    actions
    {
    }
}

