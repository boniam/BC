#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532151 "prStaff Dimensions"
{

    fields
    {
        field(1;"Employee Code";Text[30])
        {
            TableRelation = "PR Salary Card"."Employee Code";
        }
        field(2;"Dimension 0";Text[30])
        {
        }
        field(3;"Dimension 1";Text[30])
        {
        }
        field(4;"Dimension 2";Text[30])
        {
        }
        field(5;"Dimension 3";Text[30])
        {
        }
        field(6;"Dimension 4";Text[30])
        {
        }
        field(7;"Dimension 5";Text[30])
        {
        }
        field(8;Percentage;Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Employee Code","Dimension 0","Dimension 1","Dimension 3","Dimension 4","Dimension 5")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
