#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532639 "Msacco Paybill Keywords List"
{
    ApplicationArea = All;
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "M-SACCO Paybill Keywords";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    ApplicationArea = All;
                }
                field(Keyword; Rec.Keyword)
                {
                    ApplicationArea = All;
                }
                field("Loan Code"; Rec."Loan Code")
                {
                    ApplicationArea = All;
                }
                field("Destination Type"; Rec."Destination Type")
                {
                    ApplicationArea = All;
                }
                field(Account; Rec.Account)
                {
                    ApplicationArea = All;
                }
                field("Mobile Phone No."; Rec."Mobile Phone No.")
                {
                    ApplicationArea = All;
                }
                field("Recruited By12"; Rec."Recruited By12")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Recruited By Name12"; Rec."Recruited By Name12")
                {
                    ApplicationArea = All;
                }
                field("Recruited by Name"; Rec."Recruited by Name")
                {
                    ApplicationArea = All;
                }
                field("Recruited By Type"; Rec."Recruited By Type")
                {
                    ApplicationArea = All;
                }
                field("Recruited By"; Rec."Recruited By")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin

        Editapage2 := false;
        UserSetup.Reset;
        UserSetup.SetRange("User ID", UserId);
        UserSetup.SetRange("Edit Paybill", true);
        if not UserSetup.Find('-') then begin
            CurrPage.Editable := false;
            //Editapage2:=TRUE;
        end;
    end;

    var
        UserSetup: Record "User Setup";
        Editapage2: Boolean;
}

