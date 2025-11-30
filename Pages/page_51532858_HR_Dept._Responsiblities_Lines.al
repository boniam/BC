#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532858 "HR Dept. Responsiblities Lines"
{
    PageType = List;
    SourceTable = "HR Dept. Responsibilities";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                field("Responsibility code"; Rec."Responsibility code")
                {
                    ApplicationArea = All;
                }
                field("Responsibility Description"; Rec."Responsibility Description")
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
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

