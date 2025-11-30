#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532128 "prBank SFI"
{

    fields
    {
        field(1;"Line Code";Code[10])
        {
        }
        field(2;"SFI Header";Text[150])
        {
        }
        field(3;"SFI Body";Text[150])
        {
        }
        field(4;"SFI Footer";Text[150])
        {
        }
    }

    keys
    {
        key(Key1;"Line Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
