#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532483 "Iprs Set Up1"
{

    fields
    {
        field(1;"Code";Code[10])
        {
        }
        field(2;"API Endpoint";Code[100])
        {
        }
        field(3;Enabled;Boolean)
        {
        }
        field(4;"User Name";Text[30])
        {
        }
        field(5;Password;Text[100])
        {
        }
        field(6;"API Authentication Endpoint";Text[100])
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
