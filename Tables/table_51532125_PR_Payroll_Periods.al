#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532125 "PR Payroll Periods"
{
    LookupPageID = "PR Payroll Periods";

    fields
    {
        field(1;"Period Month";Integer)
        {
        }
        field(2;"Period Year";Integer)
        {
        }
        field(3;"Period Name";Text[30])
        {
            Description = 'e.g November 2009';
        }
        field(4;"Date Opened";Date)
        {
            NotBlank = true;
        }
        field(5;"Date Closed";Date)
        {
        }
        field(6;Closed;Boolean)
        {
            Description = 'A period is either closed or open';
        }
        field(7;"Closed By";Code[100])
        {
        }
        field(8;"Opened By";Code[100])
        {
        }
    }

    keys
    {
        key(Key1;"Date Opened")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Date Opened","Period Name")
        {
        }
    }
}
