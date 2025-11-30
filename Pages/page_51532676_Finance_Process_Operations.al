#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532676 "Finance Process Operations"
{
    PageType = CardPart;

    layout
    {
        area(content)
        {
            cuegroup(RECONCILATION)
            {

                actions
                {
                    action("Bank Account List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Bank Account List";
                    }
                    action("Payment. Reconciliation Journals")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Pmt. Reconciliation Journals";
                    }
                    action("Bank Acc. Reconciliation List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Bank Acc. Reconciliation List";
                    }
                    action("Posted Payment Reconciliations")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Posted Payment Reconciliations";
                    }
                    action("Bank Acc. Reconciliation Detail Trial Bal.")
                    {
                        ApplicationArea = All;
                        RunObject = Report "Bank Account - Check Details";
                    }
                }
            }
            cuegroup("JOURNAL ENTRIES")
            {

                actions
                {
                    action("General Journal Template List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "General Journal Template List";
                        RunPageView = where(Type = const(General));
                    }
                    action("Sales Journal Template List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "General Journal Template List";
                        RunPageView = where(Type = const(Sales));
                    }
                    action("Purchases Journal Template List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "General Journal Template List";
                        RunPageView = where(Type = const(Purchases));
                    }
                    action("Cash Receipts Journal Template List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "General Journal Template List";
                        RunPageView = where(Type = const("Cash Receipts"));
                    }
                    action("Payments Journal Template List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "General Journal Template List";
                        RunPageView = where(Type = const(Payments));
                    }
                    action("Assets Journal Template List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "General Journal Template List";
                        RunPageView = where(Type = const(Assets));
                    }
                    action("Intercompany Journal Template List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "General Journal Template List";
                        RunPageView = where(Type = const(Intercompany));
                    }
                }
            }
            cuegroup(BUDGETING)
            {

                actions
                {
                    action("G/L Budget Names")
                    {
                        ApplicationArea = All;
                        RunObject = Page "G/L Budget Names";
                    }
                    action("Budget Report")
                    {
                        ApplicationArea = All;
                        RunObject = Report Budget;
                    }
                }
            }
        }
    }

    actions
    {
    }
}

