// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// PageExtension 51532262 pageextension70000134 extends "Mini Sales Quotes List" 
// {
//     actions
//     {

//         //Unsupported feature: Code Insertion (VariableCollection) on "Email(Action 21).OnAction".

//         //trigger (Variable: ReportDistributionManagement)()
//         //Parameters and return type have not been exported.
//         //begin
//             /*
//             */
//         //end;


//         //Unsupported feature: Code Modification on "Email(Action 21).OnAction".

//         //trigger OnAction()
//         //Parameters and return type have not been exported.
//         //>>>> ORIGINAL CODE:
//         //begin
//             /*
//             MiniLinesInstructionMgt.SalesCheckAllLinesHaveQuantityAssigned(Rec);
//             DocPrint.EmailSalesHeader(Rec);
//             */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//             /*
//             MiniLinesInstructionMgt.SalesCheckAllLinesHaveQuantityAssigned(Rec);
//             ReportDistributionManagement.EmailDocumentReport(Rec);
//             */
//         //end;
//     }

//     var
//         ReportDistributionManagement: Codeunit "Report Distribution Management";
// }
//TODO