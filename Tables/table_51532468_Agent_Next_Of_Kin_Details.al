#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532468 "Agent Next Of Kin Details"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Document No";Code[20])
        {
        }
        field(3;"Next Of Kin Name";Text[100])
        {
        }
        field(4;"Next Of Kin RelationShip";Code[10])
        {
            TableRelation = "Relationship Types";
        }
        field(5;"Next Of Kin ID";Text[30])
        {
        }
        field(6;"Next Of Kin Phone";Text[30])
        {
        }
    }

    keys
    {
        key(Key1;"Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
