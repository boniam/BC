#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532290 "Salary Header"
{
    DrillDownPageID = "Salary Lists";
    LookupPageID = "Salary Lists";

    fields
    {
        field(1;No;Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                if No <> xRec.No then begin
                  NoSetup.Get();
                  NoSeriesMgt.TestManual(NoSetup."Salary Nos.");
                  "No. Series" := '';
                end;
            end;
        }
        field(2;"No. Series";Code[20])
        {
        }
        field(3;Posted;Boolean)
        {
        }
        field(6;"Posted By";Code[50])
        {
            Editable = false;
        }
        field(7;"Date Entered";Date)
        {
        }
        field(9;"Entered By";Text[50])
        {
        }
        field(10;Remarks;Text[150])
        {
        }
        field(19;"Date Filter";Date)
        {
            FieldClass = FlowFilter;
        }
        field(20;"Time Entered";Time)
        {
        }
        field(21;"Posting date";Date)
        {
        }
        field(22;"Account Type";Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        }
        field(23;"Account No";Code[30])
        {
            TableRelation = if ("Account Type"=const("G/L Account")) "G/L Account"
                            else if ("Account Type"=const(Customer)) Customer where ("Account Type"=const(Employer))
                            else if ("Account Type"=const(Vendor)) Vendor
                            else if ("Account Type"=const("Bank Account")) "Bank Account"
                            else if ("Account Type"=const("Fixed Asset")) "Fixed Asset"
                            else if ("Account Type"=const("IC Partner")) "IC Partner"
                            else if ("Account Type"=const(Savings)) "Savings Accounts"
                            else if ("Account Type"=const(Credit)) "Credit Accounts";

            trigger OnValidate()
            begin

                if "Account Type"="account type"::Customer then begin
                cust.Reset;
                cust.SetRange(cust."No.","Account No");
                if cust.Find('-') then begin
                "Account Name":=cust.Name;
                end;
                end;

                if "Account Type"="account type"::"G/L Account" then begin
                "GL Account".Reset;
                "GL Account".SetRange("GL Account"."No.","Account No");
                if "GL Account".Find('-') then begin
                "Account Name":="GL Account".Name;
                end;
                end;

                if "Account Type"="account type"::"Bank Account" then begin
                BANKACC.Reset;
                BANKACC.SetRange(BANKACC."No.","Account No");
                if BANKACC.Find('-') then begin
                "Account Name":=BANKACC.Name;

                end;
                end;
            end;
        }
        field(24;"Document No";Code[20])
        {
        }
        field(25;Amount;Decimal)
        {
        }
        field(26;"Scheduled Amount";Decimal)
        {
            CalcFormula = sum("Salary Lines".Amount where ("Salary Header No."=field(No)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(27;"Total Count";Integer)
        {
            CalcFormula = count("Salary Lines" where ("Salary Header No."=field(No)));
            FieldClass = FlowField;
        }
        field(28;"Account Name";Text[30])
        {
            Editable = false;
        }
        field(29;"Employer Code";Code[30])
        {
            TableRelation = Customer."No.";
        }
        field(30;Status;Option)
        {
            Editable = true;
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(31;"Income Type";Code[10])
        {
            TableRelation = "Credit Product Categories".Code;
        }
        field(32;"Destination Transaction Type";Code[20])
        {
            TableRelation = "Transaction Types".Code where (Type=const("Salary Processing"),
                                                            Category=filter(<>Payer));

            trigger OnValidate()
            begin
                "Document No":=No;
            end;
        }
        field(33;Validated;Boolean)
        {
        }
        field(34;"Mutiple Salaries Checked";Boolean)
        {
        }
        field(35;"Last Loan Issue Date";Date)
        {
        }
        field(36;"Source Transaction Type";Code[20])
        {
            TableRelation = "Transaction Types".Code where (Type=const("Salary Processing"),
                                                            Category=const(Payer));

            trigger OnValidate()
            begin
                "Document No":=No;
            end;
        }
        field(37;"Payment Type";Option)
        {
            OptionCaption = ' ,Salaries,Annual Payout';
            OptionMembers = " ",Salaries,"Annual Payout";

            trigger OnValidate()
            begin
                if "Payment Type"="payment type"::"Annual Payout" then begin
                  if "Recovery priorityyy"="recovery priorityyy"::" " then Error('Choose Recovery Priority First');
                  end;
            end;
        }
        field(38;"Other Charges Type";Code[20])
        {
            TableRelation = "Transaction Types".Code where (Type=const("Salary Processing"),
                                                            Category=const(Payer));

            trigger OnValidate()
            begin
                "Document No":=No;
            end;
        }
        field(39;"External payments Account Type";Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        }
        field(40;"External payments Account No";Code[30])
        {
            TableRelation = if ("External payments Account Type"=const("G/L Account")) "G/L Account"
                            else if ("External payments Account Type"=const(Customer)) Customer where ("Account Type"=const(Employer))
                            else if ("External payments Account Type"=const(Vendor)) Vendor
                            else if ("External payments Account Type"=const("Bank Account")) "Bank Account"
                            else if ("External payments Account Type"=const("Fixed Asset")) "Fixed Asset"
                            else if ("External payments Account Type"=const("IC Partner")) "IC Partner"
                            else if ("External payments Account Type"=const(Savings)) "Savings Accounts"
                            else if ("External payments Account Type"=const(Credit)) "Credit Accounts";

            trigger OnValidate()
            begin

                if "External payments Account Type"="external payments account type"::Customer then begin
                cust.Reset;
                cust.SetRange(cust."No.","External payments Account No");
                if cust.Find('-') then begin
                "External payments Account Name":=cust.Name;
                end;
                end;

                if "External payments Account Type"="external payments account type"::"G/L Account" then begin
                "GL Account".Reset;
                "GL Account".SetRange("GL Account"."No.","External payments Account No");
                if "GL Account".Find('-') then begin
                "External payments Account Name":="GL Account".Name;
                end;
                end;

                if "External payments Account Type"="external payments account type"::"Bank Account" then begin
                BANKACC.Reset;
                BANKACC.SetRange(BANKACC."No.","External payments Account No");
                if BANKACC.Find('-') then begin
                "External payments Account Name":=BANKACC.Name;

                end;
                end;
                if "External payments Account Type"="external payments account type"::Savings then begin
                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."No.","External payments Account No");
                if SavingsAccounts.Find('-') then begin
                "External payments Account Name":=SavingsAccounts.Name;

                end;
                end;
            end;
        }
        field(41;"External payments Account Name";Text[100])
        {
            Editable = false;
        }
        field(42;"Product Type";Code[10])
        {
            TableRelation = "Product Factory"."Product ID" where ("Product Class Type"=const(Loan));
        }
        field(43;"Start Date";Date)
        {
        }
        field(44;"End Date";Date)
        {
        }
        field(45;"Special Loan Cut off Date";Date)
        {
        }
        field(50090;"Recovery priorityyy";Option)
        {
            OptionMembers = " ",L08,L21;
        }
        field(50091;"Ecempt L08/L21";Boolean)
        {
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

    trigger OnInsert()
    begin
        if No = '' then begin
        NoSetup.Get();
        NoSetup.TestField(NoSetup."Salary Nos.");
        NoSeriesMgt.InitSeries(NoSetup."Salary Nos.",xRec."No. Series",0D,No,"No. Series");
        end;

        "Entered By":=UpperCase(UserId);
        "Date Entered":=Today;
        "Time Entered":=Time;
    end;

    var
        NoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        "GL Account": Record "G/L Account";
        BANKACC: Record "Bank Account";
        cust: Record Customer;
        SavingsAccounts: Record "Savings Accounts";
}
