#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532570 "Workplan List"
{
    ApplicationArea = All;
    CardPageID = "Work Plan Card";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Reports,Functions';
    SourceTable = Workplan;
    SourceTableView = where("Last Year" = filter(false));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                field("Workplan Code"; Rec."Workplan Code")
                {
                    ApplicationArea = All;
                }
                field("Workplan Description"; Rec."Workplan Description")
                {
                    ApplicationArea = All;
                    Caption = 'Workplan Description';
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1000000002; Outlook)
            {
            }
            systempart(Control1000000000; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Visible = false;
                action("Workplan Activities")
                {
                    ApplicationArea = All;
                    Caption = 'Workplan Activities';
                    Image = List;
                    Promoted = true;
                    PromotedCategory = Category4;
                    RunObject = Page "Workplan Activities";
                    RunPageLink = "Workplan Code" = field("Workplan Code");
                    RunPageMode = Edit;
                }
                action(Print)
                {
                    ApplicationArea = All;
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin

                        Rec.Reset;
                        Rec.SetFilter(Rec."Workplan Code", Rec."Workplan Code");
                        Report.Run(Report::"W/P Report", true, true, Rec);
                        Rec.Reset;

                    end;
                }
            }
        }
    }
}

