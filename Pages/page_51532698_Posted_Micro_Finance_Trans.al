#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532698 "Posted Micro_Finance_Trans"
{
    ApplicationArea = All;
    CardPageID = Micro_Fin_Transactions;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = Micro_Fin_Transactions;
    SourceTableView = where(Posted = filter(true));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                }
                field("Transaction Time"; Rec."Transaction Time")
                {
                    ApplicationArea = All;
                }
                field("Group Code"; Rec."Group Code")
                {
                    ApplicationArea = All;
                }
                field("Group Name"; Rec."Group Name")
                {
                    ApplicationArea = All;
                }
                field(Amount; rec.Amount)
                {
                    ApplicationArea = All;
                }
                field(Posted; rec.Posted)
                {
                    ApplicationArea = All;
                }
                field("Posted By"; Rec."Posted By")
                {
                    ApplicationArea = All;
                }
                field("Transacting Branch"; Rec."Transacting Branch")
                {
                    ApplicationArea = All;
                }
                label(Control1)
                {
                    ApplicationArea = All;
                    Editable = true;
                    Enabled = true;
                    //TODO rec.Image = Receipt;
                    // rec.QuickEntry = true;
                    StyleExpr = true;
                }
            }
        }
    }

    actions
    {
    }
}


