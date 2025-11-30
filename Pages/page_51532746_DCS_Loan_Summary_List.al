#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532746 "DCS Loan Summary List"
{
    PageType = List;
    SourceTable = "DCS Loan Summary";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                }
                field("Loan No"; Rec."Loan No")
                {
                    ApplicationArea = All;
                }
                field("Loan Product Type"; Rec."Loan Product Type")
                {
                    ApplicationArea = All;
                }
                field("Issue Date"; Rec."Issue Date")
                {
                    ApplicationArea = All;
                }
                field("Loan Amount"; Rec."Loan Amount")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Balance"; Rec."Outstanding Balance")
                {
                    ApplicationArea = All;
                }
                field("Total Paid"; Rec."Total Paid")
                {
                    ApplicationArea = All;
                }
                field("Expected Repayment"; Rec."Expected Repayment")
                {
                    ApplicationArea = All;
                }
                field("Last Update Date"; Rec."Last Update Date")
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

