#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532590 "Agency Setup"
{
    ApplicationArea = All;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Agency Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Max Withdrawal Count"; Rec."Max Withdrawal Count")
                {
                    ApplicationArea = All;
                }
                field("Max Deposit Count"; Rec."Max Deposit Count")
                {
                    ApplicationArea = All;
                }
                field("Max Withdrawal Amount"; Rec."Max Withdrawal Amount")
                {
                    ApplicationArea = All;
                }
                field("Max Deposit Amount"; Rec."Max Deposit Amount")
                {
                    ApplicationArea = All;
                }
                field("Registration Field 1 Caption"; Rec."Registration Field 1 Caption")
                {
                    ApplicationArea = All;
                }
                field("Registration Field 2 Caption"; Rec."Registration Field 2 Caption")
                {
                    ApplicationArea = All;
                }
                field("Registration Field 3 Caption"; Rec."Registration Field 3 Caption")
                {
                    ApplicationArea = All;
                }
                field("Registration Field 4 Caption"; Rec."Registration Field 4 Caption")
                {
                    ApplicationArea = All;
                }
                field("Registration Field 5 Caption"; Rec."Registration Field 5 Caption")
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

