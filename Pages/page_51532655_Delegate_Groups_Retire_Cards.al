#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532655 "Delegate Groups Retire Cards"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Delegate Group Mem Retirements";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = PageEditable;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field("Delegate Group"; Rec."Delegate Group")
                {
                    ApplicationArea = All;
                }
                field("Delegate Group Description"; Rec."Delegate Group Description")
                {
                    ApplicationArea = All;
                }
                field("Electoral Zone"; Rec."Electoral Zone")
                {
                    ApplicationArea = All;
                }
                field("Electoral Zone Name"; Rec."Electoral Zone Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                }
                field("County Name"; Rec."County Name")
                {
                    ApplicationArea = All;
                }
                field("Sub-County"; Rec."Sub-County")
                {
                    ApplicationArea = All;
                }
                field("Sub-County Name"; Rec."Sub-County Name")
                {
                    ApplicationArea = All;
                }
                field("Reason for retirement"; Rec."Reason for retirement")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                }
                field("Delegates Retired"; Rec."Delegates Retired")
                {
                    ApplicationArea = All;
                }
            }
            part(Control11; "Delegate Retire Memberss")
            {
                Editable = pageEditable;
                SubPageLink = Code = field("Delegate Group");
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
                        Rec.TestField(Rec."Reason for retirement");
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
                        Rec.TestField(Rec.Effected, false);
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
                action("Retire Delegates")
                {
                    ApplicationArea = All;
                    Image = DeleteExpiredComponents;
                    Promoted = true;
                    PromotedCategory = Category8;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        //TESTFIELD(Effected,FALSE);
                        Rec.TestField(Rec.Status, Rec.Status::Approved);
                        if not Confirm('Are you sure you want to retire the selected delegates?') then
                            exit;
                        DelegateMembersRetirementss.Reset;
                        DelegateMembersRetirementss.SetRange(DelegateMembersRetirementss.Code, Rec."Delegate Group");
                        DelegateMembersRetirementss.SetRange(Retired, true);
                        if DelegateMembersRetirementss.Find('-') then begin
                            repeat
                                DelegateMemberss.Reset;
                                DelegateMemberss.SetRange(DelegateMemberss."Delegate MNO.", DelegateMembersRetirementss."Delegate MNO.");
                                if DelegateMemberss.Find('-') then begin
                                    repeat
                                        DelegateMemberss."Retire Date" := Today;
                                        DelegateMemberss."Reason for retirement" := Rec."Reason for retirement";
                                        DelegateMemberss.Retired := true;
                                        DelegateMemberss."Retired By" := UserId;
                                        DelegateMemberss.Modify;
                                    until DelegateMemberss.Next = 0;
                                end;// ELSE
                            until DelegateMembersRetirementss.Next = 0;
                        end;


                        DelegateMembersRetirement.Reset;
                        DelegateMembersRetirement.SetRange(DelegateMembersRetirement.Code, Rec."Delegate Group");
                        DelegateMembersRetirement.SetRange(Retired, false);
                        if DelegateMembersRetirement.Find('-') then begin
                            repeat
                                DelegateMember.Reset;
                                DelegateMember.SetRange(DelegateMember."Delegate MNO.", DelegateMembersRetirement."Delegate MNO.");
                                if not DelegateMember.Find('-') then begin
                                    repeat
                                        DelegateMember.Init;
                                        DelegateMember.Code := Rec."Delegate Group";
                                        DelegateMember."Delegate Name" := DelegateMembersRetirement."Delegate Name";
                                        DelegateMember."Delegate MNO." := DelegateMembersRetirement."Delegate MNO.";
                                        DelegateMember."Job Tittle" := DelegateMembersRetirement."Job Tittle";
                                        DelegateMember.Position := DelegateMembersRetirement.Position;
                                        DelegateMember."Service Period" := DelegateMembersRetirement."Service Period";
                                        DelegateMember.Status := DelegateMembersRetirement.Status;
                                        DelegateMember.Insert;
                                    until DelegateMember.Next = 0;
                                end;
                            until DelegateMembersRetirement.Next = 0;
                        end;

                        Rec.Effected := true;
                        Rec.Modify;
                        Message('Delegates Retired');
                    end;
                }
                action("Add New")
                {
                    ApplicationArea = All;
                    Image = AddContacts;
                    Promoted = true;
                    PromotedCategory = Category8;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        //TESTFIELD(Effected,FALSE);
                        Rec.TestField(Rec.Status, Rec.Status::Approved);
                        if not Confirm('Are you sure you want to add the selected delegates?') then
                            exit;
                        // DelegateMembersRetirementss.RESET;
                        // DelegateMembersRetirementss.SETRANGE(DelegateMembersRetirementss.Code,"Delegate Group");
                        // DelegateMembersRetirementss.SETRANGE(Retired,TRUE);
                        // IF DelegateMembersRetirementss.FIND('-') THEN
                        //  BEGIN
                        //    REPEAT
                        //        DelegateMemberss.RESET;
                        //        DelegateMemberss.SETRANGE(DelegateMemberss."Delegate MNO.",DelegateMembersRetirementss."Delegate MNO.");
                        //        IF DelegateMemberss.FIND('-') THEN
                        //          BEGIN
                        //            REPEAT
                        //            DelegateMemberss."Retire Date":=TODAY;
                        //            DelegateMemberss."Reason for retirement":="Reason for retirement";
                        //            DelegateMemberss.Retired:=TRUE;
                        //            DelegateMemberss."Retired By":=USERID;
                        //            DelegateMemberss.MODIFY;
                        //            UNTIL DelegateMemberss.NEXT=0;
                        //            END;// ELSE
                        //      UNTIL DelegateMembersRetirementss.NEXT=0;
                        //    END;


                        DelegateMembersRetirement.Reset;
                        DelegateMembersRetirement.SetRange(DelegateMembersRetirement.Code, Rec."Delegate Group");
                        DelegateMembersRetirement.SetRange(Retired, false);
                        if DelegateMembersRetirement.Find('-') then begin
                            repeat
                                DelegateMember.Reset;
                                DelegateMember.SetRange(DelegateMember."Delegate MNO.", DelegateMembersRetirement."Delegate MNO.");
                                if not DelegateMember.Find('-') then begin
                                    repeat
                                        DelegateMembers.Init;
                                        DelegateMembers.Code := Rec."Delegate Group";
                                        DelegateMembers."Delegate Name" := DelegateMembersRetirement."Delegate Name";
                                        DelegateMembers."Delegate MNO." := DelegateMembersRetirement."Delegate MNO.";
                                        DelegateMembers."Job Tittle" := DelegateMembersRetirement."Job Tittle";
                                        DelegateMembers.Position := DelegateMembersRetirement.Position;
                                        DelegateMembers."Service Period" := DelegateMembersRetirement."Service Period";
                                        DelegateMembers.Status := DelegateMembersRetirement.Status;
                                        DelegateMembers.Insert;
                                    until DelegateMember.Next = 0;
                                end;
                            until DelegateMembersRetirement.Next = 0;
                        end;

                        Rec.Effected := true;
                        Rec.Modify;
                        Message('Delegates Added');
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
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
        DelegateMembersRetirementss: Record "Delegate Members Retirementss";
        DelegateMemberss: Record "Delegate Memberss";
        DelegateMembersRetirement: Record "Delegate Members Retirementss";
        DelegateMember: Record "Delegate Memberss";
        DelegateMembers: Record "Delegate Memberss";


    procedure LinesExists(): Boolean
    var
        PayLines: Record "Delegate Members Retirementss";
    begin
        HasLines := false;
        PayLines.Reset;
        PayLines.SetRange(PayLines.Code, Rec."Delegate Group");
        if PayLines.Find('-') then begin
            HasLines := true;
            exit(HasLines);
        end;
        Rec.TestField(Rec."Reason for retirement");
    end;


    procedure UpdateControls()
    begin
        if Rec.Status <> Rec.Status::Open then
            PageEditable := false else
            PageEditable := true;
    end;
}

