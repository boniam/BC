#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532105 "HR Promo. Recommend Lines"
{

    fields
    {
        field(1;"Employee Abilities";Text[250])
        {
        }
        field(3;Experience;Text[250])
        {
        }
        field(4;"Document No";Code[20])
        {
        }
        field(5;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
    }

    keys
    {
        key(Key1;"Employee Abilities")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
