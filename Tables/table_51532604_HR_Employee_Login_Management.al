#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532604 "HR Employee Login Management"
{
    DrillDownPageID = "HR Emp. Login Management List";
    LookupPageID = "HR Emp. Login Management List";

    fields
    {
        field(1;"Staff No.";Code[20])
        {
            TableRelation = "HR Employees"."No.";

            trigger OnValidate()
            begin
                Employee.Reset;
                if Employee.Get("Staff No.") then
                "Staff Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name"
                else
                "Staff Name":='';
            end;
        }
        field(2;"Staff Name";Text[100])
        {
            Editable = false;
        }
        field(3;"Fingerprint ID";Blob)
        {
            SubType = Bitmap;
        }
        field(4;Username;Code[10])
        {
        }
        field(5;Password;Text[30])
        {
        }
        field(6;"User ID";Code[50])
        {
            TableRelation = "User Setup"."User ID";
        }
        field(7;"Clock In Date/Time";DateTime)
        {
            Editable = false;
        }
        field(8;"Clock Out Date/Time";DateTime)
        {
            Editable = false;
        }
        field(9;"Rate Per Shift";Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"Staff No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record "HR Employees";
}
