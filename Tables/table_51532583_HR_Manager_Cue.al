#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532583 "HR Manager Cue"
{

    fields
    {
        field(1; Active; Integer)
        {
            CalcFormula = count("HR Employees" where(Status = filter(Active)));
            FieldClass = FlowField;
        }
        field(2; Female; Integer)
        {
            CalcFormula = count("HR Employees" where(Gender = filter(" "),
                                                      Status = filter(Active)));
            FieldClass = FlowField;
        }
        field(3; Male; Integer)
        {
            CalcFormula = count("HR Employees" where(Gender = filter(Male),
                                                      Status = filter(Active)));
            FieldClass = FlowField;
        }
        field(4; "Code"; Code[20])
        {
        }
        field(5; "Approved Job Posistions"; Integer)
        {
            CalcFormula = count("HR Jobs" where(Status = const(Approved)));
            FieldClass = FlowField;
        }
        field(6; "Requisitions Pending Approval"; Integer)
        {
            CalcFormula = count("HR Employee Requisitions" where("Approval Status" = const(Approved)));
            FieldClass = FlowField;
        }
        field(7; "Pending Approvals"; Integer)
        {
            CalcFormula = count("Approval Entry" where(Status = const(Open)));
            FieldClass = FlowField;
        }
        field(8; "Contracts Due"; Integer)
        {
            CalcFormula = count("HR Employees");
            FieldClass = FlowField;
        }
        field(9; "Probation Due"; Integer)
        {
        }
        field(10; "Upcoming Birthdays"; Integer)
        {
        }
        field(11; "Leave Resume Due"; Integer)
        {
        }
        field(12; "Upcoming Leave"; Integer)
        {
        }
        field(13; "Upcoming Company Activities"; Integer)
        {
        }
        field(14; "Upcoming Staff Separation"; Integer)
        {
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        OneMonth: Date;
}

