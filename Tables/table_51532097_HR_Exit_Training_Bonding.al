#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532097 "HR Exit Training Bonding"
{
    Caption = 'HR Exit Interview Clearance Items';

    fields
    {
        field(1;"Line No.";Integer)
        {
        }
        field(2;"Employee No.";Code[20])
        {
        }
        field(3;"Training Application Code";Code[20])
        {
        }
        field(4;"Training Description";Text[250])
        {
        }
        field(5;"Bonding Duration";DateFormula)
        {
        }
        field(6;"Bondage Start Date";Date)
        {
            Editable = false;
        }
        field(7;"Bondage Release Date";Date)
        {
            Editable = false;
        }
        field(8;"Cleared for Early Release?";Boolean)
        {

            trigger OnValidate()
            begin
                "Cleared by":=UserId;
                "Date Cleared":=Today;
            end;
        }
        field(9;"Cleared by";Code[10])
        {
        }
        field(10;"Date Cleared";Date)
        {
        }
    }

    keys
    {
        key(Key1;"Line No.","Employee No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        ExitClearanceLines: Record "HR Exit Training Bonding";
        HREmployee: Record "HR Succession Job Rotation";
        ClearingOfficer: Text;
}
