#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532867 "HR Employee Separation"
{
    SourceTable = "HR Employee Separation";

    layout
    {
        area(content)
        {
            field("Separation No."; Rec."Separation No.")
            {
                ApplicationArea = All;
            }
            field("Employee No."; Rec."Employee No.")
            {
                ApplicationArea = All;
            }
            field("Employee Name"; Rec."Employee Name")
            {
                ApplicationArea = All;
            }
            field(Department; Rec.Department)
            {
                ApplicationArea = All;
            }
            field("Job Title"; Rec."Job Title")
            {
                ApplicationArea = All;
            }
            field("Nature of Separation"; Rec."Nature of Separation")
            {
                ApplicationArea = All;
            }
            field("Reason for Separation"; Rec."Reason for Separation")
            {
                ApplicationArea = All;
                MultiLine = true;
            }
            field("Separation Date"; Rec."Separation Date")
            {
                ApplicationArea = All;
            }
            field("Responsibility Center"; Rec."Responsibility Center")
            {
                ApplicationArea = All;
            }
            field("Reason for Retirement"; Rec."Reason for Retirement")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(Illness; Rec.Illness)
            {
                ApplicationArea = All;
            }
            field(Justification; Rec.Justification)
            {
                ApplicationArea = All;
                MultiLine = true;
            }
            field(Status; Rec.Status)
            {
                ApplicationArea = All;
            }
            field("End of contract Date"; Rec."End of contract Date")
            {
                ApplicationArea = All;
            }
        }
        area(factboxes)
        {
            systempart(Control17; Outlook)
            {
            }
            systempart(Control16; Notes)
            {
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Approvals)
            {
                ApplicationArea = All;
                Caption = 'Approvals';
                Image = Approvals;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher",PettyCash,Imprest,Requisition,ImpSurrender,Interbank,Receipt,StaffClaim,"Staff Adv",AdvSurrender,"Bank Slip",Grant,"Grant Surrender","Employee Requisition","Leave Application","Training Requisition","Transport Requisition",JV,"Grant Task","Concept Note",Proposal,"Job Approval","Disciplinary Approvals",GRN,Clearence,Donation,Transfer,PayChange,Budget,GL,"Cash Purchase","Leave Reimburse",Appraisal,Inspection,Closeout,"Lab Request",ProposalProjectsAreas,"Leave Carry over","IB Transfer",EmpTransfer,LeavePlanner,HrAssetTransfer,Contract,Project,MR,Inves,PB,Prom,Ind,Conf,BSC,OT,Jobsucc,SuccDetails,Disc,Separation;
                    ApprovalEntries: Page "Approval Entries";
                begin
                    DocumentType := Documenttype::Separation;
                    ApprovalEntries.SetRecordFilters(Database::"HR Employee Separation", DocumentType, Rec."Separation No.");
                    ApprovalEntries.Run;
                end;
            }
            action("Send Approval Request")
            {
                ApplicationArea = All;
                Caption = 'Send Approval Request';
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    /*TESTFIELD("No of Posts");
                    TESTFIELD("Responsibility Center");
                    
                    CALCFIELDS("No. of Requirements");
                    IF "No. of Requirements" = 0 THEN  ERROR('Please Specify the Job Requirements');
                     CALCFIELDS("No. of Responsibilities");
                    
                    IF "No. of Responsibilities" = 0 THEN ERROR('Please Specify the Job Responsibilities');
                      */
                    if Confirm('Send this Document for Approval?', true) = false then exit;
                    //   AppMgmt.SendQualifiedAplicantApprovalReq(Rec);

                end;
            }
            action("Cancel Approval Request")
            {
                ApplicationArea = All;
                Caption = 'Cancel Approval Request';
                Image = CancelAllLines;
                Promoted = true;
                PromotedCategory = Category4;

                trigger OnAction()
                begin
                    if Confirm('Cancel Approval Request?', true) = false then exit;
                    //AppMgmt.CancelEmpChangeDetailsRequest(Rec,TRUE,TRUE);
                end;
            }
        }
    }

    var
        HREmployees: Record "HR Employees";
}

