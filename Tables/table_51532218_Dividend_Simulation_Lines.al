#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532218 "Dividend Simulation Lines"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
        }
        field(2;"G/L Account";Code[20])
        {
        }
        field(3;"Start Date";Date)
        {
        }
        field(4;"End Date";Date)
        {
        }
        field(5;Amount;Decimal)
        {
        }
        field(6;"Weighted Amount";Decimal)
        {
        }
        field(7;"No.";Code[20])
        {
            TableRelation = "Dividend Simulation Header"."No.";
        }
        field(8;"Product Type";Code[10])
        {
        }
        field(9;"Document No.";Code[10])
        {
        }
    }

    keys
    {
        key(Key1;"Document No.","Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
