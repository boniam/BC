#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532155 prPeriodLumpSummedItems
{

    fields
    {
        field(1; "Employee Code"; Code[50])
        {
            //TODO   TableRelation = Table52000.Field1;
        }
        field(2; "pay no"; Code[10])
        {
        }
        field(3; "Transaction code"; Text[30])
        {
            TableRelation = "prTransaction Codes"."Transaction Code";
        }
        field(4; "Transaction Number"; Code[10])
        {
        }
        field(5; Amount; Decimal)
        {
        }
        field(6; "cont to date"; Decimal)
        {
        }
        field(7; Balance; Decimal)
        {
        }
        field(8; "Period Month"; Integer)
        {
        }
        field(9; "Period Year"; Integer)
        {
        }
        field(10; "Payroll Period"; Date)
        {
        }
        field(11; lumpsum; Boolean)
        {
            Description = 'Set to ''Yes'' to lumpsum the figures in the payslip - Denno';
        }
    }

    keys
    {
        key(Key1; "Employee Code", "Transaction code", "Transaction Number", "Period Month", "Period Year", "Payroll Period")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
