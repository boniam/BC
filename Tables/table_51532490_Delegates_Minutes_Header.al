#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532490 "Delegates Minutes Header"
{

    fields
    {
        field(1;"Code";Code[50])
        {
        }
        field(2;Venue;Text[30])
        {
        }
        field(3;"Start Time";Time)
        {
        }
        field(4;"End Time";Time)
        {
        }
        field(5;Month;Integer)
        {
        }
        field(6;Year;Integer)
        {
        }
        field(9;"No. Series";Code[20])
        {
        }
        field(10;"Electoral Zone";Code[50])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code;
        }
        field(11;"Created By";Code[50])
        {
        }
        field(12;"Creation Date";Date)
        {
        }
        field(13;Posted;Boolean)
        {
        }
        field(14;"Meeting Date";DateTime)
        {
        }
        field(15;"Delegate Group";Code[50])
        {
            TableRelation = "Delegate Groupss".Code;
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
          MembNoSeries.Get;
          MembNoSeries.TestField(MembNoSeries."Delegate Minutes Nos.");
          NoSeriesMgt.InitSeries(MembNoSeries."Delegate Minutes Nos.",xRec."No. Series",0D,Code,"No. Series");
          "Created By":=UserId;
          "Creation Date":=Today;
        end;
    end;

    var
        MembNoSeries: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
}
