#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532264 "M-SACCO Applications"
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

            trigger OnValidate()
            begin
                "Customer ID No":=DelChr("Customer ID No",'=','A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|+|-|_');

                FieldLength("Customer ID No",10);
                Sav.Reset;
                Sav.SetRange(Sav."ID No.","Customer ID No");
                if Sav.FindFirst then begin
                  "Customer Name":=Sav.Name;
                  Validate("Customer Name");
                  //IF STRLEN(Sav."ID No.")>9 THEN BEGIN
                  Evaluate(PhoneNu,(CopyStr(Sav."Mobile Phone No",StrLen(Sav."Mobile Phone No")-9,10)));
                  "MPESA Mobile No":='+254'+Format(PhoneNu);
                  //END; //ELSE ERROR('The Mobile Phone number %1 is not valid',Sav."Mobile Phone No");
                  Validate("MPESA Mobile No");
                end else Error('This ID No does not exist in the system');
            end;
        }
        field(8;"Customer Name";Text[200])
        {

            trigger OnValidate()
            begin

                "Customer Name":=DelChr("Customer Name",'=','0|1|2|3|4|5|6|7|8|9|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|-|+|_|~');

                //FieldLength("MPESA Mobile No",10);
            end;
        }
        field(9;"MPESA Mobile No";Text[50])
        {

            trigger OnValidate()
            begin

                "MPESA Mobile No":=DelChr("MPESA Mobile No",'=','A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|-');

                FieldLength("MPESA Mobile No",13);
            end;
        }
        field(10;"MPESA Corporate No";Code[30])
        {
        }
        field(11;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(12;Comments;Text[200])
        {
        }
        field(13;"Rejection Reason";Text[30])
        {
        }
        field(14;"Date Approved";Date)
        {
        }
        field(15;"Time Approved";Time)
        {
        }
        field(16;"Approved By";Code[30])
        {
        }
        field(17;"Date Rejected";Date)
        {
        }
        field(18;"Time Rejected";Time)
        {
        }
        field(19;"Rejected By";Code[30])
        {
        }
        field(20;"Sent To Server";Option)
        {
            OptionMembers = No,Yes;
        }
        field(21;"No. Series";Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(22;"1st Approval By";Code[30])
        {
        }
        field(23;"Date 1st Approval";Date)
        {
        }
        field(24;"Time First Approval";Time)
        {
        }
        field(25;"Withdrawal Limit Code";Code[20])
        {
            TableRelation = "M-SACCO Withdrawal Limits".Code;

            trigger OnValidate()
            begin
                WithdrawLimit.Reset;
                WithdrawLimit.SetRange(WithdrawLimit.Code,"Withdrawal Limit Code");
                if WithdrawLimit.Find('-') then begin
                WithdrawLimit.TestField(WithdrawLimit."Limit Amount");
                "Withdrawal Limit Amount":=WithdrawLimit."Limit Amount";
                end;
            end;
        }
        field(26;"Withdrawal Limit Amount";Decimal)
        {
        }
        field(27;"Application Type";Option)
        {
            OptionMembers = Initial,Change,Disable;

            trigger OnValidate()
            begin
                if "Application Type"="application type"::Initial then begin
                if "Application No"<>'' then begin
                Error('Please ensure the application number field is blank if the application is not a change application.');
                end;
                end;
            end;
        }
        field(28;"Application No";Code[10])
        {
            TableRelation = "M-SACCO Applications".No where (Status=const(Approved));

            trigger OnValidate()
            begin
                if ("Application Type"="application type"::Initial) then begin //OR ("Application Type"<>"Application Type"::Disable) THEN BEGIN
                Error('The application must either be a change or Disable application before selecting this option.');
                end;

                MPESAApp.Reset;
                MPESAApp.SetRange(MPESAApp.No,"Application No");
                if MPESAApp.Find('-') then begin
                "Old Telephone No":=MPESAApp."MPESA Mobile No";
                "Document Serial No":=MPESAApp."Document Serial No";
                "Customer ID No":=MPESAApp."Customer ID No";
                "Customer Name":=MPESAApp."Customer Name";
                end
                else begin
                "Old Telephone No":='';
                end;

                MPESAAppDetails.Reset;
                MPESAAppDetails.SetRange(MPESAAppDetails."Application No",No);
                if MPESAAppDetails.Find('-') then begin
                repeat
                MPESAAppDetails.Delete;
                until MPESAAppDetails.Next=0
                end;


                MPESAAppDetails.Reset;
                MPESAAppDetails.SetRange(MPESAAppDetails."Application No","Application No");
                if MPESAAppDetails.Find('-') then begin
                repeat
                MPESAAppDet2.Reset;
                MPESAAppDet2.Init;
                MPESAAppDet2."Application No":=No;
                MPESAAppDet2."Account Type":=MPESAAppDetails."Account Type";
                MPESAAppDet2."Account No.":=MPESAAppDetails."Account No.";
                MPESAAppDet2.Description:=MPESAAppDetails.Description;
                MPESAAppDet2.Insert;
                until MPESAAppDetails.Next=0
                end;
            end;
        }
        field(29;Changed;Option)
        {
            OptionMembers = No,Yes;
        }
        field(30;"Date Changed";Date)
        {
        }
        field(31;"Time Changed";Time)
        {
        }
        field(32;"Changed By";Code[30])
        {
        }
        field(33;"Old Telephone No";Code[30])
        {
        }
        field(34;"I agree information is true";Boolean)
        {
        }
        field(35;"App Status";Option)
        {
            OptionMembers = Pending,"1st Approval",Approved,Rejected;
        }
        field(36;"Responsibility Center";Code[20])
        {
            TableRelation = "Responsibility CenterBR";
        }
        field(37;"Virtual Registration";Boolean)
        {
        }
        field(38;"Re-Opened By";Code[50])
        {
            Editable = false;
        }
        field(39;"Date Re-Opened";Date)
        {
            Editable = false;
        }
        field(40;"Recruited By12";Code[20])
        {
            Enabled = false;
        }
        field(41;"Recruited By Name12";Text[50])
        {
            Enabled = false;
        }
        field(50090;"Recruited by Name";Code[40])
        {
            Editable = false;
            TableRelation = "HR Employees"."Full Name";
        }
        field(50091;"Recruited By Type";Option)
        {
            OptionMembers = Marketer,Others,Staff,"Board Member",Member;
        }
        field(50092;"Recruited By";Code[20])
        {
            TableRelation = if ("Recruited By Type"=filter(Staff|Marketer)) "HR Employees"."No."
                            else if ("Recruited By Type"=filter("Board Member"|Others)) Members where ("Account Category"=filter("Board Members"|Member))
                            else if ("Recruited By Type"=filter(Member)) Members where ("Account Category"=filter("Board Members"|Member))
                            else if ("Recruited By Type"=filter(Marketer)) Members where ("Account Category"=filter("Board Members"|Member))
                            else if ("Recruited By Type"=filter(Others)) "HR Employees"."No."
                            else Members;

            trigger OnValidate()
            begin
                // IF CustMembr.GET("Reactivated By") THEN
                //  "Reactivated by Name":=CustMembr.Name;
                if HREmployees.Get("Recruited By") then
                  "Recruited by Name":=HREmployees."Full Name";
                //now
            end;
        }
    }

    keys
    {
        key(Key1;No)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if Status<>Status::Open then begin
        Error('You cannot delete the MPESA transaction because it has already been sent for first approval.');
        end;
    end;

    trigger OnInsert()
    begin

          if No = '' then begin
          NoSetup.Get;
          NoSetup.TestField(NoSetup."M-SACCO Application Nos");
          NoSeriesMgt.InitSeries(NoSetup."M-SACCO Application Nos",xRec."No. Series",0D,No,"No. Series");
          end;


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
        Sav: Record "Savings Accounts";
        PhoneNu: Integer;
        HREmployees: Record "HR Employees";


    procedure FieldLength(VarVariant: Text;FldLength: Integer): Text
    var
        FieldLengthError: label 'Field cannot be more than %1 Characters.';
    begin
        if StrLen(VarVariant) > FldLength then
          Error(FieldLengthError,FldLength);
    end;
}
