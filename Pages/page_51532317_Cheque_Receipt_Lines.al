#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532317 "Cheque Receipt Lines"
{
    PageType = List;
    SourceTable = "Cheque Issue Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Cheque Serial No"; Rec."Cheque Serial No")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Un pay Code"; Rec."Un pay Code")
                {
                    ApplicationArea = All;
                }
                field(Interpretation; Rec.Interpretation)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Unpay Date"; Rec."Unpay Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Un Pay Charge Amount"; Rec."Un Pay Charge Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Family Account No."; Rec."Family Account No.")
                {
                    ApplicationArea = All;
                    Caption = 'Family Account No';
                    Editable = false;
                }
                field("Date _Refference No."; Rec."Date _Refference No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Code"; Rec."Transaction Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

