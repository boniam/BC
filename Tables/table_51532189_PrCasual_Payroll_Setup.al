#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532189 "PrCasual Payroll Setup"
{

    fields
    {
        field(1;"Setup Code";Code[20])
        {
        }
        field(5;"Normal Hours Rate per Hour";Decimal)
        {
        }
        field(10;"Overtime Hours Rate per Hour";Decimal)
        {
        }
        field(15;"PHs and Weekends Rate per Hour";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Setup Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
