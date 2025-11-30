#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532222 "EFT Transfer Header"
{
    LookupPageID = "EFT Transfer List";

    fields
    {
        field(1;"No.";Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                //*
                if "No." <> xRec."No." then begin
                  SeriesSetup.Get();
                  NoSeriesMgt.TestManual(SeriesSetup."EFT Nos.");
                  "No. Series" := '';
                end;
            end;
        }
        field(2;"Date Entered";Date)
        {
            Editable = false;
        }
        field(3;"Time Entered";Time)
        {
            Editable = false;
        }
        field(5;"No. Series";Code[10])
        {
            Editable = false;
        }
        field(6;"Account Type";Option)
        {
            OptionCaption = 'G/L Account,Customer,Vendor,Bank Account,Fixed Asset,IC Partner,Savings,Credit';
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        }
        field(7;"Account No.";Code[20])
        {
            TableRelation = if ("Account Type"=const("G/L Account")) "G/L Account"
                            else if ("Account Type"=const(Customer)) Customer
                            else if ("Account Type"=const(Vendor)) Vendor
                            else if ("Account Type"=const("Bank Account")) "Bank Account"
                            else if ("Account Type"=const("Fixed Asset")) "Fixed Asset"
                            else if ("Account Type"=const("IC Partner")) "IC Partner"
                            else if ("Account Type"=const(Savings)) "Savings Accounts"
                            else if ("Account Type"=const(Credit)) "Credit Accounts";

            trigger OnValidate()
            var
                BankAccount: Record "Bank Account";
            begin
                //*
                case "Account Type" of
                 "account type"::"Bank Account":
                   begin
                     if BankAccount.Get("Account No.") then
                       "Account Name":=BankAccount.Name;
                     end;
                end;
            end;
        }
        field(8;"Account Name";Text[100])
        {
            Editable = false;
        }
        field(9;Remarks;Text[50])
        {
        }
        field(11;"Record Total";Decimal)
        {
            CalcFormula = sum("EFT Transfer Lines".Amount where ("Document No."=field("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(12;"Record Count";Integer)
        {
            CalcFormula = count("EFT Transfer Lines" where ("Document No."=field("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(13;"Document Type";Option)
        {
            OptionCaption = 'Cash Deposit,Cash Withdrawal,Credit Receipt,Credit Cheque,Bankers Cheque,Cheque Deposit,Cheque Withdrawal,Salary Processing,Electronic Fund Transfer,RTGS';
            OptionMembers = "Cash Deposit","Cash Withdrawal","Credit Receipt","Credit Cheque","Bankers Cheque","Cheque Deposit","Cheque Withdrawal","Salary Processing","Electronic Fund Transfer",RTGS;

            trigger OnValidate()
            begin
                "Transaction Type":='';
            end;
        }
        field(14;"Date Filter";Date)
        {
            FieldClass = FlowFilter;
        }
        field(20;"Created By";Code[60])
        {
            Editable = false;
        }
        field(21;Status;Option)
        {
            Editable = true;
            OptionCaption = 'Open,Pending,Rejected,Approved,Transferred';
            OptionMembers = Open,Pending,Rejected,Approved,Transferred;
        }
        field(22;"Start Date";Date)
        {
        }
        field(23;"End Date";Date)
        {
        }
        field(24;"Date Transferred";Date)
        {
            Editable = false;
        }
        field(25;"Time Transferred";Time)
        {
            Editable = false;
        }
        field(26;"Transferred By";Code[60])
        {
        }
        field(27;"Salary Processing No.";Code[20])
        {
        }
        field(28;"Salary Options";Option)
        {
            OptionMembers = "Add To Existing","Replace Lines";
        }
        field(29;"Transaction Type";Code[20])
        {
            TableRelation = if ("Document Type"=const("Electronic Fund Transfer")) "Transaction Types".Code where (Type=const(EFT))
                            else if ("Document Type"=const(RTGS)) "Transaction Types".Code where (Type=const(RTGS));

            trigger OnValidate()
            begin
                getCharges;
            end;
        }
        field(30;"Shortcut Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            Editable = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(31;"Shortcut Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Editable = false;
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
        field(32;"Responsibility Centre";Code[20])
        {
            Description = 'LookUp to Responsibility Center BR';
            Editable = false;
            TableRelation = "Responsibility Center";
        }
        field(33;"Standing Order EFT Done";Boolean)
        {
        }
        field(34;"Document No. Filter";Code[250])
        {
            FieldClass = FlowFilter;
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
        //*
        if "No." = '' then begin
          SeriesSetup.Get;
          SeriesSetup.TestField(SeriesSetup."EFT Nos.");
          NoSeriesMgt.InitSeries(SeriesSetup."EFT Nos.",xRec."No. Series",0D,"No.","No. Series");
        end;

        //*
        "Date Entered" :=Today; "Time Entered":=Time; "Created By":=UserId;
        UserSetup.Get(UserId);
        "Shortcut Dimension 1 Code":=UserSetup."Global Dimension 1 Code";
        "Shortcut Dimension 2 Code":=UserSetup."Global Dimension 2 Code";
        "Responsibility Centre":=UserSetup."Responsibility Centre";
    end;

    var
        SeriesSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Accounts: Record Vendor;
        Members: Record Vendor;
        AccountHolders: Record Vendor;
        Banks: Record "Bank Account";
        BanksList: Record "Loan Disbursement Header";
        EFTDetails: Record "EFT Transfer Lines";
        EFTHeader: Record "EFT Transfer Header";
        TransType: Record "Transaction Types";
        TransactionCharges: Record "Transaction Charges";
        TariffDetails: Record "Tiered Charges Lines";
        SAccount: Record "Savings Accounts";
        AvailableBal: Decimal;
        SCharge: Decimal;
        TCharge: Decimal;
        UserSetup: Record "User Setup";


    procedure getCharges()
    var
        Text001: label 'Account %1 has insufficient funds to enable successful transaction.';
    begin

        //*
        TCharge:=0;
        EFTDetails.Reset;
        EFTDetails.SetRange(EFTDetails."Document No.","No.");
        EFTDetails.SetRange(EFTDetails."Don't Charge",false);
        if EFTDetails.Find('-') then begin
          repeat
        TransactionCharges.Reset;
        TransactionCharges.SetRange(TransactionCharges."Transaction Type","Transaction Type");
        if TransactionCharges.Find('-') then begin
          SCharge:=0;
         repeat
          if TransactionCharges."Charge Type"=TransactionCharges."charge type"::"% of Amount" then
           SCharge :=(EFTDetails.Amount*TransactionCharges."Percentage of Amount")*0.01
          else
           SCharge :=TransactionCharges."Charge Amount";

           if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
            TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");
            TariffDetails.Reset;
            TariffDetails.SetRange(TariffDetails.Code,TransactionCharges."Staggered Charge Code");
            if TariffDetails.Find('-') then begin
             repeat
              if (EFTDetails.Amount >= TariffDetails."Lower Limit") and (EFTDetails.Amount <= TariffDetails."Upper Limit") then begin
               if TariffDetails."Use Percentage" then
                SCharge :=EFTDetails.Amount*TariffDetails.Percentage*0.01
               else
                SCharge := TariffDetails."Charge Amount";
               end;
             until TariffDetails.Next =0;
            end;
           end;
           TCharge+=SCharge;
         until TransactionCharges.Next = 0;
        end;

        EFTDetails."Charge Amount":=TCharge;
        //*
        AvailableBal:=0;
        if SAccount.Get(EFTDetails."Account No.") then begin
          SAccount.CalcFields(SAccount."Balance (LCY)");
          AvailableBal:=SAccount."Balance (LCY)" - (SAccount."Pledge Amount" + EFTDetails."Charge Amount");
          if AvailableBal < EFTDetails.Amount then
            Error(Text001,EFTDetails."Account No."+' :-'+EFTDetails."Account Name");
        end;

         EFTDetails.Modify
        until EFTDetails.Next=0;
        end;
    end;
}
