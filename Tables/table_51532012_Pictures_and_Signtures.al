#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532012 "Pictures and Signtures"
{

    fields
    {
        field(1;"Member No";Code[20])
        {
        }
        field(2;"Picture No";Code[20])
        {
        }
        field(3;"Signature No";Code[20])
        {
        }
        field(4;Picture;Blob)
        {
            SubType = Bitmap;
        }
        field(5;Signature;Blob)
        {
            SubType = Bitmap;
        }
    }

    keys
    {
        key(Key1;"Member No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
