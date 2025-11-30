#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532075 "HR Leave Reimbursment Card"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Functions,Comments';
    SourceTable = "HR Leave Reimbursement";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Application Code"; Rec."Application Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Leave Application No"; Rec."Leave Application No")
                {
                    ApplicationArea = All;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Leave Type"; Rec."Leave Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Days Applied"; Rec."Days Applied")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Return Date"; Rec."Return Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                label("Employee Details")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Details';
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                    Caption = 'Employee No.';
                    Editable = false;
                    Enabled = false;
                    Importance = Promoted;
                }
                field(Names; Rec.Names)
                {
                    ApplicationArea = All;
                    Caption = 'Applicant Name';
                    Editable = false;
                    Enabled = false;
                    Importance = Promoted;
                }
                field("Job Tittle"; Rec."Job Tittle")
                {
                    ApplicationArea = All;
                    Caption = 'Job Title';
                    Editable = false;
                    Enabled = false;
                    Importance = Promoted;
                }
                field("Days to Reimburse"; Rec."Days to Reimburse")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = StrongAccent;
                    StyleExpr = true;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Send Approval Request")
                {
                    ApplicationArea = All;
                    Caption = '&Send Approval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        TESTFIELDS;

                        if Confirm('Send this Leave Reimbursement for Approval?', true) = false then exit;

                        Rec.Selected := true;
                        Rec."User ID" := UserId;

                        //ApprovalMgt.SendLeaveReimbApprovalReq(Rec);
                    end;
                }
                action("&Approvals")
                {
                    ApplicationArea = All;
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Jobs,"Employee Req",Employees,Promotion,Confirmation,"Employee Transfer","Asset Transfer","Transport Req",Overtime,"Training App","Leave App","Leave Reimb";
                        ApprovalEntries: Page "Approval Entries";
                    begin

                        DocumentType := Documenttype::"Leave Reimb";
                        ApprovalEntries.SetRecordFilters(Database::"HR Leave Reimbursement", DocumentType, Rec."Application Code");
                        ApprovalEntries.Run;
                    end;
                }
                action("&Cancel Approval Request")
                {
                    ApplicationArea = All;
                    Caption = '&Cancel Approval Request';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        if Confirm('Cancel Leave Reimbursement Approval Request?', true) = false then exit;

                        //ApprovalMgt.CancelLeaveReimbAppRequest(Rec,TRUE,TRUE);
                    end;
                }
            }
        }
    }

    var
        Text19010232: label 'Leave Statistics';
        Text1: label 'Reliver Details';
        EmpName: Text;


    procedure TESTFIELDS()
    begin
        Rec.TestField(Rec."Responsibility Center");
        Rec.TestField(Rec."Days Applied");
        Rec.TestField(Rec."Days to Reimburse");
    end;
}

