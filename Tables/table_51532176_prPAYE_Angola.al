#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532176 "prPAYE Angola"
{

    fields
    {
        field(1;"Tier Code";Integer)
        {
        }
        field(2;"Min. Amount";Decimal)
        {
        }
        field(3;"Max. Amount";Decimal)
        {
        }
        field(4;"Excess Amount";Decimal)
        {
        }
        field(5;Rate;Decimal)
        {
        }
        field(6;"Fixed Amount";Decimal)
        {
        }
        field(7;"Tax Code";Code[20])
        {
            TableRelation = "prTax Law".Code where (Blocked=filter(false));
        }
    }

    keys
    {
        key(Key1;"Tier Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
