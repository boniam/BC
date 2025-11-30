#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532356 "ATM Applications"
{
    DataCaptionFields = "No.","Account No","Account Name";
    DrillDownPageID = "Approved ATM Application List";
    LookupPageID = "Approved ATM Application List";

    fields
    {
        field(1;"No.";Code[20])
        {
            Editable = false;

            trigger OnValidate()
            begin
                if "No."<> xRec."No." then begin
                  BankingNoSetup.Get;
                  NoSeriesMgt.TestManual(BankingNoSetup."ATM Application Nos");
                  "No. Series" := '';
                end;
            end;
        }
        field(2;"Account No";Code[20])
        {
            TableRelation = "Savings Accounts"."No." where ("Loan Disbursement Account"=filter(true));

            trigger OnValidate()
            begin
                "Account Name":='';
                "Customer ID":='';
                "Phone No.":='';
                Address:='';
                "Charge Code":='';

                TestField("Card Type");

                UserSetup.Get(UserId);

                CashierTransactions.Reset;
                CashierTransactions.SetRange(Payee,Rec."No.");
                CashierTransactions.SetRange(Remarks,'ATM Application Charges');
                CashierTransactions.SetRange("Account No",ATMApplications."Account No");
                if CashierTransactions.FindFirst then CashierTransactions.Delete;

                SavingsAccounts.Reset;
                SavingsAccounts.SetRange(SavingsAccounts."No.","Account No");
                if SavingsAccounts.FindFirst then begin

                  SavingsAccounts.TestField("Member No.");

                  Members.Get(SavingsAccounts."Member No.");

                  "Account Name":=Members.Name;
                  "Customer ID":=Members."ID No.";
                  "Phone No.":=SavingsAccounts."Mobile Phone No";
                  Address:=Members."Current Address";

                end;
            end;
        }
        field(3;"Branch Code";Code[20])
        {
            Editable = false;
        }
        field(4;"Account Type";Option)
        {
            OptionCaption = 'Savings,Current';
            OptionMembers = Savings,Current;
        }
        field(5;"Account Name";Text[50])
        {
            Editable = false;
        }
        field(6;Address;Text[35])
        {
            Editable = false;
        }
        field(7;"Customer ID";Code[11])
        {
            Editable = false;
        }
        field(8;"Relation Indicator";Option)
        {
            OptionCaption = 'Primary,Suplimentary';
            OptionMembers = Primary,Suplimentary;
        }
        field(9;"Card Type";Code[10])
        {
            TableRelation = "ATM Card Types".Code;
        }
        field(10;"Request Type";Option)
        {
            OptionCaption = 'New,Replacement';
            OptionMembers = New,Replacement;

            trigger OnValidate()
            begin
                TestField("Account No");
                if "Request Type"="request type"::Replacement then
                  begin
                    SavingsAccountss.Get("Account No");
                    "Replacement For Card No":=SavingsAccountss."ATM No.";
                  end else
                    begin
                      CheckDuplicates();
                      "Replacement For Card No":='';
                      end;
            end;
        }
        field(11;"Application Date";Date)
        {
            Editable = false;
        }
        field(12;"Card No";Code[30])
        {
        }
        field(13;"Date Issued";Date)
        {
            Editable = false;
        }
        field(14;Limit;Decimal)
        {
        }
        field(15;"Terms Read and Understood";Boolean)
        {
        }
        field(16;"Card Issued";Boolean)
        {
            Editable = false;
        }
        field(17;"Form No";Code[30])
        {
        }
        field(18;"Sent To External File";Option)
        {
            OptionMembers = No,Yes;
        }
        field(19;"Card Status";Option)
        {
            Editable = false;
            OptionMembers = Pending,Active,Frozen;
        }
        field(20;"Date Activated";Date)
        {
            Editable = false;
        }
        field(21;"Date Frozen";Date)
        {
            Editable = false;
        }
        field(22;"Replacement For Card No";Code[20])
        {
        }
        field(23;"Phone No.";Code[20])
        {
        }
        field(24;"No. Series";Code[10])
        {
            Editable = false;
        }
        field(25;Collected;Boolean)
        {
            Editable = false;
        }
        field(26;"Application Approved";Boolean)
        {
            Editable = false;
        }
        field(27;"Date Collected";Date)
        {
            Editable = false;
        }
        field(28;"Card Issued By";Code[50])
        {
            Editable = false;
        }
        field(29;"Approval Date";Date)
        {
            Editable = false;
        }
        field(30;Status;Option)
        {
            Editable = false;
            OptionCaption = 'Open,Pending Approval,Approved,Rejected';
            OptionMembers = Open,"Pending Approval",Approved,Rejected;
        }
        field(31;"Card Expiry Date";Date)
        {
            Editable = false;
        }
        field(32;"Posted By.";Code[80])
        {
            Editable = false;
            TableRelation = "User Setup";
        }
        field(33;"Responsibility Center";Code[10])
        {
            Editable = true;
            TableRelation = "Responsibility Center";
        }
        field(34;"Shortcut Dimension 1 Code";Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(1));
        }
        field(35;"Shortcut Dimension 2 Code";Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code where ("Global Dimension No."=const(2));
        }
        field(36;"Card Issued Date";Date)
        {
            Editable = false;
        }
        field(37;"PIN Issued Date";Date)
        {
            Editable = false;
        }
        field(38;"PIN Issued By";Code[50])
        {
            Editable = false;
        }
        field(39;"Linked Date";Date)
        {
            Editable = false;
        }
        field(40;"ATM Linked";Boolean)
        {
            Editable = false;
        }
        field(41;"ATM Charges Applied";Boolean)
        {
        }
        field(42;"ATM Charged Date";Date)
        {
        }
        field(43;"PIN Issued";Boolean)
        {
            Editable = false;
        }
        field(44;"Linked By";Code[50])
        {
            Editable = false;
        }
        field(45;"Delinked By";Code[50])
        {
            Editable = false;
        }
        field(46;"ATM Delinked";Boolean)
        {
            Editable = false;
        }
        field(47;"ATM Delinked Date";Date)
        {
            Editable = false;
        }
        field(48;"Sales Agent";Code[20])
        {
            TableRelation = if ("Sales Agent Type"=filter(BDE)) "HR Employees"."No."
                            else "Salesperson/Purchaser".Code;
        }
        field(49;"Captured By";Code[50])
        {
            Editable = false;
        }
        field(50;"Capture Date";Date)
        {
            Editable = false;
        }
        field(51;"Approved  By";Code[50])
        {
            Editable = false;
        }
        field(52;"Sales Agent Type";Option)
        {
            OptionCaption = 'BDE,Others';
            OptionMembers = BDE,Others;
        }
        field(53;"Charge Code";Text[30])
        {
            TableRelation = "Transaction Types" where (Type=filter("ATM Applications"));
        }
        field(54;"Has Prepaid Charges";Boolean)
        {
        }
        field(50090;"Recruited by Name";Code[40])
        {
            Editable = false;
            TableRelation = "HR Employees"."Full Name";
        }
        field(50091;"Recruited By Type";Option)
        {
            OptionMembers = Marketer,Others,Staff,"Board Member",Member;
        }
        field(50092;"Recruited By";Code[20])
        {
            TableRelation = if ("Recruited By Type"=filter(Staff|Marketer)) "HR Employees"."No."
                            else if ("Recruited By Type"=filter("Board Member"|Others)) Members where ("Account Category"=filter("Board Members"|Member))
                            else if ("Recruited By Type"=filter(Member)) Members where ("Account Category"=filter("Board Members"|Member))
                            else if ("Recruited By Type"=filter(Marketer)) Members where ("Account Category"=filter("Board Members"|Member))
                            else if ("Recruited By Type"=filter(Others)) "HR Employees"."No."
                            else Members;

            trigger OnValidate()
            begin
                // IF CustMembr.GET("Reactivated By") THEN
                //  "Reactivated by Name":=CustMembr.Name;
                if HREmployees.Get("Recruited By") then
                  "Recruited by Name":=HREmployees."Full Name";
                //now
            end;
        }
    }

    keys
    {
        key(Key1;"No.")
        {
            Clustered = true;
        }
        key(Key2;"Account No","Account Name")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"No.","Account No","Account Name")
        {
        }
    }

    trigger OnInsert()
    begin
        if "No."='' then begin
        BankingNoSetup.Get();
        BankingNoSetup.TestField(BankingNoSetup."ATM Application Nos");
        NoSeriesMgt.InitSeries(BankingNoSetup."ATM Application Nos",xRec."No. Series",0D,"No.","No. Series");
        end;
        "Application Date":=Today;
        UserSetup.Get(UserId);
          //BEGIN
          UserSetup.TestField("Global Dimension 1 Code");
          UserSetup.TestField("Global Dimension 2 Code");
          UserSetup.TestField("Responsibility Centre");

        "Shortcut Dimension 1 Code":=UserSetup."Global Dimension 1 Code";
        "Shortcut Dimension 2 Code":=UserSetup."Global Dimension 2 Code";
        "Responsibility Center":=UserSetup."Responsibility Centre";

        "Capture Date":=Today;
        "Captured By":=UserId;
        GeneralSetUp.Get();
        GeneralSetUp.TestField("Maximum ATM Limit");
        Limit:=GeneralSetUp."Maximum ATM Limit";
    end;

    var
        BankingNoSetup: Record "Banking No Setup";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        SavingsAccounts: Record "Savings Accounts";
        Members: Record Members;
        SavingsAccountss: Record "Savings Accounts";
        TChargeAmount: Decimal;
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        TariffDetails: Record "Tiered Charges Lines";
        Trans: Record "Cashier Transactions";
        GenSetup: Record "General Set-Up";
        AccountTypes: Record "Product Factory";
        TransType: Record "Transaction Types";
        Account: Record "Savings Accounts";
        AvailableBalance: Decimal;
        MinimumAccBalance: Decimal;
        ProdType: Record "Product Factory";
        ErrRejectCard: label 'This account do not have minimum balance of KES %1 to apply for ATM Card.';
        ATMCardTypes: Record "ATM Card Types";
        UserSetup: Record "User Setup";
        ATMApplications: Record "ATM Applications";
        CashierTransactions: Record "Cashier Transactions";
        SavingsACC: Record "Savings Accounts";
        SendSMS: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes","Cashier Below Limit","Cashier Above Limit";
        Txt004: label 'Dear Member, Your account donot have sufficient funds to apply for ATM card';
        GeneralSetUp: Record "General Set-Up";
        HREmployees: Record "HR Employees";


    procedure ChargeAtmFee()
    var
        SaccoTransactions: Codeunit "Sacco Transactions";
    begin
        TestField(Status,Status::Approved);

        TestField("Has Prepaid Charges",false);

        if "ATM Charges Applied" then Error('This account has already been applied ATM charges');

        if not Confirm('Would you like to Bill ATM Charges to this account?') then exit;

        TestField("Card Type");

        ATMCardTypes.Reset;
        ATMCardTypes.SetRange(ATMCardTypes.Code,"Card Type");
        if not ATMCardTypes.FindFirst then Error('ATM Card Type not Found');

        case "Request Type" of
          "request type"::New: ATMCardTypes.TestField("Application Charge Code");
          "request type"::Replacement: ATMCardTypes.TestField("Replacement Charge Code");
        end;

        case "Request Type" of
          "request type"::New: "Charge Code":=ATMCardTypes."Application Charge Code";
          "request type"::Replacement: "Charge Code":=ATMCardTypes."Replacement Charge Code";
        end;

        SaccoTransactions.ChargeATMFee(Rec);
    end;

    local procedure CheckDuplicates()
    var
        ErrExisting: label 'This Account has an active application [%1] of type [%2], If this is a replacement ensure the previous Applications have been delinked. ';
        ErrType: label 'This Account has historical Applications kindly change Request Type to Replacement';
    begin
        if "Account No"='' then exit;

        ATMApplications.Reset;
        ATMApplications.SetRange(ATMApplications."ATM Delinked",false);
        ATMApplications.SetRange(ATMApplications."Account No","Account No");
        ATMApplications.SetFilter(ATMApplications."No.",'<>%1',ATMApplications."No.");
        ATMApplications.SetFilter(ATMApplications.Status,'<>%1',ATMApplications.Status::Rejected);
        if ATMApplications.FindFirst then Error(ErrExisting,ATMApplications."No.",ATMApplications."Request Type");

        ATMApplications.Reset;
        ATMApplications.SetRange(ATMApplications."Account No","Account No");
        ATMApplications.SetFilter(ATMApplications."No.",'<>%1',ATMApplications."No.");
        if "Request Type"="request type"::New then if ATMApplications.FindFirst then Error(ErrType);

    end;

    local procedure ComputeCharges(): Decimal
    var
        TotalChargesAmount: Decimal;
        ChargeAmount: Decimal;
    begin
        Clear(TotalChargesAmount);

        ATMCardTypes.Reset;
        ATMCardTypes.SetRange(ATMCardTypes.Code,"Card Type");
        if ATMCardTypes.FindFirst then begin

          Clear("Charge Code");

          case "Request Type" of
            "request type"::New: "Charge Code":=ATMCardTypes."Application Charge Code";
            "request type"::Replacement: "Charge Code":=ATMCardTypes."Replacement Charge Code"
          end;

          TestField("Charge Code");

          TransType.Reset;
          TransType.SetRange(TransType.Code,"Charge Code");
          if TransType.FindFirst then begin

            GenSetup.Get;
            ChargeAmount:=0;

            TransactionCharges.Reset;
            TransactionCharges.SetRange("Transaction Type",TransType.Code);
            if TransactionCharges.FindFirst then repeat
              if (TransactionCharges."Transaction Charge Category" in [TransactionCharges."transaction charge category"::Normal,TransactionCharges."transaction charge category"::"Stamp Duty"]) then begin
                ChargeAmount:=TransactionCharges."Charge Amount";
                if TransactionCharges."Recover Excise Dutys" then ChargeAmount+=ROUND((GenSetup."Excise Duty (%)"/100)*ChargeAmount,0.01,'=');
              end;
              TotalChargesAmount+=ChargeAmount;
            until TransactionCharges.Next = 0;

          end;

        end;

        exit(TotalChargesAmount);

    end;


    procedure LockCharges()
    begin
        CashierTransactions.Reset;
        CashierTransactions.SetRange(Payee,Rec."No.");
        CashierTransactions.SetRange(Remarks,'ATM Application Charges');
        CashierTransactions.SetRange("Account No",ATMApplications."Account No");
        if CashierTransactions.FindFirst then CashierTransactions.Delete;

        if "Has Prepaid Charges" then exit;

        SavingsAccounts.Reset;
        SavingsAccounts.SetRange(SavingsAccounts."No.","Account No");
        if SavingsAccounts.FindFirst then begin

          if Account.Get("Account No") then begin
            ProdType.Get(Account."Product Type");
            MinimumAccBalance:=ProdType."Minimum Balance";
            Account.CalcFields("Balance (LCY)","Uncleared Cheques","Authorised Over Draft","Balance (LCY)","ATM Transactions");
            AvailableBalance:=(Account."Balance (LCY)"+Account."Authorised Over Draft") - (MinimumAccBalance+Account."Uncleared Cheques"+Account."ATM Transactions");
          end;

          TChargeAmount:=ComputeCharges();

          if AvailableBalance<TChargeAmount then if SavingsACC.Get("Account No") then begin
            SendSMS.SendSms(Sourcetype::"ATM Collection",SavingsACC."Mobile Phone No",Txt004,"No.","Account No",false);
            Error(ErrRejectCard,TChargeAmount);
          end;

          CashierTransactions.Init;
          CashierTransactions.No:='';
          CashierTransactions."Account No":="Account No";
          CashierTransactions."Account Name":="Account Name";
          CashierTransactions."Available Balance":=AvailableBalance;
          CashierTransactions."Global Dimension 1 Code":="Shortcut Dimension 1 Code";
          CashierTransactions."Global Dimension 2 Code":="Shortcut Dimension 2 Code";
          CashierTransactions."ID No":='';
          CashierTransactions."Responsibility Center":="Responsibility Center";
          CashierTransactions.Amount:=TChargeAmount;
          CashierTransactions.Cashier:=UserId;
          CashierTransactions.Remarks:='ATM Application Charges';
          CashierTransactions.Payee:="No.";
          CashierTransactions.Posted:=true;
          CashierTransactions.Type:=CashierTransactions.Type::Lien;
          CashierTransactions.Insert(true);

        end;
    end;
}
