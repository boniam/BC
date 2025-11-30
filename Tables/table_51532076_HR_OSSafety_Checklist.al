#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532076 "HR OSSafety Checklist"
{

    fields
    {
        field(1;SafetyNo;Code[10])
        {
            TableRelation = "HR OSSafety Rules"."Safety No";

            trigger OnValidate()
            begin
                Rule.Reset;
                Rule.SetRange(Rule."Safety No",SafetyNo);
                if Rule.Find('-') then
                "Safety Rules":=Rule."Safety Rules";
            end;
        }
        field(2;"Safety Rules";Text[200])
        {
        }
        field(3;Observed;Boolean)
        {

            trigger OnValidate()
            begin
                 if (Observed=true) and ("Not Observed"=true)then begin
                    Error('Both Option CANNOT apply');
                end;
            end;
        }
        field(4;"Not Observed";Boolean)
        {

            trigger OnValidate()
            begin
                 if (Observed=true) and ("Not Observed"=true)then begin
                    Error('Both Option CANNOT apply');
                end;
            end;
        }
        field(5;"Accident No";Code[10])
        {
        }
        field(6;"Incident No";Code[10])
        {
            TableRelation = "HR OSIncident"."Incident No";
        }
        field(7;"Observation Made";Text[200])
        {
        }
    }

    keys
    {
        key(Key1;SafetyNo,"Incident No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Rule: Record "HR OSSafety Rules";
}
