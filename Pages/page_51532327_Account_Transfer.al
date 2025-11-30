#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532327 "Account Transfer"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Account Transfer Header";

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
                    Editable = HeaderA;
                }
                field("Member No"; Rec."Member No")
                {
                    ApplicationArea = All;
                    Editable = HeaderA;
                }
                field("Transfer Type"; Rec."Transfer Type")
                {
                    ApplicationArea = All;
                    Editable = HeaderA;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = HeaderA;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        AControl;
                    end;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                }
                field("Authorizer Payroll Number"; Rec."Authorizer Payroll Number")
                {
                    ApplicationArea = All;
                    Editable = HeaderA;
                }
                field("Authorizer User ID"; Rec."Authorizer User ID")
                {
                    ApplicationArea = All;
                    Editable = HeaderA;
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Time"; Rec."Transaction Time")
                {
                    ApplicationArea = All;
                }
                field("Total Debits"; Rec."Total Debits")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Credits"; Rec."Total Credits")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group(Control17)
            {
                part(Control16; "Account Transfer Source")
                {
                    Caption = 'Account Transfers-Source [ Debit ]';
                    Editable = SourceA;
                    SubPageLink = "No." = field(No);
                }
                part(Control15; "Account Transfer Destination")
                {
                    Caption = 'Account Transfers-Destination [ Credit ]';
                    Editable = DestinationA;
                    SubPageLink = "No." = field(No);
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Posting)
            {
                Caption = 'Posting';
                action(Post)
                {
                    ApplicationArea = All;
                    Caption = 'Post';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if Rec.Status <> Rec.Status::Approved then
                            Error(DocMustbeApproved);

                        CalcAvailableBal;

                        SaccoT.PostTransfers(Rec);
                    end;
                }
                action(Print)
                {
                    ApplicationArea = All;
                    Caption = 'Print';
                    Image = Print;

                    trigger OnAction()
                    begin
                        /*BTRANS.RESET;
                        BTRANS.SETRANGE(BTRANS.No,No);
                        IF BTRANS.FIND('-') THEN BEGIN
                        REPORT.RUN(39004416,TRUE,TRUE,BTRANS);
                        END;
                        */

                    end;
                }
                action("Reset Transaction Date")
                {
                    ApplicationArea = All;
                    Image = ChangeStatus;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = false;

                    trigger OnAction()
                    begin

                        Trans.Reset;
                        Trans.SetRange(Trans.Posted, false);
                        Trans.SetRange(Trans.No, Rec.No);
                        if Trans.Find('-') then begin

                            Rec."Transaction Date" := Today;
                            Rec."Transaction Time" := Time;
                            Rec.Modify;

                            Message('Transaction date updated');

                        end else
                            Error('Transaction already posted');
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
                        Rec.TestField(Rec.Remarks);
                        BSchedPch.Reset;
                        BSchedPch.SetRange("No.", Rec.No);
                        BSchedPch.SetRange("Source Account Type", BSchedPch."source account type"::Savings);
                        if BSchedPch.Find('-') then begin
                            SavingsAccounts.Reset;
                            SavingsAccounts.SetRange("No.", BSchedPch."Source Account No.");

                            if SavingsAccounts.Find('-') then begin
                                if (SavingsAccounts."Product Type" = 'NWD') or (SavingsAccounts."Product Type" = 'SC') then begin
                                    // Loans.RESET;
                                    // Loans.SETRANGE("Member No.",Rec."Member No");
                                    // Loans.SETFILTER("Outstanding Balance",'>%1',0);
                                    // IF Loans.FIND('-') THEN BEGIN
                                    //  ERROR('Member has an outstanding loan balance');
                                    //  END;
                                end;
                            end;
                        end;
                        if BSched.Get(Rec.No) then begin
                            repeat
                                if BSched."Source Account Type" = BSched."source account type"::Credit then begin
                                    BSched.TestField(BSched."Source Transaction Type");
                                    BSched.TestField(BSched."Source Loan No.");
                                end;
                            until BSched.Next = 0;
                        end;

                        if BSchedDestin.Get(Rec.No) then begin
                            repeat
                                if BSchedDestin."Destination Account Type" = BSchedDestin."destination account type"::Credit then begin
                                    BSchedDestin.TestField(BSchedDestin."Destination Transaction Type");
                                    BSchedDestin.TestField(BSchedDestin."Destination Loan No.");
                                end;
                            until BSchedDestin.Next = 0;
                        end;
                        if Rec.Status <> Rec.Status::Open then
                            Error(DocMustbeOpen);

                        Rec.TestField(Rec."Transaction Type");


                        Rec.CalcFields(Rec."Total Credits", Rec."Total Debits");
                        if Rec."Total Credits" <> Rec."Total Debits" then
                            Error(AmountErrorTxt);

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

                        if Rec.Status <> Rec.Status::"Pending Approval" then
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
                action(Open)
                {
                    ApplicationArea = All;

                    trigger OnAction()
                    begin
                        Rec.Status := Rec.Status::Open;
                        Rec.Modify;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        AControl;
        SetControlAppearance;
    end;

    var
        users: Record User;
        GenJournalLine: Record "Gen. Journal Line";
        DefaultBatch: Record "Gen. Journal Batch";
        BSched: Record "Account Transfer Source";
        BTRANS: Record "Account Transfer Header";
        DActivity: Code[20];
        DBranch: Code[20];
        UsersID: Record User;
        BSchedDestin: Record "Account Transfer Destination";
        BSchedPch: Record "Account Transfer Source";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        DocMustbeOpen: label 'This application request must be open';
        DocMustbePending: label 'This application request must be Pending';
        SaccoT: Codeunit "Sacco Transactions";
        DocMustbeApproved: label 'This document must be approved before posting';
        HeaderA: Boolean;
        SourceA: Boolean;
        DestinationA: Boolean;
        AmountErrorTxt: label 'Check compliance to contra Entry.';
        Trans: Record "Account Transfer Header";
        Loans: Record Loans;
        SavingsAccounts: Record "Savings Accounts";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;


    procedure AControl()
    begin
        case Rec.Status of
            Rec.Status::Open:
                begin
                    SourceA := true;
                    DestinationA := true;
                    HeaderA := true;
                end;

            Rec.Status::"Pending Approval", Rec.Status::Approved, Rec.Status::Rejected:
                begin
                    SourceA := false;
                    DestinationA := false;
                    HeaderA := false;
                end;
        end;
    end;

    local procedure CalcAvailableBal()
    var
        TCharges: Decimal;
        AvailableBalance: Decimal;
        MinBalance: Decimal;
        Account: Record "Savings Accounts";
        ProdType: Record "Product Factory";
        SavingsAccounts: Record "Savings Accounts";
    begin
        BSched.Reset;
        BSched.SetRange("No.", Rec.No);
        if BSched.Find('-') then begin
            repeat

                AvailableBalance := 0;
                MinBalance := 0;

                if Account.Get(BSched."Source Account No.") then begin
                    Account.CalcFields(Account.Balance, Account."Uncleared Cheques", Account."Authorised Over Draft");

                    ProdType.Reset;
                    ProdType.SetRange(ProdType."Product ID", Account."Product Type");
                    if ProdType.Find('-') then begin
                        MinBalance := ProdType."Minimum Balance";

                        AvailableBalance := (Account.Balance + Account."Authorised Over Draft") - (MinBalance + Account."Uncleared Cheques");//TChargeAmount);

                    end;
                    if BSched."Source Amount" > AvailableBalance then Error('Amount must be less than %1', AvailableBalance);
                end;
            until BSched.Next = 0;
        end;
    end;
}

