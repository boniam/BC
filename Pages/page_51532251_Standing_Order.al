#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532251 "Standing Order"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Approve, ,Request Approval,Adjustments';
    SourceTable = "Standing Order Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                    Editable = TransactionTypeEdit;
                }
                field("Source Account Type"; Rec."Source Account Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ValuesAllowed = Savings;
                }
                field("Source Account No."; Rec."Source Account No.")
                {
                    ApplicationArea = All;
                    Editable = SourceAccountNoEtit;
                }
                field("Source Account Name"; Rec."Source Account Name")
                {
                    ApplicationArea = All;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("ID Number"; Rec."ID Number")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = DescriptionEdit;
                }
                field("Allocated Amount"; Rec."Allocated Amount")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Editable = AmountEdit;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Allow Partial Deduction"; Rec."Allow Partial Deduction")
                {
                    ApplicationArea = All;
                    Editable = AllowPartialEdit;
                }
                field("Income Type"; Rec."Income Type")
                {
                    ApplicationArea = All;
                    Editable = IncomeTypeEdit;
                }
                field("Standing Order Type"; Rec."Standing Order Type")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        statusControl;
                    end;
                }
                field("Effective/Start Date"; Rec."Effective/Start Date")
                {
                    ApplicationArea = All;
                    Editable = EffectiveDateEdit;
                }
                field("Frequency (Months)"; Rec."Frequency (Months)")
                {
                    ApplicationArea = All;
                    Editable = FrequencyEdit;
                }
                field("Duration (Months)"; Rec."Duration (Months)")
                {
                    ApplicationArea = All;
                    Editable = DurationEdit;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control46; "Standing Order Lines")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group(Statistics)
            {
                field(Balance; Rec.Balance)
                {
                    ApplicationArea = All;
                }
                field(Effected; Rec.Effected)
                {
                    ApplicationArea = All;
                }
                field(Unsuccessfull; Rec.Unsuccessfull)
                {
                    ApplicationArea = All;
                }
                field("Next Run Date"; Rec."Next Run Date")
                {
                    ApplicationArea = All;
                }
                field("Auto Process"; Rec."Auto Process")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Reset"; Rec."Date Reset")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            part(Control45; "Signatory Factbox")
            {
                SubPageLink = "Member No." = field("Member No.");
            }
        }
    }

    actions
    {
        area(creation)
        {
        }
        area(processing)
        {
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action("Recovery Modes")
                {
                    ApplicationArea = All;
                    Caption = 'Recovery Modes';
                    Image = ReceivableBill;
                    Promoted = true;
                    PromotedCategory = Category6;
                    RunObject = Page "STO Recovery Modes";
                    RunPageLink = "STO No." = field("No.");

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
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
                    Visible = OpenApprovalEntriesExistForCurrUser;
                }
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
                    PromotedCategory = Category6;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        StandingOrderLines: Record "Standing Order Lines";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Open);
                        Rec.TestField(Rec."Source Account No.");
                        Rec.TestField(Rec.Amount);
                        Rec.TestField(Rec."Effective/Start Date");
                        Rec.TestField(Rec."Duration (Months)");
                        Rec.TestField(Rec."Frequency (Months)");
                        Rec.CalcFields(Rec."Allocated Amount");
                        if Rec."Allocated Amount" <> Rec.Amount then Error(AmountError);
                        STORecoveryModes.Reset;
                        STORecoveryModes.SetRange("STO No.", Rec."No.");
                        if not STORecoveryModes.Find('-') then
                            Error('Kindly specify recovery modes for this standing order');
                        StandingOrderLines.Reset;
                        StandingOrderLines.SetRange(StandingOrderLines."Document No.", Rec."No.");
                        if StandingOrderLines.Find('-') then begin
                            repeat
                                StandingOrderLines.TestField(StandingOrderLines."Destination Account No.");
                                StandingOrderLines.TestField(StandingOrderLines.Amount);

                                case StandingOrderLines."Destination Account Type" of
                                    StandingOrderLines."destination account type"::External:
                                        begin
                                            StandingOrderLines.TestField(StandingOrderLines."Bank Code");
                                            /*StandingOrderLines.TESTFIELD(StandingOrderLines."Branch Code");*/
                                            StandingOrderLines.TestField(StandingOrderLines."Destination Account No.");
                                            Rec."Transfered to EFT" := true;
                                            Rec.Modify;
                                        end;

                                    StandingOrderLines."destination account type"::Credit:
                                        begin
                                            StandingOrderLines.TestField(StandingOrderLines."Loan No.");
                                        end;

                                end;
                            until StandingOrderLines.Next = 0;
                        end;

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
                    PromotedCategory = Category6;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Pending);

                        VarVariant := Rec;
                        CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                    end;
                }
                action(Approvals)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category6;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                        approvalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        approvalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
                action(Stop)
                {
                    ApplicationArea = All;
                    Image = Stop;
                    Promoted = true;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    var
                        StopConfirm: label 'Are you sure you want to Stop this standing order?';
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Approved);
                        if not Confirm(StopConfirm, true) then exit;

                        VarVariant := Rec;
                        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                            CustomApprovals.OnSendDocForApproval(VarVariant);
                    end;
                }
                action("ReOpen ")
                {
                    ApplicationArea = All;
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Category7;

                    trigger OnAction()
                    var
                        StartConfirm: label 'Are you sure you want to Re- open this standing order?';
                        StatusError: label 'Staus can only be %1 or %2 for you to run this process.';
                    begin
                        if (Rec.Status <> Rec.Status::Approved) or
                             (Rec.Status <> Rec.Status::Stopped) then
                            Error(StatusError, Format(Rec.Status::Approved), Format(Rec.Status::Stopped));

                        if not Confirm(StartConfirm, true) then exit;

                        VarVariant := Rec;
                        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                            CustomApprovals.OnSendDocForApproval(VarVariant);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        statusControl;
        SetControlAppearance;
        if Rec.Status <> Rec.Status::Open then
            CurrPage.Editable := false;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Source Account Type" := Rec."source account type"::Savings;
    end;

    trigger OnOpenPage()
    begin

        if Rec.Status <> Rec.Status::Open then
            CurrPage.Editable := false;
    end;

    var
        TransactionTypeEdit: Boolean;
        SourceAccountNoEtit: Boolean;
        DescriptionEdit: Boolean;
        AmountEdit: Boolean;
        AllowPartialEdit: Boolean;
        IncomeTypeEdit: Boolean;
        EffectiveDateEdit: Boolean;
        FrequencyEdit: Boolean;
        DurationEdit: Boolean;
        SOLinesEdit: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        AmountError: label 'Allocated amount and amount are not the same.';
        STORecoveryModes: Record "STO Recovery Modes";


    procedure statusControl()
    begin
        case Rec.Status of
            Rec.Status::Open:
                begin
                    TransactionTypeEdit := true;
                    SourceAccountNoEtit := true;
                    DescriptionEdit := true;
                    AmountEdit := true;
                    AllowPartialEdit := true;
                    IncomeTypeEdit := true;
                    EffectiveDateEdit := true;
                    FrequencyEdit := true;
                    DurationEdit := true;
                    SOLinesEdit := true;
                end;

            Rec.Status::Pending, Rec.Status::Approved, Rec.Status::Rejected, Rec.Status::Stopped:
                begin
                    TransactionTypeEdit := false;
                    SourceAccountNoEtit := false;
                    DescriptionEdit := false;
                    AmountEdit := false;
                    AllowPartialEdit := false;
                    IncomeTypeEdit := false;
                    EffectiveDateEdit := false;
                    FrequencyEdit := false;
                    DurationEdit := false;
                    SOLinesEdit := false;
                end;
        end;
    end;


    procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

