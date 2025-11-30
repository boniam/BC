#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532309 "Treasury Cashier Transactions"
{
    DeleteAllowed = false;
    SourceTable = "Treasury Cashier Transactions";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                    Editable = TransType;
                    OptionCaption = 'Teller Request,Return To Treasury,Receive From Bank,Return To Bank,Inter Teller Transfers,Branch Treasury Transactions,End of Day Return to Treasury,Issue to Petty Cash';

                    trigger OnValidate()
                    begin
                        UpdateControls;
                    end;
                }
                field("From Account"; Rec."From Account")
                {
                    ApplicationArea = All;
                    Caption = 'From';
                    Editable = FrAccount;
                }
                field("From Till"; Rec."From Till")
                {
                    ApplicationArea = All;
                }
                field("To Account"; Rec."To Account")
                {
                    ApplicationArea = All;
                    Caption = 'To';
                    Editable = ToAccount;
                }
                field("To Till"; Rec."To Till")
                {
                    ApplicationArea = All;
                }
                field("Till/Treasury Balance"; Rec."Till/Treasury Balance")
                {
                    ApplicationArea = All;
                    Caption = 'End Of Day Till Balance';
                    Editable = false;
                    Visible = true;
                }
                field(Balance; Rec.Balance)
                {
                    ApplicationArea = All;
                    Caption = 'Vault Balance';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Editable = Amnt;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Editable = Currr;
                    Visible = false;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                    Caption = 'Cheque/Document No.';
                    Editable = ExternDoc;
                }
                field(Issued; Rec.Issued)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Issued"; Rec."Date Issued")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Time Issued"; Rec."Time Issued")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Issued By"; Rec."Issued By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Received; Rec.Received)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Received"; Rec."Date Received")
                {
                    ApplicationArea = All;
                }
                field("Time Received"; Rec."Time Received")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Received By"; Rec."Received By")
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Cash on Treasury Coinage"; Rec."Total Cash on Treasury Coinage")
                {
                    ApplicationArea = All;
                    Caption = 'Total Cash on Treasury/Teller Coinage';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Editable = Typee;
                }
                field("Excess/Shortage Amount"; Rec."Excess/Shortage Amount")
                {
                    ApplicationArea = All;
                    Editable = Excess;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control1; Coinage)
            {
                Caption = 'Coinage';
                Editable = Cnage;
                SubPageLink = No = field(No);
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Issue/Return")
            {
                ApplicationArea = All;
                Caption = 'Issue/Return';
                Image = Interaction;
                Promoted = true;
                PromotedCategory = Process;
                Visible = VisibilityVs;

                trigger OnAction()
                var
                    SaccoT: Codeunit "Sacco Transactions";
                begin
                    //IF "Transaction Type"="Transaction Type"::"Inter Teller Transfers" THEN BEGIN
                    if Rec.Status <> Rec.Status::Approved then
                        Error('Transaction must be approved');
                    //END;

                    SaccoT.PostTCIssue(Rec);
                end;
            }
            separator(Action27)
            {
            }
            action(Receive)
            {
                ApplicationArea = All;
                Caption = 'Receive';
                Image = ReceiveLoaner;
                Promoted = true;
                PromotedCategory = Process;
                Visible = VisibilityV;

                trigger OnAction()
                var
                    SaccoT: Codeunit "Sacco Transactions";
                begin
                    if Rec.Status <> Rec.Status::Approved then
                        Error('Transaction must be approved');

                    SaccoT.PostTCReceive(Rec);
                end;
            }
            action("Report")
            {
                ApplicationArea = All;
                Caption = 'Report';
                Image = Reconcile;
                Promoted = true;
                PromotedCategory = Process;
                Visible = VisibilityV;

                trigger OnAction()
                var
                    SaccoT: Codeunit "Sacco Transactions";
                begin
                    BankingUserTemplate.Reset;
                    BankingUserTemplate.SetRange(BankingUserTemplate.UserID, Rec."From Account");
                    if BankingUserTemplate.Find('-') then begin
                        BankAccount.Reset;
                        BankAccount.SetRange(BankAccount."No.", BankingUserTemplate."Default  Bank");
                        if BankAccount.Find('-') then begin
                            BankAccount."Date Filter" := Today;
                            Report.Run(39004340, true, true, BankAccount);
                        end;
                    end;
                end;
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
                        Rec.CalcFields(Rec."Total Cash on Treasury Coinage");
                        if Rec.Amount <> Rec."Total Cash on Treasury Coinage" then
                            Error(Text0008);

                        if Rec.Status <> Rec.Status::Open then
                            Error(DocMustbeOpen);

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

                        if Rec.Status <> Rec.Status::Pending then
                            Error(DocMustbePending);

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
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateControls;
        SetControlAppearance;
    end;

    trigger OnInit()
    begin
        UpdateControls;
    end;

    trigger OnOpenPage()
    begin
        if Rec.Posted = true then
            CurrPage.Editable := false;
    end;

    var
        TransType: Boolean;
        FrAccount: Boolean;
        ToAccount: Boolean;
        Amnt: Boolean;
        Currr: Boolean;
        ExternDoc: Boolean;
        Excess: Boolean;
        Cnage: Boolean;
        Typee: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        DocMustbeOpen: label 'This application request must be open';
        DocMustbePending: label 'This application request must be Pending';
        VisibilityV: Boolean;
        Text0008: label 'Coinage Amount must be equal to the amount';
        VisibilityVs: Boolean;
        BankAccount: Record "Bank Account";
        BankingUserTemplate: Record "Banking User Template";

    local procedure UpdateControls()
    begin
        if (Rec.Issued = Rec.Issued::Yes) or (Rec.Received = Rec.Received::Yes) then begin
            TransType := false;
            FrAccount := false;
            ToAccount := false;
            Amnt := false;
            Excess := false;
            Currr := false;
            Cnage := false;
            ExternDoc := false;
            Typee := false;
        end else begin
            TransType := true;
            FrAccount := true;
            ToAccount := true;
            Amnt := true;
            Excess := true;
            Currr := true;
            Cnage := true;
            ExternDoc := true;
            Typee := true;

        end;
        if (Rec."Transaction Type" = Rec."transaction type"::"Return To Bank") then
            VisibilityV := false
        else
            VisibilityV := true;

        if (Rec."Transaction Type" = Rec."transaction type"::"Receive From Bank") then
            VisibilityVs := false
        else
            VisibilityVs := true;
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

