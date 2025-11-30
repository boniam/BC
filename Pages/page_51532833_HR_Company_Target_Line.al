#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532833 "HR Company Target Line"
{
    PageType = List;
    SourceTable = "HR Company Target Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    ApplicationArea = All;
                }
                field("Appraisal No"; Rec."Appraisal No")
                {
                    ApplicationArea = All;
                }
                field("Perspective Code"; Rec."Perspective Code")
                {
                    ApplicationArea = All;
                }
                field("Perspective Description"; Rec."Perspective Description")
                {
                    ApplicationArea = All;
                }
                field("Targeted Score"; Rec."Targeted Score")
                {
                    ApplicationArea = All;
                }
                field("Perspective type"; Rec."Perspective type")
                {
                    ApplicationArea = All;
                }
                field("Achieved Score"; Rec."Achieved Score")
                {
                    ApplicationArea = All;
                }
                field("Unachieved Targets"; Rec."Unachieved Targets")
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

