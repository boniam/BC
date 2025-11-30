#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532582 "Workplan Budget Creation"
{
    PageType = List;
    SourceTable = "Procur. Plan Budget Allocation";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Analysis Area"; Rec."Analysis Area")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    Caption = 'Workplan Code';
                }
                field("Current G/L Budget"; Rec."Current G/L Budget")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Current Item Budget"; Rec."Current Item Budget")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Business Unit"; Rec."Business Unit")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field("Budget Dimension 1 Code"; Rec."Budget Dimension 1 Code")
                {
                    ApplicationArea = All;
                    Caption = 'Budget Dimension 1 Code';
                    Enabled = FieldsEditable;
                    Visible = FieldsEditable;
                }
                field("Budget Dimension 2 Code"; Rec."Budget Dimension 2 Code")
                {
                    ApplicationArea = All;
                    Caption = 'Budget Dimension 2 Code';
                    Enabled = FieldsEditable;
                    Visible = FieldsEditable;
                }
                field("Budget Dimension 3 Code"; Rec."Budget Dimension 3 Code")
                {
                    ApplicationArea = All;
                    Caption = 'Budget Dimension 3 Code';
                    Enabled = FieldsEditable;
                    Visible = FieldsEditable;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("Period Type"; Rec."Period Type")
                {
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
                field(Overwrite; Rec.Overwrite)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Process)
            {
                ApplicationArea = All;
                Caption = 'Process';
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Rec."Start Date");
                    Rec.TestField(Rec."End Date");
                    if Confirm('Process Allocation?', false) = false then begin
                        Error('Processing Aborted');
                        exit;
                    end else begin
                        fnProcessAllocation;
                    end;
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        Budget.Reset;
        Budget.SetRange(Budget."Workplan Code", Rec.Name);
        if Budget.Find('-') then begin
            //Check if the budget dimension 1 is to be enabled
            if Budget."Budget Dimension 1 Code" = '' then begin
                FieldsEditable := false;
            end
            else begin
                FieldsEditable := true;
            end;
            if Budget."Budget Dimension 2 Code" = '' then begin
                FieldsEditable := false;
            end
            else begin
                FieldsEditable := true;
            end;
            if Budget."Budget Dimension 3 Code" = '' then begin
                FieldsEditable := false;
            end
            else begin
                FieldsEditable := true;
            end;
        end;
    end;

    var
        Budget: Record Workplan;
        FieldsEditable: Boolean;
        BudgetAllocation: Codeunit "WP Budget Allocation";


    procedure fnProcessAllocation()
    begin
        Rec.SetRange(Rec."Line No.", Rec."Line No.");
        BudgetAllocation.CreateBudgetFromWorkplan(Rec);
    end;
}

