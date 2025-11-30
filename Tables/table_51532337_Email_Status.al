#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532337 "Email Status"
{

    fields
    {
        field(1;"Entry No";Code[10])
        {
        }
        field(2;"Member No";Code[20])
        {
        }
        field(3;Period;Date)
        {
        }
        field(4;Date;Date)
        {
        }
        field(5;Sent;Boolean)
        {
        }
        field(6;"Member Name";Text[100])
        {
        }
        field(7;"User ID";Code[50])
        {
        }
        field(8;Time;Time)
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
