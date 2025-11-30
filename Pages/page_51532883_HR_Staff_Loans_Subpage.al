#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532883 "HR Staff Loans Subpage"
{
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = ListPart;
    SourceTable = "HR Staff Loan Request";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                }
                field("Request Date"; Rec."Request Date")
                {
                    ApplicationArea = All;
                }
                field("Loan Type"; Rec."Loan Type")
                {
                    ApplicationArea = All;
                }
                field("Emp No."; Rec."Emp No.")
                {
                    ApplicationArea = All;
                }
                field("Emp Name"; Rec."Emp Name")
                {
                    ApplicationArea = All;
                }
                field("Amount Approved"; Rec."Amount Approved")
                {
                    ApplicationArea = All;
                }
                field("Amount Disbursed"; Rec."Amount Disbursed")
                {
                    ApplicationArea = All;
                }
                field("Undisbursed Amount"; Rec."Undisbursed Amount")
                {
                    ApplicationArea = All;
                }
                field("Amount to Disperse"; Rec."Amount to Disperse")
                {
                    ApplicationArea = All;
                }
                field("Loan Disbursement Date"; Rec."Loan Disbursement Date")
                {
                    ApplicationArea = All;
                }
                field("No of Instalments"; Rec."No of Instalments")
                {
                    ApplicationArea = All;
                }
                field(Balance; Rec.Balance)
                {
                    ApplicationArea = All;
                }
                field("Repayment Method"; Rec."Repayment Method")
                {
                    ApplicationArea = All;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                }
                field(Selected; Rec.Selected)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    var
        AmountToDisbEditable: Boolean;


    procedure UpdateControl()
    begin
        if Rec."Amount Approved" = Rec."Amount Disbursed" then
            AmountToDisbEditable := true
        else
            AmountToDisbEditable := false
    end;
}

