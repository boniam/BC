#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532107 "HR Professional Bodies Lines"
{

    fields
    {
        field(1;"No.";Code[10])
        {
            TableRelation = "HR Professional body Header"."No.";
        }
        field(2;"Qualification Type";Code[20])
        {
            TableRelation = "HR Lookup Values".Code where (Type=filter(Grade));
        }
        field(3;"Qualification Code";Code[20])
        {
            TableRelation = "HR Job Qualifications".Code where ("Qualification Type"=field("Qualification Type"));

            trigger OnValidate()
            begin
                if HRQualifications.Get("Qualification Type","Qualification Code") then
                "Qualification Description":=HRQualifications.Description;
            end;
        }
        field(4;"Qualification Description";Text[100])
        {
        }
        field(5;"Line No";Integer)
        {
            AutoIncrement = true;
        }
    }

    keys
    {
        key(Key1;"Line No","No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        HRQualifications: Record "HR Job Qualifications";
}
