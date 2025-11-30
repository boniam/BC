#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532431 "Bank Pay In Slip List"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Bank Slip";

    layout
    {
        area(content)
        {
            repeater(Control1102758000)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field("Source Dimension 1 Name"; Rec."Source Dimension 1 Name")
                {
                    ApplicationArea = All;
                    Caption = 'Source Depot';
                }
                field("Source Dimension 2 Name"; Rec."Source Dimension 2 Name")
                {
                    ApplicationArea = All;
                    Caption = 'Source Department';
                }
                field("From Account Name"; Rec."From Account Name")
                {
                    ApplicationArea = All;
                }
                field("Destination Dimension 1 Name"; Rec."Destination Dimension 1 Name")
                {
                    ApplicationArea = All;
                    Caption = 'Destination Depot Name';
                }
                field("Destination Dimension 2 Name"; Rec."Destination Dimension 2 Name")
                {
                    ApplicationArea = All;
                    Caption = 'Destination Department Name';
                }
                field("To Account Name"; Rec."To Account Name")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        CurrPage.LookupMode := true;
    end;
}

