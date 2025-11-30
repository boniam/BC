#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532014 "Approval Agent Application Two"
{
    ApplicationArea = All;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Agent Applications Two";
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Agent Code"; Rec."Agent Code")
                {
                    ApplicationArea = All;
                }
                field("Date Entered"; Rec."Date Entered")
                {
                    ApplicationArea = All;
                }
                field("Time Entered"; Rec."Time Entered")
                {
                    ApplicationArea = All;
                }
                field("Entered By"; Rec."Entered By")
                {
                    ApplicationArea = All;
                }
                field("Document Serial No"; Rec."Document Serial No")
                {
                    ApplicationArea = All;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                }
                field("Customer ID No"; Rec."Customer ID No")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field("Mobile No"; Rec."Mobile No")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = All;
                }
                field("Rejection Reason"; Rec."Rejection Reason")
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
                field("Approved By"; Rec."Approved By")
                {
                    ApplicationArea = All;
                }
                field("Date Rejected"; Rec."Date Rejected")
                {
                    ApplicationArea = All;
                }
                field("Time Rejected"; Rec."Time Rejected")
                {
                    ApplicationArea = All;
                }
                field("Rejected By"; Rec."Rejected By")
                {
                    ApplicationArea = All;
                }
                field("Sent To Server"; Rec."Sent To Server")
                {
                    ApplicationArea = All;
                }
                field("No. Series"; Rec."No. Series")
                {
                    ApplicationArea = All;
                }
                field("1st Approval By"; Rec."1st Approval By")
                {
                    ApplicationArea = All;
                }
                field("Date 1st Approval"; Rec."Date 1st Approval")
                {
                    ApplicationArea = All;
                }
                field("Time First Approval"; Rec."Time First Approval")
                {
                    ApplicationArea = All;
                }
                field("Withdrawal Limit Code"; Rec."Withdrawal Limit Code")
                {
                    ApplicationArea = All;
                }
                field("Withdrawal Limit Amount"; Rec."Withdrawal Limit Amount")
                {
                    ApplicationArea = All;
                }
                field(Account; Rec.Account)
                {
                    ApplicationArea = All;
                }
                field("Name of the Proposed Agent"; Rec."Name of the Proposed Agent")
                {
                    ApplicationArea = All;
                }
                field("Date of Birth"; Rec."Date of Birth")
                {
                    ApplicationArea = All;
                }
                field("Type of Business"; Rec."Type of Business")
                {
                    ApplicationArea = All;
                }
                field("Place of Business"; Rec."Place of Business")
                {
                    ApplicationArea = All;
                }
                field("Business/Work Experience"; Rec."Business/Work Experience")
                {
                    ApplicationArea = All;
                }
                field("Name of Banker"; Rec."Name of Banker")
                {
                    ApplicationArea = All;
                }
                field("PIN(KRA)"; Rec."PIN(KRA)")
                {
                    ApplicationArea = All;
                }
                field("Internal Agent"; Rec."Internal Agent")
                {
                    ApplicationArea = All;
                }
                field(NewApps; Rec.NewApps)
                {
                    ApplicationArea = All;
                }
                field("Comm Account"; Rec."Comm Account")
                {
                    ApplicationArea = All;
                }
                field("Device ID"; Rec."Device ID")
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

