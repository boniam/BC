table 51532476 "CRB Details"
{
    Caption = 'CRB Details';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No"; Integer)
        {
            Caption = 'Entry No';
        }
        field(2; "Account No."; Code[100])
        {
            Caption = 'Account No.';
        }
        field(3; "Account Status"; Code[100])
        {
            Caption = 'Account Status';
        }
        field(4; "Current Balance"; Decimal)
        {
            Caption = 'Current Balance';
        }
        field(5; "Date Opened"; Code[100])
        {
            Caption = 'Date Opened';
        }
        field(6; "Days in Arrears"; Integer)
        {
            Caption = 'Days in Arrears';
        }
        field(7; "Delinquency Code"; Code[100])
        {
            Caption = 'Delinquency Code';
        }
        field(8; highest_days_in_arrears; Integer)
        {
            Caption = 'highest_days_in_arrears';
        }
        field(9; is_your_account; Boolean)
        {
            Caption = 'is_your_account';
        }
        field(10; last_payment_amount; Decimal)
        {
            Caption = 'last_payment_amount';
        }
        field(11; last_payment_date; Code[100])
        {
            Caption = 'last_payment_date';
        }
        field(12; loaded_at; Code[100])
        {
            Caption = 'loaded_at';
        }
        field(13; original_amount; Decimal)
        {
            Caption = 'original_amount';
        }
        field(14; overdue_balance; Decimal)
        {
            Caption = 'overdue_balance';
        }
        field(15; overdue_date; Code[100])
        {
            Caption = 'overdue_date';
        }
        field(16; product_type_id; Integer)
        {
            Caption = 'product_type_id';
        }
        field(17; "Id No."; Text[10])
        {
            Caption = 'Id No.';
        }
        field(18; "Reference Date"; Date)
        {
            Caption = 'Reference Date';
        }
    }
    keys
    {
        key(PK; "Entry No")
        {
            Clustered = true;
        }
    }
}
