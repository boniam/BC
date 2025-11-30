#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532486 "Applied Bank Account Ledger2"
{

    fields
    {
        field(1;"Entry No.";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Bank Account No.";Code[20])
        {
            TableRelation = "Bank Account";
        }
        field(3;"Statement No.";Code[20])
        {
        }
        field(4;"Statement Line No.";Integer)
        {
        }
        field(5;"Ledger Entry No.";Integer)
        {
        }
        field(6;Amount;Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
