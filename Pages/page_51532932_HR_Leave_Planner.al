#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532932 "HR Leave Planner"
{
    ApplicationArea = All;
    PageType = ListPart;
    SourceTable = "HR Leave Planner Lines";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Staff No."; Rec."Staff No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Staff Name"; Rec."Staff Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(January; Rec.January)
                {
                    ApplicationArea = All;
                }
                field(Feburuary; Rec.Feburuary)
                {
                    ApplicationArea = All;
                }
                field(March; Rec.March)
                {
                    ApplicationArea = All;
                }
                field(April; Rec.April)
                {
                    ApplicationArea = All;
                }
                field(May; Rec.May)
                {
                    ApplicationArea = All;
                }
                field(June; Rec.June)
                {
                    ApplicationArea = All;
                }
                field(July; Rec.July)
                {
                    ApplicationArea = All;
                }
                field(August; Rec.August)
                {
                    ApplicationArea = All;
                }
                field(September; Rec.September)
                {
                    ApplicationArea = All;
                }
                field(October; Rec.October)
                {
                    ApplicationArea = All;
                }
                field(November; Rec.November)
                {
                    ApplicationArea = All;
                }
                field(December; Rec.December)
                {
                    ApplicationArea = All;
                }
                field(Year; Rec.Year)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Shortcut Dimension 3 Code"; Rec."Shortcut Dimension 3 Code")
                {
                    ApplicationArea = All;
                }
                field("Shortcut Dimension 4 Code"; Rec."Shortcut Dimension 4 Code")
                {
                    ApplicationArea = All;
                }
                field("Document Number"; Rec."Document Number")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

