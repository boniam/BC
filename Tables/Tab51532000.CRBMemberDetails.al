table 51533004 "CRB Member Details"
{
    Caption = 'CRB Member Details';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Account No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Account Status"; Code[20])
        {
            DataClassification = ToBeClassified;
            // OptionMembers = Closed,Open;
        }
        field(3; "Current Balance"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Date Opened"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Days in Arrears"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Delinquency Code"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "highest_days_in_arrears"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "is_your_account"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "last_payment_amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "last_payment_date"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "loaded_at"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "original_amount"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "overdue_balance"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "overdue_date"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "product_type_id"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Entry No"; Integer)
        {
            AutoIncrement = true;
        }
        field(17; "Credit Score"; Text[30])
        {

        }
        field(18; "PPI Month"; Code[20])
        {

        }
        field(19; "PPI Rank"; Text[30])
        {

        }
        field(20; PPI; Text[30])
        {

        }
        field(21; "Identity Number"; Code[20])
        {

        }
        field(22; "Reference Date"; Date)
        {

        }
        field(23; "Pdf Report Content"; Blob)
        {
            //Subtype = Bitmap;
        }
    }
    keys
    {
        key(PK; "Entry No", "Account No.", "Identity Number")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
    end;
}
