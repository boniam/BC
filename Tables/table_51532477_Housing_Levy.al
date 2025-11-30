#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532477 "Housing Levy"
{

    fields
    {
        field(1;"Code";Code[100])
        {
        }
        field(2;"Employee %";Decimal)
        {
        }
        field(3;"Emplyer %";Decimal)
        {
        }
        field(4;"Employer g/l acc";Code[100])
        {
            TableRelation = "G/L Account";
        }
        field(5;"Employee g/l acc";Code[100])
        {
            TableRelation = "G/L Account";
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
