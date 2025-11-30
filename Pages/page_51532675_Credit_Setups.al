#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532675 "Credit Setups"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup("Credit Setups")
            {

                actions
                {
                    action("Product Factory List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Product Factory List";
                        RunPageView = where("Product Class Type" = const(Loan));
                    }
                    action("Loan Securities Set-Up")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Loan Securities Set-Up";
                    }
                    action("Loan Purpose")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Loan Purpose";
                    }
                }
            }
            cuegroup("General Setup")
            {

                actions
                {
                    action("Segment/County/Dividend/Signat")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Segment/County/Dividend/Signat";
                    }
                    action("Member Category")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Member Category";
                    }
                    action("Bank Code Structure")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Bank Code Structure";
                    }
                    action("Application Document Setup")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Application Document Setup";
                    }
                    action("Electrol Zones/Area Svr Center")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Electrol Zones/Area Svr Center";
                    }
                    action("General Set-Up")
                    {
                        ApplicationArea = All;
                        RunObject = Page "General Set-Up";
                    }
                }
            }
        }
    }

    actions
    {
    }
}

