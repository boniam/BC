#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532623 "Performance Attributes1"
{

    fields
    {
        field(1;Attribute;Code[50])
        {
        }
        field(2;Description;Text[250])
        {
        }
        field(3;Target;Decimal)
        {
        }
        field(4;Weight;Decimal)
        {
        }
        field(5;"Additonal Comments";Text[250])
        {
        }
    }

    keys
    {
        key(Key1;Attribute)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
