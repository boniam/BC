// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// PageExtension 51532367 pageextension70000239 extends "Purchase Line FactBox"
// {
//     layout
//     {
//        // addafter("STRSUBSTNO('%1',PurchInfoPaneMgt.CalcNoOfPurchLineDisc(Rec))")

//         addafter("STRSUBSTNO('%1',PurchInfoPaneMgt.CalcNoOfPurchLineDisc(Rec))")    
//         {
//             field("STRSUBSTNO('%1',BudgetaryControl.PaneMgt(Rec,0))"; StrSubstNo('%1', BudgetaryControl.PaneMgt(Rec, 0)))
//             {
//                 ApplicationArea = All;
//                 Caption = 'Budgeted Amount';
//             }
//             field("STRSUBSTNO('%1',BudgetaryControl.PaneMgt(Rec,2))"; StrSubstNo('%1', BudgetaryControl.PaneMgt(Rec, 2)))
//             {
//                 ApplicationArea = All;
//                 Caption = 'Committed Amount';
//             }
//             field("STRSUBSTNO('%1',BudgetaryControl.PaneMgt(Rec,1))"; StrSubstNo('%1', BudgetaryControl.PaneMgt(Rec, 1)))
//             {
//                 ApplicationArea = All;
//                 Caption = 'Actual Amounts';
//             }
//             field("STRSUBSTNO('%1',BudgetaryControl.PaneMgt(Rec,0)-BudgetaryControl.PaneMgt(Rec,2)-BudgetaryControl.PaneMgt(Rec,1))"; StrSubstNo('%1', BudgetaryControl.PaneMgt(Rec, 0) - BudgetaryControl.PaneMgt(Rec, 2) - BudgetaryControl.PaneMgt(Rec, 1)))
//             {
//                 ApplicationArea = All;
//                 Caption = 'Balance';
//             }
//             field("Amount Including VAT"; Rec."Amount Including VAT")
//             {
//                 ApplicationArea = All;
//                 Caption = 'Line Amount';
//             }
//         }
//     }

//     var
//         BudgetaryControl: Codeunit UnknownCodeunit39005484;
// }
//TODO