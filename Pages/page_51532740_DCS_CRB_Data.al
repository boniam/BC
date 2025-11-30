#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532740 "DCS CRB Data"
{
    PageType = List;
    SourceTable = "DCS CRB Data";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(NationalID; Rec.NationalID)
                {
                    ApplicationArea = All;
                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                }
                field("Account Ref"; Rec."Account Ref")
                {
                    ApplicationArea = All;
                }
                field("Listing Sector"; Rec."Listing Sector")
                {
                    ApplicationArea = All;
                }
                field("Credit Score"; Rec."Credit Score")
                {
                    ApplicationArea = All;
                }
                field("Loan Amount"; Rec."Loan Amount")
                {
                    ApplicationArea = All;
                }
                field("Overdue Amount"; Rec."Overdue Amount")
                {
                    ApplicationArea = All;
                }
                field("Days in Arrears"; Rec."Days in Arrears")
                {
                    ApplicationArea = All;
                }
                field("Last Query Date"; Rec."Last Query Date")
                {
                    ApplicationArea = All;
                }
                field("Last Query Time"; Rec."Last Query Time")
                {
                    ApplicationArea = All;
                }
                field("Query Reason"; Rec."Query Reason")
                {
                    ApplicationArea = All;
                }
                field("Date of Listing"; Rec."Date of Listing")
                {
                    ApplicationArea = All;
                }
                field("Mobile Phone No"; Rec."Mobile Phone No")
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

