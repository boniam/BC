#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532315 "Cheque Application"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Cheque Book Application";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; REC."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                    Editable = TransType;
                }
                field("Account No."; REC."Account No.")
                {
                    ApplicationArea = All;
                    Editable = accNo;
                }
                field("Member No."; REC."Member No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Name; REC.Name)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("ID No."; REC."ID No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cheque Book Type"; Rec."Cheque Book Type")
                {
                    ApplicationArea = All;
                    Editable = chbktype;
                }
                field("Begining Cheque No."; REC."Begining Cheque No.")
                {
                    ApplicationArea = All;
                    Editable = beginCh;
                }
                field("End Cheque No."; REC."End Cheque No.")
                {
                    ApplicationArea = All;
                    Editable = endCh;
                }
                field("Responsibility Centre"; Rec."Responsibility Centre")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Last check"; Rec."Last check")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cheque Account No."; REC."Cheque Account No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Translation Code"; Rec."Translation Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cheque Register Generated"; Rec."Cheque Register Generated")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cheque Book charges Posted"; Rec."Cheque Book charges Posted")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Application Exported"; Rec."Application Exported")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; REC.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Issue/Generate Cheque Register")
            {
                ApplicationArea = All;
                Image = Interaction;
                Promoted = true;
                PromotedIsBig = true;

                trigger OnAction()
                begin

                    if REC.Status <> REC.Status::Approved then
                        Error('The document must be fully approved');

                    if REC."Application Exported" <> true then
                        Error('You cannot generate the cheque book before the application is exported');

                    if REC."Cheque Register Generated" then
                        Error('Cheque generation already done');
                    REC.TestField("Begining Cheque No.");
                    REC.TestField("End Cheque No.");
                    IncrNo := REC."Begining Cheque No.";

                    if REC."End Cheque No." < REC."Begining Cheque No." then
                        Error('Beginning number is more than ending number');


                    while IncrNo <= REC."End Cheque No." do begin
                        CheqReg.Init;
                        CheqReg."Account No." := REC."Cheque Account No.";
                        CheqReg."Cheque No." := IncrNo;
                        CheqReg."Application No." := REC."No.";
                        CheqReg.Insert;

                        IncrNo := IncStr(IncrNo);
                    end;
                    REC."Cheque Register Generated" := true;
                    REC.Modify;

                    if Vend.Get(REC."Account No.") then begin
                        MobNo := Vend."Transactional Mobile No";
                    end;


                    SendSMS.SendSms(Sourcetype::"Chq Book", MobNo, Text0001 + Format(Today) + ' ' + Format(Time)
                    + ' ' + COMPANYNAME, REC."No.", REC."No.", false);

                    Message('Register generated successfully');
                end;
            }
            action("Cheque Register")
            {
                ApplicationArea = All;
                Image = GetLines;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "Cheque Register List";
                RunPageLink = "Application No." = field("No.");
            }
            action("Post Cheque Book Charges")
            {
                ApplicationArea = All;
                Image = Post;
                Promoted = true;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if Confirm('Do you want post the charges', false) = true then begin


                        if REC.Status = REC.Status::"Pending Approval" then
                            Error('The transaction must be fully approved before proceeding');

                        SaccoT.PostBankChequeCharges(Rec);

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
                        ApprovalsMgmt.ApproveRecordApprovalRequest(REC.RecordId);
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
                        ApprovalsMgmt.RejectRecordApprovalRequest(REC.RecordId);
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
                        ApprovalsMgmt.DelegateRecordApprovalRequest(REC.RecordId);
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
                        if REC.Status <> REC.Status::Open then
                            Error(DocMustbeOpen);


                        REC.TestField("Account No.");
                        REC.TestField("Cheque Book Type");
                        //TESTFIELD("Begining Cheque No.");
                        //TESTFIELD("End Cheque No.");
                        REC.TestField("Transaction Type");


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
                        if REC.Status <> REC.Status::"Pending Approval" then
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

                        approvalsMgmt.OpenApprovalEntriesPage(REC.RecordId);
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
        UpdateControl;
    end;

    var
        CheqReg: Record "Cheques Register";
        IncrNo: Code[10];
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        Vend: Record "Savings Accounts";
        AccountTypeS: Record "Product Factory";
        AvailableBal: Decimal;
        Charges: Record "Transaction Charges";
        GenSetup: Record "General Set-Up";
        ChequeSetUp: Record "Cheque Set Up";
        "TOTAL CHARGES": Decimal;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        DocMustbeOpen: label 'This application request must be open';
        DocMustbePending: label 'This application request must be Pending';
        chbktype: Boolean;
        beginCh: Boolean;
        endCh: Boolean;
        accNo: Boolean;
        SaccoT: Codeunit "Sacco Transactions";
        TransType: Boolean;
        SendSMS: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit","Chq Book";
        Text0001: label 'Your cheque book is ready for collection ';
        Text0002: label 'Dear Member, your cheque book request with application no ';
        MobNo: Code[20];

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(REC.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(REC.RecordId);
    end;


    procedure UpdateControl()
    begin

        if REC.Status = REC.Status::Open then begin
            accNo := true;
            endCh := false;
            beginCh := false;
            chbktype := true;
            TransType := true;
        end;



        if REC.Status = REC.Status::"Pending Approval" then begin
            accNo := false;
            endCh := false;
            beginCh := false;
            chbktype := false;
            TransType := false;
        end;


        if REC.Status = REC.Status::Rejected then begin
            accNo := false;
            endCh := false;
            beginCh := false;
            chbktype := false;
            TransType := false;

        end;

        if REC.Status = REC.Status::Approved then begin
            accNo := false;
            endCh := true;
            beginCh := true;
            chbktype := false;
            TransType := false;

        end;


        if REC."Cheque Register Generated" = true then begin
            accNo := false;
            endCh := false;
            beginCh := false;
            chbktype := false;
            TransType := false;

        end;
    end;
}


