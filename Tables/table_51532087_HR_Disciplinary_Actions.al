#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532087 "HR Disciplinary Actions"
{
    DrillDownPageID = "HR Disciplinary Actions";
    LookupPageID = "HR Disciplinary Actions";

    fields
    {
        field(1;"Action Code";Code[20])
        {
        }
        field(2;Instance;Integer)
        {
        }
        field(3;"Recommended Action";Text[50])
        {
        }
    }

    keys
    {
        key(Key1;"Action Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Action Code",Instance,"Recommended Action")
        {
        }
    }
}
