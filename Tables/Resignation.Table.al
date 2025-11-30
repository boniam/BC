#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532005 Resignation
{

    fields
    {
        field(1;"Resignation ID";Code[10])
        {
            Editable = false;
            NotBlank = false;

            trigger OnValidate()
            begin
                if "Resignation ID" <> xRec."Resignation ID" then begin
                  HRSetup.Get;
                  NoSeriesMgt.TestManual(HRSetup.test);
                  "No. Series":= '';
                end;
            end;
        }
        field(2;"Employee Code";Code[10])
        {
            TableRelation = "HR Employees"."No.";

            trigger OnValidate()
            begin

                    emp.Reset;
                    emp.SetRange(emp."No.", "Employee Code");
                    if emp.Find('-') then
                     "Employees Names":= emp."First Name" +' '+ emp."Middle Name" +' '+ emp."Last Name";
                     //MESSAGE("Employees Names");
            end;
        }
        field(3;"Employees Names";Text[60])
        {
            Editable = false;
        }
        field(4;"Resignation Reason";Text[100])
        {
        }
        field(5;"Applicationo Date";Date)
        {
        }
        field(6;"Resign Due Date";Date)
        {
        }
        field(7;Comments;Text[60])
        {
        }
        field(8;"No. Series";Code[10])
        {
        }
    }

    keys
    {
        key(Key1;"Resignation ID")
        {
            Clustered = true;
        }
        key(Key2;"Employee Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "Resignation ID" = '' then begin
          HRSetup.Get;
          HRSetup.TestField(HRSetup.test);
          NoSeriesMgt.InitSeries(HRSetup.test,xRec."No. Series",0D,"Resignation ID","No. Series");
        end;
    end;

    var
        emp: Record "HR Employees";
        HRSetup: Record "HR Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
