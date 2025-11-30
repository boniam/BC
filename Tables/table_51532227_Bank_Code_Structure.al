#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532227 "Bank Code Structure"
{
    DrillDownPageID = "Bank Code Structure";
    LookupPageID = "Bank Code Structure";

    fields
    {
        field(1;"Bank Code";Code[20])
        {
            NotBlank = true;
        }
        field(2;"Bank Name";Text[150])
        {
        }
        field(3;"Branch Code";Code[10])
        {
        }
        field(4;Branch;Text[150])
        {
        }
    }

    keys
    {
        key(Key1;"Bank Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Bank Code","Bank Name","Branch Code",Branch)
        {
        }
    }
}
