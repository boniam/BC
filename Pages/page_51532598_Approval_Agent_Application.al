#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532598 "Approval Agent Application"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Agent Applications Two";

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
                field(Name; REC.Name)
                {
                    ApplicationArea = All;
                }
                field("Mobile No"; Rec."Mobile No")
                {
                    ApplicationArea = All;
                }
                field("Approval Status"; Rec.Status)
                {
                    ApplicationArea = All;
                }
                field(Comments; REC.Comments)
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
                field("No. Series"; REC."No. Series")
                {
                    ApplicationArea = All;
                }
                field("1st Approval By"; REC."1st Approval By")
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
                field(Account; REC.Account)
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
                field("Business/Work Experience"; REC."Business/Work Experience")
                {
                    ApplicationArea = All;
                }
                field("Name of Banker"; Rec."Name of Banker")
                {
                    ApplicationArea = All;
                }
                field("PIN(KRA)"; REC."PIN(KRA)")
                {
                    ApplicationArea = All;
                }
                field(Branch; REC."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field(NewApps; REC.NewApps)
                {
                    ApplicationArea = All;
                }
                field("Comm Account"; Rec."Comm Account")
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

