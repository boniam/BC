#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532288 "M-SACCO Applications"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "M-SACCO Applications";

    layout
    {
        area(content)
        {
            group(General)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Application Type"; Rec."Application Type")
                {
                    ApplicationArea = All;
                }
                field("Application No"; Rec."Application No")
                {
                    ApplicationArea = All;
                }
                field("Document Serial No"; Rec."Document Serial No")
                {
                    ApplicationArea = All;
                    Editable = DocSNo;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Editable = DocDate;
                    Enabled = false;
                }
                field("Customer ID No"; Rec."Customer ID No")
                {
                    ApplicationArea = All;
                    Editable = CustID;
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    Editable = CustName;
                }
                field("MPESA Mobile No"; Rec."MPESA Mobile No")
                {
                    ApplicationArea = All;
                    Editable = MpesaNo;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = All;
                    Editable = Comms;
                }
                field("Date Entered"; Rec."Date Entered")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Time Entered"; Rec."Time Entered")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Entered By"; Rec."Entered By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Withdrawal Limit Code"; Rec."Withdrawal Limit Code")
                {
                    ApplicationArea = All;
                    Editable = WithLimit;
                }
                field("Withdrawal Limit Amount"; Rec."Withdrawal Limit Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Caption = 'Office';
                }
                field("Re-Opened By"; Rec."Re-Opened By")
                {
                    ApplicationArea = All;
                }
                field("Date Re-Opened"; Rec."Date Re-Opened")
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
            }
            field("Virtual Registration"; Rec."Virtual Registration")
            {
                ApplicationArea = All;
            }
            part(Control1102755018; "MSACCO Applications Page Part")
            {
                SubPageLink = "Application No" = field(No);
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Function")
            {
                Caption = 'Function';
                action("Create MSACCO Application")
                {
                    ApplicationArea = All;
                    Image = Customer;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        memb: Record Members;
                    begin
                        if Rec.Status <> Rec.Status::Approved then
                            Error('This application has not yet been approved');


                        if Confirm('Are you sure you would like to Create the application?') = true then begin
                            //FOSA
                            MPESAAppDetails.Reset;
                            MPESAAppDetails.SetRange(MPESAAppDetails."Application No", Rec.No);
                            MPESAAppDetails.SetRange(MPESAAppDetails."Account Type", MPESAAppDetails."account type"::Creditor);
                            if MPESAAppDetails.Find('-') then begin
                                repeat
                                    Account.Reset;
                                    Account.SetRange(Account."No.", MPESAAppDetails."Account No.");
                                    if Account.Find('-') then begin

                                        if Rec."Application Type" = Rec."application type"::Initial then begin //Application Type Initial

                                            if Account."Transactional Mobile No" <> Rec."MPESA Mobile No" then begin

                                                if Account."Transactional Mobile No" <> '' then begin
                                                    Error('The FOSA Account No. ' + Account."No." + ' has already been registered for M-SACCO.');
                                                    exit;
                                                end else begin
                                                    memb.Reset;
                                                    memb.SetRange(memb."No.", Account."Member No.");
                                                    if memb.Find('-') then begin
                                                        memb."MPESA Mobile No" := Rec."MPESA Mobile No";
                                                        memb.Modify;
                                                        Account."Transactional Mobile No" := Rec."MPESA Mobile No";
                                                        Account.Modify;
                                                        LogActivation(Rec."Application No", Rec."Application Type", Rec."MPESA Mobile No", Rec."Old Telephone No", Account."Member No.", Account."No.", 'Initial activation');
                                                        Message('M-SACCO activated for Customer ' + Account.Name + '. The Customer will receive a confirmation SMS shortly.');
                                                    end else begin
                                                        Error('Member ' + Account."Member No." + ' not found, please review');
                                                    end;
                                                end;
                                            end else begin

                                                Error('This telephone no already exists in the account');

                                            end;

                                        end else begin // Application Type is change


                                            if Rec."MPESA Mobile No" <> '' then begin
                                                // -- number changer --
                                                memb.Reset;
                                                memb.SetRange(memb."No.", Account."Member No.");
                                                if memb.Find('-') then begin
                                                    memb."MPESA Mobile No" := Rec."MPESA Mobile No";
                                                    memb.Modify;
                                                    Account."Transactional Mobile No" := Rec."MPESA Mobile No";
                                                    Account.Modify;
                                                    LogActivation(Rec."Application No", Rec."Application Type", Rec."MPESA Mobile No", Rec."Old Telephone No", Account."Member No.", Account."No.", 'Change/Reset');
                                                    Message('M-SACCO activated for Customer ' + Account.Name + '. The Customer will receive a confirmation SMS shortly.');
                                                end else begin
                                                    Error('Member ' + Account."Member No." + ' not found, please review');
                                                end;

                                            end else begin
                                                // -- deactivation ---
                                                memb.Reset;
                                                memb.SetRange(memb."No.", Account."Member No.");
                                                if memb.Find('-') then begin
                                                    memb."MPESA Mobile No" := '';
                                                    memb.Modify;
                                                end;

                                                Account."Transactional Mobile No" := '';
                                                Account.Modify;
                                                LogActivation(Rec."Application No", Rec."Application Type", Rec."MPESA Mobile No", Rec."Old Telephone No", Account."Member No.", Account."No.", 'Deactivated');
                                                Message('M-SACCO succesfully de-activated for Customer ' + Account.Name + '.');
                                            end;

                                        end;

                                    end;
                                until MPESAAppDetails.Next = 0;
                            end;

                            /*"App Status":="App Status"::Approved;
                            "Date Approved":=TODAY;
                            "Time Approved":=TIME;
                            "Approved By":=USERID;
                            MODIFY;*/

                            Message('M-SACCO activated for Customer ' + Rec."Customer Name" + '. The Customer will receive a confirmation SMS shortly.');

                        end;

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

                        if Rec.Status <> Rec.Status::Open then
                            Error(DocMustbeOpen);


                        Rec.TestField(Rec."Document Serial No");
                        Rec.TestField(Rec."Document Date");
                        Rec.TestField(Rec."Customer ID No");
                        Rec.TestField(Rec."Customer Name");
                        Rec.TestField(Rec."Responsibility Center");

                        if Rec."Application Type" = Rec."application type"::Disable then begin
                            if Rec."MPESA Mobile No" <> '' then Error('Disabling the M-sacco account does not require a mobile number. Please Delete to proceed');
                        end;

                        if Rec."Application Type" = Rec."application type"::Initial then begin

                            Rec.TestField(Rec."MPESA Mobile No");
                            Rec.TestField(Rec."Withdrawal Limit Code");
                            Rec.TestField(Rec."Withdrawal Limit Amount");


                            StrTel := CopyStr(Rec."MPESA Mobile No", 1, 4);

                            if StrTel <> '+254' then begin
                                Error('The MPESA Mobile Phone No. should be in the format +254XXXYYYZZZ.');
                            end;

                            if StrLen(Rec."MPESA Mobile No") <> 13 then begin
                                Error('Invalid MPESA mobile phone number. Please enter the correct mobile phone number.');
                            end;

                            MPESAAppDetails.Reset;
                            MPESAAppDetails.SetRange(MPESAAppDetails."Application No", Rec.No);
                            if MPESAAppDetails.Find('-') then begin
                                //Check if Id number exists in this account
                                Account.Reset;
                                Account.SetRange(Account."ID No.", Rec."Customer ID No");
                                Account.SetRange(Account."No.", MPESAAppDetails."Account No.");
                                if Account.Find('-') then begin   //Check if Id number exists in this account
                                                                  //Check if mpesa telephone number exist in this account
                                    Account.Reset;
                                    Account.SetRange(Account."Transactional Mobile No", Rec."MPESA Mobile No");
                                    Account.SetRange(Account."No.", MPESAAppDetails."Account No.");
                                    if Account.Find('-') then begin
                                        Error('Phone No ' + Rec."MPESA Mobile No" + ' already linked to account no ' + MPESAAppDetails."Account No.");
                                    end else begin
                                        VarVariant := Rec;
                                        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant)
                                          then
                                            CustomApprovals.OnSendDocForApproval(VarVariant);
                                    end;

                                end else begin

                                    Error('Id number ' + Rec."Customer ID No" + ' does not exist to account no ' + MPESAAppDetails."Account No.");
                                end;

                            end else begin

                                Error('Please select the account to link with the telepnone No.');
                            end;

                        end else begin //Transaction Type Change

                            VarVariant := Rec;
                            if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant)
                              then
                                CustomApprovals.OnSendDocForApproval(VarVariant);
                        end;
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
                action("Re-Open")
                {
                    ApplicationArea = All;
                    Caption = 'Re-Open';
                    Image = ReOpen;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        if Confirm('Please Confirm that you want to reopen this document.') then
                            if Rec.Status = Rec.Status::Pending then begin
                                Rec.Status := Rec.Status::Open;
                                Rec."Date Re-Opened" := Today;
                                Rec."Re-Opened By" := UserId;
                                Rec.Modify;
                            end else
                                Error('You can Only Re-open Pending documents');
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance();
        UpdateControl();
        Rec."Document Date" := Today;
    end;

    var
        StrTel: Text[30];
        DocMustbeOpen: label 'This application must be open';
        ApprovalEntries: Page "Approval Entries";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batches,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,"HRTransport Request",HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,ImprestSurrender,"MSacco Applications";
        Account: Record "Savings Accounts";
        Cust: Record "Savings Accounts";
        MPESAAppDetails: Record "M-SACCO Application Details";
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        Acct: Record "Savings Accounts";
        ATMCharges: Decimal;
        BankCharges: Decimal;
        GenBatches: Record "Gen. Journal Batch";
        GLPosting: Codeunit "Gen. Jnl.-Post Line";
        BankCode: Code[20];
        PDate: Date;
        RevFromDate: Date;
        MPESATRANS: Record Denominations;
        GenLedgerSetup: Record "General Ledger Setup";
        MPesaAccount: Code[50];
        MPesaCharges: Decimal;
        MPesaChargesAccount: Code[50];
        MPesaLiabilityAccount: Code[50];
        TotalCharges: Decimal;
        TariffHeader: Record "Salary Header";
        TariffDetails: Record "Banking User Template";
        Charges: Record "Dividend Simulation Header";
        TariffCharges: Decimal;
        DocSNo: Boolean;
        DocDate: Boolean;
        CustID: Boolean;
        CustName: Boolean;
        MpesaNo: Boolean;
        Comms: Boolean;
        WithLimit: Boolean;
        MpesaPagePart: Boolean;
        DocMustbePending: label 'Application must be pending approval';
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";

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

            DocSNo := true;
            DocDate := true;
            CustID := true;
            CustName := true;
            MpesaNo := true;
            Comms := true;
            WithLimit := true;

        end;


        if Rec.Status = Rec.Status::Pending then begin

            DocSNo := false;
            DocDate := false;
            CustID := false;
            CustName := false;
            MpesaNo := false;
            Comms := true;
            WithLimit := false;
        end;


        if Rec.Status = Rec.Status::Rejected then begin
            DocSNo := false;
            DocDate := false;
            CustID := false;
            CustName := false;
            MpesaNo := false;
            Comms := true;
            WithLimit := false;
        end;

        if Rec.Status = Rec.Status::Approved then begin
            DocSNo := false;
            DocDate := false;
            CustID := false;
            CustName := false;
            MpesaNo := false;
            Comms := true;
            WithLimit := false;

        end;
    end;

    local procedure LogActivation(ApplicationNo: Code[30]; ApplicationType: Option; TelephoneNo: Text[30]; OldTelephoneNo: Text[30]; MemberNo: Text[30]; AccountNo: Code[30]; Description: Text[100])
    var
        histTbl: Record "M-SACCO Applics History";
        i: Integer;
    begin
        i := 0;
        histTbl.Reset;
        if histTbl.Find('+') then begin
            i := histTbl."Entry No";
        end;

        i := i + 1;
        histTbl.Init;
        histTbl."Entry No" := i;
        histTbl.No := ApplicationNo;
        histTbl."Application No" := ApplicationNo;
        histTbl."Account No" := AccountNo;
        histTbl."Entered By" := UserId;
        histTbl."Customer ID No" := Rec."Customer ID No";
        histTbl."Customer Name" := Rec."Customer Name";
        histTbl."Document Serial No" := Rec."Document Serial No";
        histTbl.Comments := Rec.Comments;
        histTbl."Approved By" := UserId;
        histTbl."Application Type" := ApplicationType;
        histTbl."MPESA Mobile No" := TelephoneNo;
        histTbl."Document Date" := Rec."Document Date";
        histTbl."Date Entered" := Today;
        histTbl."Time Entered" := Time;
        histTbl.Insert;
    end;
}

