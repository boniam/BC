#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532589 "Tender Subpage"
{
    PageType = ListPart;
    SourceTable = "Tender Plan Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Stage; Rec.Stage)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Planned start date"; Rec."Planned start date")
                {
                    ApplicationArea = All;
                }
                field("Planned end date"; Rec."Planned end date")
                {
                    ApplicationArea = All;
                }
                field("Planned duration"; Rec."Planned duration")
                {
                    ApplicationArea = All;
                }
                field("Actual start date"; Rec."Actual start date")
                {
                    ApplicationArea = All;
                }
                field("Actual Duration"; Rec."Actual Duration")
                {
                    ApplicationArea = All;
                }
                field("Actual end date"; Rec."Actual end date")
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

