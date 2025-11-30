#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532484 "IPRS API Calls"
{

    fields
    {
        field(1;"Entry No.";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Request ID No.";Code[100])
        {
        }
        field(3;"Request Status";Text[100])
        {
        }
        field(4;"Response Data";Blob)
        {
            SubType = Bitmap;
        }
        field(5;"Search Result";Blob)
        {
            SubType = Bitmap;
        }
        field(6;"Date Requested";DateTime)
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
