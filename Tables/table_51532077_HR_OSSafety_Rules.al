#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532077 "HR OSSafety Rules"
{

    fields
    {
        field(1;"Safety No";Code[10])
        {
        }
        field(2;"Safety Rules";Text[200])
        {
        }
        field(3;"Accident No.";Code[10])
        {
            TableRelation = "HR OSAccident"."Accident No";
        }
    }

    keys
    {
        key(Key1;"Safety No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Safety No","Safety Rules")
        {
        }
    }
}
