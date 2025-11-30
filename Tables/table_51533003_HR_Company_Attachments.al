#pragma warning disable AA0001, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51533003 "HR Company Attachments"
{

    fields
    {
        field(3; "Code"; Code[30])
        {
            NotBlank = true;
        }
        field(4; "Document Description"; Text[200])
        {
            NotBlank = true;
        }
        field(5; "Attachment No."; Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(6; "Language Code (Default)"; Code[10])
        {
            TableRelation = Language;
        }
        field(7; Attachment; Option)
        {
            Editable = true;
            OptionMembers = No,Yes;
        }
    }

    keys
    {
        key(Key8; "Code", "Document Description")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
