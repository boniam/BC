#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532154 "prInstitutional Membership"
{
    LookupPageID = "prInstitutional Membership";

    fields
    {
        field(1;"Group No";Code[10])
        {
            TableRelation = "prMembership Groups"."Group No";
        }
        field(2;"Institution No";Code[10])
        {
        }
        field(3;Description;Text[100])
        {
        }
        field(4;Address;Text[200])
        {
        }
        field(10;"Current Month Filter";Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "PR Payroll Periods"."Date Opened";
        }
        field(11;"Location/Division Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where ("Dimension Code"=const('LOC/DIV'));
        }
        field(12;"Department Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where ("Dimension Code"=const('DEPARTMENT'));
        }
        field(13;"Cost Centre Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where ("Dimension Code"=const('COSTCENTRE'));
        }
        field(14;"Salary Grade Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Salary Grades"."Salary Grade";
        }
        field(15;"Salary Notch Filter";Code[20])
        {
            FieldClass = FlowFilter;
            TableRelation = "Salary Notch"."Salary Notch" where ("Salary Grade"=field("Salary Grade Filter"));
        }
    }

    keys
    {
        key(Key1;"Group No","Institution No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
