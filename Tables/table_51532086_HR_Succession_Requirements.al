#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532086 "HR Succession Requirements"
{

    fields
    {
        field(1;"Line No";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Job ID";Code[20])
        {
            TableRelation = "HR Jobs"."Job ID";
        }
        field(3;"Requirement Code";Code[20])
        {
        }
        field(4;Requirement;Text[250])
        {
        }
    }

    keys
    {
        key(Key1;"Line No","Job ID")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
