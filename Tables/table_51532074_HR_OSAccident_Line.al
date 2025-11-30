#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532074 "HR OSAccident Line"
{

    fields
    {
        field(1;"Code";Code[10])
        {
        }
        field(2;"Accident No";Code[10])
        {
        }
        field(4;Description;Text[100])
        {
        }
    }

    keys
    {
        key(Key1;"Code","Accident No")
        {
            Clustered = true;
        }
        key(Key2;"Accident No")
        {
        }
    }

    fieldgroups
    {
    }
}
