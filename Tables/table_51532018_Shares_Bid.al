#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532018 "Shares Bid"
{

    fields
    {
        field(1;"No.";Integer)
        {
            AutoIncrement = true;
        }
        field(2;Member;Code[30])
        {
        }
        field(3;"ID No";Code[30])
        {
        }
        field(4;"No of Shares";Decimal)
        {
        }
        field(5;Price;Decimal)
        {
        }
        field(6;Successful;Decimal)
        {
        }
        field(7;Status;Option)
        {
            OptionCaption = ',Application';
            OptionMembers = ,Application;
        }
        field(8;"Application Date";DateTime)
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
