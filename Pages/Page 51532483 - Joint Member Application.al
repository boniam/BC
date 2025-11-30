page 51532958 "Joint Member Application"
{
    AutoSplitKey = true;
    CardPageID = "Joint Application Card";
    DelayedInsert = true;
    Editable = false;
    LinksAllowed = false;
    PageType = List;
    SourceTable = "Joint Member Application";

    layout
    {
        area(content)
        {
            repeater(Control9)
            {
                ShowCaption = false;
                field(Names; Rec.Names)
                {
                    ApplicationArea = All;
                }
                field("ID Number"; Rec."ID Number")
                {
                    ApplicationArea = All;
                }
                field("PIN Number"; Rec."PIN Number")
                {
                    ApplicationArea = All;
                }
                field("Staff/Payroll"; Rec."Staff/Payroll")
                {
                    ApplicationArea = All;
                    Caption = 'Staff/Payroll No';
                }
                field("Date Of Birth"; REc."Date Of Birth")
                {
                    ApplicationArea = All;
                }
                field("Expiry Date"; Rec."Expiry Date")
                {
                    ApplicationArea = All;
                }
                field(Signatory; Rec.Signatory)
                {
                    ApplicationArea = All;
                }
                field("Must Sign"; Rec."Must Sign")
                {
                    ApplicationArea = All;
                }
                field("Must be Present"; Rec."Must be Present")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec."Type")
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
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

