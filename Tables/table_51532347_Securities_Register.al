#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532347 "Securities Register"
{

    fields
    {
        field(1;"No.";Code[10])
        {
            Editable = false;

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                 SalesSetup.Get;
                 NoSeriesMgt.TestManual(SalesSetup."Loan Security Nos.");
                 "No. Series" := '';
                end;
            end;
        }
        field(5;"No. Series";Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(8;"Account No.";Code[20])
        {
            TableRelation = Members;

            trigger OnValidate()
            begin
                if CusMembr.Get("Account No.") then
                 "Account Name":= CusMembr.Name;
            end;
        }
        field(9;"Account Name";Text[100])
        {
            Editable = false;
        }
        field(10;"Collateral Type";Option)
        {
            OptionCaption = ' ,Real Estate,Plant and Equipment,Natural Reserves,Marketable Securities,Inventory,Motor Vehicle';
            OptionMembers = " ","Real Estate","Plant and Equipment","Natural Reserves","Marketable Securities",Inventory,"Motor Vehicle";
        }
        field(11;Collateral;Code[10])
        {
            TableRelation = "Loan Securities Set-up".Code where (Type=field("Collateral Type"));

            trigger OnValidate()
            begin
                if SecurityRegSetUp.Get(Collateral) then begin
                 if SecurityRegSetUp.Blocked then
                  Error(Text001,SecurityRegSetUp."Security Description");

                 "Collateral Name":=SecurityRegSetUp."Security Description";
                 "Collateral Multiplier":=SecurityRegSetUp."Collateral Multiplier";
                 "FSV Multiplier %":=SecurityRegSetUp."FSV Multiplier %";
                 "Forced Sale Value":="Collateral Value"*("FSV Multiplier %"/100);
                 "Collateral Limit":="Forced Sale Value"*("Collateral Multiplier"/100);
                end;
            end;
        }
        field(12;"Collateral Name";Text[80])
        {
            Editable = false;
        }
        field(15;"Collateral Multiplier";Decimal)
        {
            Editable = false;
        }
        field(16;"Collateral Value";Decimal)
        {

            trigger OnValidate()
            begin
                 "Forced Sale Value":="Collateral Value"*("FSV Multiplier %"/100);
                 "Collateral Limit":="Forced Sale Value"*("Collateral Multiplier"/100);
            end;
        }
        field(17;"Collateral Limit";Decimal)
        {
            Description = 'Max. amount Collateral can cover against loan';
            Editable = false;
        }
        field(29;Status;Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected';
            OptionMembers = Open,Pending,Approved,Rejected;
        }
        field(30;"Inward/Outward";Option)
        {
            OptionCaption = ' ,In-Store,Returned';
            OptionMembers = " ","In-Store",Returned;
        }
        field(31;"Last Valuation Date";Date)
        {

            trigger OnValidate()
            begin
                GenSetup.Get;
                if "Last Valuation Date"<>0D then begin
                  if "Last Valuation Date">Today then
                    Error(Text004);
                  GenSetup.TestField("Maximum Valuation Period");
                  if CalcDate(GenSetup."Maximum Valuation Period","Last Valuation Date")<Today then
                    Error(Text003, GenSetup."Maximum Valuation Period");
                SecurityRegSetUp.Reset;
                SecurityRegSetUp.SetRange(SecurityRegSetUp.Type,"Collateral Type");
                if SecurityRegSetUp.Find('-') then begin
                  if Format(SecurityRegSetUp."Revaluation Frequency")<>'' then
                    "Next Valuation Date":=CalcDate(SecurityRegSetUp."Revaluation Frequency","Last Valuation Date");
                end;
                end;
            end;
        }
        field(32;"Forced Sale Value";Decimal)
        {
            Editable = false;

            trigger OnValidate()
            var
                Text001: label 'Forced sale value cannot be more than collateral limit';
            begin
                if "Forced Sale Value">"Collateral Limit" then
                  Error(Text005,"Collateral Limit");
            end;
        }
        field(33;"Collateral Perfected";Boolean)
        {
            Editable = false;
        }
        field(34;"Next Valuation Date";Date)
        {
            Editable = false;
        }
        field(35;Remarks;Text[150])
        {
        }
        field(36;"FSV Multiplier %";Decimal)
        {
            Editable = false;
        }
        field(37;"Land Title Deed No";Text[100])
        {
        }
        field(38;Acreage;Text[100])
        {
        }
        field(39;Location;Text[100])
        {
        }
        field(40;"Valuer Name";Text[100])
        {
        }
        field(41;"Released By";Code[50])
        {
            Editable = false;
        }
        field(42;"Date Released";Date)
        {
            Editable = false;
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
        fieldgroup(DropDown;"No.","Collateral Name")
        {
        }
    }

    trigger OnInsert()
    begin
        if "No." = '' then begin
         SalesSetup.Get;
         SalesSetup.TestField(SalesSetup."Loan Security Nos.");
         NoSeriesMgt.InitSeries(SalesSetup."Loan Security Nos.",xRec."No. Series",0D,"No.","No. Series");
        end;
    end;

    trigger OnModify()
    begin
        if (Status=Status::Approved) or (Status=Status::Pending) then
          Error(Text002,Status);
    end;

    var
        SalesSetup: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        CusMembr: Record Members;
        SecurityRegSetUp: Record "Loan Securities Set-up";
        Text001: label 'This collateral is blocked thus not avaialable for use.';
        Text002: label 'This application is %1 thus cannot modify.';
        GenSetup: Record "General Set-Up";
        Text003: label 'The last valuation day is more than %1 hence is invalid';
        Text004: label 'Last valuation date cannot be greater than today';
        Text005: label 'The forced sale value cannot be greater than collateral maximum limit of %1';
}
