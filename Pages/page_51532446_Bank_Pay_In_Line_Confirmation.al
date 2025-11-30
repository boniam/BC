#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532446 "Bank Pay In Line Confirmation"
{
    PageType = ListPart;
    SourceTable = "Bank Slip Line";
    SourceTableView = where(Vaulted = const(false));

    layout
    {
        area(content)
        {
            repeater(Control1102758000)
            {
                field(Select; Rec.Select)
                {
                    ApplicationArea = All;
                    Caption = 'Confirmed';
                }
                field("Bank Slip No."; Rec."Bank Slip No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cheque No"; Rec."Cheque No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Drawers Name"; Rec."Drawers Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Cheque Date"; Rec."Cheque Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
            }
        }
    }

    actions
    {
    }

    var
        BHeader: Record "Bank Slip";
}

