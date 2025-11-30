#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532255 "EFT Transfer Header"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Standing order,Slalary ,Category7_caption,Category8_caption,Approvals,Category9_caption';
    SourceTable = "EFT Transfer Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Date Entered"; Rec."Date Entered")
                {
                    ApplicationArea = All;
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Editable = DocumentTypeEdit;
                    ValuesAllowed = "Electronic Fund Transfer", RTGS;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                    Editable = TransactionTypeEdit;
                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                    Editable = AccountTypeEdit;
                    ShowMandatory = true;
                    ValuesAllowed = "Bank Account";
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                    Editable = AccountNoEdit;
                    ShowMandatory = true;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Editable = StartDateEdit;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Editable = EndDateEdit;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = RemarkEdit;
                    ShowMandatory = true;
                }
                field("Record Total"; Rec."Record Total")
                {
                    ApplicationArea = All;
                }
                field("Record Count"; Rec."Record Count")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        getControl;
                    end;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Centre"; Rec."Responsibility Centre")
                {
                    ApplicationArea = All;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                }
                field("Date Transferred"; Rec."Date Transferred")
                {
                    ApplicationArea = All;
                }
            }
            part(Control1; "EFT Transfer Lines")
            {
                Editable = EFTLineEdit;
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(creation)
        {
            group("Process EFT")
            {
                Caption = 'Process EFT';
                action("View Schedule")
                {
                    ApplicationArea = All;
                    Caption = 'View Schedule';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                }
                action("Generate External [STO's]")
                {
                    ApplicationArea = All;
                    Caption = 'Generate External [STO''s]';
                    Image = Add;
                    Promoted = true;
                    PromotedCategory = Category5;
                    Visible = GenerateStandingOrdtVisible;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Open);
                        Rec.TestField(Rec."Start Date");
                        Rec.TestField(Rec."End Date");
                        eftProcessing.getTransferStandingOrderLines(Rec);
                    end;
                }
                action("Generete EFT File")
                {
                    ApplicationArea = All;
                    Caption = 'Generete Transfer File';
                    Image = Sales;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        EFTDetails: Record "EFT Transfer Lines";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Transferred);
                        if not Confirm(EFTFileTxt) = true then exit;
                        if (Rec.Status = Rec.Status::Approved) or (Rec.Status = Rec.Status::Transferred) then begin
                            EFTDetails.Reset;
                            EFTDetails.SetRange(EFTDetails."Document No.", Rec."No.");
                            if EFTDetails.Find('-') then begin
                                repeat
                                    EFTDetails.TestField(EFTDetails."Account Type");
                                    EFTDetails.TestField(EFTDetails.Amount);
                                    EFTDetails.TestField(EFTDetails."External Account No.");
                                    EFTDetails.TestField(EFTDetails."External Account Name");
                                    EFTDetails.TestField(EFTDetails."Bank Code");
                                    //EFTDetails.TESTFIELD(EFTDetails."Branch Code");

                                    //For STIMA, replace staff No with stima
                                    GeneralSetUp.Get;

                                    if EFTDetails.Amount <> ROUND(EFTDetails.Amount, 1) then begin
                                        if EFTDetails.Amount <> ROUND(EFTDetails.Amount, 0.1) then begin
                                            EFTDetails.ExportFormat := DelChr(
                                                                     PadStr('', 14 - StrLen(EFTDetails."External Account No."), ' ') + EFTDetails."External Account No." +
                                                                     PadStr('', 5, ' ') +
                                                                     PadStr('', 6 - StrLen((EFTDetails."Bank Code")), ' ') + (EFTDetails."Bank Code") + ' ' +
                                                                     EFTDetails."External Account Name" + PadStr('', 30 - StrLen(EFTDetails."External Account Name"), ' ') +
                                                                     PadStr('', 9 - StrLen(DelChr(DelChr(Format(EFTDetails.Amount), '=', '.'), '=', ',')), ' ') +
                                                                            DelChr(DelChr(Format(EFTDetails.Amount), '=', '.'), '=', ',') +
                                                                     PadStr('', 8 - StrLen(CopyStr(GeneralSetUp.Reference, 1, 8)), ' ') + GeneralSetUp.Reference
                                                                     , '=', '"');
                                        end else begin
                                            EFTDetails.ExportFormat := DelChr(
                                                                     PadStr('', 14 - StrLen(EFTDetails."External Account No."), ' ') + EFTDetails."External Account No." +
                                                                     PadStr('', 5, ' ') +
                                                                     PadStr('', 6 - StrLen((EFTDetails."Bank Code")), ' ') + (EFTDetails."Bank Code") + ' ' +
                                                                     EFTDetails."External Account Name" + PadStr('', 30 - StrLen(EFTDetails."External Account Name"), ' ') +
                                                                     PadStr('', 8 - StrLen(DelChr(DelChr(Format(EFTDetails.Amount), '=', '.'), '=', ',')), ' ') +
                                                                            DelChr(DelChr(Format(EFTDetails.Amount), '=', '.'), '=', ',') + '0' +
                                                                     PadStr('', 8 - StrLen(CopyStr(GeneralSetUp.Reference, 1, 8)), ' ') + GeneralSetUp.Reference
                                                                     , '=', '"');
                                        end;
                                    end else begin
                                        TextGen := Format(EFTDetails."Member No.");

                                        EFTDetails.ExportFormat := DelChr(
                                                                 PadStr('', 14 - StrLen(EFTDetails."External Account No."), ' ') + EFTDetails."External Account No." +
                                                                 PadStr('', 5, ' ') +
                                                                 PadStr('', 6 - StrLen((EFTDetails."Bank Code")), ' ') + (EFTDetails."Bank Code") + ' ' +
                                                                 EFTDetails."External Account Name" + PadStr('', 30 - StrLen(EFTDetails."External Account Name"), ' ') +
                                                                 PadStr('', 7 - StrLen(DelChr(DelChr(Format(EFTDetails.Amount), '=', '.'), '=', ',')), ' ') +
                                                                        DelChr(DelChr(Format(EFTDetails.Amount), '=', '.'), '=', ',') + '00' +
                                                                 PadStr('', 8 - StrLen(CopyStr(GeneralSetUp.Reference, 1, 8)), ' ') + GeneralSetUp.Reference
                                                                 , '=', '"');
                                    end;
                                    EFTDetails.Modify;
                                until EFTDetails.Next = 0;
                            end;

                        end;

                        Commit;

                        EFTDetails.Reset;
                        EFTDetails.SetRange(EFTDetails."Document No.", Rec."No.");
                        if EFTDetails.Find('-') then
                            Xmlport.Run(39004246, true, false, EFTDetails);

                        Message(SuccessfulGeneration);
                    end;
                }
                action("Generate Salary EFT")
                {
                    ApplicationArea = All;
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin



                        if Rec.Status = Rec.Status::Transferred then
                            Error('EFT Batch already transfered. Please use another one.');


                        Rec.TestField(Rec."Transaction Type");

                        EFTHeader.Reset;
                        EFTHeader.SetRange(EFTHeader."No.", Rec."No.");
                        if EFTHeader.Find('-') then
                            Report.Run(39004273, true, true, EFTHeader)
                    end;
                }
                action("Generate Standing Order EFT")
                {
                    ApplicationArea = All;
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin

                        Rec.TestField(Rec."Transaction Type");

                        if Rec."Standing Order EFT Done" = true then
                            Error('The get standing order eft process has already been run for this batch');

                        EFTHeader.Reset;
                        EFTHeader.SetRange(EFTHeader."No.", Rec."No.");
                        if EFTHeader.Find('-') then
                            Report.Run(39004278, true, true, EFTHeader)
                    end;
                }
                action("Multiple Account Report")
                {
                    ApplicationArea = All;
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        EFTHeader.Reset;
                        EFTHeader.SetRange(EFTHeader."No.", Rec."No.");
                        if EFTHeader.Find('-') then
                            Report.Run(39004418, true, true, EFTHeader)
                    end;
                }
                action("EFT Report")
                {
                    ApplicationArea = All;
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        EFTHeader.Reset;
                        EFTHeader.SetRange(EFTHeader."No.", Rec."No.");
                        if EFTHeader.Find('-') then
                            Report.Run(39004419, true, true, EFTHeader)
                    end;
                }
                action(Post)
                {
                    ApplicationArea = All;
                    Caption = 'Post';
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;
                    Visible = TransferVisible;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Approved);
                        eftProcessing.ElectronicFundsProcessing(Rec);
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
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
                        Rec.TestField(Rec.Status, Rec.Status::Pending);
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
                    Visible = SendApprovalRequestVisible;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Open);
                        Rec.TestField(Rec."Document Type");
                        Rec.TestField(Rec."Account No.");
                        Rec.TestField(Rec.Remarks);

                        ElectronicFundsL.Reset;
                        ElectronicFundsL.SetRange(ElectronicFundsL."Document No.", Rec."No.");
                        if ElectronicFundsL.Find('-') then begin
                            repeat
                                ElectronicFundsL.TestField(ElectronicFundsL."Account No.");
                                ElectronicFundsL.TestField(ElectronicFundsL."Account Name");
                                ElectronicFundsL.TestField(ElectronicFundsL.Amount);
                                ElectronicFundsL.TestField(ElectronicFundsL."Bank Code");
                                //ElectronicFundsL.TESTFIELD(ElectronicFundsL."Branch Code");
                                ElectronicFundsL.TestField(ElectronicFundsL."Bank Name");
                            until ElectronicFundsL.Next = 0;
                        end;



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
                    Visible = CancelApprovalRequestVisible;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        Rec.TestField(Rec.Status, Rec.Status::Pending);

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
                action("Reopen Document")
                {
                    ApplicationArea = All;
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    begin
                        if Rec.Status = Rec.Status::Transferred then
                            Error('This has already been Transferred hence cannot be opened');

                        if not Confirm(ConfirmMSG) then
                            exit;
                        Rec.Status := Rec.Status::Open;
                        Rec.Modify;
                    end;
                }
                action(Approves)
                {
                    ApplicationArea = All;
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category9;

                    trigger OnAction()
                    begin
                        Rec.Status := Rec.Status::Approved;
                        Rec.Modify;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
        getControl;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Account Type" := Rec."account type"::"Bank Account";
    end;

    var
        eftProcessing: Codeunit "Sacco Transactions";
        DocumentTypeEdit: Boolean;
        TransactionTypeEdit: Boolean;
        AccountTypeEdit: Boolean;
        AccountNoEdit: Boolean;
        StartDateEdit: Boolean;
        EndDateEdit: Boolean;
        RemarkEdit: Boolean;
        EFTLineEdit: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        SendApprovalRequestVisible: Boolean;
        CancelApprovalRequestVisible: Boolean;
        GenerateStandingOrdtVisible: Boolean;
        TransferVisible: Boolean;
        SuccessfulGeneration: label 'Successfully Generated';
        GeneralSetUp: Record "General Set-Up";
        TextGen: Text[250];
        EFTHeader: Record "EFT Transfer Header";
        EFTFileTxt: label 'are you sure you want to generate EFT File ?';
        ConfirmMSG: label 'are you sure you want to set status of this document to open?';
        ElectronicFundsL: Record "EFT Transfer Lines";


    procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;


    procedure getControl()
    begin
        if Rec.Status = Rec.Status::Transferred then begin
            SendApprovalRequestVisible := false;
            CancelApprovalRequestVisible := false;
            GenerateStandingOrdtVisible := false;
            TransferVisible := false;
        end else begin
            SendApprovalRequestVisible := true;
            CancelApprovalRequestVisible := true;
            GenerateStandingOrdtVisible := false;
            TransferVisible := true;
        end;

        case Rec.Status of
            Rec.Status::Open:
                begin
                    DocumentTypeEdit := true;
                    TransactionTypeEdit := true;
                    AccountTypeEdit := true;
                    AccountNoEdit := true;
                    StartDateEdit := true;
                    EndDateEdit := true;
                    RemarkEdit := true;
                    EFTLineEdit := true;
                end;

            Rec.Status::Pending, Rec.Status::Rejected, Rec.Status::Approved:
                begin
                    DocumentTypeEdit := false;
                    TransactionTypeEdit := false;
                    AccountTypeEdit := false;
                    AccountNoEdit := false;
                    StartDateEdit := false;
                    EndDateEdit := false;
                    RemarkEdit := false;
                    EFTLineEdit := false;
                end;
        end;
    end;
}

