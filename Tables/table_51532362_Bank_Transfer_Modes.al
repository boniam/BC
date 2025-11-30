#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532362 "Bank Transfer Modes"
{
    LookupPageID = "Bank Transfer Modes";

    fields
    {
        field(1;"Document No.";Code[10])
        {
        }
        field(2;Description;Text[30])
        {
        }
        field(3;"Transaction Type";Code[20])
        {
            TableRelation = "Transaction Types" where (Type=const("Bank Transfer Mode"));
        }
    }

    keys
    {
        key(Key1;"Document No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
