// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// PageExtension 51532260 pageextension70000132 extends "Mini Posted Sales Credit Memo" 
// {
//     actions
//     {

//         //Unsupported feature: Property Modification (Name) on "Print(Action 13)".


//         //Unsupported feature: Property Modification (Name) on "Email(Action 62)".


//         //Unsupported feature: Code Modification on "Print(Action 13).OnAction".

//         //trigger OnAction()
//         //Parameters and return type have not been exported.
//         //>>>> ORIGINAL CODE:
//         //begin
//             /*
//             SalesCrMemoHeader := Rec;
//             CurrPage.SETSELECTIONFILTER(SalesCrMemoHeader);
//             SalesCrMemoHeader.PrintRecords(TRUE);
//             */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//             /*
//             SalesCrMemoHeader := Rec;
//             CurrPage.SETSELECTIONFILTER(SalesCrMemoHeader);
//             SalesCrMemoHeader.PrintRecords(NOT AllowDotNetAddIn);
//             */
//         //end;


//         //Unsupported feature: Code Insertion (VariableCollection) on ""&Email"(Action 62).OnAction".

//         //trigger (Variable: ReportDistributionManagement)()
//         //Parameters and return type have not been exported.
//         //begin
//             /*
//             */
//         //end;


//         //Unsupported feature: Code Modification on "Email(Action 62).OnAction".

//         //trigger OnAction()
//         //Parameters and return type have not been exported.
//         //>>>> ORIGINAL CODE:
//         //begin
//             /*
//             SalesCrMemoHeader := Rec;
//             CurrPage.SETSELECTIONFILTER(SalesCrMemoHeader);
//             SalesCrMemoHeader.EmailRecords(TRUE);
//             */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//             /*
//             ReportDistributionManagement.EmailDocumentReport(Rec);
//             */
//         //end;
//     }

//     var
//         ReportDistributionManagement: Codeunit "Report Distribution Management";

//     var
//         FileManagement: Codeunit "File Management";

//     var
//         [InDataSet]
//         AllowDotNetAddIn: Boolean;


//     //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

//     //trigger (Variable: FileManagement)()
//     //Parameters and return type have not been exported.
//     //begin
//         /*
//         */
//     //end;


//     //Unsupported feature: Code Modification on "OnOpenPage".

//     //trigger OnOpenPage()
//     //>>>> ORIGINAL CODE:
//     //begin
//         /*
//         SetSecurityFilterOnRespCenter;
//         */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin//TODO
//         /*
//         SetSecurityFilterOnRespCenter;

//         AllowDotNetAddIn := FileManagement.CanRunDotNetOnClient;
//         */
//     //end;
// }
