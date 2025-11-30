// #pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
// Codeunit 51532103 "Approvals Mgmt.1535"
// {

//     Permissions = TableData "Approval Entry" = Rimd,
//                   TableData "Approval Comment Line" = rimd,
//                   TableData "Posted Approval Entry" = rimd,
//                   TableData "Posted Approval Comment Line" = rimd,
//                   TableData "Overdue Approval Entry" = rimd,
//                   TableData "Notification Entry" = rimd;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnSetStatusToPendingApproval', '', false, false)]
//     local procedure OnSetStatusToPendingApproval(var Variant: Variant; var IsHandled: Boolean);
//     var
//         RecRef: RecordRef;
//         // IsHandled: Boolean;
//         CustApp: Codeunit "Custom Approvals Codeunit";
//         PurchaseHeader: Record "Purchase Header";
//         SalesHeader: Record "Sales Header";
//         IncomingDocument: Record "Incoming Document";
//     begin
//         RecRef.GetTable(Variant);
//         IsHandled := true;
//         CustApp.SetStatusToPending(RecRef, IsHandled);
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling", 'OnBeforeRunWorkflowOnApproveApprovalRequest', '', false, false)]
//     local procedure OnBeforeRunWorkflowOnApproveApprovalRequest(var ApprovalEntry: Record "Approval Entry")
//     var
//         ApprovalEntry1: Record "Approval Entry";
//     begin
//         ApprovalEntry1.RESET;
//         ApprovalEntry1.SETRANGE(ApprovalEntry1."Record ID to Approve", ApprovalEntry."Record ID to Approve");
//         ApprovalEntry1.SETRANGE(ApprovalEntry1."Sequence No.", ApprovalEntry."Sequence No.");
//         ApprovalEntry1.SETFILTER(ApprovalEntry1."Entry No.", '<>%1', ApprovalEntry."Entry No.");
//         ApprovalEntry1.SETRANGE(Status, ApprovalEntry.Status::Open);
//         IF ApprovalEntry1.FIND('-') THEN BEGIN
//             REPEAT
//                 ApprovalEntry1.Status := ApprovalEntry1.Status::Approved;
//                 ApprovalEntry1."Date Approved" := Today;
//                 ApprovalEntry1.MODIFY(TRUE);
//             UNTIL ApprovalEntry1.NEXT = 0;
//         END;
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnBeforeRejectApprovalRequestsForRecord', '', false, false)]
//     local procedure OnBeforeRejectApprovalRequestsForRecord(RecRef: RecordRef; WorkflowStepInstance: Record "Workflow Step Instance"; var IsHandled: Boolean)
//     var
//         CustApp: Codeunit "Custom Approvals Codeunit";
//     begin
//         CustApp.Reject(RecRef);
//     end;


//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnReleaseDocument', '', false, false)]
//     local procedure OnReleaseDocument(RecRef: RecordRef; var Handled: Boolean);
//     var
//         CustApp: Codeunit "Custom Approvals Codeunit";
//     begin
//         Handled := true;
//         CustApp.Release(RecRef, Handled);
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Response Handling", 'OnOpenDocument', '', false, false)]
//     local procedure OnOpenDocument(RecRef: RecordRef; var Handled: Boolean);
//     var
//         CustApp: Codeunit "Custom Approvals Codeunit";
//     begin
//         Handled := true;
//         CustApp.Reopen(RecRef, Handled);
//     end;



//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnPopulateApprovalEntryArgument', '', false, false)]
//     local procedure OnPopulateApprovalEntryArgument(var RecRef: RecordRef; var ApprovalEntryArgument: Record "Approval Entry"; WorkflowStepInstance: Record "Workflow Step Instance")
//     var
//         underwriting: Record Underwriting;
//         policyQ: Record "Policy Quotation";
//         memberChanges: Record "Reactivate/Deactivate Header";
//         claimMgmt: Record "Claims Management";
//         paymentsHeader: Record "Ins Payments Header";
//         receiptsHeader: Record "Ins Receipts Header";
//         accountTransfer: Record "Account Transfer Header";

//     begin
//         Case RecRef.Number of
//             Database::Underwriting:
//                 begin
//                     RecRef.SetTable(underwriting);
//                     InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", underwriting."No.", Database::Underwriting, ApprovalEntryArgument, 0);
//                 end;

//             Database::"Policy Quotation":
//                 begin
//                     RecRef.SetTable(policyQ);
//                     InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", policyQ."Quotation No.", Database::"Policy Quotation", ApprovalEntryArgument, 0);
//                 end;

//             DATABASE::"Reactivate/Deactivate Header":
//                 begin
//                     RecRef.SetTable(memberChanges);
//                     InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", memberChanges."No.", Database::"Reactivate/Deactivate Header", ApprovalEntryArgument, 0);
//                 end;

//             DATABASE::"Claims Management":
//                 begin
//                     RecRef.SetTable(claimMgmt);
//                     InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", claimMgmt."No.", Database::"Claims Management", ApprovalEntryArgument, 0);
//                 end;

//             DATABASE::"Ins Payments Header":
//                 begin
//                     RecRef.SetTable(paymentsHeader);
//                     InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", paymentsHeader."No.", Database::"Ins Payments Header", ApprovalEntryArgument, 0);
//                 end;

//             DATABASE::"Ins Receipts Header":
//                 begin
//                     RecRef.SetTable(receiptsHeader);
//                     InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", receiptsHeader."No.", Database::"Ins Receipts Header", ApprovalEntryArgument, 0);
//                 end;

//             DATABASE::"Account Transfer Header":
//                 begin
//                     RecRef.SetTable(accountTransfer);
//                     InitApprovalEntryArguments(ApprovalEntryArgument."Document Type"::" ", accountTransfer."No", Database::"Account Transfer Header", ApprovalEntryArgument, 0);
//                 end;

//         End;
//     end;

//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnCreateApprReqForApprTypeWorkflowUserGroupOnBeforeMakeApprovalEntry', '', false, false)]
//     local procedure OnCreateApprReqForApprTypeWorkflowUserGroupOnBeforeMakeApprovalEntry(WorkflowStepArgument: Record "Workflow Step Argument"; ApprovalEntryArgument: Record "Approval Entry"; ApproverId: Code[50]; var IsHandled: Boolean)

//     var
//         UserSetup: Record "User Setup";
//         // FileMvmtLines: Record "File Mvmt Lines";
//         MyRecRef: RecordRef;
//         WorkflowUserGroupMember: Record "Workflow User Group Member";
//         SequenceNo: Integer;
//         ApprovalAmt: Decimal;
//         WorkflowUserGroup: Record "Workflow User Group";
//         NoWFUserGroupMembersErr: Label 'A workflow user group with at least one member must be set up.';
//         WFUserGroupNotInSetupErr: Label 'The workflow user group member with user ID %1 does not exist in the Approval User Setup window.', Comment = 'The workflow user group member with user ID NAVUser does not exist in the Approval User Setup window.';
//     begin

//         SequenceNo := GetLastSequenceNo(ApprovalEntryArgument);
//         ApprovalAmt := GetDocApprovalAmount(ApprovalEntryArgument);
//         WorkflowUserGroup.GET(WorkflowStepArgument."Workflow User Group Code");

//         CASE WorkflowUserGroup."Ins Approval Limit type" OF
//             WorkflowUserGroup."Ins Approval Limit type"::"Approval Limits":
//                 BEGIN
//                     // WITH WorkflowUserGroupMember DO BEGIN
//                     WorkflowUserGroupMember.SETCURRENTKEY("Workflow User Group Code", "Sequence No.");
//                     WorkflowUserGroupMember.SETRANGE("Workflow User Group Code", WorkflowStepArgument."Workflow User Group Code");
//                     WorkflowUserGroupMember.SetRange("User Name", ApproverId);

//                     IF NOT WorkflowUserGroupMember.FINDSET THEN
//                         ERROR(NoWFUserGroupMembersErr);

//                     // REPEAT
//                     // ApproverId := WorkflowUserGroupMember."User Name";
//                     IF NOT UserSetup.GET(ApproverId) THEN
//                         ERROR(WFUserGroupNotInSetupErr, ApproverId);

//                     IsHandled := false;
//                     MakeApprovalEntry(ApprovalEntryArgument, WorkflowUserGroupMember."Sequence No.", ApproverId, WorkflowStepArgument, IsHandled);
//                     // UNTIL WorkflowUserGroupMember.NEXT = 0;
//                     // END;
//                     IsHandled := true;
//                 END;

//             WorkflowUserGroup."Ins Approval Limit type"::"Credit Limits":
//                 BEGIN
//                     IsHandled := false;

//                     WorkflowUserGroupMember.SETCURRENTKEY(WorkflowUserGroupMember."Workflow User Group Code", WorkflowUserGroupMember."Sequence No.");
//                     WorkflowUserGroupMember.SETRANGE(WorkflowUserGroupMember."Workflow User Group Code", WorkflowStepArgument."Workflow User Group Code");

//                     IF NOT WorkflowUserGroupMember.FINDSET THEN
//                         ERROR(NoWFUserGroupMembersErr);
//                     REPEAT
//                         ApproverId := WorkflowUserGroupMember."User Name";
//                         IF NOT UserSetup.GET(ApproverId) THEN
//                             ERROR(WFUserGroupNotInSetupErr, ApproverId);

//                         IF (ApprovalAmt >= WorkflowUserGroupMember."Ins Minimum Amount") THEN
//                             MakeApprovalEntry(ApprovalEntryArgument, SequenceNo + WorkflowUserGroupMember."Sequence No.", ApproverId, WorkflowStepArgument, IsHandled);


//                     UNTIL WorkflowUserGroupMember.NEXT = 0;
//                 END;
//         end;
//         //File movement create additional entry related to the receiver of the file
//         // case ApprovalEntryArgument."Table ID" of

//         //     Database::"File Mvmt Lines":
//         //         begin
//         //             MyRecRef.Get(ApprovalEntryArgument."Record ID to Approve");
//         //             MyRecRef.GetTable(FileMvmtLines);
//         //             MakeApprovalEntry(ApprovalEntryArgument, SequenceNo + WorkflowUserGroupMember."Sequence No.", FileMvmtLines."To", WorkflowStepArgument, IsHandled);
//         //         end;

//         // end;
//     end;

//     local procedure GetLastSequenceNo(ApprovalEntryArgument: Record "Approval Entry"): Integer;
//     var
//         ApprovalEntry: Record "Approval Entry";
//     begin
//         ApprovalEntry.SETCURRENTKEY("Record ID to Approve", "Workflow Step Instance ID", "Sequence No.");
//         ApprovalEntry.SETRANGE("Table ID", ApprovalEntryArgument."Table ID");
//         ApprovalEntry.SETRANGE("Record ID to Approve", ApprovalEntryArgument."Record ID to Approve");
//         ApprovalEntry.SETRANGE("Workflow Step Instance ID", ApprovalEntryArgument."Workflow Step Instance ID");
//         IF ApprovalEntry.FINDLAST THEN
//             EXIT(ApprovalEntry."Sequence No.");
//         EXIT(0);
//     end;

//     procedure MakeApprovalEntry(ApprovalEntryArgument: Record "Approval Entry"; SequenceNo: Integer; ApproverId: Code[50]; WorkflowStepArgument: Record "Workflow Step Argument"; var Ishandled: Boolean)
//     var
//         ApprovalEntry: Record "Approval Entry";
//     begin
//         IsHandled := false;
//         if IsHandled then
//             exit;

//         // with ApprovalEntry do begin
//         ApprovalEntry."Table ID" := ApprovalEntryArgument."Table ID";
//         ApprovalEntry."Document Type" := ApprovalEntryArgument."Document Type";
//         ApprovalEntry."Document No." := ApprovalEntryArgument."Document No.";
//         ApprovalEntry."Salespers./Purch. Code" := ApprovalEntryArgument."Salespers./Purch. Code";
//         ApprovalEntry."Sequence No." := SequenceNo;
//         ApprovalEntry."Sender ID" := UserId;
//         ApprovalEntry.Amount := ApprovalEntryArgument.Amount;
//         ApprovalEntry."Amount (LCY)" := ApprovalEntryArgument."Amount (LCY)";
//         ApprovalEntry."Currency Code" := ApprovalEntryArgument."Currency Code";
//         ApprovalEntry."Approver ID" := ApproverId;
//         ApprovalEntry."Workflow Step Instance ID" := ApprovalEntryArgument."Workflow Step Instance ID";
//         if ApproverId = UserId then
//             ApprovalEntry.Status := ApprovalEntry.Status::Approved
//         else
//             ApprovalEntry.Status := ApprovalEntry.Status::Created;
//         ApprovalEntry."Date-Time Sent for Approval" := CreateDateTime(Today, Time);
//         ApprovalEntry."Last Date-Time Modified" := CreateDateTime(Today, Time);
//         ApprovalEntry."Last Modified By User ID" := UserId;
//         ApprovalEntry."Due Date" := CalcDate(WorkflowStepArgument."Due Date Formula", Today);

//         case WorkflowStepArgument."Delegate After" of
//             WorkflowStepArgument."Delegate After"::Never:
//                 Evaluate(ApprovalEntry."Delegation Date Formula", '');
//             WorkflowStepArgument."Delegate After"::"1 day":
//                 Evaluate(ApprovalEntry."Delegation Date Formula", '<1D>');
//             WorkflowStepArgument."Delegate After"::"2 days":
//                 Evaluate(ApprovalEntry."Delegation Date Formula", '<2D>');
//             WorkflowStepArgument."Delegate After"::"5 days":
//                 Evaluate(ApprovalEntry."Delegation Date Formula", '<5D>');
//             else
//                 Evaluate(ApprovalEntry."Delegation Date Formula", '');
//         end;
//         ApprovalEntry."Available Credit Limit (LCY)" := ApprovalEntryArgument."Available Credit Limit (LCY)";
//         //SetApproverType(WorkflowStepArgument, ApprovalEntry);
//         SetLimitType(WorkflowStepArgument, ApprovalEntry);
//         ApprovalEntry."Record ID to Approve" := ApprovalEntryArgument."Record ID to Approve";
//         ApprovalEntry."Approval Code" := ApprovalEntryArgument."Approval Code";
//         IsHandled := false;
//         if IsHandled then
//             exit;
//         ApprovalEntry.Insert(true);
//         // end;
//     end;

//     local procedure SetLimitType(WorkflowStepArgument: Record "Workflow Step Argument"; var ApprovalEntry: Record "Approval Entry")
//     begin
//         case WorkflowStepArgument."Approver Limit Type" of
//             WorkflowStepArgument."Approver Limit Type"::"Approver Chain",
//             WorkflowStepArgument."Approver Limit Type"::"First Qualified Approver":
//                 ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"Approval Limits";
//             WorkflowStepArgument."Approver Limit Type"::"Direct Approver":
//                 ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"No Limits";
//             WorkflowStepArgument."Approver Limit Type"::"Specific Approver":
//                 ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"No Limits";
//         end;

//         if ApprovalEntry."Approval Type" = ApprovalEntry."Approval Type"::"Workflow User Group" then
//             ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"No Limits";
//     end;


//     local procedure InitApprovalEntryArguments(DocType: Enum "Approval Document Type"; DocNo: Code[20]; TableID: Integer; var ApprovalEntryArgument: Record "Approval Entry"; AmountLCY: Decimal)
//     begin
//         ApprovalEntryArgument."Document Type" := DocType;
//         ApprovalEntryArgument."Document No." := DocNo;
//         ApprovalEntryArgument."Table ID" := TableID;
//         ApprovalEntryArgument."Amount (LCY)" := AmountLCY;
//     end;

//     local procedure GetDocApprovalAmount(ApprovalEntryArgument: Record "Approval Entry"): Decimal;
//     var

//         PurchaseHeader: Record "Purchase Header";
//         SalesHeader: Record "Sales Header";
//         ApprovalAmount: Decimal;
//         ApprovalAmountLCY: Decimal;
//         Underwriting: Record Underwriting;
//         Amntt: Decimal;
//         ApprovalAmt: Decimal;
//     begin
//         Amntt := 0;
//         ApprovalAmt := 0;

//         Underwriting.RESET;
//         Underwriting.SETRANGE("No.", ApprovalEntryArgument."Document No.");
//         IF Underwriting.FIND('-') THEN BEGIN
//             Amntt := Underwriting."Sum Insured";
//         END;

//         EXIT(Amntt);
//     end;


//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', false, false)]
//     local procedure OnApproveApprovalRequest(ApprovalEntry: Record "Approval Entry")
//     var
//         genSetup: Record "General Set-Up";
//         approvalNotifications: Codeunit "Approval Notifications";
//     begin
//         // send approval notifications
//         genSetup.Get();
//         if genSetup."Send Notifications on Approval" = false then
//             exit;

//         ApprovalEntry."Date Approved" := Today;
//         ApprovalEntry.Modify();

//         //Email Notification for leave
//         approvalNotifications.EmailNotificationOnApproval(ApprovalEntry."Document No.", FORMAT(ApprovalEntry."Document Type"), ApprovalEntry."Sender ID");
//     end;


//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnAfterDelegateApprovalRequest', '', false, false)]
//     local procedure OnAfterDelegateApprovalRequest(ApprovalEntry: Record "Approval Entry")
//     var
//         ApprovalNotifications: Codeunit "Approval Notifications";
//         Bool: Boolean;
//         genSetup: Record "General Set-Up";
//     begin
//         genSetup.Get();

//         if genSetup."Send Notifications on Delegate" then begin
//             ApprovalNotifications.ApprovalEmailNotificationDelegate(ApprovalEntry."Document No.", FORMAT(ApprovalEntry."Document Type"), ApprovalEntry."Approver ID");
//         end;
//     end;


//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnAfterRejectSelectedApprovalRequest', '', false, false)]
//     local procedure OnAfterRejectSelectedApprovalRequest(ApprovalEntry: Record "Approval Entry")
//     var
//         ApprovalNotifications: Codeunit "Approval Notifications";
//         Bool: Boolean;
//         genSetup: Record "General Set-Up";
//     begin
//         genSetup.Get();

//         if genSetup."Send Notification on Reject" then begin
//             ApprovalNotifications.ApprovalEmailNotificationReject(ApprovalEntry."Document No.", FORMAT(ApprovalEntry."Document Type"), ApprovalEntry."Sender ID");
//         end;
//     end;



//     [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnBeforeCreateApprovalEntryNotification', '', false, false)]
//     local procedure OnBeforeCreateApprovalEntryNotification(ApprovalEntry: Record "Approval Entry"; var IsHandled: Boolean; WorkflowStepInstance: Record "Workflow Step Instance")
//     var
//         ApprovalNotifications: Codeunit "Approval Notifications";
//         Bool: Boolean;
//         genSetup: Record "General Set-Up";
//     begin
//         genSetup.Get();

//         case ApprovalEntry.Status of
//             "Approval Status"::Canceled:
//                 begin
//                     if genSetup."Send Notifications on Cancel" then begin
//                         ApprovalNotifications.ApprovalEmailNotificationCancel(ApprovalEntry."Document No.", FORMAT(ApprovalEntry."Document Type"), ApprovalEntry."Approver ID");
//                         IsHandled := true;
//                     end;
//                 end;
//             "Approval Status"::Open:
//                 begin
//                     if genSetup."Send Notification on Request" then begin
//                         ApprovalNotifications.EmailNotificationOnSendApproval(ApprovalEntry."Document No.", FORMAT(ApprovalEntry."Document Type"), ApprovalEntry."Approver ID");
//                         IsHandled := true;
//                     end;
//                 end;
//         end;
//     end;

//     //todo: to check & refactor
//     // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Record Restriction Mgt.", 'OnAfterSetRestrictedRecordFiltersForRecRef', '', false, false)]
//     // local procedure OnAfterSetRestrictedRecordFiltersForRecRef(var RestrictedRecord: Record "Restricted Record"; RecordRef: RecordRef)
//     // var
//     //     genJnlLine: Record "Gen. Journal Line";
//     // begin
//     //     if RecordRef.Number = Database::"Gen. Journal Line" then begin
//     //         genJnlLine.Reset();
//     //         RecordRef.SetTable(genJnlLine);
//     //         genJnlLine.SetRange("Journal Template Name", genJnlLine."Journal Template Name");
//     //         genJnlLine.SetRange("Journal Batch Name", genJnlLine."Journal Batch Name");
//     //         genJnlLine.SetRange("Line No.", genJnlLine."Line No.");
//     //         if genJnlLine.Find('-') then begin
//     //             if genJnlLine."Auto Created" then
//     //                 RestrictedRecord.DeleteAll();
//     //         end;
//     //     end;
//     // end;

//     // procedure CalcPurchaseDocAmount(PurchaseHeader: Record "Purchase Header"; var ApprovalAmount: Decimal; var ApprovalAmountLCY: Decimal);
//     // var
//     //     TempPurchaseLine: Record "Purchase Line" temporary;
//     //     TotalPurchaseLine: Record "Purchase Line";
//     //     TotalPurchaseLineLCY: Record "Purchase Line";
//     //     PurchPost: Codeunit "Purch.-Post";
//     //     TempAmount: Decimal;
//     //     VAtText: Text[30];
//     // begin
//     //     PurchaseHeader.CalcInvDiscForHeader;
//     //     PurchPost.GetPurchLines(PurchaseHeader, TempPurchaseLine, 0);
//     //     CLEAR(PurchPost);
//     //     PurchPost.SumPurchLinesTemp(
//     //       PurchaseHeader, TempPurchaseLine, 0, TotalPurchaseLine, TotalPurchaseLineLCY,
//     //       TempAmount, VAtText);
//     //     ApprovalAmount := TotalPurchaseLine.Amount;
//     //     ApprovalAmountLCY := TotalPurchaseLineLCY.Amount;
//     // end;

//     // procedure GetApproverID(Vari: Variant): Code[50]
//     // var
//     //     ApprovalEntry: Record "Approval Entry";
//     //     RecRef: RecordRef;
//     // begin
//     //     RecRef.GetTable(Vari);
//     //     ApprovalEntry.Reset();
//     //     ApprovalEntry.SetRange("Record ID to Approve", RecRef.RecordId);
//     //     if ApprovalEntry.FindFirst() then
//     //         exit(ApprovalEntry."Approver ID")
//     //     else
//     //         exit('');
//     // end;

//     // procedure GetApproversID(Vari: Variant): Code[50]
//     // var
//     //     ApprovalEntry: Record "Approval Entry";
//     //     RecRef: RecordRef;
//     // begin
//     //     RecRef.GetTable(Vari);
//     //     ApprovalEntry.Reset();
//     //     ApprovalEntry.SetRange("Record ID to Approve", RecRef.RecordId);
//     //     ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
//     //     if ApprovalEntry.FindFirst() then
//     //         exit(ApprovalEntry."Approver ID")
//     //     else
//     //         exit('');
//     // end;

//    // end;
// }
