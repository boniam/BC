#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532046 "HR Employee Requisition Card"
{
    DeleteAllowed = false;
    InsertAllowed = true;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Functions,Requisition';
    SourceTable = "HR Employee Requisitions";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Requisition No."; Rec."Requisition No.")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Requisition Date"; Rec."Requisition Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field(Requestor; Rec.Requestor)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Job ID"; Rec."Job ID")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Job Description"; Rec."Job Description")
                {
                    ApplicationArea = All;
                    Caption = 'Job Title';
                    Importance = Promoted;
                }
                field("Job Grade"; Rec."Job Grade")
                {
                    ApplicationArea = All;
                    Enabled = false;
                }
                field("Reason For Request"; Rec."Reason For Request")
                {
                    ApplicationArea = All;
                }
                field("Employment Type"; Rec."Employment Type")
                {
                    ApplicationArea = All;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                }
                field("Vacant Positions"; Rec."Vacant Positions")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Required Positions"; Rec."Required Positions")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Requisition Type"; Rec."Requisition Type")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                    Style = Attention;
                    StyleExpr = true;
                }
                field("Completion Status"; Rec."Completion Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = Attention;
                    StyleExpr = true;
                }
            }
            group("Additional Information")
            {
                Caption = 'Additional Information';
                field("Any Additional Information"; Rec."Any Additional Information")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Reason for Request(Other)"; Rec."Reason for Request(Other)")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                    ShowMandatory = true;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1102755020; Outlook)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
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

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        //TESTFIELD("No of Posts");
                        /*TESTFIELD("Document No.");
                        TESTFIELD(Description);
                        TESTFIELD("Interest Due Date");*/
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
            }
            group(Requisition)
            {
                Caption = 'Requisition';
                action(Requirements)
                {
                    ApplicationArea = All;
                    Caption = 'Requirements';
                    Image = JobListSetup;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "HR Job Requirement Lines(RO)";
                    RunPageLink = "Job ID" = field("Job ID");
                }
                action(Responsibilities)
                {
                    ApplicationArea = All;
                    Caption = 'Responsibilities';
                    Image = JobResponsibility;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "HR Job Responsiblities Lines";
                    RunPageLink = "Job ID" = field("Job ID");
                }
                action("Advertise (Internal Staff)")
                {
                    ApplicationArea = All;
                    Caption = 'Advertise (Internal Staff)';
                    Image = Salutation;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin

                        Rec.TestField(Rec."Approval Status", Rec."approval status"::Approved);

                        if Rec."Requisition Type" = Rec."requisition type"::External then Error('Requisition Type must be "Internal" or "Both"');

                        if Confirm(Text0001, false, Rec."Job ID", Rec."Job Description") = false then exit;

                        HREmp.SetRange(HREmp.Status, HREmp.Status::Active);
                        if HREmp.Find('-') then begin
                            HREmp.TestField(HREmp."Company E-Mail");
                            //Check if smtp mail setup is done
                            smtpMailSetup.Get;

                            //GET E-MAIL PARAMETERS FOR JOB APPLICATIONS
                            HREmailParam.Reset;
                            HREmailParam.SetRange(HREmailParam."Associate With", HREmailParam."associate with"::"Vacancy Advertisements");
                            if HREmailParam.Find('-') then begin
                                HREmailParam.TestField(HREmailParam."Sender Name");
                                HREmailParam.TestField(HREmailParam."Sender Address");
                                HREmailParam.TestField(HREmailParam.Subject);
                                repeat
                                    Recipients.add(HREmp."Company E-Mail");
                                    CcRecipients.Add(HREmp."E-Mail");
                                    smtp.Create(Recipients, HREmailParam.Subject,                                         // Subject
    'Dear ' + HREmp."First Name" + ',<br><br>' +                  // Body
    Text0002 + ' ' + Rec."Job Description" +
    ' is open for application to all Internal Staff.' +
    '<br><br>Regards,<br>' + HREmailParam."Sender Name",
    true,                                                         // HTML body
    Recipients,                                       // Recipients (again, if helper requires)
    CcRecipients                                                  // Optional CC
);

                                    EMAIL.Send(smtp, Enum::"Email Scenario"::Default);
                                   
                                until HREmp.Next = 0;
                                Message('[%1] Employees have been notified about this vacancy', HREmp.Count);
                            end else begin
                                Error('No E-Mail Parameters have been setup for Internal Vacany  notifications');
                            end;
                        end;
                    end;
                }
                action("Close Requisition")
                {
                    ApplicationArea = All;
                    Enabled = CloseReq;
                    Image = Close;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        Rec.Closed := true;
                        Rec."Completion Status" := Rec."completion status"::Closed;
                        Rec.Modify;
                    end;
                }
                action("Job Interview details")
                {
                    ApplicationArea = All;
                    Caption = 'Job Interview details';
                    Enabled = false;
                    Image = ApplicationWorksheet;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "HR Job Interview";
                    RunPageLink = "Applicant No" = field("Job ID");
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
        if Rec."Approval Status" <> Rec."approval status"::Approved
          then
            CloseReq := false else
            CloseReq := true
    end;

    var
        ApprovalEntries: Page "Approval Entries";
        HREmpReq: Record "HR Employee Requisitions";
        smtp: Codeunit "Email Message";
        EMAIL: Codeunit Email;
        Recipients: List of [text];
        CcRecipients: List of [text];
        bccRecipients: List of [text];
        HRSetup: Record "HR Setup";
        CTEXTURL: Text[30];
        HREmp: Record "HR Employees";
        HREmailParam: Record "HR E-Mail Parameters";
        ContractDesc: Text[30];
        HRLookupValues: Record "HR Lookup Values";
        DimValue: Record "Dimension Value";
        objEmp: Record "HR Employees";
        Text0001: label 'Do you want to advertise Job Position [ %1  - %2 ] to Internal Staff ?';
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        smtpMailSetup: Record "Mailing Group";
        HRCodeunit: Codeunit "HR Codeunits";
        Text0002: label 'Job position ';
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        VarVariant: Variant;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        CloseReq: Boolean;

    local procedure UpdateControls()
    begin
        CurrPage.Editable := HRCodeunit.fn_UpdateControls(Format(Rec."Approval Status"));
    end;
}

