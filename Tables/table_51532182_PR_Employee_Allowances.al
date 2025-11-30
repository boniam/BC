#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532182 "PR Employee Allowances"
{

    fields
    {
        field(1; "Job Grade"; Code[10])
        {
            TableRelation = "HR Lookup Values".Code where(Type = filter("Job Group"));
        }
        field(8; County; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Dimension Code" = filter('BRANCH'));
        }
        field(9; "Transaction Code"; Code[10])
        {
            TableRelation = "prTransaction Codes"."Transaction Code";

            trigger OnValidate()
            begin
                TransCode.Reset;
                TransCode.SetRange(TransCode."Transaction Code", "Transaction Code");
                if TransCode.Find('-') then
                    Description := TransCode."Transaction Name";
            end;
        }
        field(10; Amount; Decimal)
        {
        }
        field(11; Description; Text[100])
        {
            CalcFormula = lookup("prTransaction Codes"."Transaction Name" where("Transaction Code" = field("Transaction Code")));
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Job Grade", County, "Transaction Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        TransCode: Record "prTransaction Codes";
}
