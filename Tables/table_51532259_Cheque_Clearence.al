#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532259 "Cheque Clearence"
{
    DrillDownPageID = "Cheque Clearence List";
    LookupPageID = "Cheque Clearence List";

    fields
    {
        field(1;No;Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin

                if No <> xRec.No then begin
                  NoSetup.Get();
                  NoSeriesMgt.TestManual(NoSetup."Cashier Transaction Nos.");
                  "No. Series" := '';
                end;
            end;
        }
        field(2;"Account No";Code[20])
        {
            TableRelation = "Savings Accounts"."No.";

            trigger OnValidate()
            begin
                "Transaction No":='';
                "Available Balance":=0;


                Account.Reset;
                if Account.Get("Account No") then begin
                if (Account.Status<>Account.Status::New) and (Account.Status<>Account.Status::Active) and (Account.Status<>Account.Status::Dormant) then
                Error(Text0001);
                Account.CalcFields(Account.Balance);
                "Account Name":=Account.Name;
                Remarks:=Account.Name;
                Payee:=Account.Name;
                "Currency Code":=Account."Currency Code";
                "ID No":=Account."ID No.";
                "Member No.":=Account."Member No.";
                if Memb.Get("Member No.") then "Finger Print Registered":=Memb."Finger Print Registered";
                "Global Dimension 2 Code":=Account."Global Dimension 2 Code";
                "Book Balance":=Account.Balance;
                "Signing Instructions":=Account."Signing Instructions";
                "Product Category":=Account."Product Category";
                "Employer Code":=Account."Employer Code";
                end;



                CalcAvailableBal;
                Validate("Transaction No");
            end;
        }
        field(3;"Account Name";Text[50])
        {
        }
        field(4;Amount;Decimal)
        {

            trigger OnValidate()
            begin
                if Amount<0 then
                  Error('Amount cannot be less than zero');
                CalcAvailableBal;
            end;
        }
        field(5;Cashier;Code[50])
        {
            Editable = false;
            TableRelation = "User Setup"."User ID";
        }
        field(6;"Transaction Date";Date)
        {
            Editable = false;
        }
        field(7;"Transaction Time";Time)
        {
            Editable = false;
        }
        field(8;Posted;Boolean)
        {
        }
        field(10;"No. Series";Code[20])
        {
            Editable = false;
            TableRelation = "No. Series";
        }
        field(12;"Cheque Type";Code[20])
        {
            TableRelation = "Cheque Types";
        }
        field(13;"Cheque No";Code[6])
        {
        }
        field(14;"Cheque Date";Date)
        {
        }
        field(15;Payee;Text[100])
        {
        }
        field(16;Remarks;Text[50])
        {
        }
        field(18;"Transaction Description";Text[50])
        {
        }
        field(19;Status;Option)
        {
            OptionCaption = 'Open,Pending Approval,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",Approved,Rejected;
        }
        field(20;"Date Posted";Date)
        {
        }
        field(21;"Time Posted";Time)
        {
        }
        field(22;"Posted By";Code[50])
        {
        }
        field(23;"Expected Maturity Date";Date)
        {
        }
        field(24;"Currency Code";Code[20])
        {
            TableRelation = Currency;
        }
        field(25;"Post Dated";Boolean)
        {
        }
        field(26;"Book Balance";Decimal)
        {
            Editable = false;
        }
        field(27;Overdraft;Boolean)
        {
        }
        field(28;"Protected Account";Boolean)
        {
        }
        field(29;"Member No.";Code[20])
        {
        }
        field(30;"Banked By";Code[50])
        {
        }
        field(31;"Date Banked";Date)
        {
        }
        field(32;"Time Banked";Time)
        {
        }
        field(33;"Cleared By";Code[50])
        {
        }
        field(34;"Date Cleared";Date)
        {
        }
        field(35;"Time Cleared";Time)
        {
        }
        field(36;"ID No";Code[11])
        {
        }
        field(37;"Bank Account";Code[20])
        {
            TableRelation = "Bank Account" where ("Bank Type"=const(Normal));

            trigger OnValidate()
            begin
                Validate("Cheque No");
                if BankAccount.Get("Bank Account") then
                  "Cheque Issueing Bank":=BankAccount.Name;
            end;
        }
        field(38;Printed;Boolean)
        {
        }
        field(39;"Date Filter";Date)
        {
            FieldClass = FlowFilter;
        }
        field(40;"Available Balance";Decimal)
        {
        }
        field(41;"Attempted Self Transaction";Boolean)
        {
        }
        field(42;"Responsibility Center";Code[20])
        {
            TableRelation = "Responsibility CenterBR";
        }
        field(43;"Change Log";Integer)
        {
        }
        field(44;"Cheque Status";Option)
        {
            OptionCaption = 'Pending,Stopped,Bounced,Honoured';
            OptionMembers = Pending,Stopped,Bounced,Honoured;
        }
        field(45;"Bankers Cheque No";Code[6])
        {
            TableRelation = "Bankers Cheques Register"."Cheque No." where (Status=filter(Pending));
        }
        field(46;"Global Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(47;"Global Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
        field(48;"Allocated Amount";Decimal)
        {
            CalcFormula = sum("Cashier Transaction Lines".Amount where ("Transaction No"=field(No)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50001;"FingerPrint Verified";Boolean)
        {
            Editable = false;
        }
        field(50002;SystemGeneratedGuid;Guid)
        {
        }
        field(50003;Select;Boolean)
        {
        }
        field(50004;"Discounting Amount";Decimal)
        {
        }
        field(50005;"Discounted Amount";Decimal)
        {
        }
        field(50006;"Expiry Date";Date)
        {
        }
        field(50007;"Signing Instructions";Text[30])
        {
        }
        field(50008;"Till Name";Code[50])
        {
            Editable = false;
        }
        field(50009;"Product Category";Option)
        {
            OptionCaption = ' ,Share Capital,Deposit Contribution,Fixed Deposit,Junior Savings,Registration Fee';
            OptionMembers = " ","Share Capital","Deposit Contribution","Fixed Deposit","Junior Savings","Registration Fee";
        }
        field(50010;"Till Code";Code[20])
        {
        }
        field(50011;"New Account Balance";Decimal)
        {
        }
        field(50012;"Employer Code";Code[20])
        {
        }
        field(50013;"Transaction No";Code[20])
        {
            Caption = 'Transaction No';
            TableRelation = "Cashier Transactions".No where ("Account No"=field("Account No"),
                                                             Type=const("Cheque Deposit"),
                                                             "Cheque Status"=filter(Pending),
                                                             Posted=const(true));

            trigger OnValidate()
            begin
                if CashierTransactions.Get("Transaction No") then begin
                "Account Name":=CashierTransactions."Account Name";
                Amount:=CashierTransactions.Amount;
                "Cheque Type":=CashierTransactions."Cheque Type";
                "Cheque No":=CashierTransactions."Cheque No";
                "Cheque Date":=CashierTransactions."Cheque Date";
                Payee:=CashierTransactions.Payee;
                Remarks:=CashierTransactions.Remarks;
                "Transaction Description":=CashierTransactions."Transaction Description";
                "Expected Maturity Date":=CashierTransactions."Expected Maturity Date";
                "Currency Code":=CashierTransactions."Currency Code";
                "Post Dated":=CashierTransactions."Post Dated";
                "Book Balance":=CashierTransactions."Book Balance";
                Overdraft:=CashierTransactions.Overdraft;
                "Protected Account":=CashierTransactions."Protected Account";
                "Member No.":=CashierTransactions."Member No.";
                "Banked By":=CashierTransactions."Banked By";
                "Date Banked":=CashierTransactions."Date Banked";
                "Time Banked":=CashierTransactions."Time Banked";
                "ID No":=CashierTransactions."ID No";
                "Bank Account":=CashierTransactions."Bank Account";
                Printed:=CashierTransactions.Printed;
                "Date Filter":=CashierTransactions."Date Filter";
                "Available Balance":=CashierTransactions."Available Balance";
                "Attempted Self Transaction":=CashierTransactions."Attempted Self Transaction";
                "Responsibility Center":=CashierTransactions."Responsibility Center";
                "Change Log":=CashierTransactions."Change Log";
                "Cheque Status":=CashierTransactions."Cheque Status";
                "Bankers Cheque No":=CashierTransactions."Bankers Cheque No";
                "Global Dimension 1 Code":=CashierTransactions."Global Dimension 1 Code";
                "Global Dimension 2 Code":=CashierTransactions."Global Dimension 2 Code";
                "Allocated Amount":=CashierTransactions."Allocated Amount";
                "FingerPrint Verified":=CashierTransactions."FingerPrint Verified";
                SystemGeneratedGuid:=CashierTransactions.SystemGeneratedGuid;
                Select:=CashierTransactions.Select;
                "Discounting Amount":=CashierTransactions."Discounting Amount";
                "Discounted Amount":=CashierTransactions."Discounted Amount";
                "Expiry Date":=CashierTransactions."Expiry Date";
                "Signing Instructions":=CashierTransactions."Signing Instructions";
                "Till Name":=CashierTransactions."Till Name";
                "Product Category":=CashierTransactions."Product Category";
                "Till Code":=CashierTransactions."Till Code";
                "New Account Balance":=CashierTransactions."New Account Balance";
                "Employer Code":=CashierTransactions."Employer Code";
                "Transaction No":=CashierTransactions.No;
                "Cheque Issueing Bank":=CashierTransactions."Cheque Issueing Bank";
                "Clearing Charge":=CashierTransactions."Clearing Charge";
                "Finger Print Registered":=CashierTransactions."Finger Print Registered";

                  end else begin
                    "Account Name":='';
                Amount:=0;
                "Cheque Type":='';//"Cheque Type";
                "Cheque No":='';//"Cheque No";
                "Cheque Date":=0D;//"Cheque Date";
                Payee:='';//Payee;
                Remarks:='';//Remarks;
                "Transaction Description":='';//"Transaction Description";
                "Expected Maturity Date":=0D;//"Expected Maturity Date";
                "Currency Code":='';//"Currency Code";
                "Post Dated":=false;//"Post Dated";
                "Book Balance":=0;//"Book Balance";
                Overdraft:=false;//Overdraft;
                "Protected Account":=false;//"Protected Account";
                "Member No.":='';//"Member No.";
                "Banked By":='';//"Banked By";
                "Date Banked":=0D;//"Date Banked";
                "Time Banked":=0T;//"Time Banked";
                "ID No":='';//"ID No";
                "Bank Account":='';//"Bank Account";
                Printed:=false;//Printed;
                "Date Filter":=0D;//"Date Filter";
                "Available Balance":=0;//"Available Balance";
                "Attempted Self Transaction":=false;//"Attempted Self Transaction";
                "Responsibility Center":='';//"Responsibility Center";
                "Bankers Cheque No":='';//"Bankers Cheque No";
                "Global Dimension 1 Code":='';//"Global Dimension 1 Code";
                "Global Dimension 2 Code":='';//"Global Dimension 2 Code";
                "Expiry Date":=0D;//"Expiry Date";
                "Signing Instructions":='';//"Signing Instructions";
                "Till Name":='';//"Till Name";
                "Till Code":='';//"Till Code";
                "New Account Balance":=0;//"New Account Balance";
                "Employer Code":='';//"Employer Code";
                "Transaction No":='';//No;
                "Cheque Issueing Bank":='';//"Cheque Issueing Bank";
                "Clearing Charge":='';//"Clearing Charge";

                    end;
            end;
        }
        field(50014;"Cheque Issueing Bank";Text[100])
        {
            Editable = false;
        }
        field(50015;"Clearing Charge";Code[20])
        {
            TableRelation = "Transaction Types".Code where (Type=const("Cheque Clearence"));
        }
        field(39004276;"Finger Print Registered";Boolean)
        {
            Editable = false;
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
        Error('You cannot delete this transaction');
    end;

    trigger OnInsert()
    begin

        if No = '' then begin
        NoSetup.Get();
        NoSetup.TestField(NoSetup."Cheque Clearence Nos.");
        NoSeriesMgt.InitSeries(NoSetup."Cheque Clearence Nos.",xRec."No. Series",0D,No,"No. Series");
        end;

        Cashier:=UpperCase(UserId);
        "Transaction Date":=Today;
        "Transaction Time":=Time;


        BUserSetup.Reset;
        BUserSetup.SetRange(BUserSetup.UserID,UserId);
        if BUserSetup.Find('-') then begin
          "Till Code":=BUserSetup."Default  Bank";
          bankacc.Reset;
        bankacc.SetRange("No.",BUserSetup."Default  Bank");
        if bankacc.Find('-') then begin
        "Till Name":=PadStr(BUserSetup."Default  Bank"+' '+bankacc.Name,50)

          end;
          end;

        UserSetup.Reset;
        UserSetup.SetRange(UserSetup."User ID",UserId);
        if UserSetup.Find('-') then begin
        UserSetup.TestField(UserSetup."Global Dimension 1 Code");
        //UserSetup.TESTFIELD(UserSetup."Global Dimension 2 Code");


        "Global Dimension 1 Code":=UserSetup."Global Dimension 1 Code";
        //"Global Dimension 2 Code":=UserSetup."Global Dimension 2 Code";
        "Responsibility Center":=UserSetup."Responsibility Centre";
        end;
    end;

    trigger OnModify()
    begin
        /*IF Posted=FALSE THEN BEGIN
        IF Status<>Status::"Pending Approval" THEN BEGIN
        IF Cashier<>USERID THEN
        ERROR('You cannot modify a transaction being processed by user %1',Cashier);
        END;
        END;
        */

    end;

    var
        NoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        Account: Record "Savings Accounts";
        TransactionTypes: Record "Transaction Types";
        Text0001: label 'The account is not active and therefore cannot be transacted upon.';
        ChequeTypes: Record "Cheque Types";
        CDays: Integer;
        EMaturity: Date;
        i: Integer;
        UserSetup: Record "User Setup";
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        Trans: Record "Cashier Transactions";
        TChargeAmount: Decimal;
        GenSetup: Record "General Set-Up";
        AccountTypes: Record "Product Factory";
        TransType: Record "Transaction Types";
        BUserSetup: Record "Banking User Template";
        ProdF: Record "Product Factory";
        bankacc: Record "Bank Account";
        CashOfficeSetup: Record "Cash Office Setup";
        Text0002: label 'The cheque has expired';
        Text0003: label 'The cheque limit should not exceed the cheque amount limit of %1';
        BankAccount: Record "Bank Account";
        CashierTransactions: Record "Cashier Transactions";
        ATMLinkingApplications: Record "ATM Linking Applications";
        Memb: Record Members;

    local procedure CalcAvailableBal()
    var
        TCharges: Decimal;
        AvailableBalance: Decimal;
        MinBalance: Decimal;
        Account: Record "Savings Accounts";
        ProdType: Record "Product Factory";
    begin
    end;

    local procedure CalcCharges()
    begin
    end;
}
