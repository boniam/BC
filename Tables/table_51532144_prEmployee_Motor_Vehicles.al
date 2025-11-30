#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532144 "prEmployee Motor Vehicles"
{

    fields
    {
        field(1;"Employee Code";Code[10])
        {
        }
        field(2;"Vehicle Category";Code[10])
        {
        }
        field(3;"Vehicle Value";Decimal)
        {
        }
        field(4;"Is Leased";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Employee Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
