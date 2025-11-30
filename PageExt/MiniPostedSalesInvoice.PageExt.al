// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// PageExtension 51532256 pageextension70000128 extends "Mini Posted Sales Invoice" 
// {
//     actions
//     {

//         //Unsupported feature: Code Modification on "SendCustom(Action 35).OnAction".

//         //trigger OnAction()
//         //Parameters and return type have not been exported.
//         //>>>> ORIGINAL CODE:
//         //begin
//             /*
//             SalesInvoiceHeader := Rec;
//             CurrPage.SETSELECTIONFILTER(SalesInvoiceHeader);
//             // Call SendRecords to open sending profile dialog
//             SalesInvoiceHeader.SendRecords;
//             */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//             /*
//             SalesInvoiceHeader := Rec;
//             CurrPage.SETSELECTIONFILTER(SalesInvoiceHeader);
//             SalesInvoiceHeader.SendRecords;
//             */
//         //end;
//     }
// }//TODO
