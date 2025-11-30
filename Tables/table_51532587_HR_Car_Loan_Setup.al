#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532587 "HR Car Loan Setup"
{

    fields
    {
        field(1;"code";Code[10])
        {
        }
        field(2;"Loan type";Text[50])
        {
            TableRelation = "HR Staff Loan Typess".Code;
        }
        field(3;New;Boolean)
        {
        }
        field(4;Installments;Integer)
        {
        }
    }

    keys
    {
        key(Key1;"code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
