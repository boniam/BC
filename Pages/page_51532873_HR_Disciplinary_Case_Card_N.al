#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532873 "HR Disciplinary Case Card N"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Functions,Case Status,Show';
    SourceTable = "HR Disciplinary Cases NCA";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Case Number"; Rec."Case Number")
                {
                    ApplicationArea = All;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date of Complaint"; Rec."Date of Complaint")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Accused Employee"; Rec."Accused Employee")
                {
                    ApplicationArea = All;
                }
                field("Accused Employee Name"; Rec."Accused Employee Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Head of Department"; Rec."Head of Department")
                {
                    ApplicationArea = All;
                }
                field("Head of Department Name"; Rec."Head of Department Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Type Complaint"; Rec."Type Complaint")
                {
                    ApplicationArea = All;
                }
                field("Description of Complaint"; Rec."Description of Complaint")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Severity Of the Complain"; Rec."Severity Of the Complain")
                {
                    ApplicationArea = All;
                }
                field("Date of Complaint was Reported"; Rec."Date of Complaint was Reported")
                {
                    ApplicationArea = All;
                }
                field("Accussed By"; Rec."Accussed By")
                {
                    ApplicationArea = All;
                }
                field(Reporter; Rec.Reporter)
                {
                    ApplicationArea = All;
                }
                field("Reporter Name"; Rec."Reporter Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowCaption = false;
                }
                field("Non Employee Reporter"; Rec."Non Employee Reporter")
                {
                    ApplicationArea = All;
                }
                field("Witness #1"; Rec."Witness #1")
                {
                    ApplicationArea = All;
                }
                field("Witness #1 Name"; Rec."Witness #1 Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Witness #2"; Rec."Witness #2")
                {
                    ApplicationArea = All;
                }
                field("Witness #2  Name"; Rec."Witness #2  Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date To Discuss Case"; Rec."Date To Discuss Case")
                {
                    ApplicationArea = All;
                }
                field("Body Handling The Complaint"; Rec."Body Handling The Complaint")
                {
                    ApplicationArea = All;
                }
                field("Body Handling Name"; Rec."Body Handling Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Mode of Lodging the Complaint"; Rec."Mode of Lodging the Complaint")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Policy Guidlines In Effect"; Rec."Policy Guidlines In Effect")
                {
                    ApplicationArea = All;
                }
                field("Policy Description"; Rec."Policy Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Recommended Action"; Rec."Recommended Action")
                {
                    ApplicationArea = All;
                    Editable = RecommendedActionEditable;
                }
                field("Recommended Action Description"; Rec."Recommended Action Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Disciplinary Stage Status"; Rec."Disciplinary Stage Status")
                {
                    ApplicationArea = All;
                }
            }
            group("Action Information")
            {
                Caption = 'Action Information';
                field("Action Taken"; Rec."Action Taken")
                {
                    ApplicationArea = All;
                }
                field("Taken Action Description"; Rec."Taken Action Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Disciplinary Remarks"; Rec."Disciplinary Remarks")
                {
                    ApplicationArea = All;
                    Editable = true;
                    MultiLine = true;
                }
                field("n jj"; Rec.Comments)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Review Findings"; Rec."Review Findings")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Action Duration Start Date"; Rec."Action Duration Start Date")
                {
                    ApplicationArea = All;
                }
                field("Action Duration End  Date"; Rec."Action Duration End  Date")
                {
                    ApplicationArea = All;
                }
                field("Interdict Employee"; Rec."Interdict Employee")
                {
                    ApplicationArea = All;
                }
            }
            group("Appeal Information")
            {
                Caption = 'Appeal Information';
                field(Appealed; Rec.Appealed)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Appeal Finding"; Rec."Appeal Finding")
                {
                    ApplicationArea = All;
                }
                field("Appeal Date"; Rec."Appeal Date")
                {
                    ApplicationArea = All;
                }
                field("Appeal Decision"; Rec."Appeal Decision")
                {
                    ApplicationArea = All;
                }
            }
            group("Court Information")
            {
                Caption = 'Court Information';
                field("Court Decision"; Rec."Court Decision")
                {
                    ApplicationArea = All;
                }
                field("Court Decision Date"; Rec."Court Decision Date")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            part(Control1102755038; "HR Disciplinary Cases Factbox")
            {
                Caption = 'HR Disciplinary Cases Factbox';
                SubPageLink = "Case Number" = field("Case Number");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Case Status")
            {
                action("Under Investigation")
                {
                    ApplicationArea = All;
                    Caption = 'Under Investigation';
                    Image = OpenWorksheet;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Disciplinary Stage Status", Rec."disciplinary stage status"::Reported);
                        Rec.TestField(Rec."Accused Employee");
                        Rec.TestField(Rec."Description of Complaint");
                        Rec.TestField(Rec."Date of Complaint was Reported");
                        Rec.TestField(Rec."Date To Discuss Case");
                        Rec.TestField(Rec."Witness #1");

                        if Confirm('Are you sure you want to mark this case as "Under Investigation"?') then begin
                            Rec."Disciplinary Stage Status" := Rec."disciplinary stage status"::"Under Investigation";
                            Rec.Modify;
                            Message('Case Number %1 has been marked as under "Investigation"', Rec."Case Number");
                        end;
                    end;
                }
                action("In Progress")
                {
                    ApplicationArea = All;
                    Caption = 'In Progress';
                    Image = CarryOutActionMessage;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin

                        Rec.TestField(Rec."Disciplinary Stage Status", Rec."disciplinary stage status"::"Under Investigation");



                        if Confirm('Are you sure you want to mark this case as "In Progress"?') then begin
                            Rec."Disciplinary Stage Status" := Rec."disciplinary stage status"::"In progress";
                            Rec.Modify;
                            Message('Case Number %1 has been marked as "In Progress"', Rec."Case Number");
                        end;
                    end;
                }
                action(Close)
                {
                    ApplicationArea = All;
                    Caption = ' Close';
                    Image = Closed;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Recommended Action");
                        Rec.TestField(Rec.Comments);
                        if (Rec."Disciplinary Stage Status" <> Rec."disciplinary stage status"::"In progress") and (Rec."Disciplinary Stage Status" <> Rec."disciplinary stage status"::"Under review") then
                            Error('You can only close a case that is in progress or under review');

                        if Confirm('Are you sure you want to mark this case as "Closed"?') then begin
                            Rec."Disciplinary Stage Status" := Rec."disciplinary stage status"::Closed;
                            Rec.Modify;
                            Message('Case Number %1 has been marked as "Closed"', Rec."Case Number");
                        end;
                    end;
                }
                action(Print)
                {
                    ApplicationArea = All;
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        DiscCase.Reset;
                        DiscCase.SetRange(DiscCase."Case Number", Rec."Case Number");
                        if DiscCase.Find('-') then
                            Report.Run(Report::"HR Disciplinary Cases", true, true, DiscCase);
                    end;
                }
                action(Appeal)
                {
                    ApplicationArea = All;
                    Caption = ' Appeal';
                    Image = ReopenCancelled;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin

                        Rec.TestField(Rec.Status, Rec.Status::Approved);

                        if Rec.Appealed = true then begin
                            Error('A case can only be Appealed once');
                        end;

                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"Under Investigation" then exit;
                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"In progress" then exit;
                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"Under review" then exit;


                        if Confirm('Are you sure you want to mark this case as "Under Review?"') then begin
                            Rec."Disciplinary Stage Status" := Rec."disciplinary stage status"::"Under review";
                            Rec.Appealed := true;
                            Rec.Modify;
                            Message('Case Number %1 has been marked as "Under Review"', Rec."Case Number");
                        end;
                    end;
                }
                action("Withdraw Case")
                {
                    ApplicationArea = All;
                    Image = Delete;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec."Disciplinary Stage Status" := Rec."disciplinary stage status"::Withdrawn;
                        Rec.Modify
                    end;
                }
                action("Sent Case to Court")
                {
                    ApplicationArea = All;
                    Caption = 'Sent Case to Court';
                    Image = changestatus;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Disciplinary Stage Status", Rec."disciplinary stage status"::Closed);

                        if Rec.Appealed <> true then begin
                            Error('A case can only be sent to  court after one appeal');
                        end;

                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"Under Investigation" then exit;
                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"In progress" then exit;
                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"Under review" then exit;
                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"court case" then exit;
                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"closed by court" then exit;



                        if Confirm('Are you sure you want to sent this case to court?"') then begin
                            Rec."Disciplinary Stage Status" := Rec."disciplinary stage status"::"court case";
                            Rec.Modify;
                            Message('Case Number %1 has been marked as closed by court', Rec."Case Number");
                        end;
                    end;
                }
                action("Court Close")
                {
                    ApplicationArea = All;
                    Caption = 'Court Close';
                    Image = Completed;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Disciplinary Stage Status", Rec."disciplinary stage status"::"court case");

                        if Rec.Appealed <> true then begin
                            Error(Text00002);
                        end;
                        if Rec."Court Decision" = '' then
                            Error(Text00001);
                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"Under Investigation" then exit;
                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"In progress" then exit;
                        if Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"Under review" then exit;


                        if Confirm(Text00003) then begin
                            Rec."Disciplinary Stage Status" := Rec."disciplinary stage status"::"closed by court";
                            Rec.Modify;
                            Message('Case Number %1 has been marked as closed by court', Rec."Case Number");
                        end;
                    end;
                }
                action("Post to Payroll")
                {
                    ApplicationArea = All;
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin

                        /* //MESSAGE('yes');
                    IF Status=Status::Approved THEN BEGIN
                      IF ("Disciplinary Stage Status"="Disciplinary Stage Status"::Closed)
                        OR ("Disciplinary Stage Status"="Disciplinary Stage Status"::"closed by court") THEN
                        BEGIN
                          salCard.RESET;
                          salCard.SETRANGE(salCard."Employee Code", "Accused Employee");
                          IF salCard.FIND('-') THEN BEGIN
                            salCard."Suspend Pay":=TRUE;
                            salCard."Suspension Date":=TODAY;
                            salCard."Suspension Reasons":="Type Complaint";
                            salCard.MODIFY;
                            END;
                        END;
                    END;
                    */

                        if Rec."Interdict Employee" = true then
                            Question := 'Are you sure you want to post this to payroll?';
                        Answer := Dialog.Confirm(Question, false);
                        if Answer = true then begin
                            salCard.Reset;
                            salCard.SetRange(salCard."Employee Code", Rec."Accused Employee");
                            if salCard.Find('-') then begin
                                salCard."Basic Pay" := salCard."Basic Pay" / 2;
                                //ERROR(FORMAT(salCard."Basic Pay"));
                                salCard.Modify

                            end
                        end

                    end;
                }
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
        }
    }

    trigger OnInit()
    begin
        RecommendedActionEditable := true;
        ActionTakenEditable := true;
        DisciplinaryRemarksEditable := true;
    end;

    trigger OnOpenPage()
    begin
        UpdateControls;
    end;

    var
        "Document Type": Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Store Requisition","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval","Induction Approval","Leave Journal","Medical Claims","Activity Approval","Disciplinary Approvals";
        RecommendedActionEditable: Boolean;
        ActionTakenEditable: Boolean;
        DisciplinaryRemarksEditable: Boolean;
        DiscCase: Record "HR Disciplinary Cases NCA";
        Text00001: label 'Please specify the decision of the court before case  closure';
        Text00002: label 'A case can only be closed by court if its not in court';
        Text00003: label 'Are you sure you want to mark this case as closed by Court?';
        salCard: Record "PR Salary Card";
        HREmp: Record "HR Employees";
        Answer: Boolean;
        Question: Text[250];
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        CustomApprovals: Codeunit "Custom Approvals Codeunit";
        VarVariant: Variant;


    procedure UpdateControls()
    begin
        /*
        IF DiscCase.Status=DiscCase.Status::New THEN
        BEGIN
          RecommendedActionEditable:=FALSE;
          ActionTakenEditable:=FALSE;
          DisciplinaryRemarksEditable:=FALSE;
        END;
        
        IF DiscCase.Status=DiscCase.Status::Approved  THEN
        BEGIN
          CurrPage.EDITABLE:=FALSE;
        END;
        
        IF DiscCase.Status=DiscCase.Status::"Pending Approval"  THEN
        BEGIN
          CurrPage.EDITABLE:=FALSE;
        END;
        */

    end;
}

