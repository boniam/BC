#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532111 "HR OSIncident List"
{
    ApplicationArea = All;
    CardPageID = "HR OSIncident Card";
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "HR OSIncident";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Incident No"; Rec."Incident No")
                {
                    ApplicationArea = All;
                }
                field("Incident Description"; Rec."Incident Description")
                {
                    ApplicationArea = All;
                }
                field("Type of Incident"; Rec."Type of Incident")
                {
                    ApplicationArea = All;
                }
                field("Date of Incident"; Rec."Date of Incident")
                {
                    ApplicationArea = All;
                }
                field(Time; Rec.Time)
                {
                    ApplicationArea = All;
                }
                field("Date Notification Received"; Rec."Date Notification Received")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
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

