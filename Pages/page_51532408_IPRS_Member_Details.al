#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532408 "IPRS Member Details"
{
    PageType = CardPart;
    SourceTable = "M-SACCO Virtual Registrations";

    layout
    {
        area(content)
        {
            field("IPRS Names"; Rec."IPRS Names")
            {
                ApplicationArea = All;
            }
            field("Telephone No"; Rec."Telephone No")
            {
                ApplicationArea = All;
            }
            field("Id No"; Rec."Id No")
            {
                ApplicationArea = All;
            }
            field("Date of Birth2"; Rec."Date of Birth2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("Date of Birth"; Rec."Date of Birth")
            {
                ApplicationArea = All;
                Visible = true;
            }
            field(Gender; Rec.Gender)
            {
                ApplicationArea = All;
            }
            field(MyImage; Rec.MyImage)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        //NOW
    end;
}

