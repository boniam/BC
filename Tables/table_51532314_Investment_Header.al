#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532314 "Investment Header"
{
    // TODO: Replace or verify missing page reference → //TODO DrillDownPageID = UnknownPage39005760;
    // TODO: Replace or verify missing page reference → //TODO LookupPageID = UnknownPage39005760;

    fields
    {
        field(1; "Investment No"; Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                if "Investment No" <> xRec."Investment No" then begin
                    NoSetup.Get();
                    NoSeriesMgt.TestManual(NoSetup."Investment Nos");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; "Investment Type Code"; Code[50])
        {
            TableRelation = "Investment Type" where(Type = field("Asset Type"));

            trigger OnValidate()
            begin

                if InvestType.Get("Investment Type Code") then begin
                    "Investment Type Description" := InvestType.Description;
                    "Deposit Type" := InvestType."Deposit Type";
                    Validate("Deposit Type");
                end;
            end;
        }
        field(3; "Investment Type Description"; Text[50])
        {
            Editable = false;
        }
        field(4; Status; Option)
        {
            Editable = true;
            OptionCaption = 'Open,Pending Approval,Approved,Rejected,Fulfilled';
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Fulfilled;
        }
        field(6; "No. Series"; Code[10])
        {
        }
        field(7; "Responsibility Center"; Code[20])
        {
            TableRelation = "Responsibility Center";
        }
        field(8; "Asset Type"; Option)
        {
            OptionCaption = 'Money Market';
            OptionMembers = "Money Market";
        }
        field(9; "Total Investment"; Decimal)
        {
            CalcFormula = sum("Investment Lines"."Investment Amount" where("Investment No" = field("Investment No")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Transaction Date"; Date)
        {
        }
        field(11; "Compliance Checked"; Boolean)
        {
        }
        field(12; "Trade Type"; Option)
        {
            OptionCaption = ' ,Held To Maturity,Available For Sale,Trading';
            OptionMembers = " ","Held To Maturity","Available For Sale",Trading;
        }
        field(13; Institution; Code[20])
        {
            TableRelation = Vendor where("Vendor Type" = const(Institution));

            trigger OnValidate()
            begin
                if Vendor.Get(Institution) then
                    Vendor.CalcFields(Vendor."Balance (LCY)");
                "Institution Name" := Vendor.Name;
                "Vendor Credit Limit(LCY)" := Vendor."Vendor Credit Limit(LCY)";

                "Available Amount" := "Vendor Credit Limit(LCY)" - Abs(Vendor."Balance (LCY)");
            end;
        }
        field(14; "Institution Name"; Text[100])
        {
            Editable = false;
        }
        field(15; "Investment Date"; Date)
        {

            trigger OnValidate()
            var
                NextIntDate: Date;
                PreviousIntDate: Date;
            begin
                CompInfo.Get;

                //TODO NonWorkingDay := CalenderMgt.CheckDateStatus("Investment Date");//CompInfo."Base Calendar Code", "Investment Date", DateDesc);
                if NonWorkingDay = true then
                    Error('Expected payment date is falling on a non working day');
            end;
        }
        field(16; "Interest Rate"; Decimal)
        {
        }
        field(17; "Currency Code"; Code[10])
        {
            TableRelation = Currency;
        }
        field(18; "Total Investment (LCY)"; Decimal)
        {
            CalcFormula = sum("Investment Lines"."Investment Amount (LCY)" where("Investment No" = field("Investment No")));
            FieldClass = FlowField;
        }
        field(19; Tenor; DateFormula)
        {

            trigger OnValidate()
            begin
                "Maturity Date" := CalcDate(Tenor, "Investment Date") - 1;
                CompInfo.Get;

                "Expected Payment Date" := "Maturity Date" + 1;

                //TODO NonWorkingDay := CalenderMgt.CheckDateStatus(CompInfo."Base Calendar Code", "Expected Payment Date", DateDesc);
                if NonWorkingDay = true then
                    Error('Expected payment date is falling on a non working day');
            end;
        }
        field(20; "Expected Payment Date"; Date)
        {
        }
        field(21; "Interest Mode"; Option)
        {
            OptionCaption = ' ,Arrears,Advance';
            OptionMembers = " ",Arrears,Advance;
        }
        field(22; Years; Decimal)
        {
        }
        field(23; "Withholding Tax Code"; Code[20])
        {
            TableRelation = "Tariff Code s".Code where(Type = const("W/Tax"));
        }
        field(24; Remarks; Text[250])
        {
        }
        field(25; "Maturity Date"; Date)
        {
        }
        field(26; "Deposit Type"; Option)
        {
            OptionCaption = ' ,Fixed,Call,Securities';
            OptionMembers = " ","Fixed",Call,Securities;

            trigger OnValidate()
            begin
                if "Deposit Type" = "deposit type"::Fixed then
                    "Interest Mode" := "interest mode"::Arrears
                else if "Deposit Type" = "deposit type"::Securities then
                    "Interest Mode" := "interest mode"::Advance;
            end;
        }
        field(27; "Period Type"; Option)
        {
            OptionCaption = ' ,Days,Weeks,Months,Quaters,Years';
            OptionMembers = " ",Days,Weeks,Months,Quaters,Years;
        }
        field(28; "Frequency Period"; Integer)
        {

            trigger OnValidate()
            var
                Datefom: DateFormula;
            begin

                if "Period Type" = "period type"::Days then
                    Evaluate(Datefom, Format("Frequency Period") + 'D');
                if "Period Type" = "period type"::Weeks then
                    Evaluate(Datefom, Format("Frequency Period") + 'W');
                if "Period Type" = "period type"::Months then
                    Evaluate(Datefom, Format("Frequency Period") + 'M');
                if "Period Type" = "period type"::Quaters then
                    Evaluate(Datefom, Format("Frequency Period") + 'Q');
                if "Period Type" = "period type"::Years then
                    Evaluate(Datefom, Format("Frequency Period") + 'Y');

                Tenor := Datefom;
                Validate(Tenor);
            end;
        }
        field(29; "Available Amount"; Decimal)
        {
        }
        field(30; "Vendor Credit Limit(LCY)"; Decimal)
        {
        }
        field(31; "Document Date"; Date)
        {
        }
        field(32; "Date Posted"; Date)
        {
        }
        field(33; "Time Posted"; Time)
        {
        }
        field(34; "Posted By"; Code[50])
        {
        }
        field(35; Posted; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; "Investment No")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if "Investment No" = '' then begin
            NoSetup.Get();
            NoSetup.TestField(NoSetup."Investment Nos");
            NoSeriesMgt.InitSeries(NoSetup."Investment Nos", xRec."No. Series", 0D, "Investment No", "No. Series");
        end;

        "Transaction Date" := Today;
        "Document Date" := Today;
    end;

    var
        NoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        InvestType: Record "Investment Type";
        Vendor: Record Vendor;
        CompInfo: Record "Company Information";
        CalenderMgt: Codeunit "Calendar Management";
        NonWorkingDay: Boolean;
        DateDesc: Text[30];
        paySetup: Record "Receipts and Payment Types";


    procedure CreatePaymentDoc()
    var
        PaymentsHeader: Record "Payments Header";
        PaymentsLine: Record "Payment Line";
        InvestLines: Record "Investment Lines";
    begin




        PaymentsHeader.Init;
        PaymentsHeader.Date := Today;
        PaymentsHeader."Pay Mode" := PaymentsHeader."pay mode"::Cheque;
        PaymentsHeader."Currency Code" := "Currency Code";
        PaymentsHeader.Payee := "Institution Name";
        PaymentsHeader."Payment Narration" := "Institution Name";
        PaymentsHeader."Responsibility Center" := "Responsibility Center";
        PaymentsHeader."Creation Doc No." := "Investment No";
        PaymentsHeader."Creation Doc Type" := PaymentsHeader."creation doc type"::Investment;
        PaymentsHeader.Insert(true);


        InvestLines.Reset;
        InvestLines.SetRange(InvestLines."Investment No", "Investment No");
        if InvestLines.Find('-') then begin
            repeat
                PaymentsLine.Init;
                PaymentsLine."Line No." := 0;
                PaymentsLine.No := PaymentsHeader."No.";
                PaymentsLine."Account Type" := PaymentsLine."account type"::Vendor;
                PaymentsLine."Account No." := Institution;
                PaymentsLine."Account Name" := "Institution Name";
                paySetup.Reset;
                paySetup.SetRange(paySetup."Payment Reference", paySetup."payment reference"::Investment);
                if paySetup.Find('-') then begin
                    PaymentsLine.Type := paySetup.Code;
                end;
                PaymentsLine.Amount := InvestLines."Investment Amount";
                //PaymentsLine."Withholding Tax Code":="Withholding Tax Code";
                //PaymentsLine."Withholding Tax Amount":=InvestLines."Wht Tax Amount";
                PaymentsLine.Insert(true);
                PaymentsLine.Validate(PaymentsLine.Amount);
                //PaymentsLine.VALIDATE(PaymentsLine."Account No.");
                PaymentsLine.Modify;
            until InvestLines.Next = 0;
        end;


        Page.Run(39005500, PaymentsHeader);
    end;
}
