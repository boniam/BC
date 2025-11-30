#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532696 Micro_Fin_Schedule
{
    DeleteAllowed = false;
    PageType = ListPart;
    SourceTable = Micro_Fin_Schedules;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Account Number"; Rec."Account Number")
                {
                    ApplicationArea = All;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Balance"; Rec."Outstanding Balance")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Expected Principle Amount"; Rec."Expected Principle Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Expected Principle Amount';
                    Editable = false;
                    Enabled = true;
                    Visible = true;
                }
                field("Expected Interest"; Rec."Expected Interest")
                {
                    ApplicationArea = All;
                }
                field("Expected Penalty Charge"; Rec."Expected Penalty Charge")
                {
                    ApplicationArea = All;
                }
                field("Shares Capital"; Rec."Shares Capital")
                {
                    ApplicationArea = All;
                }
                field("Deposit Savings"; Rec."Deposit Savings")
                {
                    ApplicationArea = All;
                }
                field("Registration Fee"; Rec."Registration Fee")
                {
                    ApplicationArea = All;
                }
                field("Withdrawable Savings"; Rec."Withdrawable Savings")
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

