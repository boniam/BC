#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532576 "HR Activity Participants"
{
    Caption = 'HR Activity Participants';

    fields
    {
        field(1;"Document No.";Code[20])
        {
        }
        field(2;"Line No.";Integer)
        {
            AutoIncrement = true;
        }
        field(3;Participant;Code[20])
        {
            TableRelation = "HR Employees"."No." where (Status=const(Active));

            trigger OnValidate()
            begin
                if Participant='' then begin
                HREmp.Reset;
                HREmp.SetRange(HREmp."No.", Participant);
                if HREmp.Find('-') then
                  begin
                    "Participant Name":=HREmp."First Name"+ ' ' + HREmp."Middle Name"+ ' ' + HREmp."Last Name";
                    "Participant E-Mail":=HREmp."Company E-Mail";
                
                end;
                end;
                /*
                IF Participant<>'' THEN BEGIN
                HREmp.RESET;
                HREmp.SETRANGE(HREmp."No.", Participant);
                IF HREmp.FIND('-') THEN
                  BEGIN
                    "Participant Name":=HREmp."First Name"+ ' ' + HREmp."Middle Name"+ ' ' + HREmp."Last Name";
                    "Participant E-Mail":=HREmp."Company E-Mail";
                    MODIFY;
                END;
                END;
                */

            end;
        }
        field(4;"Participant Name";Text[50])
        {
            Editable = false;
        }
        field(5;"Participant E-Mail";Text[50])
        {
            Editable = false;
        }
        field(6;Notified;Boolean)
        {
            Editable = false;
        }
        field(7;"Participant Role";Text[50])
        {
        }
        field(8;Contribution;Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Document No.",Participant)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        HRCompanyActivities: Record "HR Company Activities";
        HREmp: Record "HR Employees";
}
