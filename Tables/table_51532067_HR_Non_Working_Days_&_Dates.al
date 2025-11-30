#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532067 "HR Non Working Days & Dates"
{

    fields
    {
        field(1;Date;Date)
        {
        }
        field(2;Reason;Text[100])
        {
        }
        field(3;Recurring;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;Date)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
