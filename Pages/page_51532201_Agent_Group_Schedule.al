#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532201 "Agent Group Schedule"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Agent Group Schedule";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No"; Rec."Document No")
                {
                    ApplicationArea = All;
                }
                field("Group Code"; Rec."Group Code")
                {
                    ApplicationArea = All;
                }
                field("Total Group Loan Paid"; Rec."Total Group Loan Paid")
                {
                    ApplicationArea = All;
                }
                field("Total Group Loan UnPaid"; Rec."Total Group Loan UnPaid")
                {
                    ApplicationArea = All;
                }
                field("Total Group Savings Paid"; Rec."Total Group Savings Paid")
                {
                    ApplicationArea = All;
                }
                field("Total Savings Paid"; Rec."Total Savings Paid")
                {
                    ApplicationArea = All;
                }
                field("Total Group Paid Amount"; Rec."Total Group Paid Amount")
                {
                    ApplicationArea = All;
                }
                field("GroupTransaction Verified By"; Rec."GroupTransaction Verified By")
                {
                    ApplicationArea = All;
                }
                field("Group Verifier Phone Number"; Rec."Group Verifier Phone Number")
                {
                    ApplicationArea = All;
                }
                field("Group Trans Init Time"; Rec."Group Trans Init Time")
                {
                    ApplicationArea = All;
                }
                field("Group Trans Posting Time"; Rec."Group Trans Posting Time")
                {
                    ApplicationArea = All;
                }
                field("Group Present Members"; Rec."Group Present Members")
                {
                    ApplicationArea = All;
                }
                field("Group Absent Members"; Rec."Group Absent Members")
                {
                    ApplicationArea = All;
                }
                field("Group Remarks"; Rec."Group Remarks")
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
                field("Posted By"; Rec."Posted By")
                {
                    ApplicationArea = All;
                }
                field("Date Posted"; Rec."Date Posted")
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

