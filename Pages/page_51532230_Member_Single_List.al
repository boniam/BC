#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532230 "Member Single List"
{
    ApplicationArea = All;
    CardPageID = "Member Single";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = Members;
    SourceTableView = where("Group Account" = const(false));
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control13)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("First Name"; Rec."First Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Second Name"; Rec."Second Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Last Name"; Rec."Last Name")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ValuesAllowed = New, Active, Frozen, "Withdrawal Application", Deceased, Defaulter, Closed;
                }
                field(Classification; Rec.Classification)
                {
                    ApplicationArea = All;
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                }
                field("Passport No."; Rec."Passport No.")
                {
                    ApplicationArea = All;
                }
                field("Payroll/Staff No./Farm No."; Rec."Payroll/Staff No./Farm No.")
                {
                    ApplicationArea = All;
                    Caption = 'Staff No./Farm No.';
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                }
                field("Dividend Payment Method"; Rec."Dividend Payment Method")
                {
                    ApplicationArea = All;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Membership Type"; Rec."Membership Type")
                {
                    ApplicationArea = All;
                }
                field("Old Member No."; Rec."Old Member No.")
                {
                    ApplicationArea = All;
                }
                field("Group Account"; Rec."Group Account")
                {
                    ApplicationArea = All;
                }
                field("Group Account No."; Rec."Group Account No.")
                {
                    ApplicationArea = All;
                }
                field(Source; Rec.Source)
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
        //MK
        Members.Reset;
        Members.SetRange(Members."No.", Rec."No.");
        Members.SetFilter(Members."Payroll/Staff No./Farm No.", '%1', '*MM');
        if Members.Find('-') then begin
            if UserSetup.Get(UserId) then begin
                if UserSetup."Staff/Farm No" <> Rec."Payroll/Staff No./Farm No." then
                    if UserSetup."Allow Viewing of SavingsAccts" = false then
                        Error('You are not permitted!')
            end else
                CurrPage.Editable := true;
        end;

        if UserSetup.Get(UserId) then begin
            if UserSetup."Allow Viewing of SavingsAccts" = true then
                CurrPage.Editable := true;
        end;




        // //MKEND
    end;

    var
        UserSetup: Record "User Setup";
        Members: Record Members;
}

