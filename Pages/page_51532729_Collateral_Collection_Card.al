#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532729 "Collateral Collection Card"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Securities Collection Register";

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
                field("Collateral Register No."; Rec."Collateral Register No.")
                {
                    ApplicationArea = All;
                    Editable = StatsEd;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                }
                field("Collateral Type"; Rec."Collateral Type")
                {
                    ApplicationArea = All;
                }
                field(Collateral; Rec.Collateral)
                {
                    ApplicationArea = All;
                }
                field("Collateral Name"; Rec."Collateral Name")
                {
                    ApplicationArea = All;
                }
                field("Collateral Multiplier"; Rec."Collateral Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Collateral Value"; Rec."Collateral Value")
                {
                    ApplicationArea = All;
                }
                field("Collateral Limit"; Rec."Collateral Limit")
                {
                    ApplicationArea = All;
                }
                field("Inward/Outward"; Rec."Inward/Outward")
                {
                    ApplicationArea = All;
                }
                field("Last Valuation Date"; Rec."Last Valuation Date")
                {
                    ApplicationArea = All;
                }
                field("Forced Sale Value"; Rec."Forced Sale Value")
                {
                    ApplicationArea = All;
                }
                field("Collateral Perfected"; Rec."Collateral Perfected")
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                    Editable = StatsEd;
                }
                field("Next Valuation Date"; Rec."Next Valuation Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = true;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control10; Notes)
            {
            }
            systempart(Control9; MyNotes)
            {
            }
            systempart(Control8; Links)
            {
            }
        }
    }

    actions
    {
        area(creation)
        {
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

                    VarVariant := Rec;
                    if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant) then
                        CustomApprovals.OnSendDocForApproval(VarVariant);
                    //Members.GET("Member No.");
                    //SendSMS.SendSms(SourceType::"Loan Application",Members."Mobile Phone No",'Your security '+FORMAT("Collateral Value")+' '+'has been perfected'
                    //,"No.","Account No.",FALSE);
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
        }
    }

    trigger OnAfterGetRecord()
    begin
        PageEdit
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        PageEdit
    end;

    trigger OnOpenPage()
    begin
        PageEdit;
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        StatsEd: Boolean;

    local procedure PageEdit()
    begin
        StatsEd := true;
        if Rec.Status <> Rec.Status::Open then begin
            StatsEd := false;
        end;
    end;
}

