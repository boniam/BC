#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532326 "Checkoff Header"
{
    DrillDownPageID = "Checkoff Header List";
    LookupPageID = "Checkoff Header List";

    fields
    {
        field(1;"No.";Code[20])
        {

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                  NoSetup.Get();
                  NoSeriesMgt.TestManual(NoSetup."Checkoff No.");
                  "No. Series" := '';
                end;
            end;
        }
        field(2;"No. Series";Code[10])
        {
        }
        field(3;"Date Entered";Date)
        {
        }
        field(4;"Time Entered";Time)
        {
        }
        field(5;"Entered By";Code[50])
        {
        }
        field(6;"Posting Date";Date)
        {
        }
        field(7;"Account Type";Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        }
        field(8;"Account No.";Code[20])
        {
            TableRelation = if ("Account Type"=filter(Customer)) Customer."No."
                            else if ("Account Type"=filter("Bank Account")) "Bank Account"."No.";

            trigger OnValidate()
            begin
                if Customer.Get("Account No.") then begin
                  "Account Name":=Customer.Name;
                  end else
                  "Account Name":='';
            end;
        }
        field(9;"Account Name";Text[50])
        {
        }
        field(10;"Document No.";Code[20])
        {
        }
        field(11;Amount;Decimal)
        {
        }
        field(12;"Scheduled Amount";Decimal)
        {
            CalcFormula = sum("Checkoff Lines".Amount where ("Checkoff Header"=field("No.")));
            DecimalPlaces = 2:2;
            FieldClass = FlowField;
        }
        field(13;"Employer Code";Code[20])
        {
            TableRelation = Customer;

            trigger OnValidate()
            begin
                if Customer.Get("Employer Code") then begin
                  "Employer Name":=Customer.Name;
                  end else
                  "Employer Name":='';
            end;
        }
        field(14;"Employer Name";Text[50])
        {
            Editable = false;
        }
        field(15;"Total Count";Integer)
        {
            CalcFormula = count("Checkoff Lines" where ("Checkoff Header"=field("No.")));
            FieldClass = FlowField;
        }
        field(16;Description;Text[50])
        {
        }
        field(17;Posted;Boolean)
        {
        }
        field(18;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(19;"Posted Records";Integer)
        {
            CalcFormula = count("Checkoff Lines" where ("Checkoff Header"=field("No."),
                                                        Posted=filter(true)));
            FieldClass = FlowField;
        }
        field(20;"Vendor No";Code[20])
        {
            TableRelation = Vendor;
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
        if "No."= '' then begin
          NoSetup.Get();
          NoSetup.TestField(NoSetup."Checkoff No.");
          NoSeriesMgt.InitSeries(NoSetup."Checkoff No.",xRec."No. Series",0D,"No.","No. Series");
          end;

        "Date Entered":=Today;
        "Time Entered":=Time;
        "Entered By":=UserId;
    end;

    var
        NoSetup: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Customer: Record Customer;
}
