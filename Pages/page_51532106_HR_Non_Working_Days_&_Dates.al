#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532106 "HR Non Working Days & Dates"
{
    Caption = 'HR Non Working Dates';
    PageType = ListPart;
    SourceTable = "HR Non Working Days & Dates";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field(Reason; Rec.Reason)
                {
                    ApplicationArea = All;
                }
                field(Recurring; Rec.Recurring)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    var
        DayOfWeek_Visible: Boolean;
        DateVisible: Boolean;
        HRCalendar: Record "HR Leave Calendar";
        ReasonVisible: Boolean;
}

