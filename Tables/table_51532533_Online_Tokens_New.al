#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532533 "Online Tokens New"
{

    fields
    {
        field(2;IdNo;Text[200])
        {
        }
        field(3;MemberNo;Text[200])
        {
        }
        field(4;Token;Text[200])
        {
        }
        field(5;"Date Created";DateTime)
        {
        }
        field(6;Category;Text[200])
        {
        }
        field(7;Verified;Boolean)
        {
        }
    }

    keys
    {
        key(Key1;Token)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
