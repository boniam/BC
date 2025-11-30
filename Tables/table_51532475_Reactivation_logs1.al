#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532475 "Reactivation logs1"
{

    fields
    {
        field(1;Id;Text[30])
        {
        }
        field(2;Name;Text[50])
        {
        }
        field(3;"Member No.";Code[10])
        {
            TableRelation = Members."No.";
        }
        field(4;"Reactivated By name";Text[50])
        {
        }
        field(5;"Reactivated By userID";Code[30])
        {
        }
        field(6;"Date Of Reactivation";Date)
        {
        }
        field(7;"Staff No.";Code[30])
        {
            TableRelation = "HR Employees"."No.";
        }
    }

    keys
    {
        key(Key1;Id)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
