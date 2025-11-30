#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532439 "Performance Attributes"
{

    fields
    {
        field(1;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
        field(2;"Appraisal No";Code[50])
        {
        }
        field(3;Attribute;Code[50])
        {
            TableRelation = Attributes.Attribute;

            trigger OnValidate()
            begin
                Attributes.Reset;
                Attributes.SetRange(Attributes.Attribute,Attribute);
                if Attributes.Find('-') then
                  Description:=Attributes.Description;
            end;
        }
        field(4;Description;Text[250])
        {
            Editable = false;
        }
        field(5;Target;Decimal)
        {
        }
        field(6;Weight;Decimal)
        {
        }
        field(7;"Additional Comments";Text[250])
        {
        }
    }

    keys
    {
        key(Key1;"Line No.","Appraisal No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Attributes: Record Attributes;
}
