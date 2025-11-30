#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532355 "Membership Closure List"
{
    ApplicationArea = All;
    CardPageID = "Membership Closure";
    Editable = false;
    PageType = List;
    SourceTable = "Membership closure";
    UsageCategory = Tasks;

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
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field("Member Name"; Rec."Member Name")
                {
                    ApplicationArea = All;
                }
                field("Closing Date"; Rec."Closing Date")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
                field("Total Loan"; Rec."Total Loan")
                {
                    ApplicationArea = All;
                }
                field("Total Interest"; Rec."Total Interest")
                {
                    ApplicationArea = All;
                }
                field("Member Savings"; Rec."Member Savings")
                {
                    ApplicationArea = All;
                }
                field("Closure Type"; Rec."Closure Type")
                {
                    ApplicationArea = All;
                }
                field("Application Date"; Rec."Application Date")
                {
                    ApplicationArea = All;
                }
                field("Deposit Refundable"; Rec."Deposit Refundable")
                {
                    ApplicationArea = All;
                }
                field(Remarks; Rec.Remarks)
                {
                    ApplicationArea = All;
                }
                field("Close Account"; Rec."Close Account")
                {
                    ApplicationArea = All;
                }
                field("Loans Option"; Rec."Loans Option")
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

