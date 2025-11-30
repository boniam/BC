#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532481 "Purchase Line Budget FactBox"
{
    PageType = CardPart;
    SourceTable = "Purchase Line";

    layout
    {
        area(content)
        {
            field("Line No."; Rec."Line No.")
            {
                ApplicationArea = All;
            }
            field("No."; Rec."No.")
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
            field("Line Amount"; Rec."Line Amount")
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

