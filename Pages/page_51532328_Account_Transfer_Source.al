#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532328 "Account Transfer Source"
{
    PageType = ListPart;
    SourceTable = "Account Transfer Source";

    layout
    {
        area(content)
        {
            repeater(Control1102760000)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Source Account Type"; Rec."Source Account Type")
                {
                    ApplicationArea = All;
                    Caption = 'Account Type';
                }
                field("Source Account No."; Rec."Source Account No.")
                {
                    ApplicationArea = All;
                    Caption = 'Account No.';
                }
                field("Product Name"; Rec."Product Name")
                {
                    ApplicationArea = All;
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ApplicationArea = All;
                }
                field("Source Account Name"; Rec."Source Account Name")
                {
                    ApplicationArea = All;
                    Caption = 'Account Name';
                }
                field(Balance; Rec.Balance)
                {
                    ApplicationArea = All;
                }
                field("Available Balance"; Rec."Available Balance")
                {
                    ApplicationArea = All;
                }
                field("Source Transaction Type"; Rec."Source Transaction Type")
                {
                    ApplicationArea = All;
                    Caption = 'Transaction Type';
                }
                field("Source Loan No."; Rec."Source Loan No.")
                {
                    ApplicationArea = All;
                    Caption = 'Loan No.';
                }
                field("Source Amount"; Rec."Source Amount")
                {
                    ApplicationArea = All;
                    Caption = 'Source Amount';
                }
            }
        }
    }

    actions
    {
    }
}

