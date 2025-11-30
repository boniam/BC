#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532351 "ATM Linking  Statistics"
{
    DrillDownPageID = "ATM Linking Statistics";
    LookupPageID = "ATM Linking Statistics";

    fields
    {
        field(1;"Entry No.";Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(2;"ATM Application No.";Code[20])
        {
            Editable = false;
        }
        field(3;"Account No.";Code[20])
        {
            Editable = false;
        }
        field(4;"Linking Type";Option)
        {
            Editable = false;
            OptionCaption = ',Linking,Delinking';
            OptionMembers = ,Linking,Delinking;
        }
        field(5;"User ID";Code[30])
        {
            Editable = false;
        }
        field(6;"Activity Date";Date)
        {
            Editable = false;
        }
        field(7;"Activity Time";Time)
        {
            Editable = false;
        }
        field(8;"Reason for change";Text[250])
        {
        }
    }

    keys
    {
        key(Key1;"Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
