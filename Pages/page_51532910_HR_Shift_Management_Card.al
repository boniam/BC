#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532910 "HR Shift Management Card"
{
    PageType = Card;
    SourceTable = "HR Shift Management";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Shift Type"; Rec."Shift Type")
                {
                    ApplicationArea = All;
                }
                field("Shift Pattern"; Rec."Shift Pattern")
                {
                    ApplicationArea = All;
                }
                field("Start Date/Time"; Rec."Start Date/Time")
                {
                    ApplicationArea = All;
                }
                field("End Date/Time"; Rec."End Date/Time")
                {
                    ApplicationArea = All;
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                }
                field("Assigned Employees"; Rec."Assigned Employees")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control12; Outlook)
            {
            }
            systempart(Control13; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

