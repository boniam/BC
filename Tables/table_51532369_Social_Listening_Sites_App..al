#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532369 "Social Listening Sites App."
{
    DrillDownPageID = "Social Listening Sites App.";
    LookupPageID = "Social Listening Sites App.";

    fields
    {
        field(1;"Entry No.";Integer)
        {
        }
        field(2;"Account No.";Code[20])
        {
        }
        field(3;Address;Text[150])
        {
        }
    }

    keys
    {
        key(Key1;"Account No.",Address)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
