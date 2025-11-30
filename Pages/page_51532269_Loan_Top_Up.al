#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532269 "Loan Top Up"
{
    PageType = List;
    SourceTable = "Loans Top up";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Loan Top Up"; Rec."Loan Top Up")
                {
                    ApplicationArea = All;
                }
                field("Client Code"; Rec."Client Code")
                {
                    ApplicationArea = All;
                }
                field("Loan Type"; Rec."Loan Type")
                {
                    ApplicationArea = All;
                }
                field("Principle Top Up"; Rec."Principle Top Up")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Interest Top Up"; Rec."Interest Top Up")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Total Top Up"; Rec."Total Top Up")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Monthly Repayment"; Rec."Monthly Repayment")
                {
                    ApplicationArea = All;
                }
                field("Interest Paid"; Rec."Interest Paid")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Balance"; Rec."Outstanding Balance")
                {
                    ApplicationArea = All;
                }
                field("Interest Rate"; Rec."Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("ID. NO"; Rec."ID. NO")
                {
                    ApplicationArea = All;
                }
                field(Commision; Rec.Commision)
                {
                    ApplicationArea = All;
                }
                field("One Month Interest"; Rec."One Month Interest")
                {
                    ApplicationArea = All;
                }
                field("Insurance rebate"; Rec."Insurance rebate")
                {
                    ApplicationArea = All;
                }
                field("Loan Account"; Rec."Loan Account")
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

