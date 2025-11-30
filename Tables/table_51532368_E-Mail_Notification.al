#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532368 "E-Mail Notification"
{

    fields
    {
        field(1;"Document Type";Option)
        {
            OptionCaption = ' ,Account Statement';
            OptionMembers = " ","Account Statement";
        }
        field(2;"Path To Save Report";Text[250])
        {
        }
        field(3;"Sender Name";Text[100])
        {
        }
        field(4;"Sender E-Mail";Text[100])
        {
        }
        field(5;"Send To CC";Text[250])
        {
        }
        field(6;"Send To BCC";Text[250])
        {
        }
    }

    keys
    {
        key(Key1;"Document Type")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
