#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532256 "EFT Transfer Lines"
{
    PageType = ListPart;
    SourceTable = "EFT Transfer Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                    ValuesAllowed = Savings;
                }
                field("Source Account No."; Rec."Account No.")
                {
                    ApplicationArea = All;
                }
                field("Source Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                }
                field("Member No."; Rec."Member No.")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Charge Amount"; Rec."Charge Amount")
                {
                    ApplicationArea = All;
                }
                field("Don't Charge"; Rec."Don't Charge")
                {
                    ApplicationArea = All;
                }
                field("Amount Text"; Rec."Amount Text")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Bank Code"; Rec."Bank Code")
                {
                    ApplicationArea = All;
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    ApplicationArea = All;
                }
                field("External Account No."; Rec."External Account No.")
                {
                    ApplicationArea = All;
                    Caption = 'Destination Account No.';
                }
                field("External Account Name"; Rec."External Account Name")
                {
                    ApplicationArea = All;
                    Caption = 'Destination Account Name';
                }
                field("Over Drawn"; Rec."Over Drawn")
                {
                    ApplicationArea = All;
                }
                field("Standing Order No"; Rec."Standing Order No")
                {
                    ApplicationArea = All;
                }
                field("Standing Order Register No"; Rec."Standing Order Register No")
                {
                    ApplicationArea = All;
                }
                field("Multiple Accounts"; Rec."Multiple Accounts")
                {
                    ApplicationArea = All;
                }
                field("Excise Duty"; Rec."Excise Duty")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Account Type" := Rec."account type"::Savings;
    end;
}

