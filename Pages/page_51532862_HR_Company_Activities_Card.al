#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532862 "HR Company Activities Card"
{
    DeleteAllowed = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Approvals,Functions';
    SaveValues = true;
    SourceTable = "HR Company Activities";

    layout
    {
        area(content)
        {
            group(Control1102755007)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Acitivity Description"; Rec."Acitivity Description")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
                field(Venue; Rec.Venue)
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Employee Responsible"; Rec."Employee Responsible")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Name';
                    Editable = false;
                }
                field("Email Message"; Rec."Email Message")
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Activity Status"; Rec."Activity Status")
                {
                    ApplicationArea = All;
                    Editable = true;
                    Style = StrongAccent;
                    StyleExpr = true;
                }
                field(Closed; Rec.Closed)
                {
                    ApplicationArea = All;
                }
            }
            part(Control1102755011; "HR Activity Participants SF")
            {
                SubPageLink = "Document No." = field(Code);
            }
        }
        area(factboxes)
        {
            part(Control1102755024; "HR Company Activities Factbox")
            {
                SubPageLink = Code = field(Code);
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Functions)
            {
                action("Notify Participants")
                {
                    ApplicationArea = All;
                    Image = SendMail;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = true;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Acitivity Description");
                        Rec.TestField(Rec."Start Date");
                        Rec.TestField(Rec."End Date");
                        Rec.TestField(Rec."End Date");
                        Rec.TestField(Rec.Venue);
                        Rec.TestField(Rec."Email Message");
                        Rec.TestField(Rec."Activity Status", Rec."activity status"::Planning);

                        HRActPart.Reset;
                        HRActPart.SetRange(HRActPart."Document No.", Rec.Code);
                        if HRActPart.Find('-') then begin
                            //Check if lines filled
                            if HRActPart.Count = 0 then Error('Please suggest participants on Lines');
                            repeat

                                //IF Status = Status::New THEN
                                //ERROR('You Cannot notify a participant when the application is not approved');
Recipients.add(HRActPart."Participant E-Mail");
      //  CcRecipients.Add(HRActPart."Employee Responsible E-Mail");
                                smtp.Create(
    Recipients,                              // To recipient
    Rec."Acitivity Description",                                 // Subject
    'Dear ' + HRActPart."Participant Name" + ',<br><br>' +       // Body
    'You are hereby notified that the above-mentioned subject will be held on ' +
    Format(Rec.Date) + ' at ' + Rec.Venue + '.<br><br>' +
    'Please plan to attend.<br><br>' +
    'Kind Regards,<br>' + COMPANYNAME,                           // Sign-off
    true,                                                        // HTML format
    Recipients,                              // Recipients (again if required by your helper)
    CcRecipients                                                 // Optional CC
);

                                EMAIL.Send(smtp, Enum::"Email Scenario"::Default);
                            until HRActPart.Next = 0;
                            Message(HRActPart."Participant E-Mail");
                            Message('notified')

                        end;
                    end;
                }
                action(Close)
                {
                    ApplicationArea = All;
                    Image = Close;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        if Rec."Activity Status" <> Rec."activity status"::Complete then
                            Error('You can only close an event after it is complete');

                        Rec.Closed := true;
                        Rec.Modify;
                        Message('Event :: %1 :: has been marked as Closed', Rec."Acitivity Description");
                        //CurrPage.CLOSE;
                    end;
                }
                action("Re-Open")
                {
                    ApplicationArea = All;
                    Image = Open;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Rec.Closed := false;
                        Rec.Modify;
                        Message('Event :: %1 :: has been Re-Opened', Rec."Acitivity Description");
                        //CurrPage.CLOSE;
                    end;
                }
                action(Print)
                {
                    ApplicationArea = All;
                    Image = PrintForm;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        HRCompAct.Reset;
                        HRCompAct.SetRange(HRCompAct.Code, Rec.Code);
                        if HRCompAct.Find('-') then
                            Report.Run(39003908, true, true, HRCompAct);
                    end;
                }
                action("Get Participants")
                {
                    ApplicationArea = All;
                    Image = ContactPerson;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec.Closed, false);

                        //DELETE ANY PREVIOS RECORDS RELATED TO THIS ACTIVITY
                        HRActivityApprovalEntry.SetRange(HRActivityApprovalEntry."Document No.", Rec.Code);
                        if HRActivityApprovalEntry.Find('-') then
                            HRActivityApprovalEntry.DeleteAll;

                        //GET ONLY ACTIVE EMPLOYEES
                        HREmp.Reset;
                        HREmp.SetRange(HREmp.Status, HREmp.Status::Active);
                        HREmp.FindFirst;
                        begin
                            HRActivityApprovalEntry.Reset;
                            repeat
                                HRActivityApprovalEntry.Init;
                                //HREmp.TESTFIELD(HREmp."User ID");
                                HRActivityApprovalEntry.Participant := HREmp."No.";
                                HRActivityApprovalEntry."Participant Name" := HREmp."Full Name";
                                HRActivityApprovalEntry."Participant E-Mail" := HREmp."Company E-Mail";
                                HRActivityApprovalEntry."Document No." := Rec.Code;
                                HRActivityApprovalEntry.Validate(HRActivityApprovalEntry.Participant);
                                HRActivityApprovalEntry.Insert();
                            until HREmp.Next = 0;
                        end;
                    end;
                }
                action("Mark as Ongoing")
                {
                    ApplicationArea = All;
                    Image = Start;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        Rec."Activity Status" := Rec."activity status"::"On going";
                        Rec.Modify;
                    end;
                }
                action("Mark as Complete")
                {
                    ApplicationArea = All;
                    Image = Completed;
                    Promoted = true;

                    trigger OnAction()
                    begin
                        Rec."Activity Status" := Rec."activity status"::Complete;
                        //ERROR('Can ')
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateControls;
    end;

    trigger OnInit()
    begin
        // UpdateControls;
    end;

    trigger OnOpenPage()
    begin
        UpdateControls;
    end;

    var
        Text001: label 'All Participants have been notified via E-Mail';
        HRCompAct: Record "HR Company Activities";
        HRActPart: Record "HR Activity Participants";
        HRActivityApprovalEntry: Record "HR Activity Participants";
        HREmp: Record "HR Employees";
        smtp: Codeunit "Email Message";
        EMAIL: Codeunit Email;
        Recipients: List of [text];
        CcRecipients: List of [text];
        bccRecipients: List of [text];


    procedure UpdateControls()
    begin
        if Rec.Closed then begin
            CurrPage.Editable := false;
        end else begin
            CurrPage.Editable := true;
        end;
    end;
}

