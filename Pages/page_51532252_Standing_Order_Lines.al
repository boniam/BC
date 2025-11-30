#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532252 "Standing Order Lines"
{
    PageType = ListPart;
    SourceTable = "Standing Order Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Destination Account Type"; Rec."Destination Account Type")
                {
                    ApplicationArea = All;
                    ValuesAllowed = Internal, External, Credit;
                }
                field("Destination Account No."; Rec."Destination Account No.")
                {
                    ApplicationArea = All;
                }
                field("Destination Account Name"; Rec."Destination Account Name")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Loan No."; Rec."Loan No.")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Bank Code"; Rec."Bank Code")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        DestinationTypeControl;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Destination Account Type" := Rec."destination account type"::External;
    end;

    var
        BankEdit: Boolean;
        BranchEdit: Boolean;
        BankAccountNo: Boolean;


    procedure DestinationTypeControl()
    begin
        case Rec."Destination Account Type" of
            Rec."destination account type"::External:
                begin
                    BankEdit := true;
                    BranchEdit := true;
                    BankAccountNo := true;
                end;

            Rec."destination account type"::Internal, Rec."destination account type"::Credit:
                begin
                    BankEdit := false;
                    BranchEdit := false;
                    BankAccountNo := false;
                end;
        end;
    end;
}

