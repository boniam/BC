#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532802 "HR Employee Exit Interviews"
{
    DeleteAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Reports,Exit Interview';
    SourceTable = "HR Employee Exit Interviews";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Exit Interview No"; Rec."Exit Interview No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Of Interview"; Rec."Date Of Interview")
                {
                    ApplicationArea = All;
                }
                field("Interview Done By"; Rec."Interview Done By")
                {
                    ApplicationArea = All;
                }
                field("Interviewer Name"; Rec."Interviewer Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Reason For Leaving"; Rec."Reason For Leaving")
                {
                    ApplicationArea = All;
                }
                field("Reason For Leaving (Other)"; Rec."Reason For Leaving (Other)")
                {
                    ApplicationArea = All;
                }
                field("Date Of Leaving"; Rec."Date Of Leaving")
                {
                    ApplicationArea = All;
                }
                field("Re Employ In Future"; Rec."Re Employ In Future")
                {
                    ApplicationArea = All;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Form Submitted"; Rec."Form Submitted")
                {
                    ApplicationArea = All;
                }
                field(Closed; Rec.Closed)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(SF; "Misc. Article Information List")
            {
                Caption = 'Allocated Assets';
                SubPageLink = "Employee No." = field("Employee No.");
                SubPageView = where("In Use" = filter(true));
            }
        }
        area(factboxes)
        {
            systempart(Control1102755008; Outlook)
            {
            }
            systempart(Control1102755010; Notes)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Exit Interview")
            {
                Caption = '&Exit Interview';
                action("Close Interview")
                {
                    ApplicationArea = All;
                    Image = ClearLog;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Rec.TestField(Rec."Form Submitted");
                        Rec.TestField(Rec."Reason For Leaving");
                        Rec.TestField(Rec."Employee No.");


                        if Confirm(Text001, true) = false then exit;

                        HREmp.Reset;
                        HREmp.SetRange(HREmp."No.", Rec."Employee No.");
                        if HREmp.Find('-') then begin
                            HREmp."Date Of Leaving the Company" := Rec."Date Of Leaving";
                            HREmp."Termination Category" := Rec."Reason For Leaving";
                            HREmp."Exit Interview Date" := Rec."Date Of Interview";
                            HREmp."Exit Interview Done by" := Rec."Interview Done By";
                            HREmp."Allow Re-Employment In Future" := Rec."Re Employ In Future";
                            HREmp.Status := HREmp.Status::InActive;
                            HREmp.Modify;
                            Rec.Closed := true;
                        end;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        /*
       IF HREmp.GET(Dependants) THEN BEGIN
       JobTitle:=HREmp."Job Title";
       sUserID:=HREmp."User ID";
       END ELSE BEGIN
       JobTitle:='';
       sUserID:='';
       END;


       SETRANGE(Dependants);
       DAge:='';
       DService:='';
       DPension:='';
       DMedical:='';

       RecalcDates;
            */

        UpdateControls;

    end;

    trigger OnOpenPage()
    begin
        UpdateControls;
    end;

    var
        JobTitle: Text[30];
        Supervisor: Text[60];
        HREmp: Record "HR Employees";
        Dates: Codeunit "HR Codeunits";
        DAge: Text[100];
        DService: Text[100];
        DPension: Text[100];
        DMedical: Text[100];
        HREmpForm: Page "HR Employee Card";
        sUserID: Code[30];
        //TODO DoclLink: Record UnknownRecord39003951;
        InteractTemplLanguage: Record "Interaction Tmpl. Language";
        D: Date;
        Misc: Record "Misc. Article Information";
        Text19062217: label 'Misc Articles';
        Text001: label 'Closing this interview will deactivate the employee. Do you want to continue?';
        Text002: label 'Exit interview successfully closed.';


    procedure RecalcDates()
    begin
    end;

    local procedure EmployeeNoOnAfterValidate()
    begin
        /*
       CurrPage.SAVERECORD;
       FILTERGROUP := 2;
       //Misc.SETRANGE(Misc."Employee No.",Dependants);
       FILTERGROUP := 0;
       IF Misc.FIND('-') THEN;
       CurrPage.UPDATE(FALSE);
         */

    end;


    procedure UpdateControls()
    begin
        if Rec.Closed then begin
            CurrPage.Editable := false;
        end else begin
            CurrPage.Editable := true;
        end;
    end;
}

