#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532079 "Hr Leave Planner Lines"
{
    PageType = ListPart;
    SourceTable = "HR Leave Planner Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Staff No."; Rec."Staff No.")
                {
                    ApplicationArea = All;
                }
                field("Staff Name"; Rec."Staff Name")
                {
                    ApplicationArea = All;
                }
                field(January; Rec.January)
                {
                    ApplicationArea = All;
                    DrillDown = true;
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 1);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(Feburuary; Rec.Feburuary)
                {
                    ApplicationArea = All;
                    Editable = true;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 2);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(March; Rec.March)
                {
                    ApplicationArea = All;
                    Editable = true;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 3);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(April; Rec.April)
                {
                    ApplicationArea = All;
                    Editable = true;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 4);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(May; Rec.May)
                {
                    ApplicationArea = All;
                    Editable = true;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 5);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(June; Rec.June)
                {
                    ApplicationArea = All;
                    Editable = true;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 6);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(July; Rec.July)
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 7);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(August; Rec.August)
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 8);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(September; Rec.September)
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 9);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(October; Rec.October)
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 10);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(November; Rec.November)
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 11);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
                field(December; Rec.December)
                {
                    ApplicationArea = All;

                    trigger OnDrillDown()
                    begin
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown."Employee No", Rec."Staff No.");
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Month, 12);
                        LeavePlannerDrillDown.SetRange(LeavePlannerDrillDown.Year, Rec.Year);

                        Page.Run(0, LeavePlannerDrillDown);
                    end;
                }
            }
        }
    }

    actions
    {
    }

    var
        LeavePlannerDrillDown: Record "HR Leave Planner Drill";
}

