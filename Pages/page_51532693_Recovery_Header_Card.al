#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532693 "Recovery Header Card"
{
    PageType = Card;
    SourceTable = "Recovery Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = PageEditable;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Member Deposits"; Rec."Member Deposits")
                {
                    ApplicationArea = All;
                }
                field(Recovered; Rec.Recovered)
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field("Recovery Type"; Rec."Recovery Type")
                {
                    ApplicationArea = All;
                }
                field("Savings Account No."; Rec."Savings Account No.")
                {
                    ApplicationArea = All;
                }
                field("Savings Balance"; Rec."Savings Balance")
                {
                    ApplicationArea = All;
                }
                field("Distributed Amount"; Rec."Distributed Amount")
                {
                    ApplicationArea = All;
                }
                field("Amount To Recover"; Rec."Amount To Recover")
                {
                    ApplicationArea = All;
                }
            }
            group("Other Information")
            {
                Editable = PageEditable;
                field("Date Entered"; Rec."Date Entered")
                {
                    ApplicationArea = All;
                }
                field("Entered By"; Rec."Entered By")
                {
                    ApplicationArea = All;
                }
            }
            part(Control16; "Recovery Lines")
            {
                Editable = PageEditable;
                SubPageLink = "No." = field("No."),
                              "Member No." = field("Member No.");
            }
        }
    }

    actions
    {
        area(creation)
        {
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
                        CustomApprovals: Codeunit "Custom Approvals Codeunit";
                    begin
                        Rec.TestField(Rec.Recovered, false);
                        Rec.CalcFields(Rec."Distributed Amount");
                        if Rec."Distributed Amount" <> Rec."Amount To Recover" then
                            Error('Check on the Recovery amount against what is to be recovered');
                        if not LinesExists then
                            Error('There are no Lines created for this Document');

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
                        CustomApprovals: Codeunit "Custom Approvals Codeunit";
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
                        ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId)

                    end;
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(Reopen)
                {
                    ApplicationArea = All;
                    Caption = 'Reopen';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Rec.Recovered, false);
                        if not Confirm('Are you sure you want to reopen this document?') then
                            exit;
                        Rec.Status := Rec.Status::Open;
                        Rec.Modify;
                    end;
                }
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
                    RunPageLink = "Table ID" = const(39005498),
                                  "Document No." = field("No. Series");
                    Visible = OpenApprovalEntriesExistForCurrUser;
                }
                action("Post Recovery")
                {
                    ApplicationArea = All;
                    Image = DeleteExpiredComponents;
                    Promoted = true;
                    PromotedCategory = Category8;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec.Recovered, false);
                        Rec.CalcFields(Rec."Distributed Amount");
                        if Rec."Distributed Amount" <> Rec."Amount To Recover" then
                            Error('Check on the Recovery amount against what is to be recovered');
                        if not LinesExists then
                            Error('There are no Lines created for this Document');
                        //TESTFIELD(Recovered,FALSE);
                        Rec.TestField(Rec.Status, Rec.Status::Approved);
                        if not Confirm('Are you sure you want to recover loan from this account?') then
                            exit;
                        PeriodicActivities.RecoverLoan(Rec);
                        Rec.Recovered := true;
                        //MODIFY;
                        Message('Recovery completed');
                    end;
                }
                action("Suggest Loan Recoveries")
                {
                    ApplicationArea = All;
                    Image = Splitlines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Open);
                        Rec.TestField(Rec.Recovered, false);
                        Rec.TestField(Rec."Member No.");
                        Rec.TestField(Rec."Amount To Recover");
                        if not Confirm('Are you sure you want to suugest the recovery entries?') then
                            exit;
                        RecoveryLines.Reset;
                        RecoveryLines.SetRange(RecoveryLines."No.", Rec."No.");
                        if RecoveryLines.Find('-') then begin
                            RecoveryLines.DeleteAll;
                        end;
                        Loans.Reset;
                        Loans.SetRange(Loans."Member No.", Rec."Member No.");
                        if Loans.Find('-') then begin
                            Loans.CalcFields("Outstanding Balance", "Outstanding Bills", "Outstanding Interest");
                            repeat
                                if (Loans."Outstanding Balance" + Loans."Outstanding Interest") > 0 then begin
                                    RecoveryLines.Init;
                                    RecoveryLines."No." := Rec."No.";
                                    RecoveryLines."Date Entered" := Rec."Posting Date";
                                    RecoveryLines."Distributed Amount" := Loans."Outstanding Balance" + Loans."Outstanding Interest";
                                    RecoveryLines."Entered By" := UserId;
                                    RecoveryLines."Member No." := Rec."Member No.";
                                    RecoveryLines."Loan No." := Loans."Loan No.";
                                    RecoveryLines.Validate("Member No.");
                                    RecoveryLines.Validate("Loan No.");
                                    RecoveryLines."Interest Paid" := Loans."Outstanding Interest";
                                    if RecoveryLines."Interest Paid" < 0 then
                                        RecoveryLines."Interest Paid" := 0;
                                    RecoveryLines."Principle paid" := Loans."Outstanding Bills";
                                    if RecoveryLines."Principle paid" < 0 then
                                        RecoveryLines."Principle paid" := 0;
                                    RecoveryLines.Validate("Distributed Amount");
                                    RecoveryLines.Validate("Interest Paid");
                                    RecoveryLines.Validate("Principle paid");
                                    RecoveryLines.Insert(true);

                                end;
                            until
                            Loans.Next = 0;
                        end;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateControls;
    end;

    trigger OnModifyRecord(): Boolean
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
        "NOT OpenApprovalEntriesExist": Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        HasLines: Boolean;
        PageEditable: Boolean;
        PeriodicActivities: Codeunit "Periodic Activities";
        RecoveryLines: Record "Recovery Lines";
        Loans: Record Loans;


    procedure LinesExists(): Boolean
    var
        RecoveryLines: Record "Recovery Lines";
    begin
        HasLines := false;
        RecoveryLines.Reset;
        RecoveryLines.SetRange(RecoveryLines."No.", Rec."No.");
        if RecoveryLines.Find('-') then begin
            HasLines := true;
            exit(HasLines);
        end;
    end;


    procedure UpdateControls()
    begin
        if (Rec.Status <> Rec.Status::Open) or (Rec.Recovered = true) then
            PageEditable := false else
            PageEditable := true;
    end;
}

