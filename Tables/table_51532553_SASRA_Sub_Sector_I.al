#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532553 "SASRA Sub Sector I"
{

    fields
    {
        field(1;"Main Code";Code[20])
        {
        }
        field(2;"Sub Code";Code[20])
        {
        }
        field(3;Description;Text[50])
        {
        }
    }

    keys
    {
        key(Key1;"Main Code","Sub Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
