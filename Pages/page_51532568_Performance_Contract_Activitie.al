// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// Page 51532568 "Performance Contract Activitie"
// {
//     Editable = true;
//     PageType = List;
//    // SourceTable = "Performance Contract Activities";

//     layout
//     {
//         area(content)
//         {
//             repeater(Group)
//             {
//                 IndentationColumn = NameIndent;
//                 IndentationControls = "Activity Code", "Targets Description";
//                 ShowAsTree = false;
//                 field("Workplan Code"; Rec."Workplan Code")
//                 {
//                     ApplicationArea = All;
//                     Style = Strong;
//                     StyleExpr = NameEmphasize;
//                 }
//                 field("Activity Code"; Rec."Activity Code")
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Activity Code';
//                     Style = Strong;
//                     StyleExpr = NameEmphasize;
//                 }
//                 field("Targets Description"; Rec."Targets Description")
//                 {
//                     ApplicationArea = All;
//                     Style = Strong;
//                     StyleExpr = NameEmphasize;
//                 }
//                 field(Attributes; Attributes)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Type';
//                     Style = Strong;
//                     StyleExpr = NameEmphasize;
//                 }
//                 field(Actuals; Actuals)
//                 {
//                     ApplicationArea = All;
//                 }
//                 field(Comment; Comment)
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("General Note"; Rec."General Note")
//                 {
//                     ApplicationArea = All;
//                 }
//                 field("Account Type"; Rec."Account Type")
//                 {
//                     ApplicationArea = All;
//                     Style = Strong;
//                     StyleExpr = NoEmphasize;

//                     trigger OnValidate()
//                     begin
//                         UpdateControls;
//                     end;
//                 }
//                 field("No."; "No.")
//                 {
//                     ApplicationArea = All;
//                 }
//             }
//         }
//         area(factboxes)
//         {
//             systempart(Control2; Outlook)
//             {
//             }
//             systempart(Control1; Notes)
//             {
//             }
//         }
//     }

//     actions
//     {
//         area(processing)
//         {
//             group("F&unctions")
//             {
//                 Caption = 'F&unctions';
//                 Visible = false;
//                 action(IndentWorkPlan)
//                 {
//                     ApplicationArea = All;
//                     Caption = 'Indent Workplan Activities';
//                     Image = IndentChartOfAccounts;
//                     Promoted = true;
//                     PromotedCategory = Process;
//                     PromotedIsBig = true;
//                     RunObject = Codeunit "Workplan Indent";
//                 }
//                 action("Import Workplan Activities")
//                 {
//                     ApplicationArea = All;
//                     Image = Import;
//                     Promoted = true;
//                     PromotedCategory = Category4;
//                     RunObject = XMLport WorkPlan;
//                 }
//             }
//         }
//     }

//     var
//         [InDataSet]
//         NoEmphasize: Boolean;
//         [InDataSet]
//         NameEmphasize: Boolean;
//         [InDataSet]
//         NameIndent: Integer;
//         Text0001: label 'Convert to Workplan Activity [ %1-%2 ]to a Workplan Budget Entry?';
//         Text0002: label 'Workplan Budget Entry created for Workplan Activity [ %1-%2 ]';


//     procedure UpdateControls()
//     begin
//         /*
//         IF (Type = Type::"Begin-Total") OR (Type = Type::"End-Total") THEN
//         BEGIN
//             FieldEditable:=FALSE;
//         END ELSE
//         BEGIN
//             FieldEditable:=TRUE;
//         END;
//         */

//         //For Bold and Indentation
//         NoEmphasize := "Account Type" <> "account type"::"0";
//         NameIndent := Indentation;
//         NameEmphasize := "Account Type" <> "account type"::"0";

//     end;
// }

