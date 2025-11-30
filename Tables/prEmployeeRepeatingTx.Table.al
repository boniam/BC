#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532156 prEmployeeRepeatingTx
{

    fields
    {
        // field(1; "Employee Code"; Code[10])
        // {
        //     TableRelation = Table52000.Field1;
        // }
        field(2; "Transaction Code"; Code[10])
        {
            TableRelation = "prTransaction Codes"."Transaction Code";
        }
        field(3; "Transaction Name"; Text[30])
        {
        }
        field(4; Amount; Decimal)
        {
        }
        field(5; Balance; Decimal)
        {
        }
        field(7; "Period Month"; Integer)
        {
        }
        field(8; "Period Year"; Integer)
        {
        }
        field(9; "Payroll Period"; Date)
        {
            TableRelation = "PR Payroll Periods"."Date Opened";
        }
        field(10; "#of Repayments"; Integer)
        {
        }
        field(12; "Reference No"; Text[50])
        {
        }
        field(13; "Employee Code"; Code[10])
        {
        }
    }

    keys
    {
        key(Key1; "Employee Code", "Transaction Code", "Reference No", "Period Month", "Period Year", "Payroll Period")
        {
            Clustered = true;
            SumIndexFields = Amount;
        }
    }

    fieldgroups
    {
    }
}
