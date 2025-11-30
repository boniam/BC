#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532648 "Delegates Payment Line List"
{
    PageType = ListPart;
    SourceTable = "Delegate Payment Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field("Delegate MNO."; Rec."Delegate MNO.")
                {
                    ApplicationArea = All;
                }
                field("Delegate Name"; Rec."Delegate Name")
                {
                    ApplicationArea = All;
                }
                field("Tariff Code"; Rec."Tariff Code")
                {
                    ApplicationArea = All;
                }
                field("Amount Payable"; Rec."Amount Payable")
                {
                    ApplicationArea = All;
                }
                field(Position; Rec.Position)
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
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

