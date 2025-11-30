#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532030 "HR Job Requirement Lines"
{
    PageType = List;
    SourceTable = "HR Job Requirements";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                field("Qualification Type"; Rec."Qualification Type")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Qualification Code"; Rec."Qualification Code")
                {
                    ApplicationArea = All;
                    Importance = Promoted;
                }
                field("Qualification Description"; Rec."Qualification Description")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Importance = Promoted;
                }
                field("Minimum Score"; Rec."Minimum Score")
                {
                    ApplicationArea = All;
                }
                field("Maximum Score"; Rec."Maximum Score")
                {
                    ApplicationArea = All;
                }
                field(Control4; Rec."Related Qualification")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Action3)
            {
                ApplicationArea = All;
                Caption = 'Related Qualification';
                Image = JobLines;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "HR Related Job Qualification";
                RunPageLink = "Qualification ID" = field("Qualification Code"),
                              "Qualification Type" = field("Qualification Type");
            }
        }
    }
}

