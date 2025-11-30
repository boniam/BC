// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// PageExtension 51532292 pageextension70000164 extends "Transfer List" 
// {
//     layout
//     {

//         //Unsupported feature: Code Insertion on ""Shortcut Dimension 1 Code"(Control 10)".

//         //trigger OnLookup(var Text: Text): Boolean
//         //begin
//             /*
//             DimMgt.LookupDimValueCodeNoUpdate(1);
//             */
//         //end;


//         //Unsupported feature: Code Insertion on ""Shortcut Dimension 2 Code"(Control 12)".

//         //trigger OnLookup(var Text: Text): Boolean
//         //begin
//             /*
//             DimMgt.LookupDimValueCodeNoUpdate(2);
//             */
//         //end;
//     }
//     actions
//     {

//         //Unsupported feature: Property Modification (Name) on "Post(Action 1102601019)".


//         //Unsupported feature: Property Insertion (RunObject) on "Post(Action 1102601019)".


//         //Unsupported feature: Property Modification (Name) on "PostAndPrint(Action 1102601020)".


//         //Unsupported feature: Property Insertion (RunObject) on "PostAndPrint(Action 1102601020)".

//         modify(Post)
//         {
//             Visible = false;
//         }
//         modify(PostAndPrint)
//         {
//             Visible = false;
//         }
//     }

//     var
//         DimMgt: Codeunit DimensionManagement;
// }
//TODO
