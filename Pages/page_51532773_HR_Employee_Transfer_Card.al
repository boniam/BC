#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532773 "HR Employee Transfer Card"
{
    PageType = Card;
    PromotedActionCategories = 'Manage,Process,Report,Redeploy';
    SourceTable = "HR Employee Transfer Header";
    SourceTableView = where("Transfer details Updated" = const(false));

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Request No"; Rec."Request No")
                {
                    ApplicationArea = All;
                }
                field("Date Requested"; Rec."Date Requested")
                {
                    ApplicationArea = All;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Job ID"; Rec."Job ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Job Description"; Rec."Job Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Dimension 1 Code"; Rec."Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Dimension 1 Description"; Rec."Dimension 1 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Dimension 2 Code"; Rec."Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Dimension 2 Description"; Rec."Dimension 2 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Dimension 3 Code"; Rec."Dimension 3 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Dimension 3 Description"; Rec."Dimension 3 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                    Visible = false;
                }
                field("Salary Grade"; Rec."Salary Grade")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Salary Notch"; Rec."Salary Notch")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("New Job ID"; Rec."New Job ID")
                {
                    ApplicationArea = All;
                }
                field("New Job Description"; Rec."New Job Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("New Dimension 1 Code"; Rec."New Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 1 Description"; Rec."New Dimension 1 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("New Dimension 2 Code"; Rec."New Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("New Dimension 2 Description"; Rec."New Dimension 2 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("New Dimension 3 Code"; Rec."New Dimension 3 Code")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("New Dimension 3 Description"; Rec."New Dimension 3 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Reason for Transfer"; Rec."Reason for Transfer")
                {
                    ApplicationArea = All;
                }
                field("Transfer details Updated"; Rec."Transfer details Updated")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("Transfer Duration")
            {
                field("Effective From"; Rec."Effective From")
                {
                    ApplicationArea = All;
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                }
                field("Effective To"; Rec."Effective To")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Show")
            {
                Caption = '&Show';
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
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //TESTFIELD("No of Posts");
                        /*TESTFIELD("Document No.");
                        TESTFIELD(Description);
                        TESTFIELD("Interest Due Date");*/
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
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                        approvalsMgmt: Codeunit "Approvals Mgmt.";
                    begin

                        approvalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
                action(Redeploy)
                {
                    ApplicationArea = All;
                    Caption = 'Redeploy';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = false;

                    trigger OnAction()
                    begin
                        //TESTFIELD(Status,Status::Approved);

                        if Confirm(Text002, false) = true then begin

                            Employees.Reset;
                            Employees.SetRange(Employees."No.", Rec."Employee No");
                            if Employees.Find('-') then begin
                                Employees.Position := Rec."New Job ID";
                                Employees."Job Title" := Rec."New Job Description";
                                Employees."Department Code" := Rec."New Dimension 1 Code";
                                Employees."Employee Classification" := Rec."New Dimension 1 Description";
                                Employees.Office := Rec."New Dimension 2 Code";
                                //Employees."Dimension 2 Description":="New Dimension 2 Description";

                                Employees.Modify;
                            end;

                            Rec."Transfer details Updated" := true;
                            Rec.Modify;
                            Message(Text001, Rec."Employee No");

                        end;
                    end;
                }
            }
        }
    }

    var
        ApprovalComments: Page "Approval Comments";
        Employees: Record "HR Employees";
        Text001: label 'Employee No. %1 has been successfully redeployed';
        Text002: label 'Do you want to effect this transfer';
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        OpenApprovalEntriesExist: Boolean;
}

