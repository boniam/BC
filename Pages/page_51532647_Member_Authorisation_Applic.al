#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532647 "Member Authorisation Applic"
{
    AutoSplitKey = true;
    CardPageID = "Member Authorisation Appl Card";
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    LinksAllowed = false;
    PageType = List;
    SourceTable = "Member Authorization Applic";

    layout
    {
        area(content)
        {
            repeater(Control9)
            {
                field(Names; Rec.Names)
                {
                    ApplicationArea = All;
                }
                field("ID Number"; Rec."ID Number")
                {
                    ApplicationArea = All;
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                    ApplicationArea = All;
                }
                field("Make Withdrawals"; Rec."Make Withdrawals")
                {
                    ApplicationArea = All;
                }
                field("Apply Loans"; Rec."Apply Loans")
                {
                    ApplicationArea = All;
                }
                field(UnAuthorize; Rec.UnAuthorize)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        //*
        UpdateControl;
    end;

    trigger OnOpenPage()
    begin
        //*
        UpdateControl;
    end;


    procedure UpdateControl()
    var
        MemberAppl: Record "Member Application";
    begin

        if MemberAppl.Get(Rec."Account No") then begin
            case MemberAppl.Status of
                MemberAppl.Status::Pending, MemberAppl.Status::Approved, MemberAppl.Status::Rejected, MemberAppl.Status::Created:
                    begin
                        CurrPage.Editable := false;
                    end;

                MemberAppl.Status::Open:
                    begin
                        CurrPage.Editable := true;
                    end;
            end;
        end;
    end;
}

