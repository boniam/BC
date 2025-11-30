#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532472 "Agency Setup"
{

    fields
    {
        field(1;"Code";Code[10])
        {
        }
        field(2;"Max Withdrawal Count";Integer)
        {
        }
        field(3;"Max Deposit Count";Integer)
        {
        }
        field(4;"Max Withdrawal Amount";Decimal)
        {
        }
        field(5;"Max Deposit Amount";Decimal)
        {
        }
        field(6;"Registration Field 1 Caption";Text[30])
        {
        }
        field(7;"Registration Field 2 Caption";Text[30])
        {
        }
        field(8;"Registration Field 3 Caption";Text[30])
        {
        }
        field(9;"Registration Field 4 Caption";Text[30])
        {
        }
        field(10;"Registration Field 5 Caption";Text[30])
        {
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
