#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532000 "For Savings Account"
{

    fields
    {
        field(1;mno;Code[50])
        {
        }
        field(2;Name;Text[100])
        {
        }
        field(3;Amount;Decimal)
        {
        }
        field(4;OldSavAcc;Code[50])
        {
        }
    }

    keys
    {
        key(Key1;mno)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
