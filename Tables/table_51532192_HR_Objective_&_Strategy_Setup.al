#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532192 "HR Objective & Strategy Setup"
{
    DrillDownPageID = "HR Objective & Strategy Setup";
    LookupPageID = "HR Objective & Strategy Setup";

    fields
    {
        field(1;Interger;Integer)
        {
            AutoIncrement = true;
        }
        field(2;Objective;Text[200])
        {
        }
        field(3;Strategy;Text[200])
        {
        }
    }

    keys
    {
        key(Key1;Interger,Strategy,Objective)
        {
            Clustered = true;
        }
        key(Key2;Strategy,Objective)
        {
        }
    }

    fieldgroups
    {
    }
}
