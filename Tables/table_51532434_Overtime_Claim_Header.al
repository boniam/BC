#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532434 "Overtime Claim Header"
{

    fields
    {
        field(10;"Claim No";Code[20])
        {
            Editable = false;
        }
        field(11;Department;Text[30])
        {
        }
        field(20;"Date Created";Date)
        {
        }
        field(30;"Created By";Code[20])
        {
        }
        field(40;"Staff No.";Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                  if Employee.Get("Staff No.") then
                    Name:= Employee."No."+ ' '+ Employee."First Name"+' '+Employee."Middle Name";
            end;
        }
        field(50;Name;Text[50])
        {
        }
        field(51;Status;Option)
        {
            OptionCaption = 'Pending,Pending Approval,Approved,Cancelled';
            OptionMembers = Pending,"Pending Approval",Approved,Cancelled;
        }
        field(52;"Responsibility Center";Code[20])
        {
            TableRelation = "Responsibility CenterBR";

            trigger OnValidate()
            begin
                if not UserMgt.CheckRespCenter(1,"Responsibility Center") then
                  Error(
                    Text001,
                    RespCenter.TableCaption,UserMgt.GetPurchasesFilter);
            end;
        }
        field(53;"Currency Code";Code[20])
        {
        }
        field(54;Amount;Decimal)
        {
            CalcFormula = sum("Overtime Claim Lines".Amount where ("Claim No"=field("Claim No")));
            FieldClass = FlowField;
        }
        field(55;"No. Series";Code[20])
        {
        }
        field(56;"No. Printed";Integer)
        {
        }
        field(57;"Total Overtime Hrs";Decimal)
        {
            CalcFormula = sum("Overtime Claim Lines"."No. of Hours" where ("Claim No"=field("Claim No")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(58;"Total Overtime Week Days";Decimal)
        {
            CalcFormula = sum("Overtime Claim Lines"."No. of Hours" where ("Overtime Type"=const(Weekdays),
                                                                           "Claim No"=field("Claim No")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(59;"Total Overtime Weekend & Holid";Decimal)
        {
            CalcFormula = sum("Overtime Claim Lines"."No. of Hours" where ("Overtime Type"=const("Weekends and Holidays"),
                                                                           "Claim No"=field("Claim No")));
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1;"Claim No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        "Date Created":=Today;
        //"Created By":=USERID;
        if "Claim No" = '' then begin
          GenLedgerSetup.Get;
          GenLedgerSetup.TestField(GenLedgerSetup."Overtime Claim Nos");
          NoSeriesMgt.InitSeries(GenLedgerSetup."Overtime Claim Nos",xRec."No. Series",0D,"Claim No","No. Series");
        end;
        "Date Created":=Today;
        "Created By":=UserId;


        //Get the Employee Details
        if UserSetup.Get(UserId) then begin
          if UserSetup."Employee No." = '' then
             Error('Your USERID should be linked to an employee account contact your system administrator');

          "Staff No.":=UserSetup."Employee No.";
          if Employee.Get(UserSetup."Employee No.") then
            Name:= Employee."No."+ ' '+ Employee."First Name"+' '+Employee."Middle Name";

        end;
    end;

    var
        DimMgt: Codeunit DimensionManagement;
        GenLedgerSetup: Record "Cash Office Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        UserMgt: Codeunit "User Setup Management BR";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        RespCenter: Record "Responsibility CenterBR";
        Text001: label 'Your identification is set up to process from %1 %2 only.';
}
