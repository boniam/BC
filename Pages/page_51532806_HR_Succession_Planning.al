#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532806 "HR Succession Planning"
{
    PageType = Card;
    PromotedActionCategories = 'Manage,Process,Report,Approvals,Employee Details,Position to Succeed Details';
    SourceTable = "HR Succession Employee";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Plan No."; Rec."Plan No.")
                {
                    ApplicationArea = All;
                }
                field("Staff No."; Rec."Staff No.")
                {
                    ApplicationArea = All;
                }
                field("Staff Names"; Rec."Staff Names")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Job ID"; Rec."Job ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Job Title"; Rec."Job Title")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Dimension 1 Code"; Rec."Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Dimension 1 Description"; Rec."Dimension 1 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Dimension 2 Code"; Rec."Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Dimension 2 Description"; Rec."Dimension 2 Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Date of Join"; Rec."Date of Join")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Mentor; Rec.Mentor)
                {
                    ApplicationArea = All;
                }
                field("Mentor Name"; Rec."Mentor Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Position to Succeed"; Rec."Position to Succeed")
                {
                    ApplicationArea = All;
                }
                field("Position Description"; Rec."Position Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Succession Date"; Rec."Succession Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Style = Unfavorable;
                    StyleExpr = true;
                }
                field("How long if not ready?"; Rec."How long if not ready?")
                {
                    ApplicationArea = All;
                    Visible = true;
                }
            }
            part(Control15; "HR Succession Gaps")
            {
                Caption = 'Requirement Gaps';
                SubPageLink = "Plan No." = field("Plan No.");
            }
            part(Control16; "HR Succession Training Needs")
            {
                Caption = 'Succession Training & Development Needs';
                SubPageLink = "Plan No." = field("Plan No.");
            }
            part(Control32; "HR Succession Job Rotation")
            {
                Caption = 'Succession Job Rotation';
                SubPageLink = "Plan No." = field("Plan No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(SendApprovalRequest)
            {
                ApplicationArea = All;
                Caption = '&Send Approval Request';
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    //TESTFIELDS;

                    if Confirm('Send this Application for Approval?', true) = false then exit;

                    //ApprovalMgt.SendEmpConfirmationApprovalRequest(Rec);
                end;
            }
            action(Approvals)
            {
                ApplicationArea = All;
                Caption = '&Approvals';
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin

                    DocumentType := Documenttype::SuccessionPlanning;
                    ApprovalEntries.SetRecordFilters(Database::"HR Succession Employee", DocumentType, Rec."Staff No.");
                    ApprovalEntries.Run;
                end;
            }
            action(CancelApprovalRequest)
            {
                ApplicationArea = All;
                Caption = '&Cancel Approval Request';
                Image = Cancel;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    //ApprovalMgt.CancelEmpConfirmationApprovalRequest(Rec,TRUE,TRUE);
                end;
            }
        }
        area(navigation)
        {
            action(Qualifications)
            {
                ApplicationArea = All;
                Caption = 'Qualifications';
                Image = QualificationOverview;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Page "HR Employee Qualification Line";
                RunPageLink = "Employee No." = field("Staff No.");
            }
            action("Employment History")
            {
                ApplicationArea = All;
                Caption = 'Employment History';
                Image = History;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Page "HR Employment History Lines";
                RunPageLink = "Employee No." = field("Staff No.");
            }
            action("<Page Employee Competence>")
            {
                ApplicationArea = All;
                Caption = 'Employee Competence';
                Image = Job;
                Promoted = true;
                PromotedCategory = Category5;
                RunObject = Page "HR Employee Competence List";
                RunPageLink = "Employee No" = field("Staff No.");
            }
            action("Job Requirements")
            {
                ApplicationArea = All;
                Caption = 'Job Requirements';
                Image = Card;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Page "HR Job Requirement Lines";
                RunPageLink = "Job ID" = field("Position to Succeed");
                RunPageMode = View;
            }
            action("Job Responsibilities")
            {
                ApplicationArea = All;
                Caption = 'Job Responsibilities';
                Image = JobResponsibility;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Page "HR Job Responsiblities Lines";
                RunPageLink = "Job ID" = field("Position to Succeed");
                RunPageMode = View;
            }
            action("Succession Requirements")
            {
                ApplicationArea = All;
                Caption = 'Succession Requirements';
                Image = SelectEntries;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Page "HR Succession Requirements";
                RunPageLink = "Job ID" = field("Position to Succeed");
                RunPageMode = View;
            }
        }
    }

    var
        HREmp: Record "HR Employees";
        EmpJobDesc: Text[50];
        HRJobs: Record "HR Jobs";
        SupervisorName: Text[60];
        smtp: Codeunit "Email Message";
        EMAIL: Codeunit Email;
        Recipients: List of [text];
        CcRecipients: List of [text];
        bccRecipients: List of [text];
        URL: Text[500];
        HRSetup: Record "HR Setup";
        EmpDept: Text[30];
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Requisition","Transport Requisition",JV,"Grant Task","Concept Note",Proposal,"Job Approval","Disciplinary Approvals",GRN,Clearence,Donation,Transfer,PayChange,Budget,GL,"Cash Purchase","Leave Reimburse",Appraisal,Inspection,Closeout,"Lab Request",ProposalProjectsAreas,"Leave Carry over","IB Transfer",EmpTransfer,LeavePlanner,HrAssetTransfer,EmpConfirmation,SuccessionPlanning;
        ApprovalEntries: Page "Approval Entries";
        HRLeaveLedgerEntries: Record "HR Leave Ledger Entries";
        EmpName: Text[70];
        ApprovalComments: Page "Approval Comments";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        UserSetup: Record "User Setup";
        varDaysApplied: Integer;
        ReturnDateLoop: Boolean;
        mSubject: Text[250];
        ApplicantsEmail: Text[30];
        "LineNo.": Integer;
        sDate: Record Date;
        Customized: Record "HR Leave Calendar";
        HREmailParameters: Record "HR E-Mail Parameters";
        HRJournalBatch: Record "HR Leave Journal Batch";
        [InDataSet]
        NotYetReady: Boolean;
}

