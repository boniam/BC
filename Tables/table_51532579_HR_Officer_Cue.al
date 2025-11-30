#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532579 "HR Officer Cue"
{

    fields
    {
        field(1;Active;Integer)
        {
            CalcFormula = count("HR Employees" where (Status=filter(Active)));
            FieldClass = FlowField;
        }
        field(2;Female;Integer)
        {
            CalcFormula = count("HR Employees" where (Gender=filter(" "),
                                                      Status=filter(Active)));
            FieldClass = FlowField;
        }
        field(3;Male;Integer)
        {
            CalcFormula = count("HR Employees" where (Gender=filter(Male),
                                                      Status=filter(Active)));
            FieldClass = FlowField;
        }
        field(4;"code";Code[10])
        {
        }
        field(5;"Approved Leave";Integer)
        {
            CalcFormula = count("HR Leave Application" where (Status=const(Approved)));
            FieldClass = FlowField;
        }
        field(6;"Approved  Trainings";Integer)
        {
            CalcFormula = count("HR Training App Header" where (Status=const(Approved)));
            FieldClass = FlowField;
        }
        field(7;"Approved Transport Requisition";Integer)
        {
            CalcFormula = count("HR Transport Requisition Head" where (Status=const(Approved)));
            FieldClass = FlowField;
        }
        field(8;"Pending Approvals";Integer)
        {
            CalcFormula = count("Approval Entry" where (Status=const(Open)));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}
