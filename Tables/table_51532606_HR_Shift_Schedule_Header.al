#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532606 "HR Shift Schedule Header"
{
    DrillDownPageID = "HR Shift Schedule Header List";
    LookupPageID = "HR Shift Schedule Header List";

    fields
    {
        field(1;"Code";Code[20])
        {
            Editable = false;
        }
        field(2;"Shift Code";Code[20])
        {
            TableRelation = "HR Shift Management".Code;
        }
        field(3;"Assigned Employees";Integer)
        {
            CalcFormula = count("HR Shift Schedule Lines" where (Code=field(Code)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(4;"No. Series";Code[20])
        {
        }
        field(5;Description;Text[30])
        {
        }
    }

    keys
    {
        key(Key1;"Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        if Code = '' then begin
          HRSetup.Get;
          HRSetup.TestField(HRSetup."Shift Schedule Nos");
          NoSeriesMgt.InitSeries(HRSetup."Shift Schedule Nos",xRec."No. Series",0D,Code,"No. Series");
        end;
    end;

    var
        HRSetup: Record "HR Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
