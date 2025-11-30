#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532682 "Teller Operations"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup("Cashier Transaction")
            {

                actions
                {
                    action("Cashier Transactions")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Cashier Transactions";
                    }
                    action("Treasury Cashier List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Treasury Cashier List";
                    }
                }
            }
        }
    }

    actions
    {
    }
}

