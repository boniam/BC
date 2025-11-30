#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532354 "Loan Rescheduling"
{
    CardPageID = "Loan Rescheduling List";
    PageType = Card;
    SourceTable = "Loan Rescheduling";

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
                    Editable = false;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("Member Name"; Rec."Member Name")
                {
                    ApplicationArea = All;
                }
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Balance"; Rec."Outstanding Balance")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Interest"; Rec."Outstanding Interest")
                {
                    ApplicationArea = All;
                }
                field(Rescheduled; Rec.Rescheduled)
                {
                    ApplicationArea = All;
                }
                field("Remaining Installments"; Rec."Remaining Installments")
                {
                    ApplicationArea = All;
                }
                field("New Installments"; Rec."New Installments")
                {
                    ApplicationArea = All;
                }
                field("Interest Rate"; Rec."Interest Rate")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Old Amortised"; Rec."Old Amortised")
                {
                    ApplicationArea = All;
                }
                field("Rescheduling Date"; Rec."Rescheduling Date")
                {
                    ApplicationArea = All;
                }
                field("New Amortised"; Rec."New Amortised")
                {
                    ApplicationArea = All;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                }
                field("Original Installments"; Rec."Original Installments")
                {
                    ApplicationArea = All;
                }
                field("Maximun Installments"; Rec."Maximun Installments")
                {
                    ApplicationArea = All;
                    Caption = 'Maximum Installments';
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field("Recovery Mode"; Rec."Recovery Mode")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Reschedule)
            {
                ApplicationArea = All;
                Image = UpdateUnitCost;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Rec.Rescheduled, false);
                    if Rec.Status <> Rec.Status::Approved then
                        Error(Txt0000);

                    PeriodicActivities.LoanReschedule(Rec);
                    Rec.Rescheduled := true;
                    Rec.Modify;

                    //Run the Generated Schedule
                    LoanSch.Reset;
                    LoanSch.SetRange(LoanSch."Loan No.", Rec."Loan No.");
                    if LoanSch.Find('-') then
                        Report.Run(51532297, false, false, LoanSch);
                    Message('Loan Rescheduled');
                end;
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
                action("Loan Payment Method")
                {
                    ApplicationArea = All;
                    Image = Payment;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Payment Methods Application";
                    RunPageLink = "Loan No." = field("Loan No.");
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
            action("Repayment schedule")
            {
                ApplicationArea = All;
                Image = PaymentForecast;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //Run the Generated Schedule
                    LoanSch.Reset;
                    LoanSch.SetRange(LoanSch."Loan No.", Rec."Loan No.");
                    if LoanSch.Find('-') then
                        Report.Run(51532297, true, true, LoanSch);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if (Rec.Status = Rec.Status::Pending) or (Rec.Status = Rec.Status::Approved) then
            CurrPage.Editable := false;
    end;

    trigger OnAfterGetRecord()
    begin
        if (Rec.Status = Rec.Status::Pending) or (Rec.Status = Rec.Status::Approved) then
            CurrPage.Editable := false;
        SetControlAppearance;
        UpdateControls;
    end;

    trigger OnOpenPage()
    begin
        if (Rec.Status = Rec.Status::Pending) or (Rec.Status = Rec.Status::Approved) then
            CurrPage.Editable := false;
        UpdateControls;
    end;

    var
        Txt0000: label 'Status must be approved before rescheduling';
        PeriodicActivities: Codeunit "Periodic Activities";
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        DocMustbeOpen: label 'This application request must be open';
        DocMustbePending: label 'This application request must be Pending';
        LoanSch: Record Loans;
        PageEditable: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
    begin

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;


    procedure UpdateControls()
    begin
        if Rec.Status <> Rec.Status::Open then begin
            PageEditable := false;
        end else
            PageEditable := true;

    end;
}

