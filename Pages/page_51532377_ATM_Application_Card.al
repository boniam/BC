#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532377 "ATM Application Card"
{
    PageType = Card;
    SourceTable = "ATM Applications";
    SourceTableView = where(Status = filter(<> Approved));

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
                field("Form No"; Rec."Form No")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Card Type"; Rec."Card Type")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("Has Prepaid Charges"; Rec."Has Prepaid Charges")
                {
                    ApplicationArea = All;
                }
                field("Request Type"; Rec."Request Type")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CardReplacement;
                    end;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                }
                field("Customer ID"; Rec."Customer ID")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Captured By"; Rec."Captured By")
                {
                    ApplicationArea = All;
                }
                field("Sales Agent Type"; Rec."Sales Agent Type")
                {
                    ApplicationArea = All;
                }
                field("Sales Agent"; Rec."Sales Agent")
                {
                    ApplicationArea = All;
                    Visible = SalesAgentVisible;
                }
                field("Capture Date"; Rec."Capture Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Approved  By"; Rec."Approved  By")
                {
                    ApplicationArea = All;
                }
                field("Recruited by Name"; Rec."Recruited by Name")
                {
                    ApplicationArea = All;
                }
                field("Recruited By Type"; Rec."Recruited By Type")
                {
                    ApplicationArea = All;
                }
                field("Recruited By"; Rec."Recruited By")
                {
                    ApplicationArea = All;
                }
                field("Approval Date"; Rec."Approval Date")
                {
                    ApplicationArea = All;
                }
                field("Charge Code"; Rec."Charge Code")
                {
                    ApplicationArea = All;
                }
            }
            group(Communication)
            {
                Editable = PageEditable;
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
            }
            group("ATM Parameters")
            {
                Editable = PageEditable;
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field("Date Issued"; Rec."Date Issued")
                {
                    ApplicationArea = All;
                }
                field(Limit; Rec.Limit)
                {
                    ApplicationArea = All;
                }
                field("Terms Read and Understood"; Rec."Terms Read and Understood")
                {
                    ApplicationArea = All;
                }
                field("Replacement For Card No"; Rec."Replacement For Card No")
                {
                    ApplicationArea = All;
                    Editable = ReplaceEditable;
                }
                field("ATM Charges Applied"; Rec."ATM Charges Applied")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ATM Charged Date"; Rec."ATM Charged Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("ATM Linking")
            {
                Editable = false;
                Visible = false;
                field("Card Issued"; Rec."Card Issued")
                {
                    ApplicationArea = All;
                }
                field("Linked Date"; Rec."Linked Date")
                {
                    ApplicationArea = All;
                }
                field("ATM Linked"; Rec."ATM Linked")
                {
                    ApplicationArea = All;
                }
                field("Card Status"; Rec."Card Status")
                {
                    ApplicationArea = All;
                }
                field("Date Activated"; Rec."Date Activated")
                {
                    ApplicationArea = All;
                }
                field("Date Frozen"; Rec."Date Frozen")
                {
                    ApplicationArea = All;
                }
                field(Collected; Rec.Collected)
                {
                    ApplicationArea = All;
                }
                field("Card Issued By"; Rec."Card Issued By")
                {
                    ApplicationArea = All;
                }
                field("PIN Issued Date"; Rec."PIN Issued Date")
                {
                    ApplicationArea = All;
                }
                field("PIN Issued By"; Rec."PIN Issued By")
                {
                    ApplicationArea = All;
                }
                field("Date Collected"; Rec."Date Collected")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Pesa Point ATM Card")
            {
                Caption = 'Pesa Point ATM Card';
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
                        Rec.TestField(Rec."Account No");
                        Rec.TestField(Rec."Form No");
                        Rec.TestField(Rec."Card Type");
                        //TESTFIELD("Customer ID");
                        Rec.TestField(Rec."Terms Read and Understood");
                        Rec.TestField(Rec."Shortcut Dimension 1 Code");
                        Rec.TestField(Rec."Shortcut Dimension 2 Code");

                        Rec.LockCharges();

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
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
        CardReplacement;
        UpdateControls;
    end;

    trigger OnInit()
    begin
        CompanyInformation.Get();
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        CardReplacement
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        //CardReplacement;
    end;

    trigger OnOpenPage()
    begin
        CompanyInformation.Get();
        CardReplacement;
        UpdateControls;
    end;

    var
        CompanyInformation: Record "Company Information";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batch,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,BLA,"Benevolent Fund","Staff Claim",TransportRequisition,FuelRequisition,DailyWorkTicket,StaffLoan,HRBatch,Overtime,FTransfer,"Edit Member","Loan Officer",HREmp,FuelCard,Appraisal,HRNeed,HRExit,TreasuryTransactions,BSC,"Risk Claim",Delegate,Maint,TellerTransactions,ATMM,GeneralRepair,Saccotransffers,ImprestSurrender,"BL Opening","Risk Closure","Defaulter Recovery","Guarantors Subsitute",MPESAApp,MPESAChange;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        SavingsAccounts: Record "Savings Accounts";
        PeriodicActivities: Codeunit "Periodic Activities";
        BankingUserTemplate: Record "Banking User Template";
        JTemp: Code[20];
        JBatch: Code[20];
        ReplaceEditable: Boolean;
        PageEditable: Boolean;
        SalesAgentVisible: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;

    local procedure CardReplacement()
    begin
        if Rec."Request Type" = Rec."request type"::New then
            ReplaceEditable := false else
            ReplaceEditable := true;
    end;


    procedure UpdateControls()
    begin
        if Rec.Status <> Rec.Status::Open then begin
            PageEditable := false;
        end else
            PageEditable := true;
        CompanyInformation.Get();
        if CompanyInformation."Use Sales Agents" then
            SalesAgentVisible := true else
            SalesAgentVisible := false;
    end;
}

