#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532478 "Asset Transfer"
{
    SourceTable = "Asset Transfer";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = FieldEditable;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Raised By"; Rec."Raised By")
                {
                    ApplicationArea = All;
                }
                field("Asset to Transfer"; Rec."Asset to Transfer")
                {
                    ApplicationArea = All;
                }
                field("Asset Description"; Rec."Asset Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Style = Attention;
                    StyleExpr = true;
                }
                field(Transferred; Rec.Transferred)
                {
                    ApplicationArea = All;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = All;
                }
            }
            group("Transfer From")
            {
                Caption = 'Transfer From';
                Editable = FieldEditable;
                field("From Location"; Rec."From Location")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("From Responsible Employee"; Rec."From Responsible Employee")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("From Employee Name"; Rec."From Employee Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                    Style = AttentionAccent;
                    StyleExpr = true;
                }
                field("From Dimension 1 Code"; Rec."From Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("From Dimension 2 Code"; Rec."From Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
            }
            group("Transfer To")
            {
                Caption = 'Transfer To';
                Editable = FieldEditable;
                field("To Location"; Rec."To Location")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("To Responsible Employee"; Rec."To Responsible Employee")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("To Employee Name"; Rec."To Employee Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("To Dimension 1 Code"; Rec."To Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("To Dimension 2 Code"; Rec."To Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Transfer)
            {
                ApplicationArea = All;
                Image = TransferToLines;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    Rec.TestField(Rec.Status, Rec.Status::Approved);

                    if Confirm(Txt001, false) = true then begin

                        FA.Reset;
                        if FA.Get(Rec."Asset to Transfer") then begin
                            if Rec."To Location" <> '' then
                                FA."FA Location Code" := Rec."To Location";
                            if Rec."To Responsible Employee" <> '' then
                                FA."Responsible Employee" := Rec."To Responsible Employee";
                            if Rec."To Dimension 1 Code" <> '' then
                                FA."Global Dimension 1 Code" := Rec."To Dimension 1 Code";
                            if Rec."To Dimension 2 Code" <> '' then
                                FA."Global Dimension 2 Code" := Rec."To Dimension 2 Code";
                            FA.Modify;
                            Message(Txt002, Rec."Asset to Transfer");
                            Rec.Transferred := true;
                        end;

                    end;
                end;
            }
            action(Print)
            {
                ApplicationArea = All;
                Caption = 'Print/Preview';
                Image = PrintReport;
                Promoted = true;

                trigger OnAction()
                begin
                    Rec.Reset;
                    Rec.SetFilter(Rec."No.", Rec."No.");
                    Report.Run(39005533, true, true, Rec);
                    Rec.Reset;
                end;
            }
            group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Send A&pproval Request';
                    Enabled = not OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        VarVariant := Rec;
                        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                            CustomApprovals.OnSendDocForApproval(VarVariant);
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = OpenApprovalEntriesExist;
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        VarVariant := Rec;
                        CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                    end;
                }
            }
            group(Navigate)
            {
                Caption = 'Navigate';
                action(Approvals)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        /*
                        DocumentType := DocumentType::"Payment Voucher";
                        ApprovalEntries.Setfilters(DATABASE::"Payments Header","Document Type","No.");
                        ApprovalEntries.RUN;
                        */
                        ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);

                    end;
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Approve)
                {
                    ApplicationArea = All;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId)
                    end;
                }
                action(Reject)
                {
                    ApplicationArea = All;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId)
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = All;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId)
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Approval Comments";
                    RunPageLink = "Table ID" = const(39005532),
                                  "Document No." = field("No.");
                    Visible = OpenApprovalEntriesExistForCurrUser;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
        UpdateControls;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        UpdateControls;
    end;

    var
        FA: Record "Fixed Asset";
        FieldEditable: Boolean;
        Txt001: label 'Do you want to effect the transfer';
        Txt002: label 'Asset %1 Successfully Transferred';
        "NOT OpenApprovalEntriesExist": Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        ActionVisible: Boolean;

    local procedure UpdateControls()
    begin
        if Rec.Status = Rec.Status::Approved then begin
            FieldEditable := false;
            ActionVisible := false;
        end else begin
            FieldEditable := true;
            ActionVisible := true;
        end;
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

