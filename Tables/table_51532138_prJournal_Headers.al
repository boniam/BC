#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532138 "prJournal Headers"
{

    fields
    {
        field(1;"Trans Period";Integer)
        {
        }
        field(2;"Trans Year";Integer)
        {
        }
        field(3;"Country Code";Code[10])
        {
        }
        field(4;"Journal Type";Code[10])
        {
        }
        field(5;"Trans Date";Date)
        {
        }
        field(6;"Currency Code";Code[10])
        {
        }
        field(7;"JV Ref";Code[10])
        {
        }
        field(8;Narrative;Text[100])
        {
        }
    }

    keys
    {
        key(Key1;"Trans Period")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
