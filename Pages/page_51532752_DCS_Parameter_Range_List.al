#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532752 "DCS Parameter Range List"
{
    PageType = List;
    SourceTable = "DCS Parameter Range";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(RangeID; Rec.RangeID)
                {
                    ApplicationArea = All;
                }
                field("Parameter Code"; Rec."Parameter Code")
                {
                    ApplicationArea = All;
                }
                field("Range MIN"; Rec."Range MIN")
                {
                    ApplicationArea = All;
                }
                field("Range MAX"; Rec."Range MAX")
                {
                    ApplicationArea = All;
                }
                field("Evaluation Method"; Rec."Evaluation Method")
                {
                    ApplicationArea = All;
                }
                field("Evaluation Factor"; Rec."Evaluation Factor")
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

