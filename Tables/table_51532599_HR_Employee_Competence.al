#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532599 "HR Employee Competence"
{

    fields
    {
        field(1; "Competence Code"; Code[20])
        {
            TableRelation = "HR Lookup Values".Code where(Type = filter('Competence'));

            trigger OnValidate()
            begin
                HRlookup.Reset;
                HRlookup.SetRange(HRlookup.Code, "Competence Code");
                if HRlookup.Find('-') then begin
                    Description := HRlookup.Description;
                end;
            end;
        }
        field(2; "Employee No"; Code[10])
        {
        }
        field(3; Description; Text[100])
        {
        }
        field(4; "Competency Score"; Decimal)
        {
        }
        field(5; "Line No"; Integer)
        {
        }
    }

    keys
    {
        key(Key1; "Competence Code", "Employee No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        HRlookup: Record "HR Lookup Values";
}
