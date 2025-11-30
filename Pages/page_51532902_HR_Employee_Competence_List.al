#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532902 "HR Employee Competence List"
{
    PageType = List;
    SourceTable = "HR Employee Competence";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Competence Code"; Rec."Competence Code")
                {
                    ApplicationArea = All;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Competency Score"; Rec."Competency Score")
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

