#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532069 "HR Leave Applicaitons Factbox"
{
    PageType = CardPart;
    SourceTable = "HR Employees";

    layout
    {
        area(content)
        {
            label(Control1102755011)
            {
                ApplicationArea = All;
                CaptionClass = Text1;
                Style = StrongAccent;
                StyleExpr = true;
            }
            field("No."; REC."No.")
            {
                ApplicationArea = All;
            }
            field("First Name"; Rec."First Name")
            {
                ApplicationArea = All;
            }
            field("Middle Name"; Rec."Middle Name")
            {
                ApplicationArea = All;
            }
            field("Last Name"; Rec."Last Name")
            {
                ApplicationArea = All;
            }
            field("Job Title"; Rec."Job Title")
            {
                ApplicationArea = All;
            }
            field(Status; REC.Status)
            {
                ApplicationArea = All;
            }
            field("E-Mail"; REC."E-Mail")
            {
                ApplicationArea = All;
            }
            label(Control1102755005)
            {
                ApplicationArea = All;
                Style = StrongAccent;
                StyleExpr = true;
            }
            label(Control1102755012)
            {
                ApplicationArea = All;
                CaptionClass = Text2;
                Style = StrongAccent;
                StyleExpr = true;
            }
            field("Total Leave Taken"; Rec."Total Leave Taken")
            {
                ApplicationArea = All;
            }
            field("Total (Leave Days)"; REC."Total (Leave Days)")
            {
                ApplicationArea = All;
            }
            field("Cash - Leave Earned"; REC."Cash - Leave Earned")
            {
                ApplicationArea = All;
            }
            field("Allocated Leave Days"; Rec."Allocated Leave Days")
            {
                ApplicationArea = All;
            }
            field("Annual Leave Account"; Rec."Annual Leave Account")
            {
                ApplicationArea = All;
            }
            field("Compassionate Leave Acc."; REC."Compassionate Leave Acc.")
            {
                ApplicationArea = All;
            }
            field("Maternity Leave Acc."; REC."Maternity Leave Acc.")
            {
                ApplicationArea = All;
            }
            field("Paternity Leave Acc."; REC."Paternity Leave Acc.")
            {
                ApplicationArea = All;
            }
            field("Sick Leave Acc."; REC."Sick Leave Acc.")
            {
                ApplicationArea = All;
            }
            field("Study Leave Acc"; Rec."Study Leave Acc")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    var
        Text1: label 'Employee Details';
        Text2: label 'Employeee Leave Details';
        Text3: Label 'Missing';
}


