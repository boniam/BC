#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532528 "Online Users New"
{

    fields
    {
        field(1;"ID Number";Text[50])
        {
        }
        field(2;Password;Text[50])
        {
        }
        field(5;"Date Created";DateTime)
        {
        }
        field(6;"Changed Password";Boolean)
        {
        }
        field(7;Usertype;Text[30])
        {
        }
        field(8;"Last Login";DateTime)
        {
        }
        field(10;Blocked;Boolean)
        {
        }
        field(11;"BOSA No";Text[30])
        {
        }
        field(12;"FOSA No";Text[30])
        {
        }
        field(13;"Micro No";Text[30])
        {
        }
        field(14;Token;Text[100])
        {
        }
    }

    keys
    {
        key(Key1;"ID Number")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
