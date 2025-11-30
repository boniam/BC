#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532286 "Change MPESA transactions List"
{
    CardPageID = "Mpesa Changes";
    DeleteAllowed = false;
    Editable = true;
    PageType = List;
    SourceTable = "M-PESA Change Transactions";
    SourceTableView = where(Status = filter(Open),
                            Status = filter(Pending));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    ApplicationArea = All;
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                }
                field("Initiated By"; Rec."Initiated By")
                {
                    ApplicationArea = All;
                }
                field("MPESA Receipt No"; Rec."MPESA Receipt No")
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                }
                field("New Account No"; Rec."New Account No")
                {
                    ApplicationArea = All;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = All;
                }
                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                }
                field("Date Approved"; Rec."Date Approved")
                {
                    ApplicationArea = All;
                }
                field("Time Approved"; Rec."Time Approved")
                {
                    ApplicationArea = All;
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                }
                field(Changed; Rec.Changed)
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field("Send For Approval By"; Rec."Send For Approval By")
                {
                    ApplicationArea = All;
                }
                field("Date Sent For Approval"; Rec."Date Sent For Approval")
                {
                    ApplicationArea = All;
                }
                field("Time Sent For Approval"; Rec."Time Sent For Approval")
                {
                    ApplicationArea = All;
                }
                field("Reasons for rejection"; Rec."Reasons for rejection")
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

