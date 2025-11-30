#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532525 Micro_Fin_Transactions
{

    fields
    {
        field(1;"No.";Code[10])
        {
            Editable = true;
        }
        field(2;"Transaction Date";Date)
        {
            Editable = true;
        }
        field(3;"Transaction Time";Time)
        {
            Editable = true;
        }
        field(4;"Micro Saver Control Account";Code[20])
        {
            Editable = true;
            TableRelation = Vendor."No.";
        }
        field(5;"Group Code";Code[20])
        {
            Editable = true;
            TableRelation = Members."No." where ("Group Account"=const(true));

            trigger OnValidate()
            begin
                if Posted<>true then begin
                MicroSubform.Reset;
                MicroSubform.SetRange(MicroSubform."No.","No.");
                if MicroSubform.Find('-') then
                MicroSubform.DeleteAll;

                GroupMembers.Reset;
                GroupMembers.SetRange(GroupMembers."Group Account No.","Group Code");
                if GroupMembers.Find('-') then begin
                repeat
                //MESSAGE('GroupMembers."Group Code"%1',GroupMembers."Group Account Number");
                MicroSubform.Init;
                MicroSubform."No.":="No.";
                 MicroSubform."Account Number":=GroupMembers."No.";
                 MicroSubform."Account Name":=GroupMembers.Name;
                 MicroSubform."Group Code":="Group Code";
                 MicroSubform."Branch/Agent":="Bank Branch/Agent";
                 MicroSubform."Date Banked":="Date Banked";
                if "Group Code"<>'' then
                Memb.Get("Group Code");
                "Group Name":=Memb.Name;


                 LoanApplic.Reset;
                 //LoanApplic.SETRANGE(LoanApplic."Loan Group",LoanApplic."Loan Group"::MFI);
                 LoanApplic.SetRange(LoanApplic."Member No.",GroupMembers."No.");
                  LoanApplic.CalcFields(LoanApplic."Outstanding Balance",LoanApplic."Outstanding Bills",LoanApplic."Outstanding Interest");
                 LoanApplic.SetFilter(LoanApplic."Outstanding Balance",'>0');
                 if LoanApplic.Find('-') then begin
                 repeat
                 LoanApplic.CalcFields(LoanApplic."Outstanding Balance",LoanApplic."Outstanding Bills",LoanApplic."Outstanding Interest");
                 grouptrans.Init;
                 grouptrans."Transactions number":="No.";
                 grouptrans."Member Number":=LoanApplic."Member No.";
                 grouptrans."Loan Number":=LoanApplic."Loan No.";
                 grouptrans.Principal:=LoanApplic.Repayment;
                 grouptrans."Interest Amount":=LoanApplic."Outstanding Interest";
                 grouptrans.Insert;

                 if LoanApplic."Outstanding Balance" > 0 then begin
                    MicroSubform."Expected Principle Amount":=MicroSubform."Expected Principle Amount"+LoanApplic.Repayment;
                    MicroSubform."Expected Interest":=MicroSubform."Expected Interest"+LoanApplic."Outstanding Interest";
                     MicroSubform."Outstanding Balance":=MicroSubform."Outstanding Balance"+LoanApplic."Outstanding Balance";
                     MicroSubform."Branch Code":="Transacting Branch";
                 MicroSubform."Loan No.":=LoanApplic."Loan No.";
                 end;
                 until LoanApplic.Next=0;
                 end;
                  MicroSubform.Reset;
                     MicroSubform."Branch Code":="Transacting Branch";
                //MicroSubform.CALCFIELDS("Expected Principle Amount","Expected Interest","Expected Penalty Charge");
                 MicroSubform.Amount:= MicroSubform."Expected Principle Amount"+ MicroSubform."Expected Interest"+MicroSubform."Expected Penalty Charge";
                 MicroSubform.Insert;
                 until GroupMembers.Next=0;
                 end;
                 end;
            end;
        }
        field(6;Amount;Decimal)
        {
            Editable = true;
        }
        field(7;Balance;Decimal)
        {
        }
        field(8;Posted;Boolean)
        {
            Editable = false;
        }
        field(9;"Posted By";Code[50])
        {
            Editable = false;
        }
        field(10;"Total Repayment";Decimal)
        {
            FieldClass = Normal;
        }
        field(11;"Account No";Code[20])
        {
            TableRelation = if ("Account Type"=const("G/L Account")) "G/L Account"
                            else if ("Account Type"=const(Customer)) Customer
                            else if ("Account Type"=const(Members)) Members
                            else if ("Account Type"=const("Bank Account")) "Bank Account"
                            else if ("Account Type"=const("Fixed Asset")) "Fixed Asset";

            trigger OnValidate()
            begin
                if "Account Type"="account type"::"Bank Account" then begin
                  BANKACC.Reset;
                  BANKACC.SetRange(BANKACC."No.","Account No");
                  if BANKACC.Find('-') then begin
                  "Account Name":=BANKACC.Name;
                  end else
                if "Account Type"="account type"::Members then begin
                VEND.Reset;
                VEND.SetRange(VEND."No.","Account No");
                if VEND.Find('-') then begin
                "Account Name":=VEND.Name;
                end;
                end;
                end;
            end;
        }
        field(12;"No. Series";Code[10])
        {
        }
        field(13;"Savings/Loan Rep";Option)
        {
            OptionMembers = Savings,"Loan Repayment";
        }
        field(14;"Post to InterBranch Account";Boolean)
        {
        }
        field(15;"Transacting Branch";Code[20])
        {
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
        field(16;"Total Savings";Decimal)
        {
            CalcFormula = sum(Micro_Fin_Schedules.Amount where ("No."=field("No.")));
            FieldClass = FlowField;
        }
        field(17;"Account Type";Option)
        {
            OptionCaption = 'G/L Account,Customer,Members,Bank Account,Fixed Asset';
            OptionMembers = "G/L Account",Customer,Members,"Bank Account","Fixed Asset";
        }
        field(18;"Account Name";Code[50])
        {
        }
        field(19;"Total Penalty";Decimal)
        {
        }
        field(20;"Total Principle";Decimal)
        {
        }
        field(21;"Total Interest";Decimal)
        {
        }
        field(22;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(23;"Total Amount";Decimal)
        {
            CalcFormula = sum(Micro_Fin_Schedules.Amount where ("No."=field("No."),
                                                                "Group Code"=field("Group Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(24;"Group Name";Text[50])
        {
        }
        field(25;"Total Amount Received";Decimal)
        {
            Editable = false;
        }
        field(26;Cashier;Code[50])
        {
        }
        field(27;"Date Banked";Date)
        {
        }
        field(28;"Bank Branch/Agent";Code[30])
        {
        }
        field(50008;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            Description = 'Stores the reference to the first global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(50009;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Description = 'Stores the reference of the second global dimension in the database';
            NotBlank = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
    }

    keys
    {
        key(Key1;"No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
         if Posted then
         Error('Cannot delete a posted transaction');
    end;

    trigger OnInsert()
    begin
         if "No." = '' then begin
          SalesSetup.Get;
          SalesSetup.TestField(SalesSetup."Micro Finance Transactions");
          noseriesmgt.InitSeries(SalesSetup."Micro Finance Transactions",xRec."No. Series",0D,"No.","No. Series");
         end;

        "Transaction Date":=Today;
        "Transaction Time":=Time;
        Cashier:=UserId;
        //"Posted By":= USERID;
        UserSetup.Get(UserId);
        "Transacting Branch":=UserSetup."Global Dimension 2 Code";
        "Global Dimension 1 Code":=UserSetup."Global Dimension 1 Code";
        "Global Dimension 2 Code":=UserSetup."Global Dimension 2 Code";
    end;

    trigger OnModify()
    begin
         if Posted then
         Error('Cannot modify a posted transaction');
    end;

    var
        GroupMembers: Record Members;
        LoanApplic: Record Loans;
        noseriesmgt: Codeunit NoSeriesManagement;
        SalesSetup: Record "Banking No Setup";
        MicroSubform: Record Micro_Fin_Schedules;
        BANKACC: Record "Bank Account";
        VEND: Record "Savings Accounts";
        grouptrans: Record "Group Transactions";
        Memb: Record Members;
        user: Record "User Setup";
        UserSetup: Record "User Setup";
}
