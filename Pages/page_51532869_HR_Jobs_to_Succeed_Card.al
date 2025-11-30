#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532869 "HR Jobs to Succeed Card"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Report,Functions,Job';
    SourceTable = "HR Jobs";
    SourceTableView = where("Marked for Succession" = filter(true));

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Job ID"; Rec."Job ID")
                {
                    ApplicationArea = All;
                }
                field("Job Description"; Rec."Job Description")
                {
                    ApplicationArea = All;
                    Caption = 'Job Title';
                    Importance = Promoted;
                }
                group(Control17)
                {
                    grid(Control16)
                    {
                        GridLayout = Rows;
                        group(Control15)
                        {
                            field("Position Reporting to"; Rec."Position Reporting to")
                            {
                                ApplicationArea = All;
                                Importance = Promoted;
                            }
                            field("Position Reporting Name"; Rec."Position Reporting Name")
                            {
                                ApplicationArea = All;
                                ShowCaption = false;
                            }
                        }
                    }
                }
                field(Grade; Rec.Grade)
                {
                    ApplicationArea = All;
                }
                field("No of Posts"; Rec."No of Posts")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Occupied Positions"; Rec."Occupied Positions")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Vacant Positions"; Rec."Vacant Positions")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                group(Control13)
                {
                    grid(Control12)
                    {
                        GridLayout = Rows;
                        group(Control11)
                        {
                        }
                    }
                }
                field("Employee Requisitions"; Rec."Employee Requisitions")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Created"; Rec."Date Created")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = Attention;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = true;
                    Importance = Promoted;
                    Style = Attention;
                }
                field("Marked for Succession"; Rec."Marked for Succession")
                {
                    ApplicationArea = All;
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
                group(Control29)
                {
                    grid(Control10)
                    {
                        GridLayout = Rows;
                        group(Control9)
                        {
                            field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                            {
                                ApplicationArea = All;
                                Caption = 'Department';
                            }
                            field("Global Dimension 1 Name"; Rec."Global Dimension 1 Name")
                            {
                                ApplicationArea = All;
                                ShowCaption = false;
                            }
                        }
                    }
                }
                group(Control6)
                {
                    grid(Control5)
                    {
                        GridLayout = Rows;
                        group(Control4)
                        {
                            field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                            {
                                ApplicationArea = All;
                                Caption = 'Region';
                            }
                            field("Global Dimension 2 Name"; Rec."Global Dimension 2 Name")
                            {
                                ApplicationArea = All;
                                ShowCaption = false;
                            }
                        }
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control1102755004; "HR Jobs Factbox")
            {
                SubPageLink = "Job Description" = field("Job ID");
            }
            systempart(Control1102755006; Outlook)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Job)
            {
                action(Requirements)
                {
                    ApplicationArea = All;
                    Caption = 'Requirements';
                    Image = Card;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "HR Job Requirement Lines";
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
                action(Occupants)
                {
                    ApplicationArea = All;
                    Caption = 'Occupants';
                    Image = ContactPerson;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "HR Job Occupants";
                    RunPageLink = "Job ID" = field("Job ID");
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin


        Rec.Validate(Rec."Vacant Positions");
        UpdateControls;
    end;

    var
        HREmployees: Record "HR Employees";

    local procedure UpdateControls()
    begin
        CurrPage.Editable := false;

        if Rec.Status = Rec.Status::Open then begin
            CurrPage.Editable := true;
        end;
    end;


    procedure RecordLinkCheck(job: Record "HR Jobs") RecordLnkExist: Boolean
    var
        objRecordLnk: Record "Record Link";
        TableCaption: RecordID;
        objRecord_Link: RecordRef;
    begin
        objRecord_Link.GetTable(job);
        TableCaption := objRecord_Link.RecordId;
        objRecordLnk.Reset;
        objRecordLnk.SetRange(objRecordLnk."Record ID", TableCaption);
        if objRecordLnk.Find('-') then exit(true) else exit(false);
    end;
}

