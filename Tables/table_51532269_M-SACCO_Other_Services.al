#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532269 "M-SACCO Other Services"
{

    fields
    {
        field(1;"Entry No";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Trace ID";Code[100])
        {
        }
        field(3;"Account No";Code[150])
        {
        }
        field(4;"Telephone No";Code[20])
        {
        }
        field(5;"Transaction Type";Option)
        {
            OptionCaption = 'Cheque Request,Stop Cheque,ATM Request,Stop ATM';
            OptionMembers = "Cheque Request","Stop Cheque","ATM Request","Stop ATM";
        }
        field(6;"Cheque Leaf From";Code[10])
        {
        }
        field(7;"Cheque Leaf To";Code[10])
        {
        }
        field(8;"Transaction Date";DateTime)
        {
        }
        field(9;Posted;Boolean)
        {
        }
        field(10;Comment;Text[150])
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
}
