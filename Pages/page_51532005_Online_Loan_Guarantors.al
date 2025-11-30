#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532005 "Online Loan Guarantors"
{
    DelayedInsert = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Online Loan Guarantors New";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Loan Application No"; Rec."Loan Application No")
                {
                    ApplicationArea = All;
                }
                field("Guarantor No."; Rec."Guarantor No.")
                {
                    ApplicationArea = All;
                }
                field("Guarantor Names"; Rec."Guarantor Names")
                {
                    ApplicationArea = All;
                }
                field("Guarantor ID No"; Rec."Guarantor ID No")
                {
                    ApplicationArea = All;
                }
                field("Guarantor Phone"; Rec."Guarantor Phone")
                {
                    ApplicationArea = All;
                }
                field("Guarantor Email"; Rec."Guarantor Email")
                {
                    ApplicationArea = All;
                }
                field("Guarantor Amount"; Rec."Guarantor Amount")
                {
                    ApplicationArea = All;
                }
                field(Approved; Rec.Approved)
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

