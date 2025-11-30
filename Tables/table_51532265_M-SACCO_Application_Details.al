#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532265 "M-SACCO Application Details"
{

    fields
    {
        field(1; "Application No"; Code[30])
        {
            NotBlank = true;
            TableRelation = "M-SACCO Applications";
        }
        field(2; "Account Type"; Option)
        {
            Caption = 'Account Type';
            NotBlank = true;
            OptionCaption = ',Creditor';
            OptionMembers = ,Creditor;
        }
        field(3; "Account No."; Code[20])
        {
            Caption = 'Account No.';
            NotBlank = true;
            TableRelation = "Savings Accounts"."No." where("Loan Disbursement Account" = const(true));

            trigger OnValidate()
            begin


                case "Account Type" of
                // //TODO  "account type"::Creditor:
                //     begin
                //       Cust.Get("Account No.");
                //     Description := Cust.Name;
                // end;
                // //TODO"account type"::Creditor:
                // begin
                //     Cust.Get("Account No.");
                //     Description := Cust.Name;
                // end;
                end;
            end;
        }
        field(4; Description; Text[50])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Application No", "Account Type", "Account No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Cust: Record "Savings Accounts";
        Sav: Record "Savings Accounts";
}
