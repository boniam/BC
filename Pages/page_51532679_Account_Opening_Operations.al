#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532679 "Account Opening Operations"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup(Membership)
            {

                actions
                {
                    action("Member Application Single List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Member Application Single List";
                    }
                    action("Member Application Group List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Member Application Group List";
                    }
                    action("Savings Account Application")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Savings Account Application";
                    }
                    action("Member Change List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Member Change List";
                    }
                }
            }
            cuegroup(Operations)
            {

                actions
                {
                    action("Account Transfer List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Account Transfer List";
                    }
                }
            }
            cuegroup("ATM Operations")
            {

                actions
                {
                    action("ATM Application List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "ATM Application List";
                    }
                    action("Approved ATM Application List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Approved ATM Application List";
                    }
                    action("ATM Linking Application List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "ATM Linking Application List";
                    }
                    action("Approved ATM Linking List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Approved ATM Linking List";
                    }
                }
            }
            cuegroup("Standing Order Management")
            {

                actions
                {
                    action("Standing Order List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Standing Order List";
                    }
                    action("Standing Order Register List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Standing Order Register List";
                    }
                    action("Standing Order Control List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Standing Order Control List";
                    }
                }
            }
        }
    }

    actions
    {
    }
}

