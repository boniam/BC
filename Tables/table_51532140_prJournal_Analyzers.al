#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532140 "prJournal Analyzers"
{

    fields
    {
        field(1;"Analysis Code";Code[10])
        {
        }
        field(2;Description;Text[30])
        {
        }
        field(3;"Is Used";Boolean)
        {
        }
        field(4;Mandatory;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Analysis Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
