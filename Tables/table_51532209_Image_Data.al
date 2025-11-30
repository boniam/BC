#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532209 "Image Data"
{

    fields
    {
        field(1;"ID Number";Code[20])
        {
        }
        field(2;Picture;Blob)
        {
            SubType = Bitmap;
        }
        field(3;Signature;Blob)
        {
            SubType = Bitmap;
        }
        field(4;"Member No";Code[20])
        {
            Description = 'LookUp to Member Table';
            TableRelation = Members;
        }
        field(5;"Sketch Map";Blob)
        {
            SubType = Bitmap;
        }
        field(6;FingerOne;Blob)
        {
        }
        field(7;FingerTwo;Blob)
        {
        }
        field(8;FingerThree;Blob)
        {
        }
        field(9;FingerFour;Blob)
        {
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
