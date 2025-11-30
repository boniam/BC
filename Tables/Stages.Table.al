#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532463 Stages
{

    fields
    {
        field(1; Stage; Code[20])
        {
        }
        field(2; Duration; Integer)
        {
        }
        field(3; Description; Text[60])
        {
        }
        field(15; "Contract Line Type"; Code[10])
        {
            NotBlank = true;
            //TODO TableRelation = Table39006053.Field4;
        }
    }

    keys
    {
        key(Key1; Stage)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
