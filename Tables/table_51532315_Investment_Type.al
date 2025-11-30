#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532315 "Investment Type"
{
    DrillDownPageID = "Investment Type";
    LookupPageID = "Investment Type";

    fields
    {
        field(1;"Code";Code[30])
        {
            NotBlank = true;
        }
        field(2;Description;Text[30])
        {
        }
        field(3;Type;Option)
        {
            OptionCaption = 'Money Market,Bond';
            OptionMembers = "Money Market",Bond;
        }
        field(4;Interest;Decimal)
        {
        }
        field(5;"Repayment Frequency";DateFormula)
        {
        }
        field(6;"Deposit Type";Option)
        {
            OptionCaption = ' ,Fixed,Call,Securities';
            OptionMembers = " ","Fixed",Call,Securities;
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
