#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532558 "M-SACCO Applics History"
{
    DrillDownPageID = "Mpesa Applications List";
    LookupPageID = "Mpesa Applications List";

    fields
    {
        field(1;No;Code[30])
        {
        }
        field(2;"Date Entered";Date)
        {
        }
        field(3;"Time Entered";Time)
        {
        }
        field(4;"Entered By";Code[40])
        {
        }
        field(5;"Document Serial No";Text[50])
        {
        }
        field(6;"Document Date";Date)
        {
        }
        field(7;"Customer ID No";Code[50])
        {
        }
        field(8;"Customer Name";Text[200])
        {
        }
        field(9;"MPESA Mobile No";Text[50])
        {
        }
        field(10;"MPESA Corporate No";Code[30])
        {
        }
        field(11;"Account No";Code[30])
        {
        }
        field(12;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(13;Comments;Text[200])
        {
        }
        field(14;"Rejection Reason";Text[30])
        {
        }
        field(15;"Date Approved";Date)
        {
        }
        field(16;"Time Approved";Time)
        {
        }
        field(17;"Approved By";Code[30])
        {
        }
        field(18;"Date Rejected";Date)
        {
        }
        field(19;"Time Rejected";Time)
        {
        }
        field(20;"Rejected By";Code[30])
        {
        }
        field(21;"Time First Approval";Time)
        {
        }
        field(22;"Withdrawal Limit Code";Code[20])
        {
            TableRelation = "M-SACCO Withdrawal Limits".Code;
        }
        field(23;"Withdrawal Limit Amount";Decimal)
        {
        }
        field(24;"Application Type";Option)
        {
            OptionMembers = Initial,Change;
        }
        field(25;"Application No";Code[10])
        {
        }
        field(26;Changed;Option)
        {
            OptionMembers = No,Yes;
        }
        field(27;"Date Changed";Date)
        {
        }
        field(28;"Time Changed";Time)
        {
        }
        field(29;"Changed By";Code[30])
        {
        }
        field(30;"Entry No";Integer)
        {
            AutoIncrement = true;
            InitValue = 0;
            MinValue = 0;
        }
    }

    keys
    {
        key(Key1;"Entry No")
        {
            Clustered = true;
        }
        key(Key2;No)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin

        //ERROR('Delete is not allowed.');
    end;

    trigger OnInsert()
    begin
        /*
          IF No = '' THEN BEGIN
          NoSetup.GET;
          NoSetup.TESTFIELD(NoSetup."M-SACCO Application Nos");
          NoSeriesMgt.InitSeries(NoSetup."M-SACCO Application Nos",xRec."Time First Approval",0D,No,"Time First Approval");
          END;
        */
        
        "Entered By":=UserId;
        "Date Entered":=Today;
        "Time Entered":=Time;

    end;

    var
        NoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        WithdrawLimit: Record "M-SACCO Withdrawal Limits";
        MPESAApp: Record "M-SACCO Applications";
        MPESAAppDetails: Record "M-SACCO Application Details";
        MPESAAppDet2: Record "M-SACCO Application Details";


    procedure FieldLength(VarVariant: Text;FldLength: Integer): Text
    var
        FieldLengthError: label 'Field cannot be more than %1 Characters.';
    begin
        if StrLen(VarVariant) > FldLength then
          Error(FieldLengthError,FldLength);
    end;
}
