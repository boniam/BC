#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532360 "Guarantor Substitution"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Guarantors Substitution";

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
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                }
                field("Loan Account No."; Rec."Loan Account No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Account Status"; Rec."Account Status")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Current Savings"; Rec."Current Savings")
                {
                    ApplicationArea = All;
                }
                field("FOSA Account"; Rec."FOSA Account")
                {
                    ApplicationArea = All;
                }
                field("Business Loan No."; Rec."Business Loan No.")
                {
                    ApplicationArea = All;
                }
                field("Business Loan Shares"; Rec."Business Loan Shares")
                {
                    ApplicationArea = All;
                }
                field("Posted By"; Rec."Posted By")
                {
                    ApplicationArea = All;
                }
                field("Captured By"; Rec."Captured By")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Centre"; Rec."Responsibility Centre")
                {
                    ApplicationArea = All;
                }
                field("Activity Code"; Rec."Activity Code")
                {
                    ApplicationArea = All;
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
            }
            part(Control1000000016; "Loan Guarantors List")
            {
                Caption = 'Loan Guarantors Substitution';
                SubPageLink = "No." = field("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(ActionGroup1000000021)
            {
                action("Update Changes")
                {
                    ApplicationArea = All;
                    Image = PostBatch;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin

                        if Rec.Status <> Rec.Status::Approved then
                            Error(DocMustbeApproved);
                        if Rec.Posted = true then
                            Error(Err);

                        Lguarant.Reset;
                        Lguarant.SetRange(Lguarant."No.", Rec."No.");
                        Lguarant.SetRange(Lguarant."Loan No", Rec."Loan No.");
                        if Lguarant.Find('-') then begin
                            repeat

                                Lguarantx.Reset;
                                Lguarantx.SetRange(Lguarantx."Loan No", Lguarant."Loan No");
                                //Lguarantx.SETRANGE(Lguarantx."Member No",Lguarant."Member No");
                                Lguarantx.SetRange(Lguarantx."Member No", Lguarant."Member No");
                                if Lguarantx.Find('-') then begin
                                    repeat
                                        Lguarantx.Substituted := Lguarant.Substituted;
                                        Lguarantx."Substituted By" := Lguarant."Substituted By";
                                        Lguarantx."Substitute Name" := Lguarant."Substitute Name";
                                        Lguarantx.Modify;
                                    until Lguarantx.Next = 0;
                                end;


                                Lguarantors.Reset;
                                Lguarantors.SetRange(Lguarantors."Loan No", Lguarant."Loan No");
                                Lguarantors.SetRange(Lguarantors."Member No", Lguarant."Member No");
                                if not Lguarantors.Find('-') then begin
                                    //MESSAGE('hahaha %1');
                                    Lguarantors.Init;
                                    Lguarantors."Loan No" := Lguarant."Loan No";
                                    Lguarantors."Staff/Payroll No." := Lguarant."Staff/Payroll No.";
                                    Lguarantors."Member No" := Lguarant."Member No";
                                    Lguarantors."Savings Account No./Member No." := Lguarant."Savings Account No.";
                                    //Lguarantors."Account No.":=Lguarant."Member No";
                                    Lguarantors.Name := Lguarant.Name;
                                    Lguarantors."Amount Guaranteed" := Lguarant."Amount Guaranteed";
                                    Lguarantors."Loan Balance" := Lguarant."Loan Balance";
                                    Lguarantors."Deposits/Shares" := Lguarant.Shares;
                                    Lguarantors."Account No." := Lguarant."Member No";
                                    Lguarantors."ID No." := Lguarant."ID No.";
                                    Lguarantors."Member Guaranteed" := Lguarant."Member Guaranteed";
                                    Lguarantors.Substitute := Lguarant.Substitute;
                                    Lguarantors.Insert;
                                end;
                            until Lguarant.Next = 0;
                        end;
                        Rec."Posted By" := UserId;
                        Rec.Posted := true;

                        Rec.Modify;
                        Message('Changes successfully updated');
                    end;
                }
                action(SendApprovalRequest)
                {
                    ApplicationArea = All;
                    Caption = 'Send A&pproval Request';
                    Enabled = not OpenApprovalEntriesExist;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin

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
                    PromotedCategory = Process;
                    PromotedIsBig = true;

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
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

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
        if (Rec.Status = Rec.Status::Pending) or (Rec.Status = Rec.Status::Approved) then
            CurrPage.Editable := false;
        SetControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        if (Rec.Status = Rec.Status::Pending) or (Rec.Status = Rec.Status::Approved) then begin
            CurrPage.Editable := false;
            LinesEdit := false;
        end;
    end;

    var
        Lguarant: Record "Loan Guarantors Sub";
        Lguarantx: Record "Loan Guarantors and Security";
        Lguarantors: Record "Loan Guarantors and Security";
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        DocMustbeOpen: label 'This application request must be open';
        DocMustbePending: label 'This application request must be Pending';
        DocMustbeApproved: label 'This document must be approved before updating';
        Err: label 'Changes have been Done';
        LinesEdit: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);

        if (Rec.Status = Rec.Status::Approved) or (Rec.Status = Rec.Status::Pending) then
            LinesEdit := false
        else
            LinesEdit := true;
    end;
}

