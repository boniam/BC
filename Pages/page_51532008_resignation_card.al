#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532008 "resignation card"
{
    PageType = Card;
    SourceTable = Resignation;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Resignation ID"; Rec."Resignation ID")
                {
                    ApplicationArea = All;
                }
                field("Employee Code"; Rec."Employee Code")
                {
                    ApplicationArea = All;
                }
                field("Employees Names"; Rec."Employees Names")
                {
                    ApplicationArea = All;
                }
                field("Resignation Reason"; Rec."Resignation Reason")
                {
                    ApplicationArea = All;
                }
                field("Applicationo Date"; Rec."Applicationo Date")
                {
                    ApplicationArea = All;
                }
                field("Resign Due Date"; Rec."Resign Due Date")
                {
                    ApplicationArea = All;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1000000009; MyNotes)
            {
            }
        }
    }

    actions
    {
    }
}

