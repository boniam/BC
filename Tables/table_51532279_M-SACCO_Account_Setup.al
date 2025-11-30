#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532279 "M-SACCO Account Setup"
{

    fields
    {
        field(1;"Account Type";Code[30])
        {
        }
        field(2;Description;Text[30])
        {
        }
        field(3;"Bank Account No";Code[30])
        {
            TableRelation = "Bank Account";
        }
        field(4;"Vendor No";Code[30])
        {
            TableRelation = Vendor;
        }
        field(5;ChargeAmount;Decimal)
        {
        }
        field(6;"GL Account";Code[30])
        {
            TableRelation = "G/L Account"."No.";
        }
        field(7;"Vendor Charge";Boolean)
        {
        }
    }

    keys
    {
        key(Key1;"Account Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
