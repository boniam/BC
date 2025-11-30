#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532595 "PR Email Status"
{

    fields
    {
        field(1;"Employee No";Code[10])
        {
            Editable = false;
        }
        field(2;"Payroll Period";Date)
        {
            Editable = false;
        }
        field(3;"Date Sent";Date)
        {
            Editable = false;
        }
        field(4;Status;Text[100])
        {
            Editable = false;
        }
        field(5;Batch;Code[20])
        {
            Editable = false;
            Enabled = false;
        }
    }

    keys
    {
        key(Key1;"Employee No","Payroll Period")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
