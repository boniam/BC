#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532174 PrOtherSetups
{
    DrillDownPageID = prOtherSetups;
    LookupPageID = prOtherSetups;

    fields
    {
        field(1;Range;Integer)
        {
            MaxValue = 31;
            MinValue = 1;
        }
        field(3;Amount;Decimal)
        {

            trigger OnValidate()
            begin
                if Period <> 0 then Error('Please select either amount or days');
            end;
        }
        field(4;Period;Decimal)
        {

            trigger OnValidate()
            begin
                if Amount <> 0 then Error('Please select either amount or days');
            end;
        }
        field(5;"Transaction Code";Code[50])
        {
        }
        field(6;"Period Type";Option)
        {
            OptionMembers = Day,Month;
        }
    }

    keys
    {
        key(Key1;Range)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
