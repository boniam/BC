#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532224 "Standing Order Header"
{
    DrillDownPageID = "Standing Order List";
    LookupPageID = "Standing Order List";

    fields
    {
        field(1;"No.";Code[10])
        {
            Editable = false;

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                  SeriesSetup.Get();
                  NoSeriesMgt.TestManual(SeriesSetup."Standing Order Nos.");
                  "No. Series" := '';
                end;
            end;
        }
        field(2;"Application Date";Date)
        {
            Editable = false;
        }
        field(3;"No. Series";Code[10])
        {
            Editable = false;
        }
        field(4;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected,Stopped';
            OptionMembers = Open,Pending,Approved,Rejected,Stopped;
        }
        field(5;"Transaction Branch";Code[10])
        {
        }
        field(6;"Responsibility Center";Code[20])
        {
            TableRelation = "Responsibility Center";
        }
        field(7;"Source Account Type";Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        }
        field(8;"Source Account No.";Code[20])
        {
            TableRelation = if ("Source Account Type"=const("G/L Account")) "G/L Account"
                            else if ("Source Account Type"=const(Customer)) Customer
                            else if ("Source Account Type"=const(Vendor)) Vendor
                            else if ("Source Account Type"=const("Bank Account")) "Bank Account"
                            else if ("Source Account Type"=const("Fixed Asset")) "Fixed Asset"
                            else if ("Source Account Type"=const("IC Partner")) "IC Partner"
                            else if ("Source Account Type"=const(Savings)) "Savings Accounts" where ("Product Category"=filter(" "|"Deposit Contribution"))
                            else if ("Source Account Type"=const(Credit)) "Credit Accounts";

            trigger OnValidate()
            begin

                if Account.Get("Source Account No.") then begin
                "Payroll/Staff No.":=Account."Payroll/Staff No./Farm No.";
                "Source Account Name" :=Account.Name;
                "Member No.":=Account."Member No.";
                "ID Number":=Account."ID No.";
                end;
            end;
        }
        field(9;"Source Account Name";Text[80])
        {
            Editable = false;
        }
        field(10;"Member No.";Code[10])
        {
            Editable = false;
        }
        field(11;"ID Number";Code[20])
        {
            Editable = false;
        }
        field(12;"Payroll/Staff No.";Code[20])
        {
            Editable = false;
        }
        field(13;Description;Text[50])
        {
            Description = 'LookUp to Standing Orders Description Table';
        }
        field(14;Amount;Decimal)
        {
        }
        field(15;"Allocated Amount";Decimal)
        {
            CalcFormula = sum("Standing Order Lines".Amount where ("Document No."=field("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(16;Balance;Decimal)
        {
            Editable = false;
        }
        field(20;"Standing Order Type";Option)
        {
            OptionCaption = 'Internal,External,Pensioner';
            OptionMembers = Internal,External,Pensioner;

            trigger OnValidate()
            begin
                if "Standing Order Type"="standing order type"::Pensioner then
                Priority:=1
                else if "Standing Order Type"="standing order type"::Internal then
                Priority:=2
                else if "Standing Order Type"="standing order type"::External then
                Priority:=3;
            end;
        }
        field(21;"Allow Partial Deduction";Boolean)
        {

            trigger OnValidate()
            begin
                STOLines.Reset;
                STOLines.SetRange("Document No.","No.");
                STOLines.SetRange(STOLines."Destination Account Type",STOLines."destination account type"::External);
                if STOLines.Find('-') then begin

                  if STOLines."Destination Account Type"=STOLines."destination account type"::External then
                    Error('An external standing order cannot be partially deducted');
                  end;
            end;
        }
        field(22;"None Salary";Boolean)
        {
            Enabled = false;
        }
        field(23;"Income Type";Code[10])
        {
            TableRelation = "Credit Product Categories".Code;
        }
        field(24;Type;Option)
        {
            OptionCaption = ' ,Fixed,Sweep';
            OptionMembers = " ","Fixed",Sweep;

            trigger OnValidate()
            begin
                StndingOrders.Reset;
                StndingOrders.SetRange(StndingOrders."Source Account No.","Source Account No.");
                StndingOrders.SetRange(StndingOrders.Status,StndingOrders.Status::Approved);
                StndingOrders.SetRange(StndingOrders.Type,Type);
                if StndingOrders.Find('-') then begin
                Error('This member has another standing order of Type %1',StndingOrders.Type);
                end;

                if Type=Type::Sweep then
                Amount:=0;
            end;
        }
        field(25;Priority;Decimal)
        {
        }
        field(26;"Effective/Start Date";Date)
        {

            trigger OnValidate()
            begin
                if "Effective/Start Date"<Today then
                 Error('Date must be in Today or in future');

                "Next Run Date":=CalcDate("Frequency (Months)","Effective/Start Date");
            end;
        }
        field(27;"Frequency (Months)";DateFormula)
        {

            trigger OnValidate()
            begin
                /*EVALUATE(DurationInteger,FORMAT("Duration (Months)"));
                EVALUATE(FrequencyInteger,FORMAT("Frequency (Months)"));
                IF DurationInteger < FrequencyInteger THEN
                  ERROR(DurationError);*/
                
                
                Evaluate(FrequencyText,Format("Frequency (Months)"));
                FrequencyText:=DelChr(Format(FrequencyText),'=','-|+|');
                Evaluate("Frequency (Months)",FrequencyText);
                
                "Next Run Date":=CalcDate("Frequency (Months)","Effective/Start Date");

            end;
        }
        field(28;"Duration (Months)";DateFormula)
        {

            trigger OnValidate()
            begin
                TestField("Effective/Start Date");
                TestField("Frequency (Months)");
                TestField("Duration (Months)");
                
                /*EVALUATE(DurationInteger,FORMAT("Duration (Months)"));
                EVALUATE(FrequencyInteger,FORMAT("Frequency (Months)"));
                IF DurationInteger < FrequencyInteger THEN
                  ERROR(DurationError);*/
                
                Evaluate(DurationText,Format("Duration (Months)"));
                DurationText:=DelChr(Format(DurationText),'=','-|+|');
                Evaluate("Duration (Months)",DurationText);
                
                "End Date":=CalcDate("Duration (Months)","Effective/Start Date");

            end;
        }
        field(29;"End Date";Date)
        {
            Editable = true;
        }
        field(30;Effected;Boolean)
        {
            Editable = false;
        }
        field(31;Unsuccessfull;Boolean)
        {
            Editable = false;
        }
        field(32;"Next Run Date";Date)
        {
        }
        field(33;"Auto Process";Boolean)
        {
        }
        field(34;"Date Reset";Date)
        {
            Editable = false;
        }
        field(35;Invalid;Boolean)
        {
        }
        field(36;Unrecovered;Boolean)
        {
        }
        field(37;"Created By";Code[50])
        {
        }
        field(38;"Bank Code";Code[10])
        {
            TableRelation = "Bank Code Structure"."Bank Code";

            trigger OnValidate()
            begin
                //*
                BankCodes.Reset;
                BankCodes.SetRange(BankCodes."Bank Code","Bank Code");
                if BankCodes.Find('-') then
                  "Bank Name":=BankCodes."Bank Name";

                //*
                if "Bank Code" = '' then begin
                  "Branch Code":=''; "Bank Name":=''; "Bank Account No.":=''; end;
            end;
        }
        field(39;"Branch Code";Code[10])
        {
            TableRelation = "Bank Code Structure"."Branch Code" where ("Bank Code"=field("Bank Code"));
        }
        field(40;"Bank Name";Text[100])
        {
            Editable = false;
        }
        field(41;"Bank Account No.";Code[15])
        {

            trigger OnValidate()
            begin
                if StrLen("Bank Account No.") <>13 then begin
                 Error('Invalid Bank account No. Please enter the correct Bank Account No.');
                end;
            end;
        }
        field(42;"Transfered to EFT";Boolean)
        {
            Description = 'Help Identify eft that has External transfer during eft processing';
        }
        field(43;"Transaction Type";Code[20])
        {
            TableRelation = "Transaction Types".Code where (Type=const("Standing Order"));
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

    trigger OnInsert()
    begin
        if "No." = '' then begin
          SeriesSetup.Get;
          SeriesSetup.TestField(SeriesSetup."Standing Order Nos.");
          NoSeriesMgt.InitSeries(SeriesSetup."Standing Order Nos.",xRec."No. Series",0D,"No.","No. Series");
        end;

        "Application Date":=Today;
        "Created By":=UserId;
    end;

    var
        SeriesSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        StndingOrders: Record "Standing Order Header";
        Account: Record "Savings Accounts";
        BankAcc: Record "Bank Account";
        Cust: Record "Credit Accounts";
        BankCodes: Record "Bank Code Structure";
        FrequencyText: Text;
        DurationText: Text;
        DurationError: label 'Duration cannot be less than Frequency';
        FrequencyInteger: Integer;
        DurationInteger: Integer;
        STOLines: Record "Standing Order Lines";
}
