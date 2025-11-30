#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532714 "Collateral Register Card"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Securities Register";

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
                field("FSV Multiplier %"; Rec."FSV Multiplier %")
                {
                    ApplicationArea = All;
                }
                field("Collateral Multiplier"; Rec."Collateral Multiplier")
                {
                    ApplicationArea = All;
                }
                field("Inward/Outward"; Rec."Inward/Outward")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Collateral Value"; Rec."Collateral Value")
                {
                    ApplicationArea = All;
                    Caption = 'Market Value';
                }
                field("Forced Sale Value"; Rec."Forced Sale Value")
                {
                    ApplicationArea = All;
                }
                field("Collateral Limit"; Rec."Collateral Limit")
                {
                    ApplicationArea = All;
                }
                field("Last Valuation Date"; Rec."Last Valuation Date")
                {
                    ApplicationArea = All;
                }
                field("Valuer Name"; Rec."Valuer Name")
                {
                    ApplicationArea = All;
                }
                field("Land Title Deed No"; Rec."Land Title Deed No")
                {
                    ApplicationArea = All;
                }
                field(Acreage; Rec.Acreage)
                {
                    ApplicationArea = All;
                }
                field(Location; Rec.Location)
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

                    Rec.TestField(Rec."Last Valuation Date");
                    Rec.TestField(Rec."Account No.");
                    Rec.TestField(Rec.Collateral);
                    Rec.TestField(Rec."Collateral Limit");
                    Rec.TestField(Rec."Collateral Multiplier");
                    //TESTFIELD("Collateral Perfected");
                    Rec.TestField(Rec."Collateral Type");
                    Rec.TestField(Rec."Collateral Value");
                    Rec.TestField(Rec."Forced Sale Value");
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
            action("Re-Open")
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

    trigger OnAfterGetRecord()
    begin
        UpdateControls;
    end;

    trigger OnOpenPage()
    begin
        UpdateControls;
    end;

    var
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        PageEditable: Boolean;
        UserSet: Record "User Setup";


    procedure UpdateControls()
    begin
        if Rec.Status <> Rec.Status::Open then begin
            PageEditable := false;
        end else
            PageEditable := true;

    end;
}

