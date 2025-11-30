#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532006 "Regnation not"
{

    fields
    {
        field(1;ID;Integer)
        {
        }
        field(2;Staff;Code[10])
        {
            TableRelation = Resignation."Resignation ID";
        }
    }

    keys
    {
        key(Key1;ID)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
