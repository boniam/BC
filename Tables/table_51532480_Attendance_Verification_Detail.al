#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532480 "Attendance Verification Detail"
{

    fields
    {
        field(1;"Entry No.";Integer)
        {
            AutoIncrement = true;
        }
        field(2;Name;Text[50])
        {
        }
        field(3;"Account No.";Code[20])
        {
        }
        field(4;"Farm No";Code[20])
        {
        }
        field(5;Section;Code[30])
        {
        }
        field(6;Date;Date)
        {
        }
    }

    keys
    {
        key(Key1;"Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
