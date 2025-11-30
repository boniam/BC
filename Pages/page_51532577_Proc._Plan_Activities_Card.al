#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532577 "Proc. Plan Activities Card"
{
    Caption = 'Procurement Plan Activities Card';
    PageType = List;
    SourceTable = "Workplan Activities";

    layout
    {
        area(content)
        {
            repeater(Control1102756000)
            {
                IndentationColumn = ActivitiesIndent;
                IndentationControls = "Activity Description";
                field("Activity Code"; Rec."Activity Code")
                {
                    ApplicationArea = All;
                }
                field("Activity Description"; Rec."Activity Description")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Default RFP Code"; Rec."Default RFP Code")
                {
                    ApplicationArea = All;
                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Totaling; Rec.Totaling)
                {
                    ApplicationArea = All;
                }
                // field("Procurement Method Code"; Rec."Procurement Method Code")
                // {
                //     ApplicationArea = All;
                // }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Workplan Code"; Rec."Workplan Code")
                {
                    ApplicationArea = All;
                }
                field("Converted to Budget"; Rec."Converted to Budget")
                {
                    ApplicationArea = All;
                }
                field("Strategic Plan Code"; Rec."Strategic Plan Code")
                {
                    ApplicationArea = All;
                }
                field("Strategic Plan Desc"; Rec."Strategic Plan Desc")
                {
                    ApplicationArea = All;
                }
                field("Medium term Plan Code"; Rec."Medium term Plan Code")
                {
                    ApplicationArea = All;
                }
                field("Medium term  Plan Desc"; Rec."Medium term  Plan Desc")
                {
                    ApplicationArea = All;
                }
                field("PC Code"; Rec."PC Code")
                {
                    ApplicationArea = All;
                }
                field("PC Name"; Rec."PC Name")
                {
                    ApplicationArea = All;
                }
                field(Indentation; Rec.Indentation)
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Convert)
            {
                ApplicationArea = All;
                Caption = 'Convert';
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    xRec."Converted to Budget" := false;
                    Workplan.Reset;
                    if Workplan.Find('-') then
                        Rec."Converted to Budget" := true;
                    repeat
                        Rec."Converted to Budget" := true;
                    until Workplan.Next = 0;
                    Rec.Modify;
                    //END;
                end;
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Indent Workplan")
                {
                    ApplicationArea = All;
                    Caption = 'Indent Workplan';
                    RunObject = Codeunit "Workplan Indent";
                }
                action("Import Workplan")
                {
                    ApplicationArea = All;
                    Caption = 'Import Workplan';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ActivitiesIndent := 0;
        WorkPlanCodeOnFormat;
        ActivitiesOnFormat;
        TypeOnFormat;
        TotalingOnFormat;
    end;

    var
        Workplan: Record Workplan;
        [InDataSet]
        "WorkPlan CodeEmphasize": Boolean;
        [InDataSet]
        ActivitiesEmphasize: Boolean;
        [InDataSet]
        ActivitiesIndent: Integer;
        [InDataSet]
        TypeEmphasize: Boolean;
        [InDataSet]
        TotalingEmphasize: Boolean;


    procedure SetSelection(var GLAcc: Record Workplan)
    begin
    end;


    procedure GetSelectionFilter(): Code[80]
    var
        GLAcc: Record Workplan;
        FirstAcc: Text[20];
        LastAcc: Text[20];
        SelectionFilter: Code[80];
        GLAccCount: Integer;
        More: Boolean;
    begin
    end;

    local procedure WorkPlanCodeOnFormat()
    begin
        "WorkPlan CodeEmphasize" := Rec."Account Type" <> Rec."account type"::Posting;
    end;

    local procedure ActivitiesOnFormat()
    begin
        ActivitiesIndent := Rec.Indentation;
        ActivitiesEmphasize := Rec."Account Type" <> Rec."account type"::Posting;
    end;

    local procedure TypeOnFormat()
    begin
        TypeEmphasize := Rec."Account Type" <> Rec."account type"::Posting;
    end;

    local procedure TotalingOnFormat()
    begin
        TotalingEmphasize := Rec."Account Type" <> Rec."account type"::Posting;
    end;
}

