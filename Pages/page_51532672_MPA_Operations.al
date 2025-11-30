#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532672 "MPA Operations"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup("Member Information")
            {

                actions
                {
                    action("Member List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Member Single List";
                    }
                    action("Account List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Savings Account List";
                    }
                }
            }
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
        }
    }

    actions
    {
    }
}

