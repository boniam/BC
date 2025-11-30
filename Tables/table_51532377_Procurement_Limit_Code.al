#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532377 "Procurement Limit Code"
{
    DrillDownPageID = "HR BSC List Qaurter 3";
    LookupPageID = "HR BSC List Qaurter 3";

    fields
    {
        field(1;"Procurement Code";Code[20])
        {
            NotBlank = true;
        }
        field(2;"Procurement Type";Option)
        {
            OptionMembers = " ","Direct Procurement","Requset For Qoute","Low Value Procurement","Restricted Tendering","Open Tendering";
        }
        field(3;"Procurement Amount Type";Option)
        {
            OptionMembers = " ",Range,"Fixed";
        }
        field(4;"Min. Amount";Decimal)
        {
        }
        field(5;"Max Amount";Decimal)
        {
        }
        field(6;"Fixed Amount";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Procurement Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
