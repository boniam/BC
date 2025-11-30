#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532405 "Procurement Method Stages"
{

    fields
    {
        field(1;"Procurement Method";Code[20])
        {
        }
        field(2;Stage;Code[20])
        {
        }
        field(3;Description;Text[50])
        {
        }
        field(4;"Maximum Duration";DateFormula)
        {
        }
        field(5;"Minimum Duration";DateFormula)
        {
        }
    }

    keys
    {
        key(Key1;Stage,"Procurement Method")
        {
            Clustered = true;
        }
        key(Key2;"Maximum Duration")
        {
        }
    }

    fieldgroups
    {
    }
}
