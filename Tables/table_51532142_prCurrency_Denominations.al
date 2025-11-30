#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532142 "prCurrency Denominations"
{

    fields
    {
        field(1;"Currency Code";Code[10])
        {
        }
        field(2;"Denomination Value";Decimal)
        {
        }
        field(3;"Denomination Name";Text[30])
        {
        }
    }

    keys
    {
        key(Key1;"Currency Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
