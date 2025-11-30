#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532004 "Tariff Details Two"
{

    fields
    {
        field(1;"Code";Code[20])
        {
            NotBlank = true;
        }
        field(2;"Lower Limit";Decimal)
        {
        }
        field(3;"Upper Limit";Decimal)
        {
        }
        field(4;"Charge Amount";Decimal)
        {
        }
        field(5;"Agent Comm";Decimal)
        {
        }
        field(6;"Vendor Comm";Decimal)
        {
        }
        field(7;"Sacco Comm";Decimal)
        {
        }
        field(8;"Use Percent";Boolean)
        {
        }
        field(9;Percentage;Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Code","Lower Limit")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
