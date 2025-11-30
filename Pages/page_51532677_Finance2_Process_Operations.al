#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532677 "Finance2  Process Operations"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup("TREASURY MANAGEMENT")
            {

                actions
                {
                    action("Main Treasury List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Main Treasury List";
                    }
                    action("Branch Treasury List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Branch Treasury List";
                    }
                    action("Bank Account List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Bank Account List";
                    }
                }
            }
            cuegroup("CHECK OFF")
            {

                actions
                {
                    action("Checkoff Advice Header List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Checkoff Advice Header List";
                    }
                    action("Checkoff Buffer")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Checkoff Buffer";
                    }
                    action("Checkoff Header List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Checkoff Header List";
                    }
                }
            }
            cuegroup(RECEIPTING)
            {

                actions
                {
                    action("Receipts List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Receipts List";
                    }
                }
            }
            cuegroup(PAYMENTS)
            {

                actions
                {
                    action("Payment Vouchers List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Payment Vouchers List";
                    }
                    action("Petty Cash Vouchers List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Petty Cash Vouchers List";
                    }
                    action("Payment Voucher Board List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Payment Voucher Board List";
                    }
                    action("Payment Voucher Staff List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Payment Voucher Staff List";
                    }
                }
            }
        }
    }

    actions
    {
    }
}

