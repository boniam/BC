#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532743 "DCS Member Transaction List"
{
    PageType = List;
    SourceTable = "DCS Member Transaction";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Member No"; Rec."Member No")
                {
                    ApplicationArea = All;
                }
                field("Last Update"; Rec."Last Update")
                {
                    ApplicationArea = All;
                }
                field(Basic; Rec.Basic)
                {
                    ApplicationArea = All;
                }
                field("Gross Salary"; Rec."Gross Salary")
                {
                    ApplicationArea = All;
                }
                field(Earnings; Rec.Earnings)
                {
                    ApplicationArea = All;
                }
                field(Deductions; Rec.Deductions)
                {
                    ApplicationArea = All;
                }
                field("Net Pay"; Rec."Net Pay")
                {
                    ApplicationArea = All;
                }
                field("Loan Balance"; Rec."Loan Balance")
                {
                    ApplicationArea = All;
                }
                field("Expected Loan Repayment"; Rec."Expected Loan Repayment")
                {
                    ApplicationArea = All;
                }
                field("Last Repayment Date"; Rec."Last Repayment Date")
                {
                    ApplicationArea = All;
                }
                field("Total Loan Repayments"; Rec."Total Loan Repayments")
                {
                    ApplicationArea = All;
                }
                field("Number of Active Loans"; Rec."Number of Active Loans")
                {
                    ApplicationArea = All;
                }
                field("Date of Join"; Rec."Date of Join")
                {
                    ApplicationArea = All;
                }
                field(Loan; Rec.Loan)
                {
                    ApplicationArea = All;
                }
                field("Default Status"; Rec."Default Status")
                {
                    ApplicationArea = All;
                }
                field("Standing Orders"; Rec."Standing Orders")
                {
                    ApplicationArea = All;
                }
                field("Direct Debits"; Rec."Direct Debits")
                {
                    ApplicationArea = All;
                }
                field("Deposits Contribution"; Rec."Deposits Contribution")
                {
                    ApplicationArea = All;
                }
                field("Loan Repayment Frequency"; Rec."Loan Repayment Frequency")
                {
                    ApplicationArea = All;
                }
                field("Loans Borrowing History"; Rec."Loans Borrowing History")
                {
                    ApplicationArea = All;
                }
                field("Deposit Guaranteed"; Rec."Deposit Guaranteed")
                {
                    ApplicationArea = All;
                }
                field("Share Capital"; Rec."Share Capital")
                {
                    ApplicationArea = All;
                }
                field(Defaulter; Rec.Defaulter)
                {
                    ApplicationArea = All;
                }
                field("Last Deposit Date"; Rec."Last Deposit Date")
                {
                    ApplicationArea = All;
                }
                field("MSACCO Trans Ferquency"; Rec."MSACCO Trans Ferquency")
                {
                    ApplicationArea = All;
                }
                field("MSACCO Last Trans Date"; Rec."MSACCO Last Trans Date")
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

