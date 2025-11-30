#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532404 "CRM Application List"
{
    CardPageID = "CRM Application Card";
    DeleteAllowed = true;
    Editable = true;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = "CRM Application";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Application Form No."; Rec."Application Form No.")
                {
                    ApplicationArea = All;
                }
                field("Captured By"; Rec."Captured By")
                {
                    ApplicationArea = All;
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field(Created; Rec.Created)
                {
                    ApplicationArea = All;
                }
                field("Application Type"; Rec."Application Type")
                {
                    ApplicationArea = All;
                }
                field("Member Name"; Rec."Member Name")
                {
                    ApplicationArea = All;
                }
                field(Time; Rec.Time)
                {
                    ApplicationArea = All;
                }
                field(Source; Rec.Source)
                {
                    ApplicationArea = All;
                }
                field("Product Factory"; Rec."Product Factory")
                {
                    ApplicationArea = All;
                }
                field("Payroll No."; Rec."Payroll No.")
                {
                    ApplicationArea = All;
                }
                field("ID No."; Rec."ID No.")
                {
                    ApplicationArea = All;
                }
                field("Certificate No."; Rec."Certificate No.")
                {
                    ApplicationArea = All;
                }
                field("Amount On"; Rec."Amount On")
                {
                    ApplicationArea = All;
                }
                field("Amount Off"; Rec."Amount Off")
                {
                    ApplicationArea = All;
                }
                field("Requested Amount"; Rec."Requested Amount")
                {
                    ApplicationArea = All;
                }
                field("Closure Type"; Rec."Closure Type")
                {
                    ApplicationArea = All;
                }
                field("Buyer No."; Rec."Buyer No.")
                {
                    ApplicationArea = All;
                }
                field("Buyer ID No."; Rec."Buyer ID No.")
                {
                    ApplicationArea = All;
                }
                field(Adviced; Rec.Adviced)
                {
                    ApplicationArea = All;
                }
                field("Date Adviced"; Rec."Date Adviced")
                {
                    ApplicationArea = All;
                }
                field("Time Adviced"; Rec."Time Adviced")
                {
                    ApplicationArea = All;
                }
                field("Adviced By"; Rec."Adviced By")
                {
                    ApplicationArea = All;
                }
                field("Modification Type"; Rec."Modification Type")
                {
                    ApplicationArea = All;
                }
                field("Shedule Type"; Rec."Shedule Type")
                {
                    ApplicationArea = All;
                }
                field("In coming Guarantor No."; Rec."In coming Guarantor No.")
                {
                    ApplicationArea = All;
                }
                field("Replaced Guarantor No."; Rec."Replaced Guarantor No.")
                {
                    ApplicationArea = All;
                }
                field("Temp. Name"; Rec."Temp. Name")
                {
                    ApplicationArea = All;
                }
                field(Case360_Docs; Rec.Case360_Docs)
                {
                    ApplicationArea = All;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = All;
                }
                field("Approval Status"; Rec."Approval Status")
                {
                    ApplicationArea = All;
                }
                field("Loan status"; Rec."Loan status")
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

