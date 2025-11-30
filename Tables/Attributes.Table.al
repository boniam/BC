#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532440 Attributes
{
    DrillDownPageID = Attributes;
    LookupPageID = Attributes;

    fields
    {
        field(3;Attribute;Code[50])
        {
        }
        field(4;Description;Text[250])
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
