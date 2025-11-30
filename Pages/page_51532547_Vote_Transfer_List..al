#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532547 "Vote Transfer List."
{
    ApplicationArea = All;
    CardPageID = "Vote Transfer";
    DeleteAllowed = false;
    Editable = false;
    PageType = Card;
    SourceTable = "Vote Transfer";
    SourceTableView = where(Posted = const(false));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1102760000)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field("Source Vote"; Rec."Source Vote")
                {
                    ApplicationArea = All;
                }
                field("Destination Vote"; Rec."Destination Vote")
                {
                    ApplicationArea = All;
                }
                field("Budget Name"; Rec."Budget Name")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Source Dimension 1"; Rec."Source Dimension 1")
                {
                    ApplicationArea = All;
                }
                field("Destination Dimension 1"; Rec."Destination Dimension 1")
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
                field("Raised By"; Rec."Raised By")
                {
                    ApplicationArea = All;
                }
                field("Raised Date"; Rec."Raised Date")
                {
                    ApplicationArea = All;
                }
                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                }
                field("Source Dimension 2"; Rec."Source Dimension 2")
                {
                    ApplicationArea = All;
                }
                field("Destination Dimension 2"; Rec."Destination Dimension 2")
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
        }
    }
}

