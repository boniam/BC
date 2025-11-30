#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532931 "HR Related Job Qualification"
{
    PageType = List;
    SourceTable = "HR Job Related Requirements";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Qualification ID"; Rec."Qualification ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Qualification Type"; Rec."Qualification Type")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Qualification Code"; Rec."Qualification Code")
                {
                    ApplicationArea = All;
                }
                field("Qualification Description"; Rec."Qualification Description")
                {
                    ApplicationArea = All;
                }
                field("Minimum Score"; Rec."Minimum Score")
                {
                    ApplicationArea = All;
                }
                field("Maximum Score"; Rec."Maximum Score")
                {
                    ApplicationArea = All;
                }
                field(Relevant; Rec.Relevant)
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

