#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532683 "Teller Reports Operations"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup(Reports)
            {

                actions
                {
                    action("Cashier Transactions Report")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Cashier Transactions";
                    }
                    action("Daily Cashier Summary")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Daily Cashier Summary";
                    }
                    action("Savings Register")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Savings Register";
                    }
                    action("Account Balances")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Account Balances";
                    }
                    action("Credit Register")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Credit Register";
                    }
                }
            }
        }
    }

    actions
    {
    }
}

