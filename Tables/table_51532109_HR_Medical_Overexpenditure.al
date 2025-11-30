#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532109 "HR Medical Overexpenditure"
{

    fields
    {
        field(1;"Application No.";Code[20])
        {
        }
        field(2;"Employee No.";Code[10])
        {
            TableRelation = "HR Employees"."No.";
        }
        field(3;"Employee Name";Text[50])
        {
        }
        field(4;Designation;Code[20])
        {
        }
        field(5;Region;Code[20])
        {
        }
        field(6;Department;Code[20])
        {
        }
        field(7;"Scheme Provider";Code[20])
        {
        }
        field(8;Amount;Decimal)
        {
        }
        field(9;"Hospital to be paid";Text[100])
        {
        }
        field(10;Date;Date)
        {
        }
        field(11;Status;Option)
        {
            OptionMembers = New,"Pending Approval",Approved;
        }
        field(12;Eligible;Boolean)
        {
        }
        field(13;"No. Series";Code[10])
        {
        }
        field(14;"Responsibility Centre";Code[10])
        {
            TableRelation = "Responsibility Center B".Code;
        }
    }

    keys
    {
        key(Key1;"Application No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
