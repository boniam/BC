#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532130 "prEmployee Cost Centers"
{

    fields
    {
        field(1;"Employee Code";Code[10])
        {
            TableRelation = "HR Job Responsiblities"."Job ID";
        }
        field(2;"Center Code";Code[10])
        {
        }
        field(3;Percentage;Decimal)
        {
        }
        field(4;Analysis0;Text[20])
        {
        }
        field(5;Analysis1;Text[20])
        {
        }
        field(6;Analysis2;Text[20])
        {
        }
        field(7;Analysis3;Text[20])
        {
        }
        field(8;Analysis4;Text[20])
        {
        }
        field(9;Analysis5;Text[20])
        {
        }
    }

    keys
    {
        key(Key1;"Employee Code","Center Code",Analysis0,Analysis1,Analysis3,Analysis4,Analysis5)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
