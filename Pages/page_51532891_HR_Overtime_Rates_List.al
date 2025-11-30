#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532891 "HR Overtime Rates List"
{
    ApplicationArea = All;
    PageType = List;
    SourceTable = "HR Overtime Rates";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Conversion Type"; Rec."Conversion Type")
                {
                    ApplicationArea = All;
                }
                field("Extra Hours Rate"; Rec."Extra Hours Rate")
                {
                    ApplicationArea = All;
                }
                field("Weekend Hours Rate"; Rec."Weekend Hours Rate")
                {
                    ApplicationArea = All;
                }
                field("Holiday Hours Rate"; Rec."Holiday Hours Rate")
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control8; Outlook)
            {
            }
            systempart(Control9; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

