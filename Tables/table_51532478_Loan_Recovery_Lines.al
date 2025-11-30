#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532478 "Loan Recovery Lines"
{

    fields
    {
        field(1;"No.";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Account No.";Code[30])
        {
        }
        field(3;Amount;Decimal)
        {
        }
        field(4;Posted;Boolean)
        {
        }
        field(5;"Recovery Code";Code[20])
        {
        }
    }

    keys
    {
        key(Key1;"No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
