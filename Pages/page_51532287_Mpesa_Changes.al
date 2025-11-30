#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532287 "Mpesa Changes"
{
    DeleteAllowed = false;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = "M-PESA Change Transactions";
    SourceTableView = where("App Status" = filter(Pending));

    layout
    {
        area(content)
        {
            group(Control1102755008)
            {
            }
            field(No; Rec.No)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Transaction Date"; Rec."Transaction Date")
            {
                ApplicationArea = All;
                Editable = true;
            }
            field("Initiated By"; Rec."Initiated By")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Change Type"; Rec."Change Type")
            {
                ApplicationArea = All;
            }
            field("MPESA Receipt No"; Rec."MPESA Receipt No")
            {
                ApplicationArea = All;
                Editable = MPreceipt;
            }
            field("Account No"; Rec."Account No")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("Destination Type"; Rec."Destination Type")
            {
                ApplicationArea = All;
                Visible = false;

                trigger OnValidate()
                begin
                    //UpdateControlVisible();
                end;
            }
            field("New Account No"; Rec."New Account No")
            {
                ApplicationArea = All;
                Editable = true;
                Enabled = true;
                Visible = true;
            }
            field("Transaction Type"; Rec."Transaction Type")
            {
                ApplicationArea = All;
                Editable = isVisible;
                Enabled = true;
                Visible = false;
            }
            field("Loan Product Type"; Rec."Loan Product Type")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Responsibility Centre"; Rec."Responsibility Centre")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(Comments; Rec.Comments)
            {
                ApplicationArea = All;
                Editable = Comms;
            }
            group(Control1102755009)
            {
                Editable = false;
                field("Date Approved"; Rec."Date Approved")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Time Approved"; Rec."Time Approved")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Send For Approval By"; Rec."Send For Approval By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Sent For Approval"; Rec."Date Sent For Approval")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Time Sent For Approval"; Rec."Time Sent For Approval")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Changed; Rec.Changed)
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
            group("Mpesa Changes")
            {
            }
            action(Approvals)
            {
                ApplicationArea = All;
                Caption = 'Approvals';
                Image = Approval;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    ApprovalEntries: Page "Approval Entries";
                    approvalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    // DocumentType:=DocumentType::"MSacco TransChange";
                    // ApprovalEntries.Setfilters(DATABASE::"HR Appraisal Learning & Growth",DocumentType,No);
                    // ApprovalEntries.RUN;
                    approvalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                end;
            }
            action("Send Approval Request")
            {
                ApplicationArea = All;
                Caption = 'Send A&pproval Request';
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    text001: label 'This batch is already pending approval';
                    ApprovalMgt: Codeunit "Approvals Mgmt.";
                    ApprovalEntries: Page "Approval Entries";
                begin
                    if Rec.Status <> Rec.Status::Open then
                        Error(text001);

                    Rec.TestField(Rec."MPESA Receipt No");
                    Rec.TestField(Rec."New Account No");

                    //End allocate batch number
                    //IF ApprovalMgt.SendMsaccoTransApprovalRequest(Rec) THEN;
                    VarVariant := Rec;
                    if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                        CustomApprovals.OnSendDocForApproval(VarVariant);
                end;
            }
            action("Cancel Approval Request")
            {
                ApplicationArea = All;
                Caption = 'Cancel A&pproval Request';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    text001: label 'This batch is already pending approval';
                    ApprovalMgt: Codeunit "Approvals Mgmt.";
                begin
                    if Rec.Status <> Rec.Status::Pending then
                        Error(text002);

                    VarVariant := Rec;
                    CustomApprovals.OnCancelDocApprovalRequest(VarVariant);

                    //End allocate batch number
                    //IF ApprovalMgt.CancelMsaccoTransApprovalRequest(Rec,TRUE,TRUE) THEN;
                end;
            }
            action("Finalise Change")
            {
                ApplicationArea = All;
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    memb: Record Members;
                    CoopTransactions: Record "Coop Transactions";
                begin
                    if Rec.Status <> Rec.Status::Approved then Error('Application must be approved');
                    /*
                  IF Changed=TRUE THEN
                  ERROR('Change already effected');

                  StatusPermissions.RESET;
                  StatusPermissions.SETRANGE(StatusPermissions."User ID",USERID);
                  StatusPermissions.SETRANGE(StatusPermissions."Function",StatusPermissions."Function"::"Mpesa Change");
                  IF StatusPermissions.FIND('-') = FALSE THEN
                  ERROR('Please contact system Admin for this permission.');


                  ReversalMngt.RESET;
                  ReversalMngt.SETRANGE(ReversalMngt.UserId,USERID);
                  ReversalMngt.SETFILTER(ReversalMngt.Status,'Mpesa Change');
                  IF ReversalMngt.FIND('-') = FALSE THEN BEGIN
                  ERROR('Please contact system Admin for this permission')
                  END;
                  */

                    if Rec."Initiated By" = UpperCase(UserId) then Message('You cannot initiate and finalise same change');


                    //IF CONFIRM('Do you want to send for approval?') = TRUE THEN BEGIN
                    if Rec."Change Type" = Rec."change type"::" " then begin
                        MPESATransactions.Reset;
                        MPESATransactions.SetRange(MPESATransactions."Document No.", Rec."MPESA Receipt No");
                        if MPESATransactions.Find('-') then begin

                            if MPESATransactions.Changed = false then begin
                                MPESATransactions."Old Account No" := MPESATransactions."Account No.";
                            end;

                            memb.Reset;
                            memb.SetRange("No.", Rec."New Account No"); // new account no is actually member number
                            if memb.Find('-') then begin
                                MPESATransactions."Account No." := memb."ID No.";
                            end else begin
                                Error('Member number not found');
                            end;

                            MPESATransactions."Change Transaction No" := Rec.No;
                            MPESATransactions.Changed := true;
                            MPESATransactions."Key Word" := Rec."Loan Product Type";
                            if (Rec."Transaction Type" = Rec."transaction type"::"Deposit Contribution") then MPESATransactions."Key Word" := 'D';
                            if (Rec."Transaction Type" = Rec."transaction type"::"Share Capital") then MPESATransactions."Key Word" := 'S';
                            if (Rec."Transaction Type" = Rec."transaction type"::"Loan Repayment") then MPESATransactions."Key Word" := Rec."Loan Product Type";
                            MPESATransactions."Transaction Date" := Rec."Transaction Date";
                            MPESATransactions."Date Changed" := Today;
                            MPESATransactions."Time Changed" := Time;
                            MPESATransactions."Changed By" := Rec."Initiated By";
                            MPESATransactions."Approved By" := UserId;
                            MPESATransactions.Modify;
                        end;
                    end else begin

                        CoopTransactions.Reset;
                        CoopTransactions.SetRange(CoopTransactions."Document No.", Rec."MPESA Receipt No");
                        if CoopTransactions.Find('-') then begin

                            if CoopTransactions.Changed = false then begin
                                CoopTransactions."Old Account No" := CoopTransactions."Account No.";
                            end;

                            memb.Reset;
                            memb.SetRange("No.", Rec."New Account No"); // new account no is actually member number
                            if memb.Find('-') then begin
                                CoopTransactions."Account No." := memb."ID No.";
                            end else begin
                                Error('Member number not found');
                            end;

                            CoopTransactions."Change Transaction No" := Rec.No;
                            CoopTransactions.Changed := true;
                            CoopTransactions."Key Word" := Rec."Loan Product Type";
                            if (Rec."Transaction Type" = Rec."transaction type"::"Deposit Contribution") then CoopTransactions."Key Word" := 'D';
                            if (Rec."Transaction Type" = Rec."transaction type"::"Share Capital") then CoopTransactions."Key Word" := 'S';
                            if (Rec."Transaction Type" = Rec."transaction type"::"Loan Repayment") then CoopTransactions."Key Word" := Rec."Loan Product Type";
                            CoopTransactions."Transaction Date" := Rec."Transaction Date";
                            CoopTransactions."Date Changed" := Today;
                            CoopTransactions."Time Changed" := Time;
                            CoopTransactions."Changed By" := Rec."Initiated By";
                            CoopTransactions."Approved By" := UserId;
                            CoopTransactions.Modify;
                        end;
                    end;
                    ///////////
                    /*MPESAChanges.*/
                    Rec."App Status" := Rec."app status"::Changed;
                    /*MPESAChanges.*/
                    Rec."Approved By" := UserId;
                    /*MPESAChanges.*/
                    Rec."Date Approved" := Today;
                    /*MPESAChanges.*/
                    Rec."Time Approved" := Time;
                    /*MPESAChanges.*/
                    Rec.Changed := true;
                    /*MPESAChanges.*/
                    Rec.Modify;

                    //END;

                end;
            }
            action("Reject Change")
            {
                ApplicationArea = All;
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin

                    if Confirm('Do you want to reject the transaction?') = true then begin
                        Rec.TestField(Rec."Reasons for rejection");
                        MPESAChanges.Reset;
                        MPESAChanges.SetRange(MPESAChanges.No, Rec.No);
                        if MPESAChanges.Find('-') then begin

                            if MPESAChanges."Initiated By" = UserId then begin
                                Error('The user who initiated the transaction cannot be the same as the one who rejects it.');
                                exit;
                            end;


                            /* MPESAChanges.*/
                            Rec."App Status" :=/*MPESAChanges.*/Rec."app status"::Rejected;
                            /*MPESAChanges.*/
                            Rec."Approved By" := UserId;
                            /*MPESAChanges.*/
                            Rec."Date Approved" := Today;
                            /*MPESAChanges.*/
                            Rec."Time Approved" := Time;
                            /*MPESAChanges.*/
                            Rec.Modify;
                        end;
                    end;

                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateControl();
    end;

    trigger OnOpenPage()
    begin
        /*
     IF "Destination Type" = "Destination Type"::FOSA THEN BEGIN
     "BOSA Account No" := '';
     CurrPage."Transaction Type".ENABLED := FALSE;
     CurrForm."BOSA Account No".ENABLED := FALSE;
     CurrForm."New Account No".ENABLED := TRUE;
     END
     ELSE BEGIN
     CurrForm."Transaction Type".ENABLED := TRUE;
     CurrForm."BOSA Account No".ENABLED := TRUE;
     CurrForm."New Account No".ENABLED := FALSE;
     "New Account No" := '';
     END;
     */
        //isVisibleBosaAcc:=TRUE;

        //isVisible:=TRUE;

        UpdateControlVisible;

    end;

    var
        MPESAChanges: Record "M-PESA Change Transactions";
        ApprovalEntries: Page "Approval Entries";
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batches,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,"HRTransport Request",HRTraining,"HREmp Requsition",MicroTrans,"Account Reactivation",Overdraft,ImprestSurrender,"MSacco Applications","MSacco PinChange","MSacco PhoneChange","MSacco TransChange",BulkSMS;
        text001: label 'Status must be Open';
        text002: label 'Status must be Pending';
        MPreceipt: Boolean;
        NewAccount: Boolean;
        Comms: Boolean;
        MPESATransactions: Record "M-PESA Transactions";
        isVisible: Boolean;
        isVisibleNewAcc: Boolean;
        isVisibleBosaAcc: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";


    procedure UpdateControl()
    begin
        if Rec.Status = Rec.Status::Open then begin
            MPreceipt := true;
            NewAccount := true;
            Comms := true;
        end;


        if Rec.Status = Rec.Status::Pending then begin
            MPreceipt := false;
            NewAccount := false;
            Comms := false;
        end;

        if Rec.Status = Rec.Status::Rejected then begin
            MPreceipt := false;
            NewAccount := false;
            Comms := false;
        end;

        if Rec.Status = Rec.Status::Approved then begin
            MPreceipt := false;
            NewAccount := false;
            Comms := false;
        end;
    end;


    procedure UpdateControlVisible()
    begin
        // IF "Destination Type" = "Destination Type"::FOSA THEN BEGIN
        //
        // isVisible:=FALSE;
        // isVisibleNewAcc:=TRUE;
        // isVisibleBosaAcc:=FALSE;
        // "BOSA Account No" := '';
        //
        // END
        // ELSE BEGIN
        // isVisible:=TRUE;
        // isVisibleNewAcc:=FALSE;
        // isVisibleBosaAcc:=TRUE;
        // "New Account No" := '';
        // END;
    end;
}

