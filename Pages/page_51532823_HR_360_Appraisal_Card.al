#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532823 "HR 360 Appraisal Card"
{
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Functions,Appraisal';
    SourceTable = "HR Appraisal Header";

    layout
    {
        area(content)
        {
            group("HR Appraisal Header")
            {
                field("Appraisal No"; Rec."Appraisal No")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Appraisal Date"; Rec."Appraisal Date")
                {
                    ApplicationArea = All;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Job Title"; Rec."Job Title")
                {
                    ApplicationArea = All;
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Supervisor Employee No"; Rec."Supervisor Employee No")
                {
                    ApplicationArea = All;
                }
                field("Supervisor Name"; Rec."Supervisor Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Supervisor Job Title"; Rec."Supervisor Job Title")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Supervisor UserID"; Rec."Supervisor UserID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Evaluation Period Start"; Rec."Evaluation Period Start")
                {
                    ApplicationArea = All;
                }
                field("Evaluation Period End"; Rec."Evaluation Period End")
                {
                    ApplicationArea = All;
                }
                field("Appraisal Method"; Rec."Appraisal Method")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin

                        //Testfields
                        Rec.TestField(Rec.Status, Rec.Status::Open);
                        Rec.TestField(Rec."Appraisal Method");

                        if Confirm(Text0003, false, Rec."Appraisal Method") = false then begin
                            Error('Process aborted, Press F5 to discard changes');
                        end else begin
                            //Delete Lines
                            HRAppLines.Reset;
                            HRAppLines.SetRange(HRAppLines."Appraisal No", Rec."Appraisal No");
                            HRAppLines.SetRange(HRAppLines."Appraisal Period", Rec."Appraisal Period");
                            HRAppLines.SetRange(HRAppLines."Employee No", Rec."Employee No");
                            if HRAppLines.Find('-') then begin
                                HRAppLines.DeleteAll;
                                //Subpage Visibility
                                fn_ShowSubPages;
                            end;

                        end;
                    end;
                }
                field("Appraisal Stage"; Rec."Appraisal Stage")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
            }
            part(PersonalObjectives; "HR 360 Appraisal Lines - PG")
            {
                ShowFilter = false;
                SubPageLink = "Appraisal No" = field("Appraisal No"),
                              "Appraisal Period" = field("Appraisal Period"),
                              "Employee No" = field("Employee No");
            }
            part(JobSpecificObjectives; "HR 360 Appraisal Lines - JS")
            {
                ShowFilter = false;
                SubPageLink = "Appraisal No" = field("Appraisal No"),
                              "Appraisal Period" = field("Appraisal Period"),
                              "Employee No" = field("Employee No");
            }
            part(EmployeeSubordinatesObjectives; "HR 360 Appraisal Lines - ES")
            {
                ShowFilter = false;
                SubPageLink = "Appraisal No" = field("Appraisal No"),
                              "Appraisal Period" = field("Appraisal Period"),
                              "Employee No" = field("Employee No");
                Visible = SubPageVisible;
            }
            part(PeerObjectives; "HR 360 Appraisal Lines - EP")
            {
                ShowFilter = false;
                SubPageLink = "Appraisal No" = field("Appraisal No"),
                              "Appraisal Period" = field("Appraisal Period"),
                              "Employee No" = field("Employee No");
                Visible = SubPageVisible;
            }
            part(ExternalSourcesObjectives; "HR 360 Appraisal Lines - ExS")
            {
                ShowFilter = false;
                SubPageLink = "Appraisal No" = field("Appraisal No"),
                              "Appraisal Period" = field("Appraisal Period"),
                              "Employee No" = field("Employee No");
                Visible = SubPageVisible;
            }
        }
        area(factboxes)
        {
            systempart(Control43; Outlook)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(ActionGroup1000000008)
            {
                Caption = 'Functions';
                action("Load Appraisal Sections")
                {
                    ApplicationArea = All;
                    Image = CreateInteraction;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Job Title");
                        Rec.TestField(Rec.Status, Rec.Status::Open);
                        Rec.TestField(Rec."Appraisal Stage", Rec."appraisal stage"::"Target Setting");


                        if Confirm(Text0001, false) = false then exit;

                        //Job Specific
                        HRAppEvalAreas.Reset;
                        HRAppEvalAreas.SetRange(HRAppEvalAreas."Categorize As", HRAppEvalAreas."categorize as"::"Job Specific");
                        HRAppEvalAreas.SetRange(HRAppEvalAreas."Assign To", Rec."Job Title");
                        HRAppEvalAreas.SetRange(HRAppEvalAreas."Appraisal Period", Rec."Appraisal Period");
                        HRAppEvalAreas.SetRange(HRAppEvalAreas.Blocked, false);
                        if HRAppEvalAreas.Find('-') then begin
                            HRAppLines.Reset;
                            HRAppLines.SetRange(HRAppLines."Appraisal No", Rec."Appraisal No");
                            HRAppLines.SetRange(HRAppLines."Appraisal Period", Rec."Appraisal Period");
                            HRAppLines.SetRange(HRAppLines."Employee No", Rec."Employee No");
                            HRAppLines.SetRange(HRAppLines."Categorize As", HRAppLines."categorize as"::"Job Specific");
                            if HRAppLines.Find('-') then begin
                                HRAppLines.DeleteAll;
                                fn_LoadSections;
                            end else begin
                                fn_LoadSections;
                            end;
                        end else begin
                            //if no sections are found
                            Error(Text0002, Rec."Job Title", Rec."Appraisal Period");
                        end;

                        //360 Sections
                        case Rec."Appraisal Method" of
                            Rec."appraisal method"::"360 Appraisal":
                                begin
                                    fn_Load360Sections;
                                end;
                        end;
                    end;
                }
                action(SendSupervisor)
                {
                    ApplicationArea = All;
                    Caption = 'Send to Supervisor';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Appraisal Stage", Rec."appraisal stage"::"Target Setting");
                        Rec.TestField(Rec."Employee No");

                        if Confirm('Send to supervisor?', false) = false then exit;

                        Rec."Appraisal Stage" := Rec."appraisal stage"::"Target Approval";
                        Message('Appraisal sent to supervisor');
                    end;
                }
                action(ReturnAppraisee)
                {
                    ApplicationArea = All;
                    Caption = 'Return to Appraisee';
                    Image = ReopenCancelled;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Appraisal Stage", Rec."appraisal stage"::"Target Approval");

                        if Confirm('Return to appraisee?', false) = false then exit;

                        Rec."Appraisal Stage" := Rec."appraisal stage"::"Target Setting";
                        Message('Appraisal returned to appraisee');
                    end;
                }
                action(ReturnSupervisor)
                {
                    ApplicationArea = All;
                    Caption = 'Return to Supervisor';
                    Image = Return;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Appraisal Stage", Rec."appraisal stage"::"End Year Evalauation");

                        if Confirm('Return to supervisor?', false) = false then exit;

                        Rec."Appraisal Stage" := Rec."appraisal stage"::"Target Approval";
                        Message('Appraisal returned to supervisor');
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
                        /*
                        TESTFIELD("Appraisal Stage","Appraisal Stage"::"Target Approval");
                        TESTFIELD("Employee No");
                        
                        IF CONFIRM('Approve targets?',FALSE) = FALSE THEN EXIT;
                        
                        "Appraisal Stage":="Appraisal Stage"::"End Year Evalauation";
                        MESSAGE('Appraisal targets approved');
                        */

                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        /*
      //GET APPLICANT DETAILS FROM HR EMPLOYEES TABLE AND COPY THEM TO THE GOAL SETTING TABLE
      HREmp.RESET;
      IF HREmp.GET("Employee No") THEN
      BEGIN
          "Employee Name":=HREmp."First Name" + ' ' + HREmp."Middle Name" + ' ' + HREmp."Last Name";
          "Date of Employment":=HREmp."Date Of Join";
          "Global Dimension 1 Code":=HREmp."Dimension 1 Code";
          "Global Dimension 2 Code":=HREmp."Dimension 2 Code";
          "Job Title":=HREmp."Job ID";
          "Contract Type":= HREmp."Contract Type" ;
          "User ID":=HREmp."User ID";
          //Supervisor
          //Supervisor:=HREmpCard.GetSupervisor("User ID");
          //Superisor ID
          //"Supervisor ID":=HREmpCard.GetSupervisorID("User ID");
          HREmp.CALCFIELDS(HREmp.Picture);
          Picture:=HREmp.Picture;


      END ELSE
      BEGIN
          ERROR('Employee No'+' '+"Employee No"+' '+'is not assigned to any employee. Consult the HR Officer so as to be setup as an employee')
      END;


         */
        //Show Hide Subpages

        fn_ShowSubPages;

    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        //Insert current appraisal period
        HRLookupVal.Reset;
        HRLookupVal.SetRange(HRLookupVal.Type, HRLookupVal.Type::"Appraisal Period");
        if HRLookupVal.Find('-') then begin
            Rec."Appraisal Period" := HRLookupVal.Code;
        end else begin
            Error('No appraisal period have been defined');
        end;
    end;

    var
        HRAppEvalAreas: Record "HR Appraisal Eval Areas";
        HRAppLines: Record "HR Appraisal Lines";
        Text0001: label 'Load Appraisal Sections?. \\NB: Existing Lines will be deleted';
        HRAppLines2: Record "HR Appraisal Lines";
        HREmp: Record "HR Employees";
        HREmpCard: Page "HR Employee Card";
        HRAppHeader: Record "HR Appraisal Header";
        Text0002: label 'No job specific sections for [Job ID: %1] are defined for the appraisal period %2';
        LastLineNo: Integer;
        HRJobResp: Record "HR Job Responsiblities";
        HRSetup: Record "HR Setup";
        HREmp2: Record "HR Employees";
        SubPageVisible: Boolean;
        Text0003: label 'Change Appraisal Method to [%1]? \\NB: Existing Lines will be deleted';
        HRLookupVal: Record "HR Lookup Values";


    procedure enableDisable() enableDisable: Boolean
    begin
        enableDisable := false;
    end;


    procedure fn_LoadSections()
    begin
        //Load Job Specific Evaluation Sections

        repeat
            //Get last no.
            HRAppLines2.Reset;
            if HRAppLines2.Find('+') then begin
                LastLineNo := HRAppLines2."Line No";
            end else begin
                LastLineNo := 1;
            end;
            HRAppLines.Init;
            HRAppLines."Line No" := LastLineNo + 1;
            HRAppLines."Appraisal No" := Rec."Appraisal No";
            HRAppLines."Appraisal Period" := Rec."Appraisal Period";
            HRAppLines."Employee No" := Rec."Employee No";
            HRAppLines."Categorize As" := HRAppEvalAreas."Categorize As";
            HRAppLines."Sub Category" := HRAppEvalAreas."Sub Category";
            HRAppLines."Perfomance Goals and Targets" := HRAppEvalAreas.Description;
            HRAppLines."Unit of Measure" := HRAppEvalAreas."Unit of Measure";
            HRAppLines.Insert;
        until HRAppEvalAreas.Next = 0;
    end;


    procedure fn_Load360Sections()
    begin

        //Employee's Subordinates
        HRAppEvalAreas.Reset;
        HRAppEvalAreas.SetRange(HRAppEvalAreas."Categorize As", HRAppEvalAreas."categorize as"::"Employee's Subordinates");
        HRAppEvalAreas.SetRange(HRAppEvalAreas."Appraisal Period", Rec."Appraisal Period");
        if HRAppEvalAreas.Find('-') then begin
            HRAppLines.Reset;
            HRAppLines.SetRange(HRAppLines."Appraisal No", Rec."Appraisal No");
            HRAppLines.SetRange(HRAppLines."Appraisal Period", Rec."Appraisal Period");
            HRAppLines.SetRange(HRAppLines."Employee No", Rec."Employee No");
            HRAppLines.SetRange(HRAppLines."Categorize As", HRAppLines."categorize as"::"Employee's Subordinates");
            if HRAppLines.Find('-') then begin
                HRAppLines.DeleteAll;
                fn_LoadSections;
            end else begin
                fn_LoadSections;
            end;
        end;

        //Employee's Peers
        HRAppEvalAreas.Reset;
        HRAppEvalAreas.SetRange(HRAppEvalAreas."Categorize As", HRAppEvalAreas."categorize as"::"Employee's Peers");
        HRAppEvalAreas.SetRange(HRAppEvalAreas."Appraisal Period", Rec."Appraisal Period");
        if HRAppEvalAreas.Find('-') then begin
            HRAppLines.Reset;
            HRAppLines.SetRange(HRAppLines."Appraisal No", Rec."Appraisal No");
            HRAppLines.SetRange(HRAppLines."Appraisal Period", Rec."Appraisal Period");
            HRAppLines.SetRange(HRAppLines."Employee No", Rec."Employee No");
            HRAppLines.SetRange(HRAppLines."Categorize As", HRAppLines."categorize as"::"Employee's Peers");
            if HRAppLines.Find('-') then begin
                HRAppLines.DeleteAll;
                fn_LoadSections;
            end else begin
                fn_LoadSections;
            end;
        end;

        //External Sources (Vendors and Customers)
        HRAppEvalAreas.Reset;
        HRAppEvalAreas.SetRange(HRAppEvalAreas."Categorize As", HRAppEvalAreas."categorize as"::"External Sources");
        HRAppEvalAreas.SetRange(HRAppEvalAreas."Appraisal Period", Rec."Appraisal Period");
        if HRAppEvalAreas.Find('-') then begin
            HRAppLines.Reset;
            HRAppLines.SetRange(HRAppLines."Appraisal No", Rec."Appraisal No");
            HRAppLines.SetRange(HRAppLines."Appraisal Period", Rec."Appraisal Period");
            HRAppLines.SetRange(HRAppLines."Employee No", Rec."Employee No");
            HRAppLines.SetRange(HRAppLines."Categorize As", HRAppLines."categorize as"::"External Sources");
            if HRAppLines.Find('-') then begin
                HRAppLines.DeleteAll;
                fn_LoadSections;
            end else begin
                fn_LoadSections;
            end;
        end;
    end;


    procedure fn_ShowSubPages()
    begin
        //Visbility of Subpages
        if Rec."Appraisal Method" <> Rec."appraisal method"::"360 Appraisal" then begin
            SubPageVisible := false;
        end else begin
            SubPageVisible := true;
        end;
    end;
}

