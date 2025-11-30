#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532213 "FD Interest Calculation Rules"
{
    LookupPageID = "Standing Order Register List";

    fields
    {
        field(1;"Entry No.";Integer)
        {
        }
        field(2;"Code";Code[30])
        {
        }
        field(3;"Minimum Amount";Decimal)
        {
            NotBlank = true;
        }
        field(4;"Maximum Amount";Decimal)
        {
            NotBlank = true;
        }
        field(5;"Interest Rate";Decimal)
        {
        }
        field(6;"Allowed Margin";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Code","Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
