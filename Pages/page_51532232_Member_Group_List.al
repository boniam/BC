#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532232 "Member Group List"
{
    ApplicationArea = All;
    CardPageID = "Member Group";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = Members;
    SourceTableView = where("Group Account" = const(true));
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
                field("ID No."; Rec."ID No.")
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
                field("Passport No."; Rec."Passport No.")
                {
                    ApplicationArea = All;
                }
                field("Payroll/Staff No./Farm No."; Rec."Payroll/Staff No./Farm No.")
                {
                    ApplicationArea = All;
                    Caption = 'Staff No./Farm No.';
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;
                }
                field("Employer Code"; Rec."Employer Code")
                {
                    ApplicationArea = All;
                }
                field("Dividend Payment Method"; Rec."Dividend Payment Method")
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
}

