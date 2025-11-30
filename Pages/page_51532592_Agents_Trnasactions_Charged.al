#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532592 "Agents Trnasactions Charged"
{
    ApplicationArea = All;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Agent Transactions Charged";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No"; Rec."Entry No")
                {
                    ApplicationArea = All;
                }
                field("Document No"; Rec."Document No")
                {
                    ApplicationArea = All;
                }
                field("Total Commission"; Rec."Total Commission")
                {
                    ApplicationArea = All;
                }
                field("Sacco Commission"; Rec."Sacco Commission")
                {
                    ApplicationArea = All;
                }
                field("Agent Comission"; Rec."Agent Comission")
                {
                    ApplicationArea = All;
                }
                field("Vendor Commission"; Rec."Vendor Commission")
                {
                    ApplicationArea = All;
                }
                field("Date Logged"; Rec."Date Logged")
                {
                    ApplicationArea = All;
                }
                field("Time Logged"; Rec."Time Logged")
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

