#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532129 "prBank Transfer Figures"
{

    fields
    {
        field(1;"Employee Code";Code[10])
        {
            TableRelation = "HR Employees"."No.";
        }
        field(2;"Bank Code";Code[10])
        {
        }
        field(3;"Branch Code";Code[10])
        {
        }
        field(4;"Account No";Text[50])
        {
        }
        field(5;Amount;Decimal)
        {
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
