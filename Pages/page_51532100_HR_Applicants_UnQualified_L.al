#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532100 "HR Applicants UnQualified L"
{
    ApplicationArea = All;
    CardPageID = "HR Applicants UnQualified Card";
    PageType = List;
    SourceTable = "HR Job Applications";
    SourceTableView = where(Qualified = filter(false));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job Application No."; Rec."Job Application No.")
                {
                    ApplicationArea = All;
                }
                field("Full Name"; Rec."Full Name")
                {
                    ApplicationArea = All;
                }
                field("Date Applied"; Rec."Date Applied")
                {
                    ApplicationArea = All;
                    StyleExpr = true;
                }
                field("Employee Requisition No"; Rec."Employee Requisition No")
                {
                    ApplicationArea = All;
                    Caption = 'Application Ref. No.';
                }
                field("Job Applied For"; Rec."Job Applied For")
                {
                    ApplicationArea = All;
                    Caption = 'Job ID';
                }
                field("Job Applied for Description"; Rec."Job Applied for Description")
                {
                    ApplicationArea = All;
                    Caption = 'Job Description';
                }
                field("From Time"; Rec."From Time")
                {
                    ApplicationArea = All;
                }
                field("To Time"; Rec."To Time")
                {
                    ApplicationArea = All;
                }
                field(Venue; Rec.Venue)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Style = Attention;
                    StyleExpr = true;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Applicant)
            {
                Caption = 'Applicant';
                action("Send Regret Alert")
                {
                    ApplicationArea = All;
                    Caption = 'Send Regret Alert';
                    Image = SendMail;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin

                        //IF CONFIRM('Send this Requisition for Approval?',TRUE)=FALSE THEN EXIT;
                        if not Confirm(Text003, false) then exit;

                        Rec.TestField(Rec.Qualified, true);
                        HRJobApplications.SetRange(HRJobApplications."Job Application No.", Rec."Job Application No.");
                        CurrPage.SetSelectionFilter(HRJobApplications);
                        if HRJobApplications.Find('-') then
                            //GET E-MAIL PARAMETERS FOR JOB APPLICATIONS
                            HREmailParameters.Reset;
                        HREmailParameters.SetRange(HREmailParameters."Associate With", HREmailParameters."associate with"::"Regret Notification");
                        if HREmailParameters.Find('-') then begin
                            repeat
                                Recipients.add(HRJobApplications."E-Mail");
                                CcRecipients.Add(HREmailParameters.Recipients);
                                HRJobApplications.TestField(HRJobApplications."E-Mail");
                                smtp.Create(
    Recipients,                                  // To recipient
    HREmailParameters.Subject,                                   // Subject
    'Dear ' + HRJobApplications."First Name" + ',<br><br>' +     // Body (HTML)
    HREmailParameters.Body + ' ' + HRJobApplications."Job Applied for Description" +
    ' applied on ' + Format(Rec."Date Applied") + '.<br><br>' +
    HREmailParameters."Body 2" + '<br><br>' +
    'Kind Regards,<br>' + HREmailParameters."Sender Name",
    true,                                                        // HTML format
    Recipients,                                  // Recipients (again, if helper requires)
    CcRecipients                                                 // Optional CC
);

                                //HREmailParameters."Body 2"+' '+ FORMAT("Date Applied")+'. '+
                                // HREmailParameters.Body,TRUE);
                                EMAIL.Send(smtp, Enum::"Email Scenario"::Default);

                            until HRJobApplications.Next = 0;

                            Message('All Unqualified  candidates have been sent regret alerts');
                        end;
                    end;
                }
            }
        }
    }

    var
        Text001: label 'Are you sure you want to Upload Applicants Details to the Employee Card?';
        Text002: label 'Are you sure you want to Send this Interview invitation?';
        HRJobApplications: Record "HR Job Applications";
        smtp: Codeunit "Email Message";
        EMAIL: Codeunit Email;
        Recipients: List of [text];
        CcRecipients: List of [text];
        bccRecipients: List of [text];
        CTEXTURL: Text[30];
        HREmailParameters: Record "HR E-Mail Parameters";
        Text003: label 'Are you sure you want to Send Regret Notification?';
}

