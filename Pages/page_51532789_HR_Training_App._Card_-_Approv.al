#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532789 "HR Training App. Card - Approv"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Functions,Show';
    SourceTable = "HR Training App Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Application No"; Rec."Application No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Course Title"; Rec."Course Title")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowMandatory = true;
                }
                field("Bonded Training?"; Rec."Bonded Training?")
                {
                    ApplicationArea = All;
                }
                field("Course Description"; Rec."Course Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("No. of Participants"; Rec."No. of Participants")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Actual Start Date"; Rec."Actual Start Date")
                {
                    ApplicationArea = All;
                }
                field("Actual Duration"; Rec."Actual Duration")
                {
                    ApplicationArea = All;
                }
                field("Actual End Date"; Rec."Actual End Date")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ShowMandatory = true;
                }
                field("Training Status"; Rec."Training Status")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control3; "HR Training Application Lines")
            {
                SubPageLink = "Application No." = field("Application No");
            }
        }
        area(factboxes)
        {
            systempart(Control14; Outlook)
            {
            }
            systempart(Control15; Notes)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Show")
            {
                Caption = '&Show';
                action("&Approvals")
                {
                    ApplicationArea = All;
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    var
                        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order",Jobs,"Employee Req",Employees,Promotion,Confirmation,"Employee Transfer","Asset Transfer","Transport Req",Overtime,"Training App","Leave App";
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        DocumentType := Documenttype::"Training App";
                        ApprovalEntries.SetRecordFilters(Database::"HR Training App Header", DocumentType, Rec."Application No");
                        ApprovalEntries.Run;
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Close / Re-Open")
                {
                    ApplicationArea = All;
                    Caption = 'Close / Re-Open';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        if Rec."Training Status" = Rec."training status"::Ongoing then begin
                            if not Confirm('Close Training?', false) then exit;
                            Rec."Training Status" := Rec."training status"::Closed;
                            Rec.TestField(Rec."Actual Duration");
                            Rec.TestField(Rec."Actual End Date");
                            Rec.Modify;
                            exit;
                        end;

                        if Rec."Training Status" = Rec."training status"::Closed then begin
                            if not Confirm('Re-Open Training?', false) then exit;
                            Rec.TestField(Rec."Actual Start Date");
                            Rec."Training Status" := Rec."training status"::Ongoing;
                            Rec.Modify;
                            exit;
                        end;
                    end;
                }
                action("Mark as Ongoing")
                {
                    ApplicationArea = All;
                    Caption = 'Mark as Ongoing';
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        //IF "Training Status" = "Training Status"::" "  THEN
                        //BEGIN
                        if not Confirm('Mark training as ongoing ?', false) then exit;
                        Rec."Training Status" := Rec."training status"::Ongoing;
                        Rec.TestField(Rec."Actual Start Date");
                        Rec.Modify;
                        //END;
                    end;
                }
                action("Notify Participants")
                {
                    ApplicationArea = All;
                    Image = SendMail;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin

                        HRTrainingAppLines.Reset;
                        HRTrainingAppLines.SetRange(HRTrainingAppLines."Application No.", Rec."Application No");
                        if HRTrainingAppLines.Find('-') then begin
                            repeat
                                if Rec.Status = Rec.Status::New then
                                    Error('You Cannot notify a participant when the application is not approved');
                                Recipients.add(HRTrainingAppLines."Participant Email");
                                // CcRecipients.Add(
                                smtp.Create(
    Recipients,                            // Recipients
    'Transport Notification',                                          // Subject
    'Dear ' + HRTrainingAppLines.Name + ', ' +                         // Greeting
    'Your training application No: ' + Rec."Application No" + ' has been fully approved. ' +
    'Your training on ' + Rec."Course Description" + ' starts on ' + Format(Rec."Actual Start Date") +
    ' for a period of ' + Format(Rec."Actual Duration") +
    ' and ends on ' + Format(Rec."Actual End Date") + '. ' +
    'Employee No: ' + HRTrainingAppLines."Employee No." + '.',         // Body
    true,                                                              // HTML format
    Recipients,                            // To Recipients
    CcRecipients                                                       // Optional CC
);
                                //"Drop Off Point"+'  '+"Pickup Point"+'  '+FORMAT("Transport Type")+'   '+'Days Applied'+'   '+FORMAT("Days Applied")+'   '+'   '+'Start Time'+'   ',TRUE)
                                // '  '+FORMAT(Time)+'   '+'Start Date'+FORMAT("Start Date")+'   '+'   '+'Return Date'+'   '+ FORMAT("Return Date")+'  ''Driver Name'+'  '+"Driver Name"+'  '+'Vehicle'+'  '+Vehicle+'  '+"Name Vehicle",TRUE);
                                EMAIL.Send(smtp, Enum::"Email Scenario"::Default);

                                Message('Training participants notified');
                                HRTrainingAppLines.Notified := true;
                                HRTrainingAppLines.Modify;
                            until HRTrainingAppLines.Next = 0;

                        end
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        if Rec.Status = Rec.Status::New then begin
            "Responsibility CenterEditable" := true;
            "Application NoEditable" := true;
            "Employee No.Editable" := true;
            "Employee NameEditable" := true;
            "Employee DepartmentEditable" := true;
            "Purpose of TrainingEditable" := true;
            "Course TitleEditable" := true;
        end else begin
            "Responsibility CenterEditable" := false;
            "Application NoEditable" := false;
            "Employee No.Editable" := false;
            "Employee NameEditable" := false;
            "Employee DepartmentEditable" := false;
            "Purpose of TrainingEditable" := false;
            "Course TitleEditable" := false;
        end;
    end;

    trigger OnInit()
    begin
        "Course TitleEditable" := true;
        "Purpose of TrainingEditable" := true;
        "Employee DepartmentEditable" := true;
        "Employee NameEditable" := true;
        "Employee No.Editable" := true;
        "Application NoEditable" := true;
        "Responsibility CenterEditable" := true;
    end;

    var
        HREmp: Record "HR Employees";
        EmpNames: Text[40];
        sDate: Date;
        HRTrainingApplications: Record "HR Training App Header";
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        ApprovalComments: Page "Approval Comments";
        [InDataSet]
        "Responsibility CenterEditable": Boolean;
        [InDataSet]
        "Application NoEditable": Boolean;
        [InDataSet]
        "Employee No.Editable": Boolean;
        [InDataSet]
        "Employee NameEditable": Boolean;
        [InDataSet]
        "Employee DepartmentEditable": Boolean;
        [InDataSet]
        "Purpose of TrainingEditable": Boolean;
        [InDataSet]
        "Course TitleEditable": Boolean;
        HRExitTrainingBond: Record "HR Exit Training Bonding";
        HRTrainingAppLines: Record "HR Training App Lines";
        HRTrainingNeeds: Record "HR Training Needs";
        HRActivityApprovalEntry: Record "HR Training App Lines";
        HREmailParameters: Record "HR E-Mail Parameters";
        smtp: Codeunit "Email Message";
        EMAIL: Codeunit Email;
        Recipients: List of [text];
        CcRecipients: List of [text];
        bccRecipients: List of [text];


    procedure TESTFIELDS()
    begin
    end;

    local procedure get_LastLineNo() LastLineNo: Integer
    var
        HRExitTrainingBonding2: Record "HR Exit Training Bonding";
    begin
        HRExitTrainingBonding2.Reset;
        if HRExitTrainingBonding2.Find('+') then begin
            Rec.Status := Rec.Status::Approved;
            LastLineNo := HRExitTrainingBonding2."Line No.";
        end else begin
            Rec.Status := Rec.Status::Approved;
            LastLineNo := 1;
        end;
    end;
}

