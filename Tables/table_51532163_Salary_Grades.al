#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532163 "Salary Grades"
{
    DrillDownPageID = "Salary Grades List";
    LookupPageID = "Salary Grades List";

    fields
    {
        field(1;"Salary Grade";Code[20])
        {
        }
        field(2;"Salary Amount";Decimal)
        {
        }
        field(3;Description;Text[100])
        {
        }
        field(4;"Pays NHF";Boolean)
        {
        }
        field(5;"Pays NSITF";Boolean)
        {
        }
        field(6;"Minimum Amount";Decimal)
        {

            trigger OnValidate()
            begin
                "Maxmum Amount":=0;
                Modify
            end;
        }
        field(7;"Maxmum Amount";Decimal)
        {

            trigger OnValidate()
            begin
                if "Maxmum Amount"<"Minimum Amount" then
                  Error('Maximum amount cannot be less than the minimum amount')
            end;
        }
    }

    keys
    {
        key(Key1;"Salary Grade")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
