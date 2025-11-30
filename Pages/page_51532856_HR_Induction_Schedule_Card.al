#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532856 "HR Induction Schedule Card"
{
    DeleteAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'Manage,Process,Report,Participants';
    SourceTable = "HR Induction Schedule";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Induction Code"; Rec."Induction Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Date Created"; Rec."Date Created")
                {
                    ApplicationArea = All;
                }
                field("Created By"; Rec."Created By")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                group(Control8)
                {
                    grid(Control5)
                    {
                        GridLayout = Rows;
                        group(Control6)
                        {
                            field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                            {
                                ApplicationArea = All;
                            }
                            field("Global Dimension 1 Name"; Rec."Global Dimension 1 Name")
                            {
                                ApplicationArea = All;
                                ShowCaption = false;
                            }
                        }
                    }
                }
                group(Control15)
                {
                    grid(Control14)
                    {
                        GridLayout = Rows;
                        group(Control13)
                        {
                            field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                            {
                                ApplicationArea = All;
                            }
                            field("Global Dimension 2 Name"; Rec."Global Dimension 2 Name")
                            {
                                ApplicationArea = All;
                                ShowCaption = false;
                            }
                        }
                    }
                }
                group(Control9)
                {
                    grid(Control7)
                    {
                        GridLayout = Rows;
                        group(Control3)
                        {
                            field("Induction Start Date"; Rec."Induction Start Date")
                            {
                                ApplicationArea = All;
                            }
                            field("Induction Duration"; Rec."Induction Duration")
                            {
                                ApplicationArea = All;
                                Caption = 'Duration (e.g. 1D,2W)';
                            }
                            field("Induction End Date"; Rec."Induction End Date")
                            {
                                ApplicationArea = All;
                            }
                        }
                    }
                    field(Comments; Rec.Comments)
                    {
                        ApplicationArea = All;
                        MultiLine = true;
                    }
                    field("No. of Participants"; Rec."No. of Participants")
                    {
                        ApplicationArea = All;
                    }
                }
                field("HOD Notified?"; Rec."HOD Notified?")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Style = StandardAccent;
                    StyleExpr = true;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control2; Outlook)
            {
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(ActionGroup1102755014)
            {
            }
            action("Induction Participants ")
            {
                ApplicationArea = All;
                Caption = 'Induction Participants';
                Image = PersonInCharge;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "HR Induction Participants List";
                RunPageLink = "Induction Code" = field("Induction Code");
            }
            action("Notify Head of Department")
            {
                ApplicationArea = All;
                Image = Email;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    //Testfields
                    Rec.TestField(Rec."HOD Notified?", Rec."hod notified?"::No);
                    Rec.TestField(Rec."Global Dimension 1 Code");
                    Rec.TestField(Rec."Global Dimension 2 Code");
                    Rec.CalcFields(Rec."No. of Participants");
                    Rec.TestField(Rec."No. of Participants");
                    Rec.TestField(Rec."Induction Start Date");
                    Rec.TestField(Rec."Induction End Date");


                    //Check if respective HOD is setup in HR Heads of Depts. Table
                    HR_HODs.Reset;
                    HR_HODs.SetRange(HR_HODs."Global Dimension 1 Code", Rec."Global Dimension 1 Code");
                    HR_HODs.SetRange(HR_HODs."Global Dimension 2 Code", Rec."Global Dimension 2 Code");
                    if not HR_HODs.Find('-') then Error(ERR_HR_HOD_SETUP);
                    HR_HODs.TestField(HR_HODs."Employee No.");

                    //Check if E-Mail parameters have been setup
                    HREmailParam.Reset;
                    HREmailParam.SetRange(HREmailParam."Associate With", HREmailParam."associate with"::"Induction Schedule");
                    if not HREmailParam.Find('-') then begin
                        //Create Email Parameters f not setup
                        HREmailParam.Init;

                        HREmailParam."Associate With" := HREmailParam."associate with"::"Induction Schedule";
                        HREmailParam."Sender Name" := 'HUMAN RESOURCE';
                        HREmailParam."Sender Address" := 'dwesa@coretec.co.ke';
                        HREmailParam.Subject := 'Induction Schedule Participants';
                        HREmailParam.Body := 'Kindly faciliate an Induction for [ Induction Document No ] '
                                            + Rec."Induction Code" + '<br>' +
                                            'Kindly login in the system to view document and participants'
                                            + '<br>' + 'Warm Regards';

                        HREmailParam.Insert;
                    end;

                    //Send mail
                    //TODO smtpMail.Create(HREmailParam.Recipients, HREmailParam."Sender Address", HR_HODs."E-Mail Address"
                    //                        , HREmailParam.Subject, HREmailParam.Body, true);

                    // EMAIL.Send;

                    //Check document as processed
                    Rec."HOD Notified?" := Rec."hod notified?"::Yes;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        UpdateControls;
    end;

    var
        Induction: Record "HR Induction Schedule";
        DepartmentName: Text[40];
        sDate: Date;
        Inductionschedule: Record "HR Induction Schedule";
        Number: Integer;
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None","Payment Voucher","Petty Cash",Imprest,Requisition,ImprestSurrender,Interbank,Receipt,"Staff Claim","Staff Advance",AdvanceSurrender,"Budget Transfer","Employee Requisition","Leave Application","Transport Requisition","Training Requisition","Job Approval","Induction Approval";
        ApprovalEntries: Page "Approval Entries";
        HRJobs: Record "HR Jobs";
        Department: Record "Dimension Value";
        HREmailParam: Record "HR E-Mail Parameters";
        ERR_EMAIL_PARAM_SETUP: label 'Please setup Induction Schedule Notification Template in HR E-Mail Parameters';
        HR_HODs: Record "HR Heads of Departments";
        smtpMail: Codeunit "Email Message";
        ERR_HR_HOD_SETUP: label 'Please define HOD for [ %1 - %2 ]';
        HRCodeunit: Codeunit "HR Codeunits";

    local procedure UpdateControls()
    begin
        CurrPage.Editable := HRCodeunit.fn_UpdateControls(Format(Rec."HOD Notified?"));
    end;
}

