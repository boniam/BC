#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532690 "Cheque Clearence Card"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "Cheque Clearence";
    SourceTableView = sorting(No)
                      order(descending);

    layout
    {
        area(content)
        {
            group(Transactions)
            {
                Caption = 'Transactions';
                Editable = AccNo;
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                    Editable = AccNo;
                }
                field(mNO; Rec."Member No.")
                {
                    ApplicationArea = All;
                    Caption = 'Member No.';
                    Editable = false;
                }
                field("Transaction No"; Rec."Transaction No")
                {
                    ApplicationArea = All;
                    Editable = accno;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Cheque Type"; Rec."Cheque Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(BchequeNo; Rec."Cheque No")
                {
                    ApplicationArea = All;
                    Caption = ' Cheque No';
                    Editable = false;
                }
                field("Bank Account"; Rec."Bank Account")
                {
                    ApplicationArea = All;
                    Caption = 'Bank';
                    Editable = false;
                    Visible = true;
                }
                field("Cheque Issueing Bank"; Rec."Cheque Issueing Bank")
                {
                    ApplicationArea = All;
                }
                field("Cheque Date"; Rec."Cheque Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cheque Status"; Rec."Cheque Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Expected Maturity Date"; Rec."Expected Maturity Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Book Balance"; Rec."Book Balance")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Available Balance"; Rec."Available Balance")
                {
                    ApplicationArea = All;
                    Caption = 'Available Balance';
                    Editable = false;
                }
                field("New Account Balance"; Rec."New Account Balance")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Deposited By"; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ID No"; Rec."ID No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Cashier; Rec.Cashier)
                {
                    ApplicationArea = All;
                }
                field("Till Name"; Rec."Till Name")
                {
                    ApplicationArea = All;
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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Signing Instructions"; Rec."Signing Instructions")
                {
                    ApplicationArea = All;
                    Editable = false;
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
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control37; "Member Picture & Signature")
            {
                Caption = 'Approved Images';
                SubPageLink = "Member No" = field("Member No.");
            }
            systempart(Control13; Links)
            {
                Visible = false;
            }
            systempart(Control12; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Transaction)
            {
                Caption = 'Transaction';
                action(Statement)
                {
                    ApplicationArea = All;
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        Account.Reset;
                        Account.SetRange(Account."No.", Rec."Account No");
                        if Account.Find('-') then
                            Report.Run(39004257, true, false, Account)
                    end;
                }
                action("Account Page")
                {
                    ApplicationArea = All;
                    Caption = 'Account Page';
                    Image = Vendor;
                    Promoted = true;
                    RunObject = Page "Savings Account Card";
                    RunPageLink = "No." = field("Account No");
                }
                separator(Action15)
                {
                }
                action("Picture & Signature")
                {
                    ApplicationArea = All;
                    Image = Picture;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        ImageData.Reset;
                        ImageData.SetRange(ImageData."Member No", Rec."Member No.");
                        if ImageData.Find('-') then begin
                            Page.Run(39004264, ImageData);
                        end;
                    end;
                }
                separator(Action9)
                {
                }
                action("Stop Cheques")
                {
                    ApplicationArea = All;
                    Caption = 'Stop Cheques';
                    Image = Stop;
                    Promoted = true;
                    PromotedCategory = Process;
                }
                action(Signatories)
                {
                    ApplicationArea = All;
                    Image = Signature;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Signatories List";
                    RunPageLink = "Account No" = field("Member No.");
                }
            }
        }
        area(processing)
        {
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
            action("Clear Cheque")
            {
                ApplicationArea = All;
                Caption = 'Clear Cheque';
                Image = Post;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SaccoT: Codeunit "Sacco Transactions";
                begin
                    Rec.TestField(Rec.Status, Rec.Status::Approved);
                    if Confirm('Are you sure you want to clear this cheque?', false) = true then begin
                        SaccoT.ClearChequesNew(Rec);
                        //SENDMAIL;
                        Message('The selected cheque have been cleared.');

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
                action("Stop Cheque")
                {
                    ApplicationArea = All;
                    Image = VoidCheck;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = FChequeVisible;

                    trigger OnAction()
                    var
                        SaccoT: Codeunit "Sacco Transactions";
                    begin

                        //SaccoT.StopCheque(Rec);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        SetControlAppearance;
        UpdateControl;
    end;

    trigger OnInit()
    begin
        /*Temp.GET(USERID);
        
        Jtemplate:=Temp."Cashier Journal Template";Jbatch:=Temp."Cashier Journal Batch";TillNo:=Temp."Default  Bank";
        MemberNo:=Temp."Member No.";Excess:=Temp."Excess Account";Shortage:=Temp."Shortage Account";
        
        IF Jtemplate='' THEN
          BEGIN
            ERROR(Text0001);
          END;
        IF Jbatch='' THEN
          BEGIN
            ERROR(Text0002);
          END;
        
        IF TillNo='' THEN
          BEGIN
            ERROR(Text0003);
          END;
        
        IF MemberNo='' THEN
          BEGIN
            ERROR(Text0004);
          END;
        
        IF Shortage='' THEN
          BEGIN
            ERROR(Text0005);
          END;
        
        IF Excess='' THEN
          BEGIN
            ERROR(Text0006);
          END;
          */
        UpdateControl;

    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin

        Temp.Get(UserId);
        //check for pending documents
        Trans.Reset;
        Trans.SetRange(Trans.Cashier, UserId);
        Trans.SetRange(Trans.Posted, false);
        if Trans.Count > Temp."No of Open Transactions" then begin
            //Purpose of testing    ERROR('There are still some pending document(s) on your account. Please list & select the pending document to use.  ');
        end;

    end;

    trigger OnOpenPage()
    begin

        if Rec.Posted = true then
            CurrPage.Editable := false;
    end;

    var
        [InDataSet]
        FChequeVisible: Boolean;
        [InDataSet]
        BChequeVisible: Boolean;
        [InDataSet]
        BReceiptVisible: Boolean;
        [InDataSet]
        BOSAReceiptChequeVisible: Boolean;
        FLien: Boolean;
        Account: Record "Savings Accounts";
        UserSetup: Record "User Setup";
        DBranch: Code[20];
        DActivity: Code[20];
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        Jbatch: Code[20];
        TillNo: Code[20];
        MemberNo: Code[20];
        Text0001: label 'Ensure the Cashier journal Template is set up in Banking User Setup';
        Text0002: label 'Ensure the Cashier journal Batch is set up in Banking User Setup';
        Text0003: label 'Ensure the Default Bank is set up in Banking User Setup';
        Text0004: label 'Ensure the Cashier Member no is set up in Banking User Setup';
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        AccNo: Boolean;
        TransType: Boolean;
        Amont: Boolean;
        Remarrrks: Boolean;
        AllAmount: Boolean;
        Trans: Record "Cashier Transactions";
        Text0005: label 'Ensure the Cashier Shortage Account is set up in Banking User Setup';
        Text0006: label 'Ensure the Cashier Excess Account iis set up in Banking User Setup';
        Excess: Code[20];
        Shortage: Code[20];
        Currr: Boolean;
        ImageData: Record "Image Data";
        DiscCH: Boolean;
        Text0010: label 'You are not authorised to transact your own account';
        Product: Record "Product Factory";
        AvailableBalance: Decimal;
        FingerprintProcessingFn: Codeunit "Fingerprint Processing Fn";
        Members: Record Members;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;


    procedure UpdateControl()
    begin
        if Rec.Status = Rec.Status::Open then begin
            AccNo := true;
            TransType := true;
            Remarrrks := true;
            Amont := true;
            Currr := true;
            CurrPage.Editable := true;
        end;


        if Rec.Status = Rec.Status::"Pending Approval" then begin
            AccNo := false;
            TransType := false;
            Remarrrks := false;
            Amont := false;
            Currr := false;
            CurrPage.Editable := false;
        end;


        if Rec.Status = Rec.Status::Rejected then begin
            AccNo := false;
            TransType := false;
            Remarrrks := false;
            Amont := false;
            Currr := false;
            CurrPage.Editable := false;
        end;

        if Rec.Status = Rec.Status::Approved then begin
            AccNo := false;
            TransType := false;
            Remarrrks := false;
            CurrPage.Editable := false;
            Amont := false;
            Currr := false;

        end;
    end;
}

