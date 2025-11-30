#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532198 "Member Application"
{
    DrillDownPageID = "Member Application Single List";
    LookupPageID = "Member Application Single List";

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    SeriesSetup.Get;
                    NoSeriesMgt.TestManual(SeriesSetup."Member Application Nos.");
                    "No. Series" := '';
                end;
            end;
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name';

            trigger OnValidate()
            begin
                if ("Search Name" = UpperCase(xRec.Name)) or ("Search Name" = '') then
                    "Search Name" := Name;
            end;
        }
        field(3; "Search Name"; Code[50])
        {
            Caption = 'Search Name';
        }
        field(5; "Current Address"; Text[50])
        {
            Caption = 'Address';
        }
        field(6; "Home Address"; Text[50])
        {
            Caption = 'Home Address';
            Enabled = false;
        }
        field(7; "Phone No."; Text[20])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;

            trigger OnValidate()
            begin
                "Phone No." := DelChr("Phone No.", '=', 'A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|-|_');
            end;
        }
        field(8; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(9; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(10; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            TableRelation = Currency;
        }
        field(11; "Second Name"; Text[30])
        {

            trigger OnValidate()
            begin
                "Second Name" := DelChr("Second Name", '=', '0|1|2|3|4|5|6|7|8|9');
                Name := DelChr("First Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Second Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Last Name", '=', '0|1|2|3|4|5|6|7|8|9');
            end;
        }
        field(12; "Last Name"; Text[30])
        {

            trigger OnValidate()
            begin
                "Last Name" := DelChr("Last Name", '=', '0|1|2|3|4|5|6|7|8|9');
                Name := DelChr("First Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Second Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Last Name", '=', '0|1|2|3|4|5|6|7|8|9');
            end;
        }
        field(13; "Customer Type"; Option)
        {
            OptionCaption = ' ,Welfare,Micro finance, Partnership,Joint';
            OptionMembers = " ",Welfare,"Micro finance"," Partnership",Joint;

            trigger OnValidate()
            begin
                if "Customer Type" = "customer type"::"Micro finance" then begin
                    AutoOpenSavingAccs.Reset;
                    AutoOpenSavingAccs.SetRange(AutoOpenSavingAccs."Product Category", AutoOpenSavingAccs."product category"::"Micro Credit Deposits");
                    if AutoOpenSavingAccs.Find('-') then begin
                        repeat
                            AutoOpenSavingAccs.Delete;
                        until AutoOpenSavingAccs.Next = 0;
                    end;
                    ProductFactory.SetFilter(ProductFactory.Status, '%1', ProductFactory.Status::Active);
                    ProductFactory.SetFilter(ProductFactory."Auto Open Account", '%1', true);
                    ProductFactory.SetFilter(ProductFactory."Product Category", '%1', ProductFactory."product category"::"Micro Credit Deposits");
                    if ProductFactory.Find('-') then begin
                        repeat
                            AutoOpenSavingAccs.Init;
                            AutoOpenSavingAccs."No." := "No.";
                            AutoOpenSavingAccs."Product Category" := ProductFactory."Product Category";
                            AutoOpenSavingAccs.Validate(AutoOpenSavingAccs."Product Type", ProductFactory."Product ID");
                            AutoOpenSavingAccs.Insert;
                        until ProductFactory.Next = 0;
                    end;
                end else begin
                    AutoOpenSavingAccs.Reset;
                    AutoOpenSavingAccs.SetRange(AutoOpenSavingAccs."Product Category", AutoOpenSavingAccs."product category"::"Micro Credit Deposits");
                    if AutoOpenSavingAccs.Find('-') then begin
                        repeat
                            AutoOpenSavingAccs.Delete;
                        until AutoOpenSavingAccs.Next = 0;
                    end;
                end;
            end;
        }
        field(14; "Application Date"; Date)
        {

            trigger OnValidate()
            begin
                if "Application Date" > Today then
                    Error(DateofBirthError);
            end;
        }
        field(15; Status; Option)
        {
            OptionCaption = 'Open,Pending,Approved,Rejected,Created';
            OptionMembers = Open,Pending,Approved,Rejected,Created;
        }
        field(16; "Employer Code"; Code[20])
        {
            TableRelation = Customer where("Account Type" = const(Employer));

            trigger OnValidate()
            begin
                if Customer.Get("Employer Code") then begin
                    "Employer Name" := Customer.Name;
                end;
            end;
        }
        field(17; "Date of Birth"; Date)
        {

            trigger OnValidate()
            var
                DateofBirthError: label 'This date cannot be greater than today.';
            begin
                if "Date of Birth" > Today then
                    Error(DateofBirthError);

                GeneralSetUp.Get;
                if "Date of Birth" > CalcDate(GeneralSetUp."Min. Member Age", Today) then
                    Error(MinimumAgeError, CalcDate(GeneralSetUp."Min. Member Age", Today));
                if "Tax Exempted" = true then begin
                    if (CalcDate(GeneralSetUp."Max. Member Age - Disabled", "Date of Birth")) < Today
                      then
                        Error('The member age of %1 is exceeded', GeneralSetUp."Max. Member Age - Disabled");
                end else begin
                    if (CalcDate(GeneralSetUp."Max. Member Age", "Date of Birth")) < Today
                    then
                        Error('The member age of %1 is exceeded', GeneralSetUp."Max. Member Age");
                end;
            end;
        }
        field(18; "E-Mail"; Text[50])
        {

            //TODO trigger OnValidate()
            // var
            //     MailManagement: Codeunit "Mail Management";
            // begin
            //     smtpMail.CheckValidEmailAddresses("E-Mail");
            // end;
        }
        field(19; "Station/Department"; Code[20])
        {
            TableRelation = Customer;
        }
        field(23; Nationality; Code[20])
        {
            TableRelation = "Country/Region";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if CountryRegion.Get(Nationality) then
                    "Mobile Phone No" := CountryRegion."County Phone Code";
            end;
        }
        field(24; "Payroll/Staff No./Farm No."; Code[20])
        {

            trigger OnValidate()
            begin
                if "Payroll/Staff No./Farm No." <> '' then begin

                    MemberApplication.Reset;
                    MemberApplication.SetFilter("Employer Code", "Employer Code");
                    MemberApplication.SetFilter("Payroll/Staff No./Farm No.", "Payroll/Staff No./Farm No.");
                    if MemberApplication.FindFirst then
                        if (MemberApplication.Status in [MemberApplication.Status::Open, MemberApplication.Status::Pending, MemberApplication.Status::Approved]) then
                            Error(MemberExistError, MemberApplication."No.", MemberApplication.Name);


                    Cust.Reset;
                    Cust.SetRange(Cust."Employer Code", "Employer Code");
                    Cust.SetRange(Cust."Payroll/Staff No./Farm No.", "Payroll/Staff No./Farm No.");
                    if Cust.FindFirst then
                        Error(MemberExistError, Cust."No.", Cust.Name);
                end;
            end;
        }
        field(25; "ID No."; Code[20])
        {

            trigger OnValidate()
            var
                Exists: Boolean;
            begin
                "ID No." := DelChr("ID No.", '=', 'A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|+|-|_');

                FieldLength("ID No.", 10);

                if "ID No." <> '' then begin
                    Exists := false;
                    MemberApplication.Reset;
                    MemberApplication.SetRange(MemberApplication."ID No.", "ID No.");
                    MemberApplication.SetFilter(MemberApplication.Status, '%1', MemberApplication.Status::Open);
                    if MemberApplication.Find('-') then begin
                        repeat
                            if (MemberApplication.Status in [MemberApplication.Status::Open, MemberApplication.Status::Pending,
                                                             MemberApplication.Status::Approved]) then
                                Message(MemberExistError, MemberApplication."No.", MemberApplication.Name);
                        until MemberApplication.Next = 0;
                        Exists := true;
                    end;

                    Cust.Reset;
                    Cust.SetRange(Cust."ID No.", "ID No.");
                    Cust.SetFilter(Cust.Status, '<>%1', Cust.Status::Closed);
                    if Cust.FindFirst then begin
                        Message(MemberExistError, Cust."No.", Cust.Name);
                        Exists := true;
                        if Cust.Status <> Cust.Status::Closed then
                            Message(MemberExistError, Cust."No.", Cust.Name) else begin
                            SavingsAccounts.Reset;
                            SavingsAccounts.SetRange("Member No.", Cust."No.");
                            SavingsAccounts.SetRange(SavingsAccounts."Product Category", SavingsAccounts."product category"::"Share Capital");
                            if SavingsAccounts.Find('-') then begin
                                Exists := true;
                                SavingsAccounts.CalcFields("Balance (LCY)");
                                if SavingsAccounts."Balance (LCY)" > 0 then
                                    Message('The Member No.: %1 has Share Capital at account %2 of %3', Cust."No.", SavingsAccounts."No.", SavingsAccounts."Balance (LCY)");
                            end;
                        end;

                    end;

                end;
                //TODO if Exists then begin
                if not Confirm('This ID Number already exists, do you wish to proceed?') then
                    "ID No." := ''
            end;
            //end;
        }
        field(26; "Mobile Phone No"; Code[13])
        {

            trigger OnValidate()
            begin
                "Mobile Phone No" := DelChr("Mobile Phone No", '=', 'A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|-|_');
                /*
                IF "Mobile Phone No" <>'' THEN BEGIN
                
                MemberApplication.RESET;
                MemberApplication.SETRANGE(MemberApplication."Mobile Phone No","Mobile Phone No");
                MemberApplication.SETFILTER(MemberApplication.Status,'%1',MemberApplication.Status::Open);
                IF MemberApplication.FIND('-') THEN BEGIN
                 REPEAT
                  IF (MemberApplication.Status IN [MemberApplication.Status::Open,MemberApplication.Status::Pending,
                                                   MemberApplication.Status::Approved]) THEN
                   ERROR(MemberExistError,MemberApplication."No.",MemberApplication.Name);
                   UNTIL MemberApplication.NEXT=0;
                END;
                
                Cust.RESET;
                Cust.SETRANGE(Cust."Mobile Phone No","Mobile Phone No");
                Cust.SETFILTER(Cust.Status,'<>%1',Cust.Status::Closed);
                IF Cust.FINDFIRST THEN
                 ERROR(MemberExistError,Cust."No.",Cust.Name);
                END;
                */

            end;
        }
        field(27; "Marital Status"; Option)
        {
            OptionCaption = ' ,Single,Married,Divorced,Widower,Widow';
            OptionMembers = " ",Single,Married,Devorced,Widower,Widow;
        }
        field(28; "Passport No."; Code[10])
        {

            trigger OnValidate()
            begin
                if "Passport No." <> '' then begin

                    MemberApplication.Reset;
                    MemberApplication.SetRange(MemberApplication."Passport No.", "Passport No.");
                    MemberApplication.SetFilter(MemberApplication.Status, '%1', MemberApplication.Status::Open);
                    if MemberApplication.Find('-') then begin
                        repeat
                            if (MemberApplication.Status in [MemberApplication.Status::Open, MemberApplication.Status::Pending,
                                                             MemberApplication.Status::Approved]) then
                                Error(MemberExistError, MemberApplication."No.", MemberApplication.Name);
                        until MemberApplication.Next = 0;
                    end;

                    Cust.Reset;
                    Cust.SetRange(Cust."Passport No.", "Passport No.");
                    Cust.SetFilter(Cust.Status, '<>%1', Cust.Status::Closed);
                    if Cust.FindFirst then
                        Error(MemberExistError, Cust."No.", Cust.Name);
                end;
            end;
        }
        field(29; Gender; Option)
        {
            OptionCaption = '  ,Male,Female';
            OptionMembers = "  ",Male,Female;
        }
        field(30; "First Name"; Text[50])
        {

            trigger OnValidate()
            begin
                "First Name" := DelChr("First Name", '=', '0|1|2|3|4|5|6|7|8|9');
                Name := DelChr("First Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Second Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Last Name", '=', '0|1|2|3|4|5|6|7|8|9');
            end;
        }
        field(33; "No. Series"; Code[10])
        {
        }
        field(34; Occupation; Text[30])
        {
        }
        field(35; Designation; Text[30])
        {
        }
        field(36; "Terms of Employment"; Option)
        {
            OptionMembers = " ",Permanent,Contract,Casual;
        }
        field(37; "Post Code"; Code[20])
        {
            Caption = 'Post Code';
            TableRelation = if (Nationality = const('')) "Post Code"
            else if (Nationality = filter(<> '')) "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = true;

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City, "Post Code", City, Nationality, (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(38; City; Text[30])
        {
            Caption = 'City';
            //This property is currently not supported
            //TestTableRelation = false;
            //The property 'ValidateTableRelation' can only be set if the property 'TableRelation' is set
            //ValidateTableRelation = false;

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City, "Post Code", city, Nationality, (CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(39; "Responsibility Center"; Code[20])
        {
            Description = 'LookUp to Responsibility Center BR';
            TableRelation = "Responsibility CenterBR";
        }
        field(40; "County Name"; Text[50])
        {
        }
        field(41; County; Code[30])
        {
            Caption = 'County';
            Description = 'LookUp to Member Segment Table where Type = County';
            TableRelation = "Segment/County/Dividend/Signat".Code where(Type = const(County));
        }
        field(42; "Bank Code"; Code[20])
        {
            Description = 'LookUp to Banks Table';
            TableRelation = "Bank Code Structure";
        }
        field(43; "Branch Code"; Code[20])
        {
            Description = 'LookUp to Banks Table';
            TableRelation = "Bank Code Structure"."Branch Code" where("Bank Code" = field("Bank Code"));
        }
        field(44; "Recruited By"; Code[10])
        {
            Caption = 'Salesperson Code';
            TableRelation = if ("Recruited by Type" = filter(Marketer)) "HR Employees"."No."
            else if ("Recruited by Type" = filter(Staff)) Members where("Account Category" = filter("Staff Members"))
            else if ("Recruited by Type" = filter("Board Member")) Members where("Account Category" = filter("Board Members"))
            else if ("Recruited by Type" = filter(Member)) Members where("Account Category" = filter(Member))
            else
            "Salesperson/Purchaser" where(Type = field("Recruited by Type"));

            trigger OnValidate()
            begin
                if "Recruited by Type" = "recruited by type"::Others then begin
                    SalespersonPurchaser.Reset;
                    SalespersonPurchaser.SetRange(Code, "Recruited By");
                    if SalespersonPurchaser.Find('-') then begin
                        "Recruited By Name" := SalespersonPurchaser.Name;
                    end;
                end else
                    if "Recruited by Type" = "recruited by type"::"Board Member" then begin
                        Members.Reset;
                        Members.SetRange("No.", "Recruited By");
                        if Members.Find('-') then begin
                            "Recruited By Name" := Members.Name;
                        end;
                    end else
                        if "Recruited by Type" = "recruited by type"::Staff then begin
                            Members.Reset;
                            Members.SetRange("No.", "Recruited By");
                            if Members.Find('-') then begin
                                "Recruited By Name" := Members.Name;
                            end;
                        end else
                            if "Recruited by Type" = "recruited by type"::Member then begin
                                Members.Reset;
                                Members.SetRange("No.", "Recruited By");
                                if Members.Find('-') then begin
                                    "Recruited By Name" := Members.Name;
                                end;
                            end else begin
                                HREmployees.Reset;
                                HREmployees.SetRange("No.", "Recruited By");
                                if HREmployees.Find('-') then begin
                                    "Recruited By Name" := HREmployees."First Name" + ' ' + HREmployees."Last Name";
                                end;
                            end;
            end;
        }
        field(46; "Member Segment"; Code[20])
        {
            Description = 'LookUp to Member Segment Table where Type = Segment';
            TableRelation = "Segment/County/Dividend/Signat".Code where(Type = const(Segment));
        }
        field(47; "Type of Business"; Option)
        {
            OptionCaption = ' ,Sole Proprietor,Partnership,Limited Liability Company,Informal Body,Registered Group,Other(Specify)';
            OptionMembers = " ","Sole Proprietor",Partnership,"Limited Liability Company","Informal Body","Registered Group","Other(Specify)";
        }
        field(48; "Other Business Type"; Text[15])
        {
        }
        field(49; "Ownership Type"; Option)
        {
            OptionCaption = ' ,Personal Account,Joint Account,Group/Business,FOSA Shares';
            OptionMembers = " ","Personal Account","Joint Account","Group/Business","FOSA Shares";
        }
        field(50; "Other Account Type"; Text[15])
        {
        }
        field(51; "Nature of Business"; Text[30])
        {
        }
        field(52; "Bank Account No."; Code[20])
        {

            trigger OnValidate()
            begin
                if StrLen("Bank Account No.") > 14 then
                    Error(BankAccountErr);
            end;
        }
        field(53; "Company Registration No."; Code[20])
        {

            trigger OnValidate()
            begin
                if "Company Registration No." <> '' then begin
                    Cust.Reset;
                    Cust.SetRange(Cust."Company Registration No.", "Company Registration No.");
                    if Cust.FindFirst then
                        Error(MemberExistError, Cust."No.", Cust.Name);
                end;
            end;
        }
        field(54; "Date of Business Reg."; Date)
        {

            trigger OnValidate()
            begin
                if "Date of Business Reg." > Today then
                    Error(DateofBirthError);
            end;
        }
        field(55; "Business/Group Location"; Text[50])
        {
        }
        field(56; "P.I.N Number"; Code[20])
        {

            trigger OnValidate()
            begin
                FieldLength("ID No.", 15);

                if "P.I.N Number" <> '' then begin
                    Cust.Reset;
                    Cust.SetRange(Cust."P.I.N Number", "P.I.N Number");
                    if Cust.FindFirst then
                        Error(MemberExistError, Cust."No.", Cust.Name);
                end;
            end;
        }
        field(57; "Plot/Bldg/Street/Road"; Text[50])
        {
        }
        field(58; "Group Type"; Option)
        {
            OptionCaption = ' ,Welfare,Microfinance';
            OptionMembers = " ",Welfare,Microfinance;
        }
        field(59; "Single Party/Multiple/Business"; Option)
        {
            OptionCaption = 'Single,Multiple,Business';
            OptionMembers = Single,Multiple,Business;
        }
        field(60; "Birth Certificate No."; Code[15])
        {
        }
        field(61; "Group Account No."; Code[20])
        {
            Description = 'LookUp to Member where Group Account = Yes';
            TableRelation = Members where("Group Account" = filter(true));
        }
        field(62; "Created By"; Code[50])
        {
        }
        field(63; Source; Option)
        {
            Description = 'Used to identify origin of Member Application [CRM, Navision, Web,Agency]';
            OptionCaption = ' ,Navision,CRM,Web,Agency';
            OptionMembers = " ",Navision,CRM,Web,Agency;
        }
        field(64; Picture; Blob)
        {
            Caption = 'Picture';
            Description = 'Used to capture applicant Photos and should be deleted on account creation.';
            SubType = Bitmap;
        }
        field(65; Signature; Blob)
        {
            Caption = 'Signature';
            Description = 'Used to capture applicant Signature and should be deleted on account creation.';
            SubType = Bitmap;
        }
        field(66; "Transaction Mobile No"; Code[13])
        {
            CharAllowed = '0123456789';

            trigger OnValidate()
            begin
                if StrLen("Transaction Mobile No") > 13 then begin
                    "Transaction Mobile No" := '';
                    Modify;
                end;
            end;
        }
        field(67; "Group Account"; Boolean)
        {
        }
        field(68; "Recruited by Type"; Option)
        {
            OptionCaption = 'Marketer,Others,Staff,Board Member,Member';
            OptionMembers = Marketer,Others,Staff,"Board Member",Member;
        }
        field(69; "Employer Name"; Text[50])
        {
        }
        field(70; "Member Category"; Code[10])
        {
            TableRelation = "Member Category"."No." where("Premier Club Min.Deposits" = filter(0));

            trigger OnValidate()
            begin
                MemberCategory.Reset;
                MemberCategory.SetRange("No.", "Member Category");
                if MemberCategory.Find('-') then begin
                    AutoOpenSavingAccs.Reset;
                    AutoOpenSavingAccs.SetRange("No.", "No.");
                    if AutoOpenSavingAccs.Find('-') then begin
                        repeat
                            if AutoOpenSavingAccs."Product Category" = AutoOpenSavingAccs."product category"::"Deposit Contribution" then
                                AutoOpenSavingAccs."Pledge Amount" := MemberCategory."Default Share Deposit"
                            else if AutoOpenSavingAccs."Product Category" = AutoOpenSavingAccs."product category"::"Share Capital" then
                                AutoOpenSavingAccs."Pledge Amount" := MemberCategory."Default Share Capital"
                            else if AutoOpenSavingAccs."Product Category" = AutoOpenSavingAccs."product category"::"Registration Fee" then
                                AutoOpenSavingAccs."Pledge Amount" := MemberCategory."Registration Fee";
                            AutoOpenSavingAccs.Modify;
                        until AutoOpenSavingAccs.Next = 0;
                    end;
                end;
            end;
        }
        field(71; "Relationship Manager"; Code[10])
        {
            TableRelation = "HR Employees" where(Status = filter(Active));
        }
        field(72; "Sketch Map"; Blob)
        {
            Caption = 'Picture';
            Description = 'Used to capture applicant Photos and should be deleted on account creation.';
            SubType = Bitmap;
        }
        field(50005; "Statement E-Mail Freq."; DateFormula)
        {
        }
        //count members
        field(50009; "Number Of Mmembers"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Joint Member Application" where("Account No" = field("No.")));
        }
        field(39004242; Classification; Option)
        {
            OptionCaption = ' ,Good Standing,Bad Standing';
            OptionMembers = " ","Good Standing","Bad Standing";
        }
        field(39004243; "Electrol Zone"; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = const("Electral Zone"));

            trigger OnValidate()
            begin
                ElectrolZonesAreaSvrCenter.Reset;
                ElectrolZonesAreaSvrCenter.SetRange(ElectrolZonesAreaSvrCenter.Code, "Electrol Zone");
                if ElectrolZonesAreaSvrCenter.Find('-') then begin
                    "Electrol Zone Descr." := ElectrolZonesAreaSvrCenter.Description;
                end;
            end;
        }
        field(39004244; "Area Service Center"; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = const("Area Service Centers"));
        }
        field(39004245; Type; Option)
        {
            OptionCaption = ' ,From Other Sacco';
            OptionMembers = " ","From Other Sacco";
        }
        field(39004246; "Dividend Payment Method"; Code[20])
        {
            TableRelation = "Segment/County/Dividend/Signat".Code where(Type = const("Dividend Payment Type"));
        }
        field(39004247; "Old Member No."; Code[20])
        {
        }
        field(39004248; "Associated Member No."; Code[20])
        {
        }
        field(39004249; "Virtual Member"; Boolean)
        {
        }
        field(39004250; "Tax Exempted"; Boolean)
        {
            Caption = 'Disabled';
        }
        field(39004251; "CRM Application No."; Code[50])
        {
            Description = '//Look up 39004410';
            TableRelation = "CRM Application"."No." where("Application Type" = const(Membership),
                                                           "Approval Status" = filter(Deffered | Open),
                                                           Created = const(false),
                                                           Case360_Docs = const(1));

            trigger OnValidate()
            begin
                if CRMApplication.Get("CRM Application No.") then begin
                    //"Home Address":=CRMApplication."Home Address";
                    //"Phone No.":=CRMApplication."Phone No.";
                    "Global Dimension 1 Code" := CRMApplication."Global Dimension 1 Code";
                    "Global Dimension 2 Code" := CRMApplication."Global Dimension 2 Code";
                    //"Currency Code":=CRMApplication."Currency Code";
                    "Second Name" := CRMApplication."Second Name";
                    "Last Name" := CRMApplication."Last Name";
                    "Customer Type" := CRMApplication."Customer Type";
                    //"Application Date":=CRMApplication."Application Date";
                    //"Status":=CRMApplication."Status";
                    "Employer Code" := CRMApplication."Employer Code";
                    "Date of Birth" := CRMApplication."Date of Birth";
                    "E-Mail" := CRMApplication."E-Mail";
                    "Station/Department" := CRMApplication."Station/Department";
                    Nationality := CRMApplication.Nationality;
                    "Payroll/Staff No./Farm No." := CRMApplication."Payroll No.";
                    "ID No." := CRMApplication."ID No.";
                    //"Mobile Phone No":=CRMApplication."Mobile Phone No";
                    //"Marital Status":=CRMApplication."Marital Status";
                    //"Passport No.":=CRMApplication."Passport No.";
                    Gender := CRMApplication.Gender;
                    "First Name" := CRMApplication."First Name";
                    Occupation := CRMApplication.Occupation;
                    Designation := CRMApplication.Designation;
                    "Terms of Employment" := CRMApplication."Terms of Employment";
                    "Post Code" := CRMApplication."Post Code";
                    City := CRMApplication.City;
                    //"Responsibility Center":=CRMApplication."Responsibility Cente"";
                    County := CRMApplication.County;
                    "Bank Code" := CRMApplication."Bank Code";
                    "Branch Code" := CRMApplication."Branch Code";
                    "Recruited By" := CRMApplication."Recruited By";
                    "Member Segment" := CRMApplication."Member Segment";
                    "Type of Business" := CRMApplication."Type of Business";
                    "Other Business Type" := CRMApplication."Other Business Type";
                    "Ownership Type" := CRMApplication."Ownership Type";
                    "Other Account Type" := CRMApplication."Other Account Type";
                    "Nature of Business" := CRMApplication."Nature of Business";
                    "Bank Account No." := CRMApplication."Bank Account No.";
                    "Company Registration No." := CRMApplication."Company Registration No.";
                    "Date of Business Reg." := CRMApplication."Date of Business Reg.";
                    "Business/Group Location" := CRMApplication."Business/Group Location";
                    "P.I.N Number" := CRMApplication."P.I.N Number";
                    "Plot/Bldg/Street/Road" := CRMApplication."Plot/Bldg/Street/Road";
                    "Group Type" := CRMApplication."Group Type";
                    "Single Party/Multiple/Business" := CRMApplication."Single Party/Multiple/Business";
                    "Birth Certificate No." := CRMApplication."Birth Certificate No.";
                    "Group Account No." := CRMApplication."Group Account No.";
                    //"Created By":=CRMApplication."Created By";
                    Source := CRMApplication.Source;
                    //"Picture":=CRMApplication."Picture";
                    //"Signature":=CRMApplication."Signature";
                    //"Transaction Mobile No":=CRMApplication."Transaction Mobile No";
                    //"Group Account":=CRMApplication."Group Account";
                    //"Recruited by Type":=CRMApplication."Recruited by Type";
                    "Employer Name" := CRMApplication."Employer Name";
                    //"Member Category":=CRMApplication."Member Category";
                    //"Relationship Manager":=CRMApplication."Relationship Manager";
                    //"Statement E-Mail Freq.":=CRMApplication."Statement E-Mail Freq.";
                    //"Classification":=CRMApplication."Classification";
                    "Electrol Zone" := CRMApplication."Electrol Zone";
                    "Area Service Center" := CRMApplication."Area Service Center";
                    Type := CRMApplication.Type;
                    "Dividend Payment Method" := CRMApplication."Dividend Payment Method";
                    "Old Member No." := CRMApplication."Old Member No.";
                    //"Associated Member No.":=CRMApplication."Associated Member No.";
                    //"Virtual Member":=CRMApplication."Virtual Member";
                    //"Tax Exempted":=CRMApplication."Tax Exempted";
                    //"CRM Application No.":=CRMApplication."CRM Application No.";
                end;
            end;
        }
        field(39004252; "Recruited By Name"; Text[100])
        {
            Editable = false;
        }
        field(39004254; Salutation; Code[50])
        {
            Description = '39004358';
            TableRelation = "Salutation Tittles".Code where(Type = const(Tittle));
        }
        field(39004255; "Electrol Zone Descr."; Text[100])
        {
            Editable = false;
        }
        field(39004257; "Nearest Land Mark"; Text[100])
        {
        }
        field(39004258; "Buying Centre"; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = filter("Buying Centre"));

            trigger OnValidate()
            begin
                BuyingCentre.Reset;
                BuyingCentre.SetRange(Code, "Buying Centre");
                if BuyingCentre.Find('-') then begin
                    "Buying Centre Name" := Format(BuyingCentre.Description, 50);
                end;
            end;
        }
        field(39004259; "Buying Centre Name"; Text[50])
        {
            Editable = false;
        }
        field(39004260; "Account Category"; Option)
        {
            OptionCaption = 'Member,Staff Members,Board Members,Delegates';
            OptionMembers = Member,"Staff Members","Board Members",Delegates;
        }
        field(39004261; "Read/Write"; Option)
        {
            OptionCaption = ' ,No,Yes';
            OptionMembers = " ",No,Yes;
        }
        field(39004262; "Appointment Date"; Date)
        {
        }
        field(39004263; Factory; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = filter(Factory));

            trigger OnValidate()
            begin
                BuyingCentre.Reset;
                BuyingCentre.SetRange(Code, Factory);
                if BuyingCentre.Find('-') then begin
                    Factory := Format(BuyingCentre.Description, 50);
                end;
            end;
        }
        field(39004264; "Factory Name"; Text[50])
        {
            Editable = false;
        }
        field(39004265; "Administrative Location"; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = const(Location));

            trigger OnValidate()
            begin
                ElectrolZonesAreaSvrCenter.Reset;
                ElectrolZonesAreaSvrCenter.SetRange(ElectrolZonesAreaSvrCenter.Code, "Electrol Zone");
                if ElectrolZonesAreaSvrCenter.Find('-') then begin
                    "Electrol Zone Descr." := ElectrolZonesAreaSvrCenter.Description;
                end;
            end;
        }
        field(39004266; "Administrative Sub-Location"; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = const("Sub-Location"));

            trigger OnValidate()
            begin
                ElectrolZonesAreaSvrCenter.Reset;
                ElectrolZonesAreaSvrCenter.SetRange(ElectrolZonesAreaSvrCenter.Code, "Electrol Zone");
                if ElectrolZonesAreaSvrCenter.Find('-') then begin
                    "Electrol Zone Descr." := ElectrolZonesAreaSvrCenter.Description;
                end;
            end;
        }
        field(39004267; "Administrative Village"; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = const(Village));

            trigger OnValidate()
            begin
                ElectrolZonesAreaSvrCenter.Reset;
                ElectrolZonesAreaSvrCenter.SetRange(ElectrolZonesAreaSvrCenter.Code, "Electrol Zone");
                if ElectrolZonesAreaSvrCenter.Find('-') then begin
                    "Electrol Zone Descr." := ElectrolZonesAreaSvrCenter.Description;
                end;
            end;
        }
        field(39004268; Unit; Text[50])
        {
        }
        field(39004269; Acreage; Text[50])
        {
        }
        field(39004270; "Business Name"; Text[100])
        {
        }
        field(39004271; "Business Licence No."; Code[20])
        {
        }
        field(39004272; "Business Address"; Text[100])
        {
        }
        field(39004273; "Business PIN No."; Code[10])
        {
        }
        field(39004274; "Business Email Address"; Text[30])
        {
        }
        field(39004275; "Business Phone No."; Code[10])
        {
        }
        field(39004276; FingerOne; Blob)
        {
            SubType = Bitmap;
        }
        field(39004277; FingerTwo; Blob)
        {
            SubType = Bitmap;
        }
        field(39004278; FingerThree; Blob)
        {
            SubType = Bitmap;
        }
        field(39004279; FingerFour; Blob)
        {
            SubType = Bitmap;
        }
        field(39004280; IDCard; Blob)
        {
            SubType = Bitmap;
        }
        field(39004281; "IDCard Back"; Blob)
        {
            SubType = Bitmap;
        }
        field(39004282; "Agent Code"; Code[20])
        {
        }
        field(39004283; "Agent Doc No"; Code[20])
        {
        }
        field(39004284; "Signature Authority/Mandate"; Option)
        {
            OptionCaption = ',Singly,Either to sign,All to Sign,Others(Specify)';
            OptionMembers = ,Singly,"Either to sign","All to Sign","Others(Specify)";
        }
        field(39004285; "IPRS Status"; Option)
        {
            Editable = false;
            OptionCaption = 'Pending,Approved';
            OptionMembers = Pending,Approved;
        }
        field(39004286; "Processed Status"; Option)
        {
            OptionCaption = 'Pending Process,Processed';
            OptionMembers = "Pending Process",Processed;
        }
        field(39004287; "Employer Type"; Option)
        {
            OptionCaption = 'Permanent,Contract,Casual,Self-employed';
            OptionMembers = Permanent,Contract,Casual,"Self-employed";
        }
        field(39004288; "Self-employed Nature"; Text[200])
        {
        }
        field(39004289; "Type of Farming"; Text[100])
        {
        }
        field(39004290; "Account Amount"; Option)
        {
            OptionCaption = '0 - 500000,500001 - 1000000,Above 100000';
            OptionMembers = "0 - 500000","500001 - 1000000","Above 100000";
        }
        field(39004291; "Business Location"; Text[50])
        {
        }
        field(39004292; "No of members"; Integer)
        {
        }
        field(50006; Checkoff; Boolean)
        {
            // trigger OnValidate()
            // begin
            //     if Checkoff <> false then begin
            //         testfield("Employer Code")
            //     end;
            // end;
        }

    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "CRM Application No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Error('You are not allowed to Delete ledger entries!!');
    end;

    trigger OnInsert()
    var
        UserSetup: Record "User Setup";
    begin
        if "No." = '' then begin
            SeriesSetup.Get;
            SeriesSetup.TestField(SeriesSetup."Member Application Nos.");
            NoSeriesMgt.InitSeries(SeriesSetup."Member Application Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        if UserSet.Get(UserId) then begin
            "Responsibility Center" := UserSet."Shortcut Dimension 3 Code";
        end;

        ProductFactory.SetFilter(ProductFactory.Status, '%1', ProductFactory.Status::Active);
        ProductFactory.SetFilter(ProductFactory."Auto Open Account", '%1', true);
        ProductFactory.SetFilter(ProductFactory."Product Category", '<>%1 & <>%2 & <>%3', ProductFactory."product category"::"Fixed Deposit",
                                 ProductFactory."product category"::"Junior Savings", ProductFactory."product category"::"Micro Credit Deposits");
        if ProductFactory.Find('-') then begin
            repeat
                AutoOpenSavingAccs.Init;
                AutoOpenSavingAccs."No." := "No.";
                AutoOpenSavingAccs.Validate(AutoOpenSavingAccs."Product Type", ProductFactory."Product ID");
                AutoOpenSavingAccs.Insert;
            until ProductFactory.Next = 0;
        end;



        "Application Date" := Today;
        "Current Address" := Addr;
        "Created By" := UserId;

        if UserSetup.Get(UserId) then begin
            UserSetup.TestField(UserSetup."Global Dimension 1 Code");
            UserSetup.TestField(UserSetup."Global Dimension 2 Code");
            "Global Dimension 1 Code" := UserSetup."Global Dimension 1 Code";
            "Global Dimension 2 Code" := UserSetup."Global Dimension 2 Code";
            "Responsibility Center" := UserSetup."Responsibility Centre";
        end;
    end;

    var
        SeriesSetup: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        UserSet: Record "User Setup";
        Cust: Record Members;
        StrTel: Text[30];
        PostCode: Record "Post Code";
        ProductFactory: Record "Product Factory";
        AutoOpenSavingAccs: Record "Savings Account Registration";
        Text018: label 'This applicant is below the mininmum membership age of %1. Is the applicant applying for a junior account';
        GeneralSetUp: Record "General Set-Up";
        DateofBirthError: label 'Date cannot be greater than today.';
        MinimumAgeError: label 'Date of birth must be less than %1';
        MemberExistError: label 'Already exists with member %1 Name: %2';
        CountryRegion: Record "Country/Region";
        smtpMail: Codeunit "Email Message";
        Customer: Record Customer;
        MemberApplication: Record "Member Application";
        Addr: label 'P.O. BOX - ';
        BankAccountErr: label 'Bank Account No cannot be more then 14 characters.';
        MemberCategory: Record "Member Category";
        ApplicationDocuments: Record "Application Documents";
        CRMApplication: Record "CRM Application";
        SalespersonPurchaser: Record "Salesperson/Purchaser";
        ElectrolZonesAreaSvrCenter: Record "Electrol Zones/Area Svr Center";
        SavingsAccounts: Record "Savings Accounts";
        HREmployees: Record "HR Employees";
        BuyingCentre: Record "Electrol Zones/Area Svr Center";
        Members: Record Members;


    procedure FieldLength(VarVariant: Text; FldLength: Integer): Text
    var
        FieldLengthError: label 'Field cannot be more than %1 Characters.';
    begin
        if StrLen(VarVariant) > FldLength then
            Error(FieldLengthError, FldLength);
    end;
}
