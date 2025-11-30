#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532545 "Account Associations"
{

    fields
    {
        field(1;EntyNo;Integer)
        {
        }
        field(2;"Account No.";Code[20])
        {
        }
        field(3;Description;Text[30])
        {
        }
        field(4;"ID No.";Code[20])
        {
        }
        field(5;"Member No.";Code[20])
        {
        }
        field(6;Type;Code[20])
        {
        }
        field(7;"Account Name";Text[50])
        {
        }
    }

    keys
    {
        key(Key1;EntyNo)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
