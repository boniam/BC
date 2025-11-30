#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532237 "Savings Accounts"
{
    Caption = 'Savings Accounts';
    DataCaptionFields = "No.", Name;
    DrillDownPageID = "Savings Account List";
    LookupPageID = "Savings Account List";
    //Permissions = TableData "Cust. Ledger Entry" = r;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            SQLDataType = Varchar;

            trigger OnValidate()
            begin
                //IF "Customer Type"="Customer Type"::Member THEN BEGIN
                if "No." <> xRec."No." then begin
                    //SalesSetup.GET;
                    // NoSeriesMgt.TestManual(SalesSetup."Members Nos");
                    //"No. Series" := '';
                end;
                //END;



                //Prevent Changing once entries exist
                TestNoEntriesExist(FieldCaption("No."), "No.");
            end;
        }
        field(2; Name; Text[60])
        {
            Caption = 'Name';

            trigger OnValidate()
            begin
                if ("Search Name" = UpperCase(xRec.Name)) or ("Search Name" = '') then
                    "Search Name" := UpperCase(Name);
                /*
              StatusPermissions.RESET;
              StatusPermissions.SETRANGE(StatusPermissions."User ID",USERID);
              StatusPermissions.SETRANGE(StatusPermissions."Function",StatusPermissions."Function"::NameEdit);
              IF StatusPermissions.FIND('-') = FALSE THEN
              ERROR('You do not have permissions to edit the name.');
                  */

            end;
        }
        field(3; "Search Name"; Code[60])
        {
            Caption = 'Search Name';
        }
        field(4; "Name 2"; Text[60])
        {
            Caption = 'Name 2';
        }
        field(5; "Current Address"; Text[50])
        {
            Caption = 'Address';
        }
        field(6; City; Text[30])
        {
            Caption = 'City';

            trigger OnLookup()
            begin
                //PostCode.LookUpCity(City,"Post Code",TRUE);
            end;

            trigger OnValidate()
            begin
                //PostCode.ValidateCity(City,"Post Code");
            end;
        }
        field(7; Contact; Text[50])
        {
            Caption = 'Contact';

            trigger OnValidate()
            begin
                //IF RMSetup.GET THEN
                //  IF RMSetup."Bus. Rel. Code for Customers" <> '' THEN
                //    IF (xRec.Contact = '') AND (xRec."Primary Contact No." = '') THEN BEGIN
                //      MODIFY;
                //      UpdateContFromCust.OnModify(Rec);
                //      UpdateContFromCust.InsertNewContactPerson(Rec,FALSE);
                //      MODIFY(TRUE);
                //    END
            end;
        }
        field(8; "Phone No."; Text[30])
        {
            Caption = 'Phone No.';
            CharAllowed = '0123456789';
            ExtendedDatatype = PhoneNo;
        }
        field(9; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,Blocked);
            end;
        }
        field(10; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(2,"Last Date Modified");
            end;
        }
        field(11; "Customer Posting Group"; Code[10])
        {
            Caption = 'Customer Posting Group';
            TableRelation = "Customer Posting Group";

            trigger OnValidate()
            begin
                TestNoEntriesExist(FieldCaption("No."), "No.");
            end;
        }
        field(12; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(13; "Recruited By"; Code[10])
        {
            Caption = 'Salesperson Code';
            TableRelation = if ("Recruited by Type" = filter(Marketer)) "HR Employees"."No."
            else
            "Salesperson/Purchaser";
        }
        field(14; "Country/Region Code"; Code[10])
        {
            Caption = 'Country/Region Code';
            TableRelation = "Country/Region";
        }
        field(15; Comment; Boolean)
        {
            CalcFormula = exist("Comment Line" where("Table Name" = const(Customer),
                                                      "No." = field("No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(16; Blocked; Option)
        {
            Caption = 'Blocked';
            OptionCaption = ' ,Credit,Debit,All';
            OptionMembers = " ",Credit,Debit,All;
        }
        field(17; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(18; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(19; "Global Dimension 1 Filter"; Code[20])
        {
            CaptionClass = '1,3,1';
            Caption = 'Global Dimension 1 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(20; "Global Dimension 2 Filter"; Code[20])
        {
            CaptionClass = '1,3,2';
            Caption = 'Global Dimension 2 Filter';
            FieldClass = FlowFilter;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(21; Balance; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = - sum("Savings Ledger Entry".Amount where("Customer No." = field("No.")));
            Caption = 'Balance';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Balance (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = - sum("Savings Ledger Entry"."Amount (LCY)" where("Customer No." = field("No."),
                                                                            "Posting Date" = field("Date Filter")));
            Caption = 'Balance (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "Net Change"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = - sum("Savings Ledger Entry".Amount where("Customer No." = field("No."),
                                                                    "Posting Date" = field("Date Filter")));
            Caption = 'Net Change';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Net Change (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = - sum("Savings Ledger Entry"."Amount (LCY)" where("Customer No." = field("No."),
                                                                            "Posting Date" = field("Date Filter")));
            Caption = 'Net Change (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Balance Due"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            CalcFormula = sum("Detailed Cust. Ledg. Entry".Amount where("Customer No." = field("No."),
                                                                         "Posting Date" = field(upperlimit("Date Filter")),
                                                                         "Initial Entry Due Date" = field("Date Filter"),
                                                                         "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"),
                                                                         "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"),
                                                                         "Currency Code" = field("Currency Filter")));
            Caption = 'Balance Due';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; "Balance Due (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum("Detailed Cust. Ledg. Entry"."Amount (LCY)" where("Customer No." = field("No."),
                                                                                 "Posting Date" = field(upperlimit("Date Filter")),
                                                                                 "Initial Entry Due Date" = field("Date Filter"),
                                                                                 "Initial Entry Global Dim. 1" = field("Global Dimension 1 Filter"),
                                                                                 "Initial Entry Global Dim. 2" = field("Global Dimension 2 Filter"),
                                                                                 "Currency Code" = field("Currency Filter")));
            Caption = 'Balance Due (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; Picture; Blob)
        {
            Caption = 'Picture';
            SubType = Bitmap;
        }
        field(28; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = if ("Country/Region Code" = const('')) "Post Code"
            else if ("Country/Region Code" = filter(<> '')) "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                //PostCode.ValidatePostCode(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(29; County; Text[30])
        {
            Caption = 'County';
            TableRelation = "Segment/County/Dividend/Signat".Code where(Type = const(County));
        }
        field(30; "Debit Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Savings Ledger Entry"."Debit Amount" where("Customer No." = field("No."),
                                                                           "Posting Date" = field("Date Filter")));
            Caption = 'Debit Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(31; "Credit Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Savings Ledger Entry"."Credit Amount" where("Customer No." = field("No."),
                                                                            "Posting Date" = field("Date Filter")));
            Caption = 'Credit Amount';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "Debit Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Savings Ledger Entry"."Debit Amount (LCY)" where("Customer No." = field("No."),
                                                                                 "Posting Date" = field("Date Filter"),
                                                                                 "Currency Code." = field("Currency Code"),
                                                                                 "Document No." = field("Document No. Filter")));
            Caption = 'Debit Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "Credit Amount (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = sum("Savings Ledger Entry"."Credit Amount (LCY)" where("Customer No." = field("No."),
                                                                                  "Posting Date" = field("Date Filter"),
                                                                                  "Document No." = field("Document No. Filter"),
                                                                                  "Currency Code." = field("Currency Code")));
            Caption = 'Credit Amount (LCY)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "E-Mail"; Text[80])
        {
            Caption = 'E-Mail';
            ExtendedDatatype = EMail;
        }
        field(35; "No. Series"; Code[10])
        {
            Caption = 'No. Series';
            Editable = false;
            TableRelation = "No. Series";
        }
        field(36; "VAT Bus. Posting Group"; Code[10])
        {
            Caption = 'VAT Bus. Posting Group';
            TableRelation = "VAT Business Posting Group";
        }
        field(37; "Currency Filter"; Code[10])
        {
            Caption = 'Currency Filter';
            FieldClass = FlowFilter;
            TableRelation = Currency;
        }
        field(38; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility CenterBR";
        }
        field(39; "Base Calendar Code"; Code[10])
        {
            Caption = 'Base Calendar Code';
            TableRelation = "Base Calendar";
        }
        field(40; Status; Option)
        {
            OptionCaption = ' ,New,Active,Dormant,Frozen,Withdrawal Application,Withdrawn,Deceased,Defaulter,Closed';
            OptionMembers = " ",New,Active,Dormant,Frozen,"Withdrawal Application",Withdrawn,Deceased,Defaulter,Closed;
        }
        field(41; "Employer Code"; Code[50])
        {
        }
        field(42; "Date of Birth"; Date)
        {

            trigger OnValidate()
            begin
                if Members.Get("Member No.") then begin
                    if Members."Group Account" = true then exit;
                    if "Date of Birth" > Today then
                        Error('Date of birth cannot be greater than today');

                    if CalcDate('18Y', "Date of Birth") >= Today then
                        Error('Birth certificate indicates this memebr is a minor');
                end;
            end;
        }
        field(44; "Home Address"; Text[50])
        {
        }
        field(45; "Payroll/Staff No./Farm No."; Code[20])
        {
        }
        field(46; "ID No."; Code[50])
        {

            trigger OnValidate()
            begin
                "ID No." := DelChr("ID No.", '=', 'A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?');
            end;
        }
        field(47; "Mobile Phone No"; Code[50])
        {
            CharAllowed = '0123456789';

            trigger OnValidate()
            begin
                //TESTFIELD("Country/Region Code");
            end;
        }
        field(48; "Marital Status"; Option)
        {
            OptionMembers = " ",Single,Married,Divorced,Widower,Widow;
        }
        field(49; Signature; Blob)
        {
            Caption = 'Signature';
            SubType = Bitmap;
        }
        field(50; "Passport No."; Code[50])
        {
        }
        field(51; Gender; Option)
        {
            OptionCaption = ' ,Male,Female';
            OptionMembers = " ",Male,Female;
        }
        field(52; "Pledge Amount"; Decimal)
        {

            trigger OnValidate()
            begin
                PeriodicAcc.EmplyerSavingAdvice(Rec, xRec."Pledge Amount", "Pledge Amount");
            end;
        }
        field(53; "Outstanding Interest"; Decimal)
        {
            Description = 'Check Flow field';
            FieldClass = Normal;
        }
        field(54; "Account Category"; Option)
        {
            OptionCaption = 'Member, Staff Account,Board Members,Delegates';
            OptionMembers = Member," Staff Account","Board Members",Delegates;
        }
        field(55; "Type Of Organisation"; Option)
        {
            OptionCaption = ' ,Club,Association,Partnership,Investment,Merry go round,Other,Group';
            OptionMembers = " ",Club,Association,Partnership,Investment,"Merry go round",Other,Group;
        }
        field(56; "Mobile No."; Code[20])
        {
        }
        field(57; "Group Account No"; Code[20])
        {
            Description = 'Check Relation';
        }
        field(58; Membership; Option)
        {
            OptionCaption = ' ,Ordinary,Preferential';
            OptionMembers = " ",Ordinary,Preferential;
        }
        field(59; "Group Account"; Boolean)
        {
        }
        field(60; "Product Type"; Code[20])
        {
            TableRelation = "Product Factory"."Product ID";
        }
        field(61; "Member No."; Code[20])
        {
            TableRelation = Members;
        }
        field(62; "Product Name"; Text[50])
        {
        }
        field(63; "Can Guarantee Loan"; Boolean)
        {
        }
        field(64; "Loan Disbursement Account"; Boolean)
        {
        }
        field(65; "Loan Security Inclination"; Option)
        {
            OptionCaption = ' ,Short Loan Security,Long Term Loan Security,Share Capital';
            OptionMembers = " ","Short Term Loan Security","Long Term Loan Security","Share Capital";
        }
        field(66; "ATM Transactions"; Decimal)
        {
            CalcFormula = sum("ATM Transactions".Amount where("Account No" = field("No."),
                                                               Posted = const(false)));
            FieldClass = FlowField;
        }
        field(67; "Fixed Deposit Status"; Option)
        {
            OptionCaption = ' ,Active,Matured,Closed,Not Matured';
            OptionMembers = " ",Active,Matured,Closed,"Not Matured";
        }
        field(68; "Relates to Business/Group"; Boolean)
        {
        }
        field(69; "Company Registration No."; Code[20])
        {
        }
        field(70; "Birth Certificate No."; Code[20])
        {
        }
        field(71; "ATM No."; Code[20])
        {
        }
        field(72; "Created By"; Code[50])
        {
        }
        field(73; "Registration Date"; Date)
        {
        }
        field(74; Source; Option)
        {
            Description = 'Used to identify origin of Member Application [CRM, Navision, Web]';
            OptionCaption = ' ,Navision,CRM,Web';
            OptionMembers = " ",Navision,CRM,Web;
        }
        field(75; "Authorised Over Draft"; Decimal)
        {
            CalcFormula = sum("Over Draft Authorisation"."Approved Amount" where("Account No." = field("No."),
                                                                                  Posted = const(true),
                                                                                  Expired = const(false)));
            FieldClass = FlowField;
        }
        field(76; "Uncleared Cheques"; Decimal)
        {
            CalcFormula = sum("Cashier Transactions".Amount where("Account No" = field("No."),
                                                                   Posted = const(true),
                                                                   Type = filter("Cheque Deposit" | "Credit Cheque"),
                                                                   "Cheque Status" = const(Pending)));
            FieldClass = FlowField;
        }
        field(77; "Fixed Deposit Type"; Code[20])
        {
            Description = 'LookUp to Fixed Deposit Type Table';
            TableRelation = "Fixed Deposit Type";

            trigger OnValidate()
            begin
                TestField("Registration Date");
                if FixedDepositType.Get("Fixed Deposit Type") then
                    "FD Maturity Date" := CalcDate(FixedDepositType.Duration, "Registration Date");
                "FD Duration" := FixedDepositType.Duration;
            end;
        }
        field(78; "FD Maturity Date"; Date)
        {
        }
        field(79; "Product Category"; Option)
        {
            OptionCaption = ' ,Share Capital,Deposit Contribution,Fixed Deposit,Junior Savings,Registration Fee,Benevolent,Unallocated Fund';
            OptionMembers = " ","Share Capital","Deposit Contribution","Fixed Deposit","Junior Savings","Registration Fee",Benevolent,"Unallocated Fund";
        }
        field(80; "Neg. Interest Rate"; Decimal)
        {

            trigger OnValidate()
            begin
                CalcFields("Balance (LCY)", Balance);
                FDCalcRules.Reset;
                FDCalcRules.SetRange(Code, "Fixed Deposit Type");
                if FDCalcRules.Find('-') then begin
                    repeat
                        if FDCalcRules."Allowed Margin" <> 0 then begin
                            if (Balance >= FDCalcRules."Minimum Amount") and (Balance <= FDCalcRules."Maximum Amount") then
                                if ("Neg. Interest Rate" > (FDCalcRules."Interest Rate" + FDCalcRules."Allowed Margin")) or
                                   ("Neg. Interest Rate" < (FDCalcRules."Interest Rate" - FDCalcRules."Allowed Margin")) then
                                    Error('The negotiated rate must be within the allowed margin of %1', FDCalcRules."Allowed Margin");
                        end;
                    until
                    FDCalcRules.Next = 0;
                end;
            end;
        }
        field(81; "FD Duration"; DateFormula)
        {

            trigger OnValidate()
            begin

                "FD Maturity Date" := CalcDate("FD Duration", "Registration Date");
            end;
        }
        field(82; "FD Maturity Instructions"; Option)
        {
            OptionCaption = ' ,Transfer all to Savings,Renew Principal,Renew Principal & Interest';
            OptionMembers = " ","Transfer all to Savings","Renew Principal","Renew Principal & Interest";
        }
        field(83; "Fixed Deposit cert. no"; Code[30])
        {
            Description = 'Capture FxD certificate Number';
        }
        field(84; "Fixed Deposit Amount"; Decimal)
        {
        }
        field(85; "Savings Account No."; Code[20])
        {
            Description = 'LookUp to Savings Account Table';
            TableRelation = "Savings Accounts" where("Member No." = field("Member No."));
        }
        field(86; "Transactional Mobile No"; Text[30])
        {
        }
        field(87; "Virtual Member"; Boolean)
        {
        }
        field(89; "Single Party/Multiple/Business"; Option)
        {
            OptionCaption = 'Single,Multiple,Business';
            OptionMembers = Single,Multiple,Business;
        }
        field(90; "Parent Account No."; Code[20])
        {
            Description = 'LookUp to Member Table';
            TableRelation = Members;
        }
        field(91; "Last Withdrawal Date"; Date)
        {
        }
        field(92; "Member Category"; Code[10])
        {
            TableRelation = "Member Category";
        }
        field(93; "Recruited by Type"; Option)
        {
            OptionCaption = 'BDE,Others';
            OptionMembers = Marketer,Others;
        }
        field(94; "Recovery Priority"; Integer)
        {
        }
        field(95; Occupation; Text[100])
        {
        }
        field(96; "Business Location"; Text[30])
        {
        }
        field(97; "Business Postal Address"; Text[30])
        {
        }
        field(98; "License No"; Code[20])
        {
        }
        field(99; "Signature Authority/Mandate"; Option)
        {
            OptionCaption = ',Singly,Either to sign,All to Sign,Others(Specify)';
            OptionMembers = ,Singly,"Either to sign","All to Sign","Others(Specify)";
        }
        field(50003; "Status Change Statistics"; Integer)
        {
            CalcFormula = count("Reactivate/Deactivate Header" where("Account Type" = const(Savings),
                                                                      "Account No." = field("No."),
                                                                      Status = const(Processed)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "Relationship Manager"; Code[10])
        {
            TableRelation = "HR Employees" where(Status = filter(Active));
        }
        field(50006; "Signing Instructions"; Text[30])
        {
        }
        field(50007; "Send Statement Freq."; DateFormula)
        {

            trigger OnValidate()
            begin
                "Last Statement Date" := CalcDate("Send Statement Freq.", Today);
            end;
        }
        field(50008; "Last Statement Date"; Date)
        {
        }
        field(50009; "Interest Earned"; Decimal)
        {
            CalcFormula = sum("Interest Buffer"."Interest Amount" where("Account No" = field("No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "Untranfered Interest"; Decimal)
        {
            CalcFormula = sum("Interest Buffer"."Interest Amount" where("Account No" = field("No."),
                                                                         Transferred = const(false)));
            Editable = false;
            FieldClass = FlowField;
        }
        field(50011; "Lien Placed"; Decimal)
        {
            CalcFormula = sum("Cashier Transactions".Amount where("Account No" = field("No."),
                                                                   Posted = const(true),
                                                                   Type = filter(Lien),
                                                                   "Cheque Status" = const(Pending)));
            FieldClass = FlowField;
        }
        field(50090; "Date of Dormancy"; Date)
        {
        }
        field(39004241; "Last Transaction Date"; Date)
        {
            CalcFormula = max("Savings Ledger Entry"."Posting Date" where("Customer No." = field("No.")));
            FieldClass = FlowField;
        }
        field(39004242; Classification; Option)
        {
            OptionCaption = ' ,Good Standing,Bad Standing';
            OptionMembers = " ","Good Standing","Bad Standing";
        }
        field(39004243; Hide; Boolean)
        {
        }
        field(39004244; "Document No. Filter"; Code[20])
        {
            FieldClass = FlowFilter;
        }
        field(39004245; "FD Date Renewed"; Date)
        {
        }
        field(39004247; "Old Member No."; Code[20])
        {
        }
        field(39004248; "Associated Member No."; Code[20])
        {
        }
        field(39004249; "Enable Sweeping"; Boolean)
        {
        }
        field(39004250; "External Account No"; Code[50])
        {

            trigger OnValidate()
            begin
                if StrLen("External Account No") > 14 then
                    Error('Invalid Bank Account No. Please enter a bank account with less than 15 digits.');
            end;
        }
        field(39004251; "Bank Code"; Code[20])
        {
            TableRelation = "Bank Code Structure"."Bank Code";
        }
        field(39004252; "Amount to Transfer"; Decimal)
        {
        }
        field(39004253; "Savings Interest Earned"; Decimal)
        {
            CalcFormula = sum("Savings Interest Buffer"."Interest Amount" where("Account No" = field("No."),
                                                                                 Posted = filter(false),
                                                                                 "Interest Date" = field("Date Filter")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(39004254; "Employer Account No"; Code[20])
        {
        }
        field(39004255; "Old Account No"; Code[20])
        {
        }
        field(39004256; "Block Reason"; Text[100])
        {
            Editable = false;
        }
        field(39004257; "Agency Withdrawals"; Decimal)
        {
            CalcFormula = sum("Agent Transactions Two".Amount where("Transaction Type" = const(Withdrawal),
                                                                     Posted = const(false),
                                                                     "Account No." = field("No.")));
            FieldClass = FlowField;
        }
        field(39004258; "Customer CID"; Code[10])
        {
        }
        // FIELD(39004259; "Finger Print Registered"; Boolean)
        // {

        // }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Search Name")
        {
        }
        key(Key3; Name)
        {
        }
        key(Key4; Contact)
        {
        }
        key(Key5; "Global Dimension 1 Code")
        {
        }
        key(Key6; "Phone No.")
        {
        }
        key(Key7; "Member No.")
        {
        }
        key(Key8; "Payroll/Staff No./Farm No.")
        {
        }
        key(Key9; "ID No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "No.", Name, "ID No.", "Member No.", "Payroll/Staff No./Farm No.")
        {
        }
    }

    trigger OnDelete()
    var
        CampaignTargetGr: Record "Campaign Target Group";
        ContactBusRel: Record "Contact Business Relation";
        Job: Record Job;
        //TODO CreditCards: Record "DO Payment Credit Card";
        CampaignTargetGrMgmt: Codeunit "Campaign Target Group Mgt";
        StdCustSalesCode: Record "Standard Customer Sales Code";
    begin

        DimMgt.DeleteDefaultDim(Database::Customer, "No.");

        //MobSalesmgt.CustOnDelete(Rec);

        //CALCFIELDS("Group Account");
        //IF "Group Account">0 THEN
        //ERROR(Text001);
    end;

    trigger OnInsert()
    begin
        if "No." = '' then begin
            //  SalesSetup.GET;
            //SalesSetup.TESTFIELD(SalesSetup."Members Nos");
            //NoSeriesMgt.InitSeries(SalesSetup."Members Nos",xRec."No. Series",0D,"No.","No. Series");
        end;
    end;

    trigger OnModify()
    begin
        "Last Date Modified" := Today;

        if (Name <> xRec.Name) or
           ("Search Name" <> xRec."Search Name") or
           ("Name 2" <> xRec."Name 2") or
           ("Current Address" <> xRec."Current Address") or
           (City <> xRec.City) or
           (Contact <> xRec.Contact) or
           ("Global Dimension 1 Code" <> xRec."Global Dimension 1 Code") or
           ("Global Dimension 2 Code" <> xRec."Global Dimension 2 Code") or
           (Comment <> xRec.Comment) or
           ("Balance (LCY)" <> xRec."Balance (LCY)") or
           ("Net Change (LCY)" <> xRec."Net Change (LCY)") or
           (County <> xRec.County) or
           ("No. Series" <> xRec."No. Series") or
           //("Fax No." <> xRec."Fax No.") OR
           //("Telex Answer Back" <> xRec."Telex Answer Back") OR
           //("VAT Registration No." <> xRec."VAT Registration No.") OR
           ("Post Code" <> xRec."Post Code") or
           (County <> xRec.County) or
           ("E-Mail" <> xRec."E-Mail") or
           //("Home Page" <> xRec."Home Page") OR
           ("Phone No." <> xRec."Phone No.")
        then begin
            Modify;
            //UpdateContFromCust.OnModify(Rec);
        end;
    end;

    trigger OnRename()
    begin
        "Last Date Modified" := Today;
    end;

    var
        Text000: label 'You cannot delete %1 %2 because there is at least one outstanding Sales %3 for this customer.';
        Text002: label 'Do you wish to create a contact for %1 %2?';
        Members: Record Members;
        CommentLine: Record "Comment Line";
        SalesOrderLine: Record "Sales Line";
        CustBankAcc: Record "Customer Bank Account";
        ShipToAddr: Record "Ship-to Address";
        PostCode: Record "Post Code";
        GenBusPostingGrp: Record "Gen. Business Posting Group";
        ShippingAgentService: Record "Shipping Agent Services";
        //TODO  ItemCrossReference: Record "Item Cross Reference";
        RMSetup: Record "Marketing Setup";
        SalesPrice: Record "Sales Price";
        SalesLineDisc: Record "Sales Line Discount";
        SalesPrepmtPct: Record "Sales Prepayment %";
        ServContract: Record "Service Contract Header";
        ServHeader: Record "Service Header";
        ServiceItem: Record "Service Item";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        MoveEntries: Codeunit MoveEntries;
        UpdateContFromCust: Codeunit "CustCont-Update";
        DimMgt: Codeunit DimensionManagement;
        InsertFromContact: Boolean;
        Text003: label 'Contact %1 %2 is not related to customer %3 %4.';
        Text004: label 'post';
        Text005: label 'create';
        Text006: label 'You cannot %1 this type of document when Customer %2 is blocked with type %3';
        Text007: label 'You cannot delete %1 %2 because there is at least one not cancelled Service Contract for this customer.';
        Text008: label 'Deleting the %1 %2 will cause the %3 to be deleted for the associated Service Items. Do you want to continue?';
        Text009: label 'Cannot delete customer.';
        Text010: label 'The %1 %2 has been assigned to %3 %4.\The same %1 cannot be entered on more than one %3. Enter another code.';
        Text011: label 'Reconciling IC transactions may be difficult if you change IC Partner Code because this %1 has ledger entries in a fiscal year that has not yet been closed.\ Do you still want to change the IC Partner Code?';
        Text012: label 'You cannot change the contents of the %1 field because this %2 has one or more open ledger entries.';
        Text013: label 'You cannot delete %1 %2 because there is at least one outstanding Service %3 for this customer.';
        Text014: label 'Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.';
        Text015: label 'You cannot delete %1 %2 because there is at least one %3 associated to this customer.';
        Loans: Record Loans;
        MinShares: Decimal;
        Cust: Record "Savings Accounts";
        Vend: Record Vendor;
        CustFosa: Code[20];
        Vend2: Record Vendor;
        FOSAAccount: Record Vendor;
        Text001: label 'You cannot delete %1 %2 because there is at least one transaction %3 for this customer.';
        IntRate: Decimal;
        DocNo: Code[10];
        PDate: Date;
        IntBufferNo: Integer;
        MidMonthFactor: Decimal;
        DaysInMonth: Integer;
        StartDate: Date;
        IntDays: Integer;
        AsAt: Date;
        MinBal: Boolean;
        AccruedInt: Decimal;
        RIntDays: Integer;
        Bal: Decimal;
        Rate: Decimal;
        "Sacco Account": Record "Savings Accounts";
        ProductFactory: Record "Product Factory";
        Account: Record "Savings Accounts";
        Text016: label 'You cannot Modify %1 %2 because there is at least one transaction %3 for this Member.';
        FixedDepositType: Record "Fixed Deposit Type";
        PeriodicAcc: Codeunit "Periodic Activities";
        FDCalcRules: Record "FD Interest Calculation Rules";


    procedure TestNoEntriesExist(CurrentFieldName: Text[100]; GLNO: Code[20])
    var
        MemberLedgEntry: Record "Savings Ledger Entry";
    begin
        //To prevent change of field
        MemberLedgEntry.SetCurrentkey(MemberLedgEntry."Customer No.");
        MemberLedgEntry.SetRange(MemberLedgEntry."Customer No.", "No.");
        if MemberLedgEntry.Find('-') then
            Error(
            Text016,
             CurrentFieldName, "No.", Name);

    end;


    procedure AssistEdit(OldCust: Record "Savings Accounts"): Boolean
    var
        Cust: Record "Savings Accounts";
    begin
    end;

    local procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber, ShortcutDimCode);
        DimMgt.SaveDefaultDim(Database::Customer, "No.", FieldNumber, ShortcutDimCode);
        Modify;
    end;


    procedure ShowContact()
    var
        ContBusRel: Record "Contact Business Relation";
        Cont: Record Contact;
    begin
        if "No." = '' then
            exit;

        ContBusRel.SetCurrentkey("Link to Table", "No.");
        ContBusRel.SetRange("Link to Table", ContBusRel."link to table"::Customer);
        ContBusRel.SetRange("No.", "No.");
        if not ContBusRel.FindFirst then begin
            if not Confirm(Text002, false, TableCaption, "No.") then
                exit;
            //UpdateContFromCust.InsertNewContact(Rec,FALSE);
            ContBusRel.FindFirst;
        end;
        Commit;

        Cont.SetCurrentkey("Company Name", "Company No.", Type, Name);
        Cont.SetRange("Company No.", ContBusRel."Contact No.");
        Page.Run(Page::"Contact List", Cont);
    end;


    procedure SetInsertFromContact(FromContact: Boolean)
    begin
        InsertFromContact := FromContact;
    end;


    procedure CheckBlockedCustOnDocs(Cust2: Record "Savings Accounts"; DocType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order"; Shipment: Boolean; Transaction: Boolean)
    begin
        /*WITH Cust2 DO BEGIN
         IF ((Blocked = Blocked::All) OR
            ((Blocked = Blocked::Invoice) AND (DocType IN [DocType::Quote,DocType::Order,DocType::Invoice,DocType::"Blanket Order"])) OR
            ((Blocked = Blocked::Ship) AND (DocType IN [DocType::Quote,DocType::Order,DocType::"Blanket Order"]) AND
             NOT Transaction)) OR
              ((Blocked = Blocked::Ship) AND (DocType IN [DocType::Quote,DocType::Order,DocType::Invoice,DocType::"Blanket Order"]) AND
              Shipment AND Transaction)) THEN
            CustBlockedErrorMessage(Cust2,Transaction);
        END;*/

    end;


    procedure CheckBlockedCustOnJnls(Cust2: Record "Savings Accounts"; DocType: Option " ",Payment,Invoice,"Credit Memo","Finance Charge Memo",Reminder,Refund; Transaction: Boolean)
    begin
        begin
            if (Cust2.Blocked = Cust2.Blocked::All) or
               ((Cust2.Blocked = Cust2.Blocked::Debit) and (DocType in [Doctype::Invoice/*,DocType::" "*/]))
            then
                Cust2.CustBlockedErrorMessage(Cust2, Transaction)
        end;

    end;


    procedure CustBlockedErrorMessage(Cust2: Record "Savings Accounts"; Transaction: Boolean)
    var
        "Action": Text[30];
    begin
        if Transaction then
            Action := Text004
        else
            Action := Text005;
        Error(Text006, Action, Cust2."No.", Cust2.Blocked);
    end;


    procedure DisplayMap()
    var
        MapPoint: Record "Online Map Setup";
        MapMgt: Codeunit "Online Map Management";
    begin
        if MapPoint.FindFirst then
            MapMgt.MakeSelection(Database::Customer, GetPosition)
        else
            Message(Text014);
    end;


    procedure GetTotalAmountLCY(): Decimal
    begin
        ///CALCFIELDS("Balance (LCY)","Outstanding Orders (LCY)","Shipped Not Invoiced (LCY)","Outstanding Invoices (LCY)",
         // "Outstanding Serv. Orders (LCY)","Serv Shipped Not Invoiced(LCY)","Outstanding Serv.Invoices(LCY)");

        //EXIT(GetTotalAmountLCYCommon);
    end;


    procedure GetTotalAmountLCYUI(): Decimal
    begin
        //SETAUTOCALCFIELDS("Balance (LCY)","Outstanding Orders (LCY)","Shipped Not Invoiced (LCY)","Outstanding Invoices (LCY)",
        //"Outstanding Serv. Orders (LCY)","Serv Shipped Not Invoiced(LCY)","Outstanding Serv.Invoices(LCY)");

        //EXIT(GetTotalAmountLCYCommon);
    end;

    local procedure GetTotalAmountLCYCommon(): Decimal
    var
        SalesLine: Record "Sales Line";
        ServiceLine: Record "Service Line";
        SalesOutstandingAmountFromShipment: Decimal;
        ServOutstandingAmountFromShipment: Decimal;
        InvoicedPrepmtAmountLCY: Decimal;
    begin
        //SalesOutstandingAmountFromShipment := SalesLine.OutstandingInvoiceAmountFromShipment("No.");
        //ServOutstandingAmountFromShipment := ServiceLine.OutstandingInvoiceAmountFromShipment("No.");
        //InvoicedPrepmtAmountLCY := GetInvoicedPrepmtAmountLCY;

        //EXIT("Balance (LCY)" + "Outstanding Orders (LCY)" + "Shipped Not Invoiced (LCY)" + "Outstanding Invoices (LCY)" +
        //"Outstanding Serv. Orders (LCY)" + "Serv Shipped Not Invoiced(LCY)" + "Outstanding Serv.Invoices(LCY)" -
        // SalesOutstandingAmountFromShipment - ServOutstandingAmountFromShipment - InvoicedPrepmtAmountLCY);
    end;


    procedure GetSalesLCY(): Decimal
    var
        CustomerSalesYTD: Record Customer;
        AccountingPeriod: Record "Accounting Period";
        StartDate: Date;
        EndDate: Date;
    begin
        //StartDate := AccountingPeriod.GetFiscalYearStartDate(WORKDATE);
        //EndDate := AccountingPeriod.GetFiscalYearEndDate(WORKDATE);
        //CustomerSalesYTD := Rec;
        //CustomerSalesYTD."SECURITYFILTERING"("SECURITYFILTERING");
        //CustomerSalesYTD.SETRANGE("Date Filter",StartDate,EndDate);
        //CustomerSalesYTD.CALCFIELDS("Sales (LCY)");
        //EXIT(CustomerSalesYTD."Sales (LCY)");
    end;


    procedure CalcAvailableCredit(): Decimal
    begin
        exit(CalcAvailableCreditCommon(false));
    end;


    procedure CalcAvailableCreditUI(): Decimal
    begin
        exit(CalcAvailableCreditCommon(true));
    end;

    local procedure CalcAvailableCreditCommon(CalledFromUI: Boolean): Decimal
    begin
        //IF "Credit Limit (LCY)" = 0 THEN
        // EXIT(0);
        //IF CalledFromUI THEN
        // EXIT("Credit Limit (LCY)" - GetTotalAmountLCYUI);
        //EXIT("Credit Limit (LCY)" - GetTotalAmountLCY);
    end;


    procedure CalcOverdueBalance() OverDueBalance: Decimal
    var
        [SecurityFiltering(Securityfilter::Filtered)]
        CustLedgEntryRemainAmtQuery: Query "Cust. Ledg. Entry Remain. Amt.";
    begin
        CustLedgEntryRemainAmtQuery.SetRange(Customer_No, "No.");
        CustLedgEntryRemainAmtQuery.SetRange(IsOpen, true);
        CustLedgEntryRemainAmtQuery.SetFilter(Due_Date, '<%1', WorkDate);
        CustLedgEntryRemainAmtQuery.Open;

        if CustLedgEntryRemainAmtQuery.Read then
            OverDueBalance := CustLedgEntryRemainAmtQuery.Sum_Remaining_Amt_LCY;
    end;


    procedure GetLegalEntityType(): Text
    begin
        //EXIT(FORMAT("Partner Type"));
    end;


    procedure GetLegalEntityTypeLbl(): Text
    begin
        //EXIT(FIELDCAPTION("Partner Type"));
    end;


    procedure SetStyle(): Text
    begin
        if CalcAvailableCredit < 0 then
            exit('Unfavorable');
        exit('');
    end;


    procedure HasValidDDMandate(Date: Date): Boolean
    var
        SEPADirectDebitMandate: Record "SEPA Direct Debit Mandate";
    begin
        exit(SEPADirectDebitMandate.GetDefaultMandate("No.", Date) <> '');
    end;


    procedure GetInvoicedPrepmtAmountLCY(): Decimal
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetCurrentkey("Document Type", "Bill-to Customer No.");
        SalesLine.SetRange("Document Type", SalesLine."document type"::Order);
        SalesLine.SetRange("Bill-to Customer No.", "No.");
        SalesLine.CalcSums("Prepmt. Amount Inv. (LCY)", "Prepmt. VAT Amount Inv. (LCY)");
        exit(SalesLine."Prepmt. Amount Inv. (LCY)" + SalesLine."Prepmt. VAT Amount Inv. (LCY)");
    end;


    procedure CalcCreditLimitLCYExpendedPct(): Decimal
    begin
        //IF "Credit Limit (LCY)" = 0 THEN
        // EXIT(0);

        //IF "Balance (LCY)" / "Credit Limit (LCY)" < 0 THEN
        // EXIT(0);

        //IF "Balance (LCY)" / "Credit Limit (LCY)" > 1 THEN
        // EXIT(10000);

        //EXIT(ROUND("Balance (LCY)" / "Credit Limit (LCY)" * 10000,1));
    end;


    procedure CreateAndShowNewInvoice()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader."Document Type" := SalesHeader."document type"::Invoice;
        SalesHeader.SetRange("Sell-to Customer No.", "No.");
        SalesHeader.Insert(true);
        Commit;
        //TODO  Page.RunModal(Page::"Mini Sales Invoice",SalesHeader)
    end;


    procedure CreateAndShowNewCreditMemo()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader."Document Type" := SalesHeader."document type"::"Credit Memo";
        SalesHeader.SetRange("Sell-to Customer No.", "No.");
        SalesHeader.Insert(true);
        Commit;
        //TODO Page.RunModal(Page::"Mini Sales Credit Memo",SalesHeader)
    end;


    procedure CreateAndShowNewQuote()
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader."Document Type" := SalesHeader."document type"::Quote;
        SalesHeader.SetRange("Sell-to Customer No.", "No.");
        SalesHeader.Insert(true);
        Commit;
        //TODO  Page.RunModal(Page::"Mini Sales Quote",SalesHeader)
    end;

    local procedure UpdatePaymentTolerance(UseDialog: Boolean)
    begin
        //IF "Block Payment Tolerance" THEN BEGIN
        //IF UseDialog THEN
        // IF NOT CONFIRM(RemovePaymentRoleranceQst,FALSE) THEN
        //  EXIT;
        //PaymentToleranceMgt.DelTolCustLedgEntry(Rec);
        //END ELSE BEGIN
        // IF UseDialog THEN
        //  IF NOT CONFIRM(AllowPaymentToleranceQst,FALSE) THEN
        //   EXIT;
        //PaymentToleranceMgt.CalcTolCustLedgEntry(Rec);
        //END;
    end;


    procedure GetBillToCustomerNo(): Code[20]
    begin
        //IF "Bill-to Customer No." <> '' THEN
        // EXIT("Bill-to Customer No.");
        //EXIT("No.");
    end;


    procedure GetSMSFieldName(SavingsAccounts: Record "Savings Accounts") RetunField: Text[20]
    var
        SMSCodes: Record "SMS Codes";
        TableName: Text;
        i: Integer;
        FieldName: array[5] of Text;
    begin
        TableName := SavingsAccounts.TableName;

        i := 1;
        SMSCodes.Reset;
        SMSCodes.SetRange(SMSCodes."Table Name", TableName);
        if SMSCodes.Find('-') then begin
            repeat
                SMSCodes.CalcFields(SMSCodes."Field Name");
                FieldName[i] := SMSCodes."Field Name";
                i += i;
            until SMSCodes.Next = 0;
            RetunField := Format(FieldName[1]) + '[' + Format(FieldName[2]) + '[' + Format(FieldName[3]) + '[' + Format(FieldName[4]) + '[' + Format(FieldName[5]);
        end;

    end;


    procedure GetSMSCode(SavingsAccounts: Record "Savings Accounts"; FieldName: Text) "code": Text[20]
    var
        TableName: Text;
        SMSCodes: Record "SMS Codes";
    begin
        TableName := SavingsAccounts.TableName;

        SMSCodes.Reset;
        SMSCodes.SetRange(SMSCodes."Table Name", TableName);
        SMSCodes.SetRange(SMSCodes."Field Name", FieldName);
        if SMSCodes.Find('-') then begin
            code := SMSCodes.Code;
        end;
    end;


    procedure GetSMSFormat() StringCode: Text[130]
    var
        SMSSetup: Record "SMS Setup";
        SMSSeries: Record "SMS Series";
        TextBody: Text;
        String: Text;
    begin
        SMSSetup.Get;

        SMSSetup.TestField(SMSSetup."Member Creation");
        //Get the sms format
        SMSSeries.Reset;
        SMSSeries.SetRange(SMSSeries.Code, SMSSetup."Member Creation");
        if SMSSeries.Find('-') then begin
            TextBody := SMSSeries."Message Body";
            //StringCode:=PeriodicAcc.Token(TextBody,'[');
            StringCode := PeriodicAcc.Token(TextBody, '[]');
        end;
    end;


    procedure GetAcualSMSFormat() TextBody: Text[130]
    var
        SMSSetup: Record "SMS Setup";
        SMSSeries: Record "SMS Series";
        String: Text;
    begin
        SMSSetup.Get;

        SMSSetup.TestField(SMSSetup."Member Creation");
        //Get the sms format
        SMSSeries.Reset;
        SMSSeries.SetRange(SMSSeries.Code, SMSSetup."Member Creation");
        if SMSSeries.Find('-') then begin
            TextBody := SMSSeries."Message Body";
            //StringCode:=PeriodicAcc.Token(TextBody,'[');
            //StringCode:=PeriodicAcc.Token(TextBody,'[]');
        end;
    end;


    procedure GetAvailableBalance(): Decimal
    var
        SavProduct: Record "Product Factory";
    begin
        CalcFields("Balance (LCY)", "Authorised Over Draft", "Uncleared Cheques", "ATM Transactions", "Lien Placed");
        SavProduct.Get("Product Type");
        exit(("Balance (LCY)" + "Authorised Over Draft") - ("Uncleared Cheques" + "ATM Transactions" + SavProduct."Minimum Balance" + "Lien Placed"));
    end;
}
