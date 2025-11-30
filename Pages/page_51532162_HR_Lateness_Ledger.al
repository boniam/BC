#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532162 "HR Lateness Ledger"
{
    PageType = List;
    SourceTable = "HR Lateness Ledger";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field("Date of Entry"; Rec."Date of Entry")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Time; Rec.Time)
                {
                    ApplicationArea = All;
                }
                field(Absent; Rec.Absent)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }
}

