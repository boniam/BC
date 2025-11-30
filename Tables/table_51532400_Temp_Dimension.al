#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532400 "Temp Dimension"
{
    Caption = 'Temp Dimensions';

    fields
    {
        field(1;"Dimension Code";Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = Dimension;
        }
        field(2;"Dimension Value Code";Code[20])
        {
            Caption = 'Dimension Value Code';
            TableRelation = "Dimension Value".Code where ("Dimension Code"=field("Dimension Code"));
        }
    }

    keys
    {
        key(Key1;"Dimension Code","Dimension Value Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Text000: label 'You can''t rename a %1.';
}
