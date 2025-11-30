#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532001 "Agent Applications Two"
{

    fields
    {
        field(1;"Agent Code";Code[30])
        {
            Editable = true;
        }
        field(2;"Date Entered";Date)
        {
        }
        field(3;"Time Entered";Time)
        {
        }
        field(4;"Entered By";Code[30])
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
        field(8;Name;Text[200])
        {
        }
        field(9;"Mobile No";Text[50])
        {
        }
        field(11;Status;Option)
        {
            Editable = true;
            OptionCaption = 'Open,Pending,Approved,Rejected,New PIN Sent';
            OptionMembers = Open,Pending,Approved,Rejected,"New PIN Sent";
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

            trigger OnValidate()
            begin
                //ERROR('Changed  to %1',"Sent To Server");
            end;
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
        field(27;Account;Code[30])
        {
            TableRelation = "Savings Accounts"."No.";

            trigger OnValidate()
            begin
                Vend.Reset;
                Vend.SetRange(Vend."No.",Account);
                if Vend.Find ('-') then begin
                "Customer ID No":=Vend."ID No.";
                Name:=Vend.Name;
                "Mobile No":=Vend."Phone No.";
                "Date of Birth":=Vend."Date of Birth";
                Modify;
                end;
            end;
        }
        field(28;"Name of the Proposed Agent";Text[200])
        {
        }
        field(29;"Date of Birth";Date)
        {
        }
        field(30;"Type of Business";Text[200])
        {
        }
        field(31;"Place of Business";Text[50])
        {
        }
        field(32;"Business/Work Experience";Text[100])
        {
        }
        field(33;"Name of Banker";Text[50])
        {
        }
        field(34;"PIN(KRA)";Code[30])
        {
        }
        field(36;NewApps;Integer)
        {
        }
        field(37;"Comm Account";Code[30])
        {
            TableRelation = Vendor."No." where ("Vendor Posting Group"=const('AGENCY'));

            trigger OnValidate()
            begin
                Vend.Reset;
                Vend.SetRange(Vend."No.",Account);
                if Vend.Find ('-') then begin
                "Customer ID No":=Vend."ID No.";
                Name:=Vend.Name;
                "Mobile No":=Vend."Phone No.";
                "Date of Birth":=Vend."Date of Birth";
                Modify;
                end;
            end;
        }
        field(38;"Internal Agent";Boolean)
        {
        }
        field(39;"Global Dimension 1 Code";Code[10])
        {
        }
        field(40;"Global Dimension 2 Code";Code[10])
        {
        }
        field(41;Default;Boolean)
        {
            Enabled = true;
        }
        field(42;Descriiption;Text[30])
        {
        }
        field(43;"Internal Float Account";Code[20])
        {
            TableRelation = "Bank Account"."No." where ("Bank Type"=const(Cashier));

            trigger OnValidate()
            begin
                BankAccount.Reset;
                BankAccount.SetRange(BankAccount."No.","Internal Float Account");
                if BankAccount.Find ('-') then begin
                Name:=BankAccount.Name;
                "Mobile No":=BankAccount."Phone No.";
                Modify;
                end;
            end;
        }
        field(44;"Device ID";Text[100])
        {

            trigger OnValidate()
            begin
                UserSetup.Get(UserId);
                  if UserSetup."Modify Agent Device ID" = true then begin
                      "Device ID Last Modified By":=UserId;
                      Modify;
                  end else Error('You do not have authorization to modify this field');
            end;
        }
        field(45;"Is Admin";Boolean)
        {
        }
        field(46;"Device ID Last Modified By";Code[50])
        {
        }
    }

    keys
    {
        key(Key1;"Agent Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        
        /*IF Status<>Status::Open THEN BEGIN
        ERROR('You cannot delete this Agency application.');
        END;*/

    end;

    trigger OnInsert()
    begin

          if "Agent Code" = '' then begin
          AgencyNos.Get();
          AgencyNos.TestField(AgencyNos."Agency Nos");
          NoSeriesMgt.InitSeries(AgencyNos."Agency Nos",xRec."No. Series",0D,"Agent Code","No. Series");
          end;


        "Entered By":=UserId;
        "Date Entered":=Today;
        "Time Entered":=Time;
    end;

    trigger OnModify()
    begin
        
        /*IF Status<>Status::Approved THEN BEGIN
        ERROR('You cannot Approve the agency application.')
        END;*/

    end;

    var
        AgencyNos: Record "General Set-Up";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        WithdrawLimit: Record "M-SACCO Withdrawal Limits";
        MPESAAppDetails: Record "M-SACCO Applications";
        Vend: Record "Savings Accounts";
        BankAccount: Record "Bank Account";
        UserSetup: Record "User Setup";
}
