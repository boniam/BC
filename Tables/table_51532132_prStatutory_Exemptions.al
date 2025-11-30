#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532132 "prStatutory Exemptions"
{

    fields
    {
        field(1;"Employee Code";Code[10])
        {
        }
        field(2;NSSF;Boolean)
        {
            Description = 'Is staff exempted from NSSF?';
        }
        field(3;NHIF;Boolean)
        {
            Description = 'Is staff exempted from NHIF?';
        }
        field(4;PAYE;Boolean)
        {
            Description = 'Is staff exempted from PAYE?';
        }
        field(5;Recurring;Boolean)
        {
            Description = 'Is exemption carried to next period?';
        }
        field(6;"Period Month";Integer)
        {
        }
        field(7;"Period Year";Integer)
        {
        }
    }

    keys
    {
        key(Key1;"Employee Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
