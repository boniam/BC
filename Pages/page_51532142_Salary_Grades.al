#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532142 "Salary Grades"
{
    PageType = List;
    SourceTable = "Salary Grades";

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                field("Salary Grade"; Rec."Salary Grade")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Minimum Amount"; Rec."Minimum Amount")
                {
                    ApplicationArea = All;
                }
                field("Maxmum Amount"; Rec."Maxmum Amount")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Salary Notches")
            {
                Caption = 'Salary Notches';
                action(Notch)
                {
                    ApplicationArea = All;
                    Caption = 'Notch';
                    Image = NumberGroup;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Salary Notches";
                    RunPageLink = "Salary Grade" = field("Salary Grade");
                }
            }
        }
    }
}

