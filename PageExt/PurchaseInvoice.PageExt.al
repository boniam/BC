// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// PageExtension 51532106 pageextension70000026 extends "Purchase Invoice"
// {
//     layout
//     {
//         modify(Status)
//         {
//             Editable = false;
//         }

//         //Unsupported feature: Property Deletion (Importance) on ""Purchaser Code"(Control 10)".


//         //Unsupported feature: Property Deletion (Importance) on ""Responsibility Center"(Control 115)".

//         modify("Shortcut Dimension 1 Code")
//         {
//             Visible = false;
//         }
//         modify("Shortcut Dimension 2 Code")
//         {
//             Visible = false;
//         }
//         addafter("Responsibility Center")
//         {
//             field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
//             {
//                 ApplicationArea = All;

//                 trigger OnValidate()
//                 begin
//                     ShortcutDimension1CodeOnAfterV;
//                 end;
//             }
//             field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
//             {
//                 ApplicationArea = All;

//                 trigger OnValidate()
//                 begin
//                     ShortcutDimension2CodeOnAfterV;
//                 end;
//             }
//         }
//         addafter(Status)
//         {
//             field("Posting Description"; Rec."Posting Description")
//             {
//                 ApplicationArea = All;
//             }
//         }
//         addfirst(FactBoxes)
//         {
//             part(Control73; "Purchase Line Budget FactBox")
//             {
//                 Provider = "54";
//                 SubPageLink = "Document No." = field("Document No."),
//                               "Line No." = field("Line No.");
//             }
//         }
//     }
//     actions
//     {

//         //Unsupported feature: Property Insertion (RunObject) on "Comment(Action 13)".


//         //Unsupported feature: Property Insertion (RunPageLink) on "Comment(Action 13)".

//         modify(Comment)
//         {
//             Visible = false;
//         }


//         //Unsupported feature: Code Modification on ""Copy Document"(Action 62).OnAction".

//         //trigger OnAction()
//         //Parameters and return type have not been exported.
//         //>>>> ORIGINAL CODE:
//         //begin
//         /*
//         CopyPurchDoc.SetPurchHeader(Rec);
//         CopyPurchDoc.RUNMODAL;
//         CLEAR(CopyPurchDoc);
//         IF GET("Document Type","No.") THEN;
//         */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//         /*
//         #1..3
//         */
//         //end;


//         //Unsupported feature: Code Modification on "SendApprovalRequest(Action 142).OnAction".

//         //trigger OnAction()
//         //Parameters and return type have not been exported.
//         //>>>> ORIGINAL CODE:
//         //begin
//         /*
//         IF ApprovalsMgmt.CheckPurchaseApprovalsWorkflowEnabled(Rec) THEN
//           ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);
//         */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//         /*
//         PurchaseLine.RESET;
//         PurchaseLine.SETRANGE("Document No.","No.");
//         PurchaseLine.SETFILTER("Order No.",'%1','');
//         IF PurchaseLine.FINDSET THEN
//          // PurchaseLine.TESTFIELD(Committed);   //Commented because of error(Ojay)

//         IF ApprovalsMgmt.CheckPurchaseApprovalsWorkflowEnabled(Rec) THEN
//           ApprovalsMgmt.OnSendPurchaseDocForApproval(Rec);
//         */
//         //end;
//         addafter(Action137)
//         {
//             action("Check Budget Availability")
//             {
//                 ApplicationArea = All;
//                 Image = Balance;
//                 Promoted = true;
//                 PromotedCategory = Category5;
//                 PromotedIsBig = true;

//                 trigger OnAction()
//                 begin
//                     PurchaseLine.Reset;
//                     PurchaseLine.SetRange("Document No.", Rec."No.");
//                     PurchaseLine.SetFilter("Order No.", '<>%1', '');
//                     if PurchaseLine.FindSet then Error('Invoice Linked to order please proceed to post the document');

//                     BCSetup.Get;
//                     if not BCSetup.Mandatory then
//                         exit;

//                     if Rec.Status = Rec.Status::Released then
//                         Error('This document has already been released. This functionality is available for open documents only');
//                     if SomeLinesCommitted then begin
//                         if not Confirm('Some or All the Lines Are already Committed do you want to continue', true, Rec."Document Type") then
//                             Error('Budget Availability Check and Commitment Aborted');
//                         DeleteCommitment.Reset;
//                         DeleteCommitment.SetRange(DeleteCommitment."Document Type", DeleteCommitment."document type"::PurchInvoice);
//                         DeleteCommitment.SetRange(DeleteCommitment."Document No.", Rec."No.");
//                         DeleteCommitment.DeleteAll;
//                     end;
//                     Commitment.CheckPurchase(Rec);
//                     Message('Budget Availability Checking Complete');
//                 end;
//             }
//             action("Cancel Budget Commitment")
//             {
//                 ApplicationArea = All;
//                 Image = CancelAllLines;
//                 Promoted = true;
//                 PromotedCategory = Category5;
//                 PromotedIsBig = true;

//                 trigger OnAction()
//                 var
//                     PurchLine: Record "Purchase Line";
//                 begin

//                     if not Confirm('Are you sure you want to Cancel All Commitments Done for this document', true, Rec."Document Type") then
//                         Error('Budget Availability Check and Commitment Aborted');

//                     DeleteCommitment.Reset;
//                     DeleteCommitment.SetRange(DeleteCommitment."Document Type", DeleteCommitment."document type"::PurchInvoice);
//                     DeleteCommitment.SetRange(DeleteCommitment."Document No.", Rec."No.");
//                     DeleteCommitment.DeleteAll;
//                     //Tag all the Purchase Line entries as Uncommitted
//                     PurchLine.Reset;
//                     PurchLine.SetRange(PurchLine."Document Type", Rec."Document Type");
//                     PurchLine.SetRange(PurchLine."Document No.", Rec."No.");
//                     if PurchLine.Find('-') then begin
//                         repeat
//                             PurchLine.Committed := false;
//                             PurchLine.Modify;
//                         until PurchLine.Next = 0;
//                     end;

//                     Message('Commitments Cancelled Successfully for Doc. No %1', Rec."No.");
//                 end;
//             }
//         }
//         addafter(RemoveFromJobQueue)
//         {
//             action(Invoice)
//             {
//                 ApplicationArea = All;
//                 Image = Document;
//                 Promoted = true;

//                 trigger OnAction()
//                 begin
//                     DMS.Reset;
//                     DMS.SetRange(DMS.Key, DMS.Key::Invoice);
//                     if DMS.Find('-') then begin
//                         Hyperlink(DMS."url path" + Rec."No.");
//                     end;
//                 end;
//             }
//         }
//     }


//     //Unsupported feature: Property Modification (Subtype) on "UserMgt(Variable 1004)".

//     //var
//     //>>>> ORIGINAL VALUE:
//     //UserMgt : "User Setup Management";
//     //Variable type has not been exported.
//     //>>>> MODIFIED VALUE:
//     //UserMgt : UnknownCodeunit39005487;
//     //Variable type has not been exported.

//     var
//         Commitment: Codeunit UnknownCodeunit39005484;
//         BCSetup: Record UnknownRecord39005476;
//         DeleteCommitment: Record UnknownRecord39005477;
//         PurchaseLine: Record "Purchase Line";
//         DMS: Record UnknownRecord39004241;


//     //Unsupported feature: Code Modification on "OnNewRecord".

//     //trigger OnNewRecord(BelowxRec: Boolean)
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     "Responsibility Center" := UserMgt.GetPurchasesFilter;
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     "Responsibility Center" := UserMgt.GetPurchasesFilter;
//      //Add dimensions if set by default here
//      "Shortcut Dimension 1 Code":=UserMgt.GetSetDimensions(USERID,1);
//      VALIDATE("Shortcut Dimension 1 Code");
//      "Shortcut Dimension 2 Code":=UserMgt.GetSetDimensions(USERID,2);
//      VALIDATE("Shortcut Dimension 2 Code");
//     */
//     //end;

//     procedure LinesCommitted() Exists: Boolean
//     var
//         PurchLines: Record "Purchase Line";
//     begin
//         if BCSetup.Get() then begin
//             if not BCSetup.Mandatory then begin
//                 Exists := false;
//                 exit;
//             end;
//         end else begin
//             Exists := false;
//             exit;
//         end;
//         if BCSetup.Get then begin
//             Exists := false;
//             PurchLines.Reset;
//             PurchLines.SetRange(PurchLines."Document Type", Rec."Document Type");
//             PurchLines.SetRange(PurchLines."Document No.", Rec."No.");
//             PurchLines.SetRange(PurchLines.Committed, false);
//             if PurchLines.Find('-') then
//                 Exists := true;
//         end else
//             Exists := false;
//     end;

//     procedure SomeLinesCommitted() Exists: Boolean
//     var
//         PurchLines: Record "Purchase Line";
//     begin
//         if BCSetup.Get then begin
//             Exists := false;
//             PurchLines.Reset;
//             PurchLines.SetRange(PurchLines."Document Type", Rec."Document Type");
//             PurchLines.SetRange(PurchLines."Document No.", Rec."No.");
//             PurchLines.SetRange(PurchLines.Committed, true);
//             if PurchLines.Find('-') then
//                 Exists := true;
//         end else
//             Exists := false;//TODO
//     end;
// }
