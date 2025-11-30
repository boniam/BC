#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532546 "Vote Transfer"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Vote Transfer";
    SourceTableView = where(Posted = const(false));

    layout
    {
        area(content)
        {
            group("Budget Transfer")
            {
                Caption = 'Budget Transfer';
                label(Control1000000023)
                {
                    ApplicationArea = All;
                    CaptionClass = Text19066037;
                    Style = Standard;
                    StyleExpr = true;
                }
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        //CheckBudgetExists
                    end;
                }
                field("Budget Name"; Rec."Budget Name")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        //CheckBudgetExists
                    end;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                label(Source)
                {
                    ApplicationArea = All;
                    CaptionClass = Text19004057;
                    Caption = 'Source';
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Source Vote"; Rec."Source Vote")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CheckBudgetExists
                    end;
                }
                field("Source Dimension 1"; Rec."Source Dimension 1")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CheckBudgetExists
                    end;
                }
                field("Source Dimension 2"; Rec."Source Dimension 2")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CheckBudgetExists
                    end;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CheckBudgetExists();
                    end;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
                label(Destination)
                {
                    ApplicationArea = All;
                    CaptionClass = Text19061585;
                    Caption = 'Destination';
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Destination Vote"; Rec."Destination Vote")
                {
                    ApplicationArea = All;
                }
                field("Destination Dimension 1"; Rec."Destination Dimension 1")
                {
                    ApplicationArea = All;
                }
                field("Destination Dimension 2"; Rec."Destination Dimension 2")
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
            action(Post)
            {
                ApplicationArea = All;
                Caption = 'Post';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.TestField(Rec.Status, Rec.Status::Approved);
                    if Confirm('Do You Really Want To Post The Vote Transfer ?') then begin
                        Post_Vote();
                    end;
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
                        VoteBookExists();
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
                                  "Document No." = field("No. Series");
                    Visible = OpenApprovalEntriesExistForCurrUser;
                }
            }
        }
    }

    var
        EntryNo: Integer;
        BudgetEntry: Record "G/L Budget Entry";
        Text19066037: label 'Transfer Details';
        Text19004057: label 'Transfer From Details';
        Text19061585: label 'Transfer To Details';
        "NOT OpenApprovalEntriesExist": Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        GLAccount: Record "G/L Account";


    procedure Post_Vote()
    begin
        CheckBudgetExists();
        Rec.TestField(Rec.Date);
        Rec.TestField(Rec."Budget Name");
        Rec.TestField(Rec.Amount);
        Rec.TestField(Rec."Source Vote");
        Rec.TestField(Rec."Destination Vote");

        if BudgetEntry.FindLast() then begin
            EntryNo := BudgetEntry."Entry No.";
        end;

        //.........Post Reducing Vote
        EntryNo := EntryNo + 1;

        BudgetEntry.Init;
        BudgetEntry."Entry No." := EntryNo;
        BudgetEntry."Budget Name" := Rec."Budget Name";
        BudgetEntry."G/L Account No." := Rec."Source Vote";
        BudgetEntry.Date := Rec.Date;
        BudgetEntry."Global Dimension 1 Code" := Rec."Source Dimension 1";
        BudgetEntry."Global Dimension 2 Code" := Rec."Source Dimension 2";
        //BudgetEntry."Budget Dimension 1 Code":="Source Dimension 2";
        BudgetEntry.Amount := -Rec.Amount;
        BudgetEntry.Description := Rec.Remarks;
        BudgetEntry."User ID" := UserId;
        BudgetEntry.Insert(true);

        //.........Post Incresing Vote

        EntryNo := EntryNo + 1;
        BudgetEntry.Init;
        BudgetEntry."Entry No." := EntryNo;
        BudgetEntry."Budget Name" := Rec."Budget Name";
        BudgetEntry."G/L Account No." := Rec."Destination Vote";
        BudgetEntry.Date := Rec.Date;
        BudgetEntry."Global Dimension 1 Code" := Rec."Destination Dimension 1";
        BudgetEntry."Global Dimension 2 Code" := Rec."Destination Dimension 2";
        //BudgetEntry."Budget Dimension 1 Code":="Destination Dimension 2";
        BudgetEntry.Amount := Rec.Amount;
        BudgetEntry.Description := Rec.Remarks;
        BudgetEntry."User ID" := UserId;
        BudgetEntry.Insert(true);

        Rec.Posted := true;
        Rec."Posted Date" := Today;
        Rec."Posted By" := UserId;
        Rec.Modify;
        Message('Vote Transfered Successfully');
    end;

    local procedure VoteBookExists()
    var
        GLAccount: Record "G/L Account";
        BudgetaryControlSetup: Record "Budgetary Control Setup";
    begin
        BudgetaryControlSetup.Get;
        GLAccount.Reset;
        GLAccount.SetRange(GLAccount."No.", Rec.No);
        GLAccount.SetRange(GLAccount."Date Filter", BudgetaryControlSetup."Current Budget Start Date", BudgetaryControlSetup."Current Budget End Date");
        GLAccount.SetRange(GLAccount."Global Dimension 1 Filter", Rec."Source Dimension 1");
        GLAccount.SetRange(GLAccount."Global Dimension 2 Filter", Rec."Source Dimension 2");
        GLAccount.CalcFields("Budgeted Amount");
        if GLAccount."Budgeted Amount" < 0 then
            Error('Vote not available for transaction.');
    end;

    local procedure CheckBudgetExists()
    begin
        GLAccount.Reset;
        GLAccount.SetRange("No.", Rec."Source Vote");
        GLAccount.SetFilter("Date Filter", '<=%1', Rec.Date);
        GLAccount.SetRange(GLAccount."Budget Filter", Rec."Budget Name");
        GLAccount.SetRange(GLAccount."Global Dimension 1 Filter", Rec."Source Dimension 1");
        GLAccount.SetRange(GLAccount."Global Dimension 2 Filter", Rec."Source Dimension 2");
        GLAccount.FindSet;
        GLAccount.CalcFields(GLAccount."Budgeted Amount");
        if Rec.Amount > GLAccount."Budgeted Amount" then Error('Insufficient Budget');
    end;
}

