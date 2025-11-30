#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532141 "prPayroll Type"
{
    PageType = List;
    SourceTable = "prPayroll Type";

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                field("Payroll Code"; Rec."Payroll Code")
                {
                    ApplicationArea = All;
                }
                field("Payroll Name"; Rec."Payroll Name")
                {
                    ApplicationArea = All;
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                }
                field("Period Length"; Rec."Period Length")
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

