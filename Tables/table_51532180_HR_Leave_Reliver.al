#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532180 "HR Leave Reliver"
{

    fields
    {
        field(1;"leave No";Code[20])
        {
        }
        field(2;Employee;Code[10])
        {
            TableRelation = "HR Employees"."No.";
        }
        field(3;"Reliver Code";Code[20])
        {
            TableRelation = "HR Employees"."No.";

            trigger OnValidate()
            begin
                      hrempl.Reset;
                      hrempl.SetRange(hrempl."No.", "Reliver Code");
                      if hrempl.Find('-') then
                        "Reliver Name":= hrempl."First Name" + ' ' + hrempl."Middle Name" + ' ' + hrempl."Last Name";
            end;
        }
        field(4;"Reliver Name";Text[100])
        {
        }
        field(5;"Entry No";Integer)
        {
            AutoIncrement = true;
        }
        field(6;Duties;Text[250])
        {
        }
    }

    keys
    {
        key(Key1;"leave No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        hrempl: Record "HR Employees";
}
