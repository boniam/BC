#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532019 "Shares Successful"
{

    fields
    {
        field(1;No;Code[30])
        {
        }
        field(2;"Market Id";Code[30])
        {
        }
        field(3;"Bid Id";Code[30])
        {
        }
        field(4;Owner;Code[30])
        {
        }
        field(5;Bidder;Code[30])
        {
        }
        field(6;"No of Shares";Decimal)
        {
        }
        field(7;Price;Decimal)
        {
        }
    }

    keys
    {
        key(Key1;No)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
