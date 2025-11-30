#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532009 "Agent Applications Two"
{
    PageType = Card;
    SourceTable = "Agent Applications Two";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Agent Code"; Rec."Agent Code")
                {
                    ApplicationArea = All;
                }
                field("Date Entered"; Rec."Date Entered")
                {
                    ApplicationArea = All;
                }
                field("Time Entered"; Rec."Time Entered")
                {
                    ApplicationArea = All;
                }
                field("Entered By"; Rec."Entered By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Document Serial No"; Rec."Document Serial No")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field("Internal Agent"; Rec."Internal Agent")
                {
                    ApplicationArea = All;
                    Caption = 'Branch';

                    trigger OnValidate()
                    begin
                        if (Rec."Internal Agent" = true) then begin
                            myAccount := false;
                            myFloatAccount := true;
                        end else if (Rec."Internal Agent" = false) then begin
                            myAccount := true;
                            myFloatAccount := false;
                        end;
                    end;
                }
                field(Account; Rec.Account)
                {
                    ApplicationArea = All;
                    Editable = myAccount;
                }
                field("Comm Account"; Rec."Comm Account")
                {
                    ApplicationArea = All;
                    Caption = 'Commission Account';
                }
                field("Internal Float Account"; Rec."Internal Float Account")
                {
                    ApplicationArea = All;
                    Editable = myFloatAccount;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Customer ID No"; Rec."Customer ID No")
                {
                    ApplicationArea = All;
                }
                field("Mobile No"; Rec."Mobile No")
                {
                    ApplicationArea = All;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                }
                field("Name of the Proposed Agent"; Rec."Name of the Proposed Agent")
                {
                    ApplicationArea = All;
                }
                field("Type of Business"; Rec."Type of Business")
                {
                    ApplicationArea = All;
                }
                field("Place of Business"; Rec."Place of Business")
                {
                    ApplicationArea = All;
                }
                field("Business/Work Experience"; Rec."Business/Work Experience")
                {
                    ApplicationArea = All;
                }
                field("Name of Banker"; Rec."Name of Banker")
                {
                    ApplicationArea = All;
                }
                field("PIN(KRA)"; Rec."PIN(KRA)")
                {
                    ApplicationArea = All;
                }
                field("Withdrawal Limit Code"; Rec."Withdrawal Limit Code")
                {
                    ApplicationArea = All;
                }
                field("Withdrawal Limit Amount"; Rec."Withdrawal Limit Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = All;
                }
                field("Date Approved"; Rec."Date Approved")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Time Approved"; Rec."Time Approved")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                }
                field(Default; Rec.Default)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Device ID"; Rec."Device ID")
                {
                    ApplicationArea = All;
                }
                field("Device ID Last Modified By"; Rec."Device ID Last Modified By")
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
            group(Approvals)
            {
                Caption = 'Approvals';
                action(Approval)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approval;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin

                        DocumentType := Documenttype::Agency;
                        ApprovalEntries.SetRecordFilters(Database::Loans, DocumentType, Rec."Agent Code");
                        ApprovalEntries.Run;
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
                        Text001: label 'This transaction is already pending approval';
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        //TESTFIELD("Mobile No");

                        VarVariant := Rec;
                        if CustomApprovals.CheckApprovalsWorkflowEnabled(VarVariant)
                          then
                            CustomApprovals.OnSendDocForApproval(VarVariant);
                        //ApprovalMgt.ApproveRecordApprovalRequest(RECORDID);
                        //ApprovalMgt.SendAgencyApprRequest(Rec);
                    end;
                }
                action("Cancel Approval Request")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Approval Request';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalMgt: Codeunit "Approvals Mgmt.";
                    begin
                        //ApprovalMgt.CancelAgencyAppr(Rec,TRUE,TRUE);
                        if Rec.Status <> Rec.Status::Pending then
                            Error(DocMustbePending);

                        VarVariant := Rec;
                        CustomApprovals.OnCancelDocApprovalRequest(VarVariant);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if (Rec."Internal Agent" = true) then begin
            myAccount := false;
            myFloatAccount := true;
        end else if (Rec."Internal Agent" = false) then begin
            myAccount := true;
            myFloatAccount := false;
        end;
    end;

    trigger OnOpenPage()
    begin
        if (Rec."Internal Agent" = true) then begin
            myAccount := false;
            myFloatAccount := true;
        end else if (Rec."Internal Agent" = false) then begin
            myAccount := true;
            myFloatAccount := false;
        end;
    end;

    var
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batches,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,"HRTransport Request",HRTraining,"HREmp Requsition",MicroTrans,Agency;
        DocMustbePending: label 'Application must be pending approval';
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        myFloatAccount: Boolean;
        myAccount: Boolean;
}

