#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532541 "Overtime Claim Lines"
{
    PageType = ListPart;
    SourceTable = "Overtime Claim Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                }
                field("Work Description/Reason"; Rec."Work Description/Reason")
                {
                    ApplicationArea = All;
                }
                field("Overtime Type"; Rec."Overtime Type")
                {
                    ApplicationArea = All;
                }
                field("Time From"; Rec."Time From")
                {
                    ApplicationArea = All;
                }
                field("Time To"; Rec."Time To")
                {
                    ApplicationArea = All;
                }
                field("No. of Hours"; Rec."No. of Hours")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Amount; Rec.Amount)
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

