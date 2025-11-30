#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532851 "HR Job Interview Factbo"
{
    PageType = List;
    SourceTable = "HR Job Interview";

    layout
    {
        area(content)
        {
            field("Interview Description"; Rec."Interview Description")
            {
                ApplicationArea = All;
            }
            field(Score; Rec.Score)
            {
                ApplicationArea = All;
            }
            field("Total Score"; Rec."Total Score")
            {
                ApplicationArea = All;
            }
            field(Comments; Rec.Comments)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

