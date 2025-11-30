#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532473 "Agent Transactions Charged"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
            AutoIncrement = true;
            Editable = false;
            InitValue = 0;
        }
        field(2;"Document No";Code[30])
        {
            Editable = false;
        }
        field(3;"Total Commission";Decimal)
        {
            Editable = false;
        }
        field(4;"Sacco Commission";Decimal)
        {
            Editable = false;
        }
        field(5;"Agent Comission";Decimal)
        {
            Editable = false;
        }
        field(6;"Vendor Commission";Decimal)
        {
            Editable = false;
        }
        field(7;"Date Logged";Date)
        {
            Editable = false;
        }
        field(8;"Time Logged";Time)
        {
            Editable = false;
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
