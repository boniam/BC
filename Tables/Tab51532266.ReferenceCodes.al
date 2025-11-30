table 51533005 "Reference Codes"
{
    Caption = 'Reference Codes';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Reference Code"; Code[100])
        {
            Caption = 'Reference Code';
        }
        field(2; "Date Generated"; Date)
        {

        }
        field(3; "Time Generated"; Time)
        { }

    }
    keys
    {
        key(PK; "Reference Code")
        {
            Clustered = true;
        }
    }
}
