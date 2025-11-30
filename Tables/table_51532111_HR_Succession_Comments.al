#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532111 "HR Succession Comments"
{

    fields
    {
        field(1;"No.";Code[20])
        {
        }
        field(2;"Position to Succed";Code[10])
        {
        }
        field(3;Comment;Text[200])
        {
        }
        field(4;Description;Text[200])
        {
        }
    }

    keys
    {
        key(Key1;"No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
