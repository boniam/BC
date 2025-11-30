#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532948 "HR BSC Appraisal Header-Superv"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'Manage,Process,Report,Approvals,Functions,Training';
    SourceTable = "HR Individual Targets Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        AppraisalPeriod.Reset;
                        AppraisalPeriod.SetRange(AppraisalPeriod.Closed, false);
                        if AppraisalPeriod.Find('-') then begin
                            OpenPeriod := AppraisalPeriod."Appraisal Month"
                        end;

                        HRIndividualTargetsHeader.Reset;
                    end;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Date"; Rec."Appraisal Date")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Type"; Rec."Appraisal Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Supervisor ID"; Rec."Supervisor ID")
                {
                    ApplicationArea = All;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                }
                field("Financial Targeted Score"; Rec."Financial Targeted Score")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Achieved Financial  Score"; Rec."Achieved Financial  Score")
                {
                    ApplicationArea = All;
                    Caption = ' Financial Achieved  Score';
                    Editable = false;
                }
                field("Finance Rating"; Rec."Finance Rating")
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        /*CALCFIELDS("Finance Rating","Customer Rating","Training Rating","Service Rating",Customer,Training,Service,Finance);
                        IF ("Finance Rating"<>0) AND (Finance<>0)  THEN
                        "Finance Perc Score":=("Finance Rating"*25)/(Finance*5);
                        IF ("Customer Rating"<>0)AND(Customer<>0)THEN
                        "Customer Perc Score":=("Customer Rating"*25)/(Customer*5);
                        IF ("Training Rating"<>0) AND(Training<>0) THEN
                        "Training Perc Score":=("Training Rating"*25)/(Training*5);
                        IF ("Service Rating"<>0) AND (Service<>0)THEN
                        "Service Perc Score":=("Service Rating"*25)/(Service*5);
                        //MESSAGE('%1,%2,%3,%4',"Finance Perc Score","Customer Perc Score","Training Perc Score","Service Perc Score");
                        "Overall Perc Score":="Finance Perc Score"+"Customer Perc Score"+"Training Perc Score"+"Service Perc Score";
                        MODIFY; */

                    end;
                }
                field("Training Targeted Score"; Rec."Training Targeted Score")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Training Achieved  Score"; Rec."Training Achieved  Score")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Training Rating"; Rec."Training Rating")
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        /*CALCFIELDS("Finance Rating","Customer Rating","Training Rating","Service Rating",Customer,Training,Service,Finance);
                        IF ("Finance Rating"<>0) AND (Finance<>0)  THEN
                        "Finance Perc Score":=("Finance Rating"*25)/(Finance*5);
                        IF ("Customer Rating"<>0)AND(Customer<>0)THEN
                        "Customer Perc Score":=("Customer Rating"*25)/(Customer*5);
                        IF ("Training Rating"<>0) AND(Training<>0) THEN
                        "Training Perc Score":=("Training Rating"*25)/(Training*5);
                        IF ("Service Rating"<>0) AND (Service<>0)THEN
                        "Service Perc Score":=("Service Rating"*25)/(Service*5);
                        //MESSAGE('%1,%2,%3,%4',"Finance Perc Score","Customer Perc Score","Training Perc Score","Service Perc Score");
                        "Overall Perc Score":="Finance Perc Score"+"Customer Perc Score"+"Training Perc Score"+"Service Perc Score";
                        MODIFY;*/

                    end;
                }
                field("Service Delivery Target Score"; Rec."Service Delivery Target Score")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Service Delivery Achieved"; Rec."Service Delivery Achieved")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Service Rating"; Rec."Service Rating")
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        /*CALCFIELDS("Finance Rating","Customer Rating","Training Rating","Service Rating",Customer,Training,Service,Finance);
                        IF ("Finance Rating"<>0) AND (Finance<>0)  THEN
                        "Finance Perc Score":=("Finance Rating"*25)/(Finance*5);
                        IF ("Customer Rating"<>0)AND(Customer<>0)THEN
                        "Customer Perc Score":=("Customer Rating"*25)/(Customer*5);
                        IF ("Training Rating"<>0) AND(Training<>0) THEN
                        "Training Perc Score":=("Training Rating"*25)/(Training*5);
                        IF ("Service Rating"<>0) AND (Service<>0)THEN
                        "Service Perc Score":=("Service Rating"*25)/(Service*5);
                        //MESSAGE('%1,%2,%3,%4',"Finance Perc Score","Customer Perc Score","Training Perc Score","Service Perc Score");
                        "Overall Perc Score":="Finance Perc Score"+"Customer Perc Score"+"Training Perc Score"+"Service Perc Score";
                        MODIFY;*/

                    end;
                }
                field("Customer Target Score"; Rec."Customer Target Score")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Customer Achieved  Score"; Rec."Customer Achieved  Score")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Customer Rating"; Rec."Customer Rating")
                {
                    ApplicationArea = All;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        /*CALCFIELDS("Finance Rating","Customer Rating","Training Rating","Service Rating",Customer,Training,Service,Finance);
                        IF ("Finance Rating"<>0) AND (Finance<>0)  THEN
                        "Finance Perc Score":=("Finance Rating"*25)/(Finance*5);
                        IF ("Customer Rating"<>0)AND(Customer<>0)THEN
                        "Customer Perc Score":=("Customer Rating"*25)/(Customer*5);
                        IF ("Training Rating"<>0) AND(Training<>0) THEN
                        "Training Perc Score":=("Training Rating"*25)/(Training*5);
                        IF ("Service Rating"<>0) AND (Service<>0)THEN
                        "Service Perc Score":=("Service Rating"*25)/(Service*5);
                        //MESSAGE('%1,%2,%3,%4',"Finance Perc Score","Customer Perc Score","Training Perc Score","Service Perc Score");
                        "Overall Perc Score":="Finance Perc Score"+"Customer Perc Score"+"Training Perc Score"+"Service Perc Score";
                        MODIFY;*/

                    end;
                }
                field("Unachieved Targets"; Rec."Unachieved Targets")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Overall Perc Score"; Rec."Overall Perc Score")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    ApplicationArea = All;
                }
            }
            part(Control1000000006; "HR Financial BSC Lines")
            {
                Caption = 'Financial Targets';
                SubPageLink = "Appraisal No" = field("Appraisal No"),
                              "Perspective Code" = const(1);
            }
            part(Control1000000007; "HR Service BSC Lines")
            {
                Caption = 'Risk and Control';
                SubPageLink = "Appraisal No" = field("Appraisal No"),
                              "Perspective Code" = const(4);
            }
            part(Control1000000008; "HR Customer BSC Lines")
            {
                Caption = 'Customer Target';
                SubPageLink = "Appraisal No" = field("Appraisal No"),
                              "Perspective Code" = const(2);
            }
            part(Control1000000009; "HR Training Target Lines")
            {
                Caption = 'Learning and Growth Targets';
                SubPageLink = "Appraisal No" = field("Appraisal No"),
                              "Perspective Code" = const(3);
            }
            part(Control4; "Performance Attributes")
            {
            }
        }
    }

    actions
    {
        area(creation)
        {
            action("Send for Review")
            {
                ApplicationArea = All;
                Caption = 'Send for Review';
                Image = SendTo;
                Promoted = true;
                PromotedCategory = Category5;

                trigger OnAction()
                begin
                    Rec.TestField(Rec."Appraisal Type", Rec."appraisal type"::"Target Setting");
                    if Rec.Status <> Rec.Status::Approved then Error('You cannot send the document to appraisal review untill it is Approved');
                    if Confirm('Send this Appraisal for Review?', true) = false then exit;

                    Rec."Appraisal Type" := Rec."appraisal type"::"Quarter 1";
                    Rec.Modify;
                    Rec.Validate(Rec."Appraisal Type");
                end;
            }
            action("Send for End Year Appraisal")
            {
                ApplicationArea = All;
                Caption = 'Send for End Year Appraisal';
                Image = Pause;
                Promoted = true;
                PromotedCategory = Category5;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.TestField(Rec."Appraisal Type", Rec."appraisal type"::"Quarter 1");

                    if Confirm('Send this Appraisal for End Year Evaluation?', true) = false then exit;

                    Rec."Appraisal Type" := Rec."appraisal type"::"Appraisal Review";
                    Rec.Modify;
                end;
            }
            action("Send Back to Target Setting")
            {
                ApplicationArea = All;
                Caption = 'Send Back to Target Setting';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = Category5;

                trigger OnAction()
                begin

                    if Confirm('Send this Appraisal back to Target Setting?', true) = false then exit;

                    Rec."Appraisal Type" := Rec."appraisal type"::"Target Setting";
                    Rec.Status := Rec.Status::Open;
                    Rec.Modify;
                end;
            }
            action(Print)
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = PrintForm;
                Promoted = true;
                PromotedCategory = Category5;
            }
            action(Post)
            {
                ApplicationArea = All;
                Caption = 'Post';
                Image = Post;
                Promoted = true;
                PromotedCategory = Category5;
                Visible = false;

                trigger OnAction()
                begin
                    if Rec."Appraisal Type" = Rec."appraisal type"::"Quarter 1" then begin
                        Rec.TestField(Rec.Status, Rec.Status::Discussed);
                    end;

                    if Rec."Appraisal Type" = Rec."appraisal type"::"Target Setting" then begin
                        Rec.TestField(Rec.Status, Rec.Status::Approved);
                    end;

                    if Confirm('Are you sure you want to post?', false) = true then begin
                        Testfields;
                        //post
                        HRIndividualTargetsHeader.Reset;
                        HRIndividualTargetsHeader.SetRange(HRIndividualTargetsHeader."Appraisal No", Rec."Appraisal No");
                        if HRIndividualTargetsHeader.Find('-') then begin
                            HRIndividualTargetsHeader.CreateLedgerEntries;
                        end;
                    end;
                end;
            }
            action("Training needs")
            {
                ApplicationArea = All;
                Image = List;
                Promoted = true;
                PromotedCategory = Category6;
                RunObject = Page "M-SACCO Other Services";
                //TODO RunPageLink = Field29 = field("Employee No");
                Visible = false;
            }
            action("Close Quarter Review")
            {
                ApplicationArea = All;
                Image = Close;
                Promoted = true;

                trigger OnAction()
                begin
                    /*
                    IF "Appraisal Type"="Appraisal Type"::"Target Setting" THEN
                    "Supervisor ID":="Supervisor ID"::"0";
                    
                    IF "Appraisal Type"="Appraisal Type"::"Quarter 1" THEN
                    "Supervisor ID":="Supervisor ID"::"1";
                    
                    IF ("Appraisal Type"="Appraisal Type"::"Quarter 1") AND ("Supervisor ID"="Supervisor ID"::"1")
                    THEN "Supervisor ID":="Supervisor ID"::"2";
                    
                    IF ("Appraisal Type"="Appraisal Type"::"Quarter 1") AND ("Supervisor ID"="Supervisor ID"::"2")
                     THEN "Supervisor ID":="Supervisor ID"::"3";
                    
                    IF "Appraisal Type"="Appraisal Type"::"Appraisal Review"  THEN
                    "Supervisor ID":="Supervisor ID"::"4";
                    */

                end;
            }
            action(ReturnAppraisee)
            {
                ApplicationArea = All;
                Caption = 'Return to Appraisee';
                Image = ReopenCancelled;
                Promoted = true;
                PromotedCategory = Category5;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.TestField(Rec."Appraisal Type", Rec."appraisal type"::"Target Setting");

                    if Confirm('Return to appraisee?', false) = false then exit;

                    Rec."Appraisal Type" := Rec."appraisal type"::"Target Setting";
                    Rec.Modify;
                    Message('Appraisal returned to appraisee');
                end;
            }
            action(ApproveTargets)
            {
                ApplicationArea = All;
                Caption = 'Approve Targets';
                Image = Approval;
                Promoted = true;
                PromotedCategory = Category5;

                trigger OnAction()
                begin
                    Rec.TestField(Rec."Appraisal Type", Rec."appraisal type"::"Target Setting");
                    Rec.TestField(Rec."Employee No");

                    if Confirm('Approve targets?', false) = false then exit;

                    Rec.Status := Rec.Status::Approved;
                    Rec.Modify;
                    Message('Appraisal targets approved');
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        /* CALCFIELDS("Finance Rating","Customer Rating","Training Rating","Service Rating",Customer,Training,Service,Finance);
         IF ("Finance Rating"<>0) AND (Finance<>0)  THEN
         "Finance Perc Score":=("Finance Rating"*25)/(Finance*5);
         IF ("Customer Rating"<>0)AND(Customer<>0)THEN
         "Customer Perc Score":=("Customer Rating"*25)/(Customer*5);
         IF ("Training Rating"<>0) AND(Training<>0) THEN
         "Training Perc Score":=("Training Rating"*25)/(Training*5);
         IF ("Service Rating"<>0) AND (Service<>0)THEN
         "Service Perc Score":=("Service Rating"*25)/(Service*5);
         //MESSAGE('%1,%2,%3,%4',"Finance Perc Score","Customer Perc Score","Training Perc Score","Service Perc Score");
         "Overall Perc Score":="Finance Perc Score"+"Customer Perc Score"+"Training Perc Score"+"Service Perc Score";
         MODIFY;*/

    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        //IndividualTarget.VALIDATE(IndividualTarget."Finance Perc Score");
    end;

    var
        ApprovalEntries: Page "Approval Entries";
        HRIndividualTargetsHeader: Record "HR Individual Targets Header";
        OpenPeriod: Integer;
        AppraisalPeriod: Record "HR Appraisal Period";
        Editpage: Boolean;


    procedure Testfields()
    begin
        Rec.TestField(Rec."Appraisal Period");
        Rec.TestField(Rec."Appraisal No");
        Rec.TestField(Rec."Appraisal Period");
        Rec.TestField(Rec."Appraisal Date");
        Rec.TestField(Rec."Employee No");
    end;


    procedure EditFields()
    begin
        if Rec.Status <> Rec.Status::Open then
            Editpage := false else
            Editpage := true;
    end;
}

