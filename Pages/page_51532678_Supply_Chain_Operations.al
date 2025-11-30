#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532678 "Supply Chain Operations"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup("Purchase Requistitions")
            {

                actions
                {
                    action("Purchase Requisitions")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Purchase Requisitions";
                    }
                    action("RFQ List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "RFQ List";
                    }
                }
            }
            cuegroup("Store Requisitions")
            {

                actions
                {
                    action("Store Requisitions List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Store Requisitions List";
                    }
                    action("Posted Stores Requisition")
                    {
                        ApplicationArea = All;
                        RunObject = Page "ATM Transactions (ONLY)";
                    }
                }
            }
            cuegroup("Procurement Plan")
            {

                actions
                {
                    action("Procurement Methods List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Procurement Methods List";
                    }
                    action("Workplan List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Workplan List";
                    }
                    action("Workplan Activities")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Workplan Activities";
                    }
                    action("Tender Plan List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Tender Plan List";
                    }
                }
            }
            cuegroup("Order Processing")
            {
                //CueGroupLayout = Columns;

                actions
                {
                    action(Vendors)
                    {
                        ApplicationArea = All;
                        RunObject = Page "Vendor List";
                    }
                    action("Purchase Order List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Purchase Order List";
                    }
                }
            }
        }
    }

    actions
    {
    }
}

