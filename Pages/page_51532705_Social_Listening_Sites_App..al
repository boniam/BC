#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532705 "Social Listening Sites App."
{
    PageType = List;
    SourceTable = "Social Listening Sites App.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control6; Notes)
            {
            }
            systempart(Control7; MyNotes)
            {
            }
            systempart(Control8; Links)
            {
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        if MemberApplication.Get(Rec."Account No.") then begin
            if MemberApplication.Status <> MemberApplication.Status::Open then
                CurrPage.Editable := false
            else
                CurrPage.Editable := true;
        end;
    end;

    var
        MemberApplication: Record "Member Application";
}

