#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532231 "Application Document Setup"
{
    DrillDownPageID = "Application Doc. Setup Card";
    LookupPageID = "Application Doc. Setup Card";

    fields
    {
        field(1;"Document No.";Code[10])
        {
        }
        field(2;"Document Type";Option)
        {
            OptionCaption = ' ,Member,Account,Loan';
            OptionMembers = " ",Member,Account,Loan;
        }
        field(3;Description;Text[250])
        {
        }
        field(4;"Single Party/Multiple";Option)
        {
            OptionCaption = ' ,Single,Multiple,Business';
            OptionMembers = " ",Single,Multiple,Business;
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
