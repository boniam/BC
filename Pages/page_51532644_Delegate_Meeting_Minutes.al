#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532644 "Delegate Meeting Minutes"
{
    CardPageID = "Degate Meeting Minutes Card";
    PageType = List;
    SourceTable = "Delegates Meeting Minutes";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Meeting No."; Rec."Meeting No.")
                {
                    ApplicationArea = All;
                }
                field(Category; Rec.Category)
                {
                    ApplicationArea = All;
                }
                field(Subject; Rec.Subject)
                {
                    ApplicationArea = All;
                }
                field(Details; Rec.Details)
                {
                    ApplicationArea = All;
                }
                field(Feedback; Rec.Feedback)
                {
                    ApplicationArea = All;
                }
                field("Feedback By"; Rec."Feedback By")
                {
                    ApplicationArea = All;
                }
                field("Feedback Date"; Rec."Feedback Date")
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

