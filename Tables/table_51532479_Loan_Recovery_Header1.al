#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532479 "Loan Recovery Header1"
{

    fields
    {
        field(1; "No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Description; Text[50])
        {
        }
        field(3; Date; Date)
        {
        }
        field(4; Posted; Boolean)
        {
        }
        field(5; "Recovery Code"; Code[20])
        {

            trigger OnValidate()
            begin
                if "Recovery Code" <> xRec."Recovery Code" then begin
                    NoSetup.Get();
                    //NoSeriesMgt.TestManual(NoSetup.LOAN);
                    "No. Series" := '';
                end;
            end;
        }
        field(6; "No. Series"; Code[20])
        {
        }
    }

    keys
    {
        key(Key1; "Recovery Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "Recovery Code" = '' then begin
            NoSetup.Get();
            NoSetup.TestField(NoSetup."Salary Nos.");
            NoSeriesMgt.InitSeries(NoSetup."Salary Nos.", xRec."No. Series", 0D, "Recovery Code", "No. Series");
        end;

        //"Entered By":=UPPERCASE(USERID);
        //"Date Entered":=TODAY;
        //"Time Entered":=TIME;
    end;

    var
        NoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
