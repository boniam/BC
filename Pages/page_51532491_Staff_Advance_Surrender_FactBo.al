#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532491 "Staff Advance Surrender FactBo"
{
    PageType = CardPart;
    SourceTable = "Staff Advanc Surrender Details";

    layout
    {
        area(content)
        {
            field("Line No."; Rec."Line No.")
            {
                ApplicationArea = All;
            }
            field("Surrender Doc No."; Rec."Surrender Doc No.")
            {
                ApplicationArea = All;
            }
            field("STRSUBSTNO('%1',BudgetaryControl.PaneMgt(Rec,0))"; StrSubstNo('%1', BudgetaryControl.PaneMgt(Rec, 0)))
            {
                ApplicationArea = All;
                Caption = 'Budgeted Amount';
            }
            field("STRSUBSTNO('%1',BudgetaryControl.PaneMgt(Rec,2))"; StrSubstNo('%1', BudgetaryControl.PaneMgt(Rec, 2)))
            {
                ApplicationArea = All;
                Caption = 'Committed Amount';
            }
            field("STRSUBSTNO('%1',BudgetaryControl.PaneMgt(Rec,1))"; StrSubstNo('%1', BudgetaryControl.PaneMgt(Rec, 1)))
            {
                ApplicationArea = All;
                Caption = 'Actual Amount';
            }
            field("STRSUBSTNO('%1',BudgetaryControl.PaneMgt(Rec,0)-BudgetaryControl.PaneMgt(Rec,2)-BudgetaryControl.PaneMgt(Rec,1))"; StrSubstNo('%1', BudgetaryControl.PaneMgt(Rec, 0) - BudgetaryControl.PaneMgt(Rec, 2) - BudgetaryControl.PaneMgt(Rec, 1)))
            {
                ApplicationArea = All;
                Caption = 'Balance';
            }
            field("Amount LCY"; Rec."Amount LCY")
            {
                ApplicationArea = All;
                Caption = 'Line Amount';
            }
        }
    }

    actions
    {
    }

    var
        BudgetaryControl: Codeunit "Budgetary Control";
}

