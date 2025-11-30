#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532767 "HR Disciplinary Case Card Clsd"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Functions,Case Status,Show';
    SourceTable = "HR Disciplinary Cases NCA";
    SourceTableView = where("Disciplinary Stage Status" = filter(Closed));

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
                    ShowCaption = true;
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
                field("Disciplinary Stage Status"; Rec."Disciplinary Stage Status")
                {
                    ApplicationArea = All;
                }
                field(Appealed; Rec.Appealed)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            group("Action Information")
            {
                Caption = 'Action Information';
                field("Action Taken"; Rec."Action Taken")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Taken Action Description"; Rec."Taken Action Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Disciplinary Remarks"; Rec."Disciplinary Remarks")
                {
                    ApplicationArea = All;
                    Editable = true;
                    MultiLine = true;
                }
                field("Investigation Findings"; Rec.Comments)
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
                action(Appeal)
                {
                    ApplicationArea = All;
                    Caption = ' Appeal';
                    Image = ReopenCancelled;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    Visible = true;

                    trigger OnAction()
                    begin

                        if Rec.Appealed = true then begin
                            Error('A case can only be Appealed once');
                        end;

                        if Confirm('Are you sure you want to mark this case as "Under Review?"') then begin
                            Rec."Disciplinary Stage Status" := Rec."disciplinary stage status"::"Under review";
                            Rec.Appealed := true;
                            Rec.Modify;
                            Message('Case Number %1 has been marked as "Under Review"', Rec."Case Number");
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
                action("Post to Payroll")
                {
                    ApplicationArea = All;
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        //MESSAGE('yes');
                        //IF Status=Status::Approved THEN BEGIN
                        if (Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::Closed)
                          or (Rec."Disciplinary Stage Status" = Rec."disciplinary stage status"::"closed by court") then begin
                            salCard.Reset;
                            salCard.SetRange(salCard."Employee Code", Rec."Accused Employee");
                            if salCard.Find('-') then begin
                                salCard."Suspend Pay" := true;
                                salCard."Suspension Date" := Today;
                                salCard."Suspension Reasons" := Rec."Type Complaint";
                                salCard.Modify;
                                Message('Successful')
                            end;
                        end;
                        //END;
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
        salCard: Record "PR Salary Card";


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

