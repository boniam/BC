#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532681 "Chief Teller Operations"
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
                        RunObject = Page "Cashier Transactions List";
                    }
                    action("Posted Cashier Trans List")
                    {
                        ApplicationArea = All;
                        RunObject = Page "Posted Cashier Trans List";
                    }
                }
            }
            cuegroup("Treasury Transactions")
            {
                //TODO cuegroup("Bankers Application List")




                actions
                {
                    action("Bankers Application List")
                    {
                        ApplicationArea = All;
                        //TODO  RunObject = Page "Bankers Application List";
                    }
                }
            }

            //     actions
            //     {
            //         action("Treasury Cashier List")
            //         {
            //             ApplicationArea = All;
            //           //TODO  RunObject = Page "Treasury Cashier List";
            //         }
            //     }
            // }
            // cuegroup("Salary processing")
            //{
        }
    }
    actions
    {
        // action("Salary Lists")
        // {
        //     ApplicationArea = All;
        //   //TODO  RunObject = Page "Salary Lists";
        // }
    }
}
// cuegroup("Loan Posting")
// {

//             actions
//             {
//                 action("Loan Disbursement")
//                 {
//                     ApplicationArea = All;
//                    // RunObject = Page "Loan Disbursement List";
//                    // RunPageView = where(Posted = const(false));
//                 }
//             }
//         }
//     }
// }

// actions
//{
//}
//}

