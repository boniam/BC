#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532780 "HR EffectedAsset Transfer List"
{
    ApplicationArea = All;
    CardPageID = "HR Effected Asset Transfer";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "HR Asset Transfer Header";
    SourceTableView = where(Transfered = const(true));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field("Current Holder"; Rec."Current Holder")
                {
                    ApplicationArea = All;
                }
                field("Asset to Transfer"; Rec."Asset to Transfer")
                {
                    ApplicationArea = All;
                }
                field("New Holder"; Rec."New Holder")
                {
                    ApplicationArea = All;
                }
                field(Transfered; Rec.Transfered)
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

