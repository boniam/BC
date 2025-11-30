#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532919 "HR All users Role Centre"
{
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control6)
            {
                systempart(Control5; Outlook)
                {
                }
            }
            group(Control4)
            {
                systempart(Control2; Links)
                {
                }
                systempart(Control1; MyNotes)
                {
                }
            }
        }
    }

    actions
    {
        area(embedding)
        {
            group(ActionGroup8)
            {
                Caption = 'Staff Applications Role Centre';
                action("Overtime  Application")
                {
                    ApplicationArea = All;
                    Caption = 'Overtime  Application';
                    RunObject = Page "HR Overtime List";
                    RunPageView = where(Status = const(New));
                }
                action("Training Application")
                {
                    ApplicationArea = All;
                    Caption = 'Training Application';
                    RunObject = Page "HR Emp Training Appl. Req List";
                    RunPageView = where(Status = const(New));
                }
                action("Medical Claim Application")
                {
                    ApplicationArea = All;
                    Caption = 'Medical Claim Application';
                    RunObject = Page "HR Medical Claims List";
                }
                action("Transport Request")
                {
                    ApplicationArea = All;
                    Caption = 'Transport Request';
                    RunObject = Page "HR Transport Requests List";
                }
                action("Leave Application")
                {
                    ApplicationArea = All;
                    Caption = 'Leave Application';
                    RunObject = Page "HR Leave Applications List";
                }
                action(Appraisal)
                {
                    ApplicationArea = All;
                    Caption = 'Appraisal';
                    RunObject = Page "HR 360 Appraisals List - TS";
                    RunPageView = where(Status = const(Open));
                }
            }
        }
    }
}

