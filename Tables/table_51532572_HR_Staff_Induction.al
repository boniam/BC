#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532572 "HR Staff  Induction"
{

    fields
    {
        field(1;"Induction Code";Code[30])
        {
        }
        field(2;"Participant Code";Code[20])
        {
            TableRelation = "HR Employees";

            trigger OnValidate()
            begin
                if Hr.Get("Participant Code")then
                "Participant Name":=Hr."First Name"+' '+Hr."Middle Name"+' '+Hr."Last Name";
            end;
        }
        field(3;"Participant Name";Text[60])
        {
        }
        field(5;From;Date)
        {
        }
        field(6;"To Date";Date)
        {
        }
        field(7;Duration;Option)
        {
            OptionCaption = ' ,Days,Week,Months,Years';
            OptionMembers = " ",Days,Week,Months,Years;
        }
        field(8;"Days Attended";Decimal)
        {
        }
        field(9;Depatment;Code[10])
        {
        }
        field(10;"Induction Status";Option)
        {
            OptionMembers = "Not done",Done;
        }
    }

    keys
    {
        key(Key1;"Induction Code","Participant Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Hr: Record "HR Employees";
}
