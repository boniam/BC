#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532658 "Delegate Groups App Cards"
{
    PageType = Card;
    SourceTable = "Delegate Groups Applicationss";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = PageEditable;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field("Delegate Group Description"; Rec."Delegate Group Description")
                {
                    ApplicationArea = All;
                }
                field("Electoral Zone"; Rec."Electoral Zone")
                {
                    ApplicationArea = All;
                }
                field("Electoral Zone Name"; Rec."Electoral Zone Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Name"; Rec."Global Dimension 1 Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Name"; Rec."Global Dimension 2 Name")
                {
                    ApplicationArea = All;
                }
                field("Province Code"; Rec."Province Code")
                {
                    ApplicationArea = All;
                }
                field("Province Name"; Rec."Province Name")
                {
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                }
                field("County Name"; Rec."County Name")
                {
                    ApplicationArea = All;
                }
                field("Sub-County"; Rec."Sub-County")
                {
                    ApplicationArea = All;
                }
                field("Sub-County Name"; Rec."Sub-County Name")
                {
                    ApplicationArea = All;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Created; Rec.Created)
                {
                    ApplicationArea = All;
                }
            }
            part(Control25; "Delegate Members Applicationss")
            {
                Enabled = PageEditable;
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Approve)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    Rec.Status := Rec.Status::Approved;
                    Rec.Modify;
                end;
            }
            separator(Action21)
            {
            }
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
                    Rec.TestField(Rec."Delegate Group Description");
                    Rec.TestField(Rec."Electoral Zone");
                    Rec.TestField(Rec."Global Dimension 1 Code");
                    Rec.TestField(Rec."Global Dimension 2 Code");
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
            action(Approvals)
            {
                ApplicationArea = All;
                Caption = 'Approvals';
                Image = Approvals;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                    approvalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    approvalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                end;
            }
            action("Create Group")
            {
                ApplicationArea = All;
                Image = CreateWarehousePick;
                Promoted = true;

                trigger OnAction()
                begin
                    Rec.TestField(Rec.Created, false);
                    Rec.TestField(Rec.Status, Rec.Status::Approved);
                    if not Confirm(ConfirmCreation) then
                        exit;
                    RegistrationProcess.CreateDelegates(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateControls;
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        UpdateControls;
    end;

    trigger OnOpenPage()
    begin
        UpdateControls;
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        ConfirmCreation: label 'Are you sure you want to create this group of delegates?';
        DelegateGroupss: Record "Delegate Groupss";
        DelegateMembersApplicationss: Record "Delegate Members Applicationss";
        DelegateMemberss: Record "Delegate Memberss";
        RegistrationProcess: Codeunit "Registration Process";
        PageEditable: Boolean;


    procedure UpdateControls()
    begin
        if (Rec.Status <> Rec.Status::Open) or (Rec.Created = true) then
            PageEditable := false else
            PageEditable := true;
    end;
}

