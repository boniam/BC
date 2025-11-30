#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532143 "prVehicle Categories"
{

    fields
    {
        field(1;"Category Code";Code[10])
        {
        }
        field(2;Description;Text[50])
        {
        }
        field(3;"Vehicle Value";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Category Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
