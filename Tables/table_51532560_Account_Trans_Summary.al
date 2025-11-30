#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532560 "Account Trans Summary"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
        }
        field(2;"Posting Date";Date)
        {
        }
        field(3;"Account No";Code[20])
        {
        }
        field(4;"Transaction Type";Option)
        {
            OptionCaption = 'Salary,Dividend';
            OptionMembers = Salary,Dividend;
        }
        field(5;"Document No";Code[20])
        {
        }
        field(6;Amount;Decimal)
        {
        }
        field(7;"Last Modified Date";DateTime)
        {
        }
    }

    keys
    {
        key(Key1;"Entry No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnModify()
    begin
        "Last Modified Date":=CurrentDatetime;
    end;
}
