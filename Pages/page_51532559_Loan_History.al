#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532559 "Loan History"
{
    Editable = false;
    PageType = List;
    SourceTable = "Loan History";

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
                field("Loan Product Type"; Rec."Loan Product Type")
                {
                    ApplicationArea = All;
                }
                field("Loan Status"; Rec."Loan Status")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Interest"; Rec."Outstanding Interest")
                {
                    ApplicationArea = All;
                }
                field("Outstanding Balance"; Rec."Outstanding Balance")
                {
                    ApplicationArea = All;
                }
                field("Outanding Bill"; Rec."Outanding Bill")
                {
                    ApplicationArea = All;
                }
                field("Loan Issued Date"; Rec."Loan Issued Date")
                {
                    ApplicationArea = All;
                }
                field("Loan Expiry Date"; Rec."Loan Expiry Date")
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

