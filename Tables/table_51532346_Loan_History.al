#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532346 "Loan History"
{

    fields
    {
        field(1;"Loan No.";Code[20])
        {
        }
        field(2;"Loan Product Type";Code[10])
        {
        }
        field(3;"Loan Status";Option)
        {
            OptionCaption = 'Perfoming,Watch,Substandard,Doubtful,Loss';
            OptionMembers = Perfoming,Watch,Substandard,Doubtful,Loss;
        }
        field(4;"Outstanding Interest";Decimal)
        {
        }
        field(5;"Outstanding Balance";Decimal)
        {
        }
        field(6;"Outanding Bill";Decimal)
        {
        }
        field(7;"Loan Application No.";Code[20])
        {
        }
        field(8;"Loan Issued Date";Date)
        {
        }
        field(9;"Loan Expiry Date";Date)
        {
        }
    }

    keys
    {
        key(Key1;"Loan No.","Loan Application No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
