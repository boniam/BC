#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532588 "Work Plan Card"
{
    DeleteAllowed = false;
    PageType = Card;
    SourceTable = "Tender Plan Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("Workplan Code"; Rec."Workplan Code")
                {
                    ApplicationArea = All;
                }
                field("Workplan Description"; Rec."Workplan Description")
                {
                    ApplicationArea = All;
                }
                field("Procurement Method"; Rec."Procurement Method")
                {
                    ApplicationArea = All;
                }
                field("Procurement Method Name"; Rec."Procurement Method Name")
                {
                    ApplicationArea = All;
                }
            }
            part(Control9; "Tender Subpage")
            {
                SubPageLink = "Tender No." = field("No.");
            }
        }
    }

    actions
    {
    }
}

