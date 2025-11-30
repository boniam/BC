#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Table 51532260 "Reactivate/Deactivate Header"
{
    DrillDownPageID = "+ Member Change List";
    LookupPageID = "Member Change List";

    fields
    {
        field(1; "No."; Code[10])
        {
            Editable = false;

            trigger OnValidate()
            begin
                if "No." <> xRec."No." then begin
                    SeriesSetup.Get();
                    NoSeriesMgt.TestManual(SeriesSetup."Member Reactivation Nos.");
                    "No. Series" := '';
                end;
                "Reactivated by Name" := UserId;
            end;
        }
        field(2; "Application Date"; Date)
        {
            Editable = false;

            trigger OnValidate()
            begin
                if "Application Date" > Today then
                    Error(DateofBirthError);
            end;
        }
        field(3; "Application Time"; Time)
        {
            Editable = false;
        }
        field(4; Comment; Boolean)
        {
            //TODO CalcFormula = exist("Comment Line" where("Table Name" = const(Member),
            //                                           "No." = field("No.")));
            Caption = 'Comment';
            Description = 'LookUp to Comment Line';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "No. Series"; Code[20])
        {
            Editable = false;
        }
        field(6; "Account Type"; Option)
        {
            OptionCaption = ' ,Member,Savings';
            OptionMembers = " ",Member,Savings;
        }
        field(7; "Account No."; Code[20])
        {
            TableRelation = if ("Account Type" = const(Member)) Members
            else if ("Account Type" = const(Savings)) "Savings Accounts";

            trigger OnValidate()
            var
                BankAccount: Record "Bank Account";
                GenJournalLine: Record "Gen. Journal Line";
                Temp: Record "Banking User Template";
                Jtemplate: Code[20];
                JBatch: Code[20];
                LineNo: Integer;
                TCharges: Decimal;
                TransactionCharges: Record "Transaction Charges";
                ChargeAmount: Decimal;
                TariffDetails: Record "Tiered Charges Lines";
                STCharges: Decimal;
                STransactionCharges: Record "Transaction Charges";
                SChargeAmount: Decimal;
                STariffDetails: Record "Tiered Charges Lines";
                Gensetup: Record "General Set-Up";
            begin
                ClearFields;

                /*CASE "Account Type" OF
                 "Account Type"::Member :
                   BEGIN
                   */
                if "Account Type" = "account type"::Member then begin
                    if CustMembr.Get("Account No.") then
                        Validate("Member No.", CustMembr."No.");
                    Validate("Single Party/Multiple/Business", CustMembr."Single Party/Multiple");
                    Validate("First Name", CustMembr."First Name");
                    Validate("Second Name", CustMembr."Second Name");
                    Validate("Last Name", CustMembr."Last Name");
                    Validate(Name, CustMembr.Name);
                    Validate("P.I.N Number", CustMembr."P.I.N Number");
                    Validate("Account Status", CustMembr.Status);
                    //VALIDATE(Blocked, CustMembr.Blocked);
                    Blocked := CustMembr.Blocked;
                    Validate("Member Segment", CustMembr."Member Segment");
                    Validate("Member Category", CustMembr."Member Category");
                    // VALIDATE("Relationship Manager", CustMembr."Relationship Manager");
                    Validate("Mobile Phone No", CustMembr."Mobile Phone No");
                    Validate("E-Mail", CustMembr."E-Mail");
                    Validate("Payroll/Staff No./Farm No.", CustMembr."Payroll/Staff No./Farm No.");
                    Validate("ID No.", CustMembr."ID No.");
                    Validate("Passport No.", CustMembr."Passport No.");
                    Validate("Date of Birth", CustMembr."Date of Birth");
                    Validate("Marital Status", CustMembr."Marital Status");
                    Validate(Gender, CustMembr.Gender);
                    Validate("Tax Exempted", CustMembr."Tax Exempted");

                    Validate("Group Account No.", CustMembr."Group Account No.");
                    Validate("Group Type", CustMembr."Group Type");
                    Validate("Nature of Business", CustMembr."Nature of Business");
                    Validate("Company Registration No.", CustMembr."Company Registration No.");
                    Validate("Date of Business Reg.", CustMembr."Date of Business Reg.");
                    Validate("Business/Group Location", CustMembr."Business/Group Location");
                    Validate("Plot/Bldg/Street/Road", CustMembr."Plot/Bldg/Street/Road");
                    Validate("Type of Business", CustMembr."Type of Business");
                    Validate("Ownership Type", CustMembr."Ownership Type");
                    Validate("Other Business Type", CustMembr."Other Business Type");

                    Validate("Post Code", CustMembr."Post Code");
                    Validate(City, CustMembr.City);
                    Validate(Nationality, CustMembr.Nationality);
                    //VALIDATE(County, CustMembr.County);
                    Validate("Phone No.", CustMembr."Phone No.");
                    Validate("Mobile Phone No", CustMembr."Mobile Phone No");
                    Validate("E-Mail", CustMembr."E-Mail");
                    Validate("Current Address", CustMembr."Current Address");

                    //VALIDATE("Employer Code", CustMembr."Employer Code");
                    Validate("Global Dimension 1 Code", CustMembr."Global Dimension 1 Code");
                    Validate("Global Dimension 2 Code", CustMembr."Global Dimension 2 Code");
                    Validate("Recruited by Type", CustMembr."Recruited by Type");
                    //VALIDATE("Recruited By", CustMembr."Recruited By");
                    Validate("Electrol Zone", CustMembr."Electrol Zone");
                    Validate("Area Service Center", CustMembr."Area Service Center");

                    Validate("Bank Code", CustMembr."Bank Code");
                    Validate("Branch Code", CustMembr."Branch Code");
                    Validate("Bank Account No.", CustMembr."Bank Account No.");
                    Validate("Terms of Employment", CustMembr."Terms of Employment");
                    Validate(Factory, CustMembr.Factory);
                    Validate("Factory Name", CustMembr."Factory Name");
                    Validate("Administrative Location", CustMembr."Administrative Location");
                    Validate("Administrative Sub-Location", CustMembr."Administrative Sub-Location");
                    Validate("Administrative Village", CustMembr."Administrative Village");
                    Validate("Electrol Zone Descr.", CustMembr."Electrol Zone Descr.");
                    Validate(Acreage, CustMembr.Acreage);
                    Validate(Unit, CustMembr.Unit);
                    /* END;*/
                    //Get picture
                    ImageData.Reset;
                    ImageData.SetRange(ImageData."Member No", "Account No.");
                    if ImageData.Find('-') then begin
                        ImageData.CalcFields(Picture, Signature);
                        Picture := ImageData.Picture;
                        Signature := ImageData.Signature;
                    end;


                    /*"Account Type"::Savings :
                     BEGIN*/
                end else if "Account Type" = "account type"::Savings then begin
                    if SAccounts.Get("Account No.") then begin

                        if not CustMembr.Get(SAccounts."Member No.") then begin
                            /*
                              VALIDATE("Member No.", SAccounts."Member No.");
                              VALIDATE("Single Party/Multiple/Business", SAccounts."Single Party/Multiple/Business");
                              VALIDATE(Name, SAccounts.Name);


                              VALIDATE("Account Status", SAccounts.Status);
                              */
                            Validate("Member No.", SAccounts."Member No.");
                            Validate("Single Party/Multiple/Business", SAccounts."Single Party/Multiple/Business");
                            Validate(Name, SAccounts.Name);


                            Validate("Account Status", SAccounts.Status);
                            Validate(Blocked, SAccounts.Blocked);

                            //VALIDATE("Relationship Manager", SAccounts."Relationship Manager");
                            Validate("Mobile Phone No", SAccounts."Mobile Phone No");
                            Validate("E-Mail", SAccounts."E-Mail");
                            Validate("Payroll/Staff No./Farm No.", SAccounts."Payroll/Staff No./Farm No.");
                            Validate("ID No.", SAccounts."ID No.");
                            Validate("Passport No.", SAccounts."Passport No.");
                            Validate("Date of Birth", SAccounts."Date of Birth");
                            Validate("Marital Status", SAccounts."Marital Status");
                            Validate(Gender, SAccounts.Gender);
                            Validate("Pledge Amount", SAccounts."Pledge Amount");  //# Check if advice info is populated

                            Validate("Signing Instructions", SAccounts."Signing Instructions");
                            Validate("FD Duration", SAccounts."FD Duration");
                            Validate("FD Maturity Date", SAccounts."FD Maturity Date");
                            Validate("Fixed Deposit Amount", SAccounts."Fixed Deposit Amount");
                            Validate("Fixed Deposit cert. no", SAccounts."Fixed Deposit cert. no");
                            Validate("Fixed Deposit Status", SAccounts."Fixed Deposit Status");
                            Validate("Fixed Deposit Type", SAccounts."Fixed Deposit Type");
                            Validate("Neg. Interest Rate", SAccounts."Neg. Interest Rate");
                            Validate("Savings Account No.", SAccounts."Savings Account No.");
                            //VALIDATE(Salutation,SAccounts.Salutation);

                            Validate("Enable Sweeping", SAccounts."Enable Sweeping");
                            Validate(Hide, SAccounts.Hide);
                            //      VALIDATE("Bank Account No.",SAccounts."External Account No");
                            //      VALIDATE("Branch Code",SAccounts."Bank Code");

                            Validate("Birth Certificate No.", SAccounts."Birth Certificate No.");
                            Validate("Parent Account No.", SAccounts."Parent Account No.");


                            Validate("Product Type", SAccounts."Product Type");
                            Validate("Product Name", SAccounts."Product Name");
                            Validate("Product Category", SAccounts."Product Category");

                            Validate("Group Account No.", SAccounts."Group Account No");
                            Validate("Company Registration No.", SAccounts."Company Registration No.");

                            Validate("Post Code", SAccounts."Post Code");
                            Validate(City, SAccounts.City);
                            //VALIDATE(County, SAccounts.County);
                            Validate("Phone No.", SAccounts."Phone No.");
                            Validate("Mobile Phone No", SAccounts."Mobile Phone No");
                            Validate("E-Mail", SAccounts."E-Mail");
                            Validate("Current Address", SAccounts."Current Address");

                            Validate("Employer Code", SAccounts."Employer Code");
                            Validate("Global Dimension 1 Code", SAccounts."Global Dimension 1 Code");
                            Validate("Global Dimension 2 Code", SAccounts."Global Dimension 2 Code");
                            Validate("Recruited by Type", SAccounts."Recruited by Type");
                            //VALIDATE("Recruited By", SAccounts."Recruited By");
                            //VALIDATE(Blocked, SAccounts.Blocked);
                            Blocked := SAccounts.Blocked;
                            // VALIDATE("Relationship Manager", SAccounts."Relationship Manager");
                            Validate("Mobile Phone No", SAccounts."Mobile Phone No");
                            Validate("E-Mail", SAccounts."E-Mail");
                            Validate("Payroll/Staff No./Farm No.", SAccounts."Payroll/Staff No./Farm No.");
                            Validate("ID No.", SAccounts."ID No.");
                            Validate("Passport No.", SAccounts."Passport No.");
                            Validate("Date of Birth", SAccounts."Date of Birth");
                            Validate("Marital Status", SAccounts."Marital Status");
                            Validate(Gender, SAccounts.Gender);
                            Validate("Pledge Amount", SAccounts."Pledge Amount");  //# Check if advice info is populated

                            Validate("Signing Instructions", SAccounts."Signing Instructions");
                            Validate("FD Duration", SAccounts."FD Duration");
                            Validate("FD Maturity Date", SAccounts."FD Maturity Date");
                            Validate("Fixed Deposit Amount", SAccounts."Fixed Deposit Amount");
                            Validate("Fixed Deposit cert. no", SAccounts."Fixed Deposit cert. no");
                            Validate("Fixed Deposit Status", SAccounts."Fixed Deposit Status");
                            Validate("Fixed Deposit Type", SAccounts."Fixed Deposit Type");
                            Validate("Neg. Interest Rate", SAccounts."Neg. Interest Rate");
                            Validate("Savings Account No.", SAccounts."Savings Account No.");

                            Validate("Enable Sweeping", SAccounts."Enable Sweeping");
                            Validate(Hide, SAccounts.Hide);
                            //      VALIDATE("Bank Account No.",SAccounts."External Account No");
                            //      VALIDATE("Branch Code",SAccounts."Bank Code");

                            Validate("Birth Certificate No.", SAccounts."Birth Certificate No.");
                            Validate("Parent Account No.", SAccounts."Parent Account No.");


                            Validate("Product Type", SAccounts."Product Type");
                            Validate("Product Name", SAccounts."Product Name");
                            Validate("Product Category", SAccounts."Product Category");

                            Validate("Group Account No.", SAccounts."Group Account No");
                            Validate("Company Registration No.", SAccounts."Company Registration No.");

                            Validate("Post Code", SAccounts."Post Code");
                            Validate(City, SAccounts.City);
                            //VALIDATE(County, SAccounts.County);
                            Validate("Phone No.", SAccounts."Phone No.");
                            Validate("Mobile Phone No", SAccounts."Mobile Phone No");
                            Validate("E-Mail", SAccounts."E-Mail");
                            Validate("Current Address", SAccounts."Current Address");

                            Validate("Employer Code", SAccounts."Employer Code");
                            Validate("Global Dimension 1 Code", SAccounts."Global Dimension 1 Code");
                            Validate("Global Dimension 2 Code", SAccounts."Global Dimension 2 Code");
                            Validate("Recruited by Type", SAccounts."Recruited by Type");
                            // VALIDATE("Recruited By", SAccounts."Recruited By");
                            Validate("Account Status", SAccounts.Status);

                            Validate(Occupation, SAccounts.Occupation);
                            Validate("Business Location", SAccounts."Business Location");
                            Validate("Business Postal Address", SAccounts."Business Postal Address");
                            Validate("Signing Instructions", SAccounts."Signing Instructions");
                            Validate("License No", SAccounts."License No");
                            Validate("Signature Authority/Mandate", SAccounts."Signature Authority/Mandate");



                        end else begin
                            Validate("Member No.", CustMembr."No.");
                            Validate("Single Party/Multiple/Business", CustMembr."Single Party/Multiple");
                            Validate("First Name", CustMembr."First Name");
                            Validate("Second Name", CustMembr."Second Name");
                            Validate("Last Name", CustMembr."Last Name");
                            Validate(Name, CustMembr.Name);
                            Validate("P.I.N Number", CustMembr."P.I.N Number");
                            //VALIDATE("Account Status", CustMembr.Status);
                            //VALIDATE(Blocked, CustMembr.Blocked);
                            Validate("Member Segment", CustMembr."Member Segment");
                            Validate("Member Category", CustMembr."Member Category");
                            // VALIDATE("Relationship Manager", CustMembr."Relationship Manager");
                            Validate("Mobile Phone No", CustMembr."Mobile Phone No");
                            Validate("E-Mail", CustMembr."E-Mail");
                            Validate("Payroll/Staff No./Farm No.", CustMembr."Payroll/Staff No./Farm No.");
                            Validate("ID No.", CustMembr."ID No.");
                            Validate("Passport No.", CustMembr."Passport No.");
                            Validate("Date of Birth", CustMembr."Date of Birth");
                            Validate("Marital Status", CustMembr."Marital Status");
                            Validate(Gender, CustMembr.Gender);
                            Validate("Tax Exempted", CustMembr."Tax Exempted");

                            Validate("Signing Instructions", SAccounts."Signing Instructions");
                            Validate("FD Duration", SAccounts."FD Duration");
                            Validate("FD Maturity Date", SAccounts."FD Maturity Date");
                            Validate("Fixed Deposit Amount", SAccounts."Fixed Deposit Amount");
                            Validate("Fixed Deposit cert. no", SAccounts."Fixed Deposit cert. no");
                            Validate("Fixed Deposit Status", SAccounts."Fixed Deposit Status");
                            Validate("Fixed Deposit Type", SAccounts."Fixed Deposit Type");
                            Validate("Neg. Interest Rate", SAccounts."Neg. Interest Rate");
                            Validate("Savings Account No.", SAccounts."Savings Account No.");

                            Validate("Birth Certificate No.", SAccounts."Birth Certificate No.");
                            Validate("Parent Account No.", SAccounts."Parent Account No.");


                            Validate("Product Type", SAccounts."Product Type");
                            Validate("Product Name", SAccounts."Product Name");
                            Validate("Product Category", SAccounts."Product Category");
                            Validate("Account Status", SAccounts.Status);
                            // VALIDATE(Blocked, SAccounts.Blocked);
                            Blocked := SAccounts.Blocked;
                            Validate("Group Account No.", CustMembr."Group Account No.");
                            Validate("Group Type", CustMembr."Group Type");
                            Validate("Nature of Business", CustMembr."Nature of Business");
                            Validate("Company Registration No.", CustMembr."Company Registration No.");
                            Validate("Date of Business Reg.", CustMembr."Date of Business Reg.");
                            Validate("Business/Group Location", CustMembr."Business/Group Location");
                            Validate("Plot/Bldg/Street/Road", CustMembr."Plot/Bldg/Street/Road");
                            Validate("Type of Business", CustMembr."Type of Business");
                            Validate("Ownership Type", CustMembr."Ownership Type");
                            Validate("Other Business Type", CustMembr."Other Business Type");

                            Validate("Post Code", CustMembr."Post Code");
                            Validate(City, CustMembr.City);
                            Validate(Nationality, CustMembr.Nationality);
                            //VALIDATE(County, CustMembr.County);
                            Validate("Phone No.", CustMembr."Phone No.");
                            Validate("Mobile Phone No", CustMembr."Mobile Phone No");
                            Validate("E-Mail", CustMembr."E-Mail");
                            Validate("Current Address", CustMembr."Current Address");

                            Validate("Employer Code", CustMembr."Employer Code");
                            Validate("Global Dimension 1 Code", CustMembr."Global Dimension 1 Code");
                            Validate("Global Dimension 2 Code", CustMembr."Global Dimension 2 Code");
                            Validate("Recruited by Type", CustMembr."Recruited by Type");
                            // VALIDATE("Recruited By", CustMembr."Recruited By");
                            Validate("Electrol Zone", CustMembr."Electrol Zone");
                            Validate("Area Service Center", CustMembr."Area Service Center");

                            Validate("Bank Code", CustMembr."Bank Code");
                            Validate("Branch Code", CustMembr."Branch Code");
                            Validate("Bank Account No.", CustMembr."Bank Account No.");
                            Validate("Administrative Location", CustMembr."Administrative Location");
                            Validate("Administrative Sub-Location", CustMembr."Administrative Sub-Location");
                            Validate("Administrative Village", CustMembr."Administrative Village");
                            Validate("Electrol Zone Descr.", CustMembr."Electrol Zone Descr.");
                            Validate("Account Status", SAccounts.Status);

                            Validate(Acreage, CustMembr.Acreage);
                            Validate(Unit, CustMembr.Unit);
                            //Get picture
                            ImageData.Reset;
                            ImageData.SetRange(ImageData."Member No", SAccounts."Member No.");
                            if ImageData.Find('-') then begin
                                Picture := ImageData.Picture;
                                Signature := ImageData.Signature;
                            end;
                        end;
                    end;
                end;
                /*END;*/

                ReactivateDeactivateHeader.Reset;
                ReactivateDeactivateHeader.SetRange(ReactivateDeactivateHeader."Account No.", "Account No.");
                ReactivateDeactivateHeader.SetRange(ReactivateDeactivateHeader.Status, Status::Open, Status::Pending);
                if ReactivateDeactivateHeader.Find('-') then begin
                    repeat
                        if Count >= 1 then
                            Error(MultipleApplicationsError);
                    until ReactivateDeactivateHeader.Next = 0;
                end;

                ///Get Signatory
                GetSignatory;
                GetNextofkin;
                GetMemberAuthorisations;

            end;
        }
        field(8; Name; Text[100])
        {
        }
        field(9; Description; Text[50])
        {
            Caption = 'Remarks';
        }
        field(11; "Global Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,1,1';
            Caption = 'Global Dimension 1 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
        }
        field(12; "Global Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,1,2';
            Caption = 'Global Dimension 2 Code';
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
        }
        field(13; "Responsibility Center"; Code[20])
        {
            Description = 'LookUp to Responsibility Center BR';
            TableRelation = "Responsibility Center";
        }
        field(14; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
        }
        field(15; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(16; "First Name"; Text[50])
        {

            trigger OnValidate()
            begin
                "First Name" := DelChr("First Name", '=', '0|1|2|3|4|5|6|7|8|9');
                Name := DelChr("First Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Second Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Last Name", '=', '0|1|2|3|4|5|6|7|8|9');
            end;
        }
        field(17; "Second Name"; Text[50])
        {
            Description = 'Maintain names separately';

            trigger OnValidate()
            begin
                "Second Name" := DelChr("Second Name", '=', '0|1|2|3|4|5|6|7|8|9');
                Name := DelChr("First Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Second Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Last Name", '=', '0|1|2|3|4|5|6|7|8|9');
            end;
        }
        field(18; "Last Name"; Text[50])
        {
            Description = 'Names separately';

            trigger OnValidate()
            begin
                "Last Name" := DelChr("Last Name", '=', '0|1|2|3|4|5|6|7|8|9');
                Name := DelChr("First Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Second Name", '=', '0|1|2|3|4|5|6|7|8|9') + ' ' + DelChr("Last Name", '=', '0|1|2|3|4|5|6|7|8|9');
            end;
        }
        field(19; "Member Segment"; Code[20])
        {
            Description = 'LookUp to Member Segment Table where Type = Segment';
            TableRelation = "Segment/County/Dividend/Signat".Code where(Type = const(Segment));
        }
        field(20; "Member No."; Code[20])
        {
        }
        field(21; Status; Option)
        {
            OptionCaption = 'Open,Pending,Rejected,Approved,Processed';
            OptionMembers = Open,Pending,Rejected,Approved,Processed;
        }
        field(22; "Account Status"; Option)
        {
            OptionCaption = ' ,New,Active,Dormant,Frozen,Withdrawal Application,Withdrawn,Deceased,Defaulter,Closed';
            OptionMembers = " ",New,Active,Dormant,Frozen,"Withdrawal Application",Withdrawn,Deceased,Defaulter,Closed;

            trigger OnValidate()
            begin
                if "Account Type" = "account type"::Savings then begin
                    if "Account Status" = "account status"::Closed then begin
                        SavingsAccounts.Reset;
                        SavingsAccounts.SetRange("Savings Account No.", "Account No.");
                        if SavingsAccounts.Find('-') then begin
                            SavingsAccounts.CalcFields("Balance (LCY)");
                            if SavingsAccounts."Balance (LCY)" <> 0 then
                                Error(Erro0001);
                        end else if "Account Status" = xRec."account status"::Deceased then
                                Error('You cannot activate deceased account')
                    end;
                end else if "Account Type" = "account type"::Member then begin
                    SavingsAccounts.Reset;
                    SavingsAccounts.SetRange("Member No.", "Account No.");
                    if SavingsAccounts.Find('-') then begin
                        repeat
                            SavingsAccounts.CalcFields("Balance (LCY)");
                            AmoutTotal := SavingsAccounts."Balance (LCY)" + AmoutTotal;
                        until SavingsAccounts.Next = 0;
                    end;
                    if "Account Status" = "account status"::Closed then begin
                        if AmoutTotal <> 0 then
                            Error(Erro0001)
                    end;
                    if "Account Status" = xRec."account status"::Deceased then
                        Error('You cannot activate decesaed account')
                end;
                Reactivationlogs1.Reset;
                Reactivationlogs1.SetRange(Id, Format("Member No.") + Format(Today));
                if Reactivationlogs1.Find('-') then
                    Reactivationlogs1.Delete;
                Reactivationlogs1.Init;
                Reactivationlogs1.Id := Format("Member No.") + Format(Today);
                Reactivationlogs1.Name := Name;
                Reactivationlogs1."Staff No." := "Reactivated By";
                Reactivationlogs1."Member No." := "Member No.";
                Reactivationlogs1."Reactivated By userID" := UserId;
                Reactivationlogs1."Reactivated By name" := "Reactivated by Name";
                Reactivationlogs1."Date Of Reactivation" := Today;
                Reactivationlogs1.Insert;
                if "Account Status" = "account status"::Dormant then begin
                    TestField("Charege Transaction Type");
                end;
            end;
        }
        field(23; Blocked; Option)
        {
            Caption = 'Blocked';
            OptionCaption = ' ,Credit,Debit,All';
            OptionMembers = " ",Credit,Debit,All;

            //TODO trigger OnValidate()
            // begin
            //     MyComment := Window.InputBox('Enter reason for changing blocking:: ' + Format(Blocked), 'account:' + "Account No.", '', 100, 100);
            //     if MyComment = '' then Error('Kindly Enter reason for changing status for this account');
            //     "Block Reason" := MyComment;
            // end;
        }
        field(24; "Payroll/Staff No./Farm No."; Code[20])
        {
        }
        field(25; "ID No."; Code[20])
        {

            trigger OnValidate()
            begin
                /*"ID No.":=DELCHR("ID No.",'=','A|B|C|D|E|E|F|G|H|I|J|K|L|M|N|O|P|Q|R|S|T|U|V|W|X|Y|Z|.|,|!|@|#|$|%|^|&|*|(|)|[|]|{|}|/|\|"|;|:|<|>|?|+|-|_');
                ``
                FieldLength("ID No.",10);
                
                IF "ID No."<>'' THEN BEGIN
                
                ReactivateDeactivateHeader.RESET;
                ReactivateDeactivateHeader.SETRANGE(ReactivateDeactivateHeader."ID No.","ID No.");
                IF ReactivateDeactivateHeader.FIND('-') THEN BEGIN
                 REPEAT
                  IF (ReactivateDeactivateHeader.Status IN [ReactivateDeactivateHeader.Status::Open,ReactivateDeactivateHeader.Status::Pending,
                                                   ReactivateDeactivateHeader.Status::Approved]) THEN
                   IF ReactivateDeactivateHeader.COUNT >1 THEN  MESSAGE(FORMAT(ReactivateDeactivateHeader.COUNT));
                   ERROR(MemberExistError,ReactivateDeactivateHeader."No.",ReactivateDeactivateHeader.Name);
                   UNTIL ReactivateDeactivateHeader.NEXT=0;
                END;
                
                Customer.RESET;
                Customer.SETRANGE(Customer."ID No.","ID No.");
                Customer.SETFILTER(Customer.Status,'<>%1',Customer.Status::Closed);
                IF Customer.FINDFIRST THEN
                 ERROR(MemberExistError,Customer."No.",Customer.Name);
                END;*/

            end;
        }
        field(26; "Passport No."; Code[20])
        {
        }
        field(28; "E-Mail"; Text[80])
        {
            Caption = 'E-Mail';
            Editable = false;
            ExtendedDatatype = EMail;
        }
        field(29; "Product Type"; Code[20])
        {
            Editable = false;
        }
        field(30; "Product Name"; Text[100])
        {
            Editable = false;
        }
        field(31; "Document Type"; Option)
        {
            OptionCaption = ' ,Reactivate,Deactivate';
            OptionMembers = " ",Reactivate,Deactivate;
        }
        field(50; "Created By"; Code[60])
        {
            Editable = false;
        }
        field(55; "Employer Code"; Code[20])
        {
            TableRelation = Customer where("Account Type" = const(Employer));
        }
        field(56; "Date of Birth"; Date)
        {

            trigger OnValidate()
            var
                DateofBirthError: label 'This date cannot be greater than today.';
            begin
                if "Date of Birth" > Today then
                    Error(DateofBirthError);
                /*
                GeneralSetUp.GET;
                IF "Date of Birth" >  CALCDATE(GeneralSetUp."Min. Member Age",TODAY) THEN
                 ERROR(MinimumAgeError,CALCDATE(GeneralSetUp."Min. Member Age",TODAY));*/

            end;
        }
        field(60; "Mobile Phone No"; Code[13])
        {

            trigger OnValidate()
            begin
                /*IF "Mobile Phone No" <>'' THEN BEGIN
                
                ReactivateDeactivateHeader.RESET;
                ReactivateDeactivateHeader.SETRANGE(ReactivateDeactivateHeader."Mobile Phone No","Mobile Phone No");
                IF ReactivateDeactivateHeader.FIND('-') THEN BEGIN
                 REPEAT
                  IF (ReactivateDeactivateHeader.Status IN [ReactivateDeactivateHeader.Status::Open,ReactivateDeactivateHeader.Status::Pending,
                                                   ReactivateDeactivateHeader.Status::Approved]) THEN
                   ERROR(MemberExistError,ReactivateDeactivateHeader."No.",ReactivateDeactivateHeader.Name);
                   UNTIL ReactivateDeactivateHeader.NEXT=0;
                END;
                
                CustMembr.RESET;
                CustMembr.SETRANGE(CustMembr."Mobile Phone No","Mobile Phone No");
                CustMembr.SETFILTER(CustMembr.Status,'<>%1',CustMembr.Status::Defaulter);
                IF CustMembr.FINDFIRST THEN
                 ERROR(MemberExistError,CustMembr."No.",CustMembr.Name);
                END;*/

            end;
        }
        field(61; "Marital Status"; Option)
        {
            OptionMembers = " ",Single,Married,Devorced,Widower,Widow;
        }
        field(63; Gender; Option)
        {
            OptionCaption = ' ,Male,Female';
            OptionMembers = " ",Male,Female;
        }
        field(65; "Post Code"; Code[30])
        {
            Caption = 'Post Code';
            TableRelation = if (Nationality = const('')) "Post Code"
            else if (Nationality = filter(<> '')) "Post Code";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                //TODO   PostCode.ValidatePostCode(City,"Post Code",County,Nationality,(CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(66; City; Text[30])
        {
            Caption = 'City';
            TableRelation = "Segment/County/Dividend/Signat".Code where(Type = const(County));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                //TODO PostCode.ValidateCity(City,"Post Code",County,Nationality,(CurrFieldNo <> 0) and GuiAllowed);
            end;
        }
        field(68; County; Code[30])
        {
            Caption = 'County';
            Description = 'LookUp to Member Segment Table where Type = County';
            TableRelation = "Segment/County/Dividend/Signat".Code where(Type = const(County));
        }
        field(69; "Bank Code"; Code[20])
        {
            Description = 'LookUp to Banks Table';
            TableRelation = "Bank Code Structure";
        }
        field(70; "Branch Code"; Code[20])
        {
            Description = 'LookUp to Banks Table';
        }
        field(71; "Recruited By"; Code[20])
        {
            Caption = 'Salesperson Code';
            TableRelation = if ("Recruited by Type" = filter(Marketer)) "HR Employees"."No."
            else if ("Recruited by Type" = filter(Staff)) Members where("Account Category" = filter("Staff Members"))
            else if ("Recruited by Type" = filter("Board Member")) Members where("Account Category" = filter("Board Members"))
            else if ("Recruited by Type" = filter(Member)) Members where("Account Category" = filter(Member))
            else
            "Salesperson/Purchaser" where(Type = field("Recruited by Type"));
        }
        field(73; "Type of Business"; Option)
        {
            OptionCaption = ' ,Sole Proprietor,Partnership,Limited Liability Company,Informal Body,Registered Group,Other(Specify)';
            OptionMembers = " ","Sole Proprietor",Partnership,"Limited Liability Company","Informal Body","Registered Group","Other(Specify)";
        }
        field(74; "Other Business Type"; Text[15])
        {
        }
        field(75; "Ownership Type"; Option)
        {
            OptionCaption = ' ,Personal Account,Joint Account,Group/Business,FOSA Shares';
            OptionMembers = " ","Personal Account","Joint Account","Group/Business","FOSA Shares";
        }
        field(76; "Other Account Type"; Text[15])
        {
        }
        field(77; "Nature of Business"; Text[30])
        {
        }
        field(78; "Bank Account No."; Code[20])
        {

            trigger OnValidate()
            begin
                //IF STRLEN("Bank Account No.") <>13 THEN
                //ERROR('Invalid Bank account No. Please enter the correct Bank Account No.');
            end;
        }
        field(79; "Company Registration No."; Code[20])
        {

            trigger OnValidate()
            begin
                /*IF "Company Registration No." <>'' THEN BEGIN
                CustMembr.RESET;
                CustMembr.SETRANGE(CustMembr."Company Registration No.","Company Registration No.");
                IF CustMembr.FINDFIRST THEN
                 ERROR(MemberExistError,CustMembr."No.",CustMembr.Name);
                END;*/

            end;
        }
        field(80; "Date of Business Reg."; Date)
        {

            trigger OnValidate()
            begin
                if "Date of Business Reg." > Today then
                    Error(DateofBirthError);
            end;
        }
        field(81; "Business/Group Location"; Text[50])
        {
        }
        field(82; "P.I.N Number"; Code[20])
        {

            trigger OnValidate()
            begin
                FieldLength("ID No.", 15);

                /*IF "P.I.N Number" <>'' THEN BEGIN
                CustMembr.RESET;
                CustMembr.SETRANGE(CustMembr."P.I.N Number","P.I.N Number");
                IF CustMembr.FINDFIRST THEN
                 ERROR(MemberExistError,CustMembr."No.",CustMembr.Name);
                END;*/

            end;
        }
        field(83; "Plot/Bldg/Street/Road"; Text[50])
        {
        }
        field(84; "Group Type"; Option)
        {
            OptionCaption = ' ,Welfare,Microfinance';
            OptionMembers = " ",Welfare,Microfinance;
        }
        field(85; "Single Party/Multiple/Business"; Option)
        {
            OptionCaption = 'Single,Multiple,Business';
            OptionMembers = Single,Multiple,Business;
        }
        field(86; "Birth Certificate No."; Code[15])
        {
        }
        field(87; "Group Account No."; Code[20])
        {
            Description = 'LookUp to Member where Group Account = Yes';
            TableRelation = Members where("Group Account" = filter(true));
        }
        field(88; "MPESA Mobile No"; Code[13])
        {
            CharAllowed = '0123456789';
        }
        field(89; "Group Account"; Boolean)
        {
        }
        field(90; "Recruited by Type"; Option)
        {
            OptionCaption = 'Marketer,Others,Staff,Board Member,Member';
            OptionMembers = Marketer,Others,Staff,"Board Member",Member;
        }
        field(91; "Employer Name"; Text[50])
        {
        }
        field(92; "Member Category"; Code[20])
        {
            TableRelation = "Member Category";

            trigger OnValidate()
            begin
                MemberCategory.Reset;
                MemberCategory.SetRange("No.", "Member Category");
                if MemberCategory.Find('-') then begin
                    if "Account Type" = "account type"::Member then begin
                        Cust.SetRange("No.", "Member No.");
                        if Cust.Find('-') then begin
                            Sav.Reset;
                            Sav.SetRange(Sav."Member No.", Cust."No.");
                            Sav.SetRange(Sav."Product Category", Sav."product category"::"Deposit Contribution");
                            if Sav.Find('-') then begin
                                Sav.CalcFields(Balance, "Balance (LCY)");
                                if Sav."Balance (LCY)" < MemberCategory."Premier Club Min.Deposits" then begin
                                    if MemberCategory."Premier Club Min.Deposits" <> 0 then
                                        Error('This member has deposits of %1 less than %2 required to Join %3', Sav.Balance, MemberCategory."Premier Club Min.Deposits", MemberCategory."No.");
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        }
        field(93; "Relationship Manager"; Code[20])
        {
            TableRelation = "HR Employees" where(Status = filter(Active));
        }
        field(94; "Statement E-Mail Freq."; DateFormula)
        {
        }
        field(95; Classification; Option)
        {
            OptionCaption = ' ,Good Standing,Bad Standing';
            OptionMembers = " ","Good Standing","Bad Standing";
        }
        field(96; "Electrol Zone"; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = const("Electral Zone"));
        }
        field(97; "Area Service Center"; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = const("Area Service Centers"));
        }
        field(98; "Current Address"; Text[50])
        {
            Caption = 'Address';
        }
        field(99; "Home Address"; Text[50])
        {
            Caption = 'Home Address';
            Enabled = false;
        }
        field(100; "Phone No."; Text[20])
        {
            Caption = 'Phone No.';
            ExtendedDatatype = PhoneNo;
        }
        field(101; Nationality; Code[30])
        {
            TableRelation = "Country/Region";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if CountryRegion.Get(Nationality) then
                    "Mobile Phone No" := CountryRegion.Code;
            end;
        }
        field(102; "Terms of Employment"; Option)
        {
            OptionMembers = " ",Permanent,Contract,Casual;
        }
        field(114; Source; Option)
        {
            Description = 'Used to identify origin of Member Application [CRM, Navision, Web]';
            OptionCaption = ' ,Navision,CRM,Web';
            OptionMembers = " ",Navision,CRM,Web;
        }
        field(115; Picture; Blob)
        {
            Caption = 'Picture';
            Description = 'Used to capture applicant Photos and should be deleted on account creation.';
            SubType = Bitmap;
        }
        field(116; Signature; Blob)
        {
            Caption = 'Signature';
            Description = 'Used to capture applicant Signature and should be deleted on account creation.';
            SubType = Bitmap;
        }
        field(118; "Fixed Deposit Status"; Option)
        {
            OptionCaption = ' ,Active,Matured,Closed,Not Matured';
            OptionMembers = " ",Active,Matured,Closed,"Not Matured";
        }
        field(119; "FD Marked for Closure"; Boolean)
        {
        }
        field(120; "Expected Maturity Date"; Date)
        {
        }
        field(121; "Savings Account No."; Code[20])
        {
            Description = 'LookUp to Savings Account Table';
            TableRelation = "Savings Accounts" where("Member No." = field("Member No."),
                                                      "Product Category" = filter(" "));
        }
        field(122; "Parent Account No."; Code[20])
        {
            Description = 'LookUp to Member Table';
            TableRelation = "Savings Accounts" where("Member No." = field("Member No."),
                                                      "Product Category" = filter(" "));
        }
        field(123; "Fixed Deposit Type"; Code[20])
        {
            Description = 'LookUp to Fixed Deposit Type Table';
            TableRelation = "Fixed Deposit Type" where(Blocked = const(false));

            trigger OnValidate()
            begin
                TestField("Application Date");
                if FixedDepositType.Get("Fixed Deposit Type") then begin
                    "FD Maturity Date" := CalcDate(FixedDepositType.Duration, "Application Date");
                    "FD Duration" := FixedDepositType.Duration;
                    "Product Category" := "product category"::"Fixed Deposit";
                end
            end;
        }
        field(124; "FD Maturity Date"; Date)
        {
        }
        field(125; "Pledge Amount"; Decimal)
        {
        }
        field(126; "Product Category"; Option)
        {
            OptionCaption = ' ,Share Capital,Deposit Contribution,Fixed Deposit,Junior Savings,Registration Fee';
            OptionMembers = " ","Share Capital","Deposit Contribution","Fixed Deposit","Junior Savings","Registration Fee";
        }
        field(127; "Neg. Interest Rate"; Decimal)
        {
        }
        field(128; "FD Duration"; DateFormula)
        {

            trigger OnValidate()
            begin
                //"FD Maturity Date":=CALCDATE("FD Duration","Application Date");
            end;
        }
        field(129; "FD Maturity Instructions"; Option)
        {
            OptionCaption = ' ,Transfer to Savings,Transfer Interest & Renew,Renew';
            OptionMembers = " ","Transfer to Savings","Transfer Interest & Renew",Renew;
        }
        field(130; "Fixed Deposit cert. no"; Code[30])
        {
            Description = 'Capture FxD certificate Number';
        }
        field(131; "Fixed Deposit Amount"; Decimal)
        {
        }
        field(132; "Signing Instructions"; Text[30])
        {
        }
        field(133; "Dividend Payment Method"; Code[20])
        {
            TableRelation = "Segment/County/Dividend/Signat" where(Type = const("Dividend Payment Type"));
        }
        field(134; Hide; Boolean)
        {
        }
        field(135; "Enable Sweeping"; Boolean)
        {
        }
        field(136; "Tax Exempted"; Boolean)
        {
            Caption = 'Disabled';
        }
        field(137; "Entry Type"; Option)
        {
            OptionCaption = 'Initial,Changes';
            OptionMembers = Initial,Changes;
        }
        field(138; "Block Reason"; Text[100])
        {
            Editable = false;
        }
        field(139; Factory; Code[20])
        {
            TableRelation = "Electrol Zones/Area Svr Center".Code where(Type = filter(Factory));
        }
        field(140; "Factory Name"; Text[50])
        {
            Editable = false;
        }
        field(141; Occupation; Text[100])
        {
        }
        field(142; "Business Location"; Text[30])
        {
        }
        field(143; "Business Postal Address"; Text[30])
        {
        }
        field(144; "License No"; Code[20])
        {
        }
        field(145; "Signature Authority/Mandate"; Option)
        {
            OptionCaption = ',Singly,Either to sign,All to Sign,Others(Specify)';
            OptionMembers = ,Singly,"Either to sign","All to Sign","Others(Specify)";
        }
        field(50000; insider; Boolean)
        {
        }
        field(50090; "Reactivated by Name"; Code[40])
        {
            Editable = false;
            TableRelation = "HR Employees"."Full Name";
        }
        field(50091; "Reactivated By Type"; Option)
        {
            OptionMembers = Marketer,Others,Staff,"Board Member",Member;
        }
        field(50092; "Reactivated By"; Code[20])
        {
            TableRelation = if ("Reactivated By Type" = filter(Staff | Marketer)) "HR Employees"."No."
            else if ("Reactivated By Type" = filter("Board Member" | Others)) Members where("Account Category" = filter("Board Members" | Member))
            else if ("Reactivated By Type" = filter(Member)) Members where("Account Category" = filter("Board Members" | Member))
            else if ("Reactivated By Type" = filter(Marketer)) Members where("Account Category" = filter("Board Members" | Member))
            else if ("Reactivated By Type" = filter(Others)) "HR Employees"."No."
            else
            Members;

            trigger OnValidate()
            begin
                // IF CustMembr.GET("Reactivated By") THEN
                //  "Reactivated by Name":=CustMembr.Name;
                if HREmployees.Get("Reactivated By") then
                    "Reactivated by Name" := HREmployees."Full Name";
                //now
            end;
        }
        field(39004255; "Electrol Zone Descr."; Text[100])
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
        field(39004270; "Charege Transaction Type"; Code[20])
        {
            TableRelation = "Transaction Types".Code where(Type = const("Account Activation"));

            trigger OnValidate()
            begin
                //"Document No":=No;
            end;
        }
    }

    keys
    {
        key(Key1; "No.")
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
            SeriesSetup.TestField(SeriesSetup."Member Reactivation Nos.");
            NoSeriesMgt.InitSeries(SeriesSetup."Member Reactivation Nos.", xRec."No. Series", 0D, "No.", "No. Series");
        end;

        "Application Date" := Today;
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
        Sav: Record "Savings Accounts";
        Cust: Record Members;
        Product: Record "Product Factory";
        MemberCategory: Record "Member Category";
        SeriesSetup: Record "Credit Nos. Series";
        NoSeriesMgt: Codeunit NoSeriesManagement;
        UserSetup: Record "User Setup";
        CustMembr: Record Members;
        SAccounts: Record "Savings Accounts";
        ReactivateDeactivateHeader: Record "Reactivate/Deactivate Header";
        MultipleApplicationsError: label 'Applicant has a similar application being processed.';
        GeneralSetUp: Record "General Set-Up";
        Text018: label 'This applicant is below the mininmum membership age of %1. Is the applicant applying for a junior account';
        DateofBirthError: label 'Date cannot be greater than today.';
        MinimumAgeError: label 'Date of birth must be less than %1';
        MemberExistError: label 'ID No. already exists with member %1 Name: %2';
        Addr: label 'P.O. BOX - ';
        Customer: Record Members;
        PostCode: Record "Post Code";
        CountryRegion: Record "Country/Region";
        ProductFactory: Record "Product Factory";
        ImageData: Record "Image Data";
        ParentEdit: Boolean;
        TypeHide: Boolean;
        FXDDetailsVisible: Boolean;
        JuniourAccVisible: Boolean;
        FixedDepositType: Record "Fixed Deposit Type";
        SavingsAccounts: Record "Savings Accounts";
        Erro0001: label 'You can not close an account that has balance';
        AmoutTotal: Decimal;
        SignatoryApplication: Record "Signatory Application";
        AccountSignatories: Record "Account Signatories";
        EntryNo: Integer;
        NextOfKinApp: Record "Next of KIN Application";
        NextOfKin: Record "Next of KIN";
        AccountSignApp: Record "Signatory Application";
        AccountSign: Record "Account Signatories";
        //[RunOnClient]
        // Window: dotnet Interaction;
        MyComment: Text;
        ElectrolZonesAreaSvrCenter: Record "Electrol Zones/Area Svr Center";
        AccountAuthApp: Record "Member Authorization Applic";
        AccountAuth: Record "Member Authorizations";
        HREmployees: Record "HR Employees";
        Reactivationlogs1: Record "Reactivation logs1";


    procedure FieldLength(VarVariant: Text; FldLength: Integer): Text
    var
        FieldLengthError: label 'Field cannot be more than %1 Characters.';
    begin
        if StrLen(VarVariant) > FldLength then
            Error(FieldLengthError, FldLength);
    end;


    procedure ClearFields()
    begin
        "Member No." := '';
        "First Name" := '';
        "Second Name" := '';
        "Last Name" := '';
        Name := '';
        "P.I.N Number" := '';
        "Account Status" := "account status"::" ";
        Blocked := Blocked::" ";
        "Member Segment" := '';
        "Member Category" := '';
        "Relationship Manager" := '';
        "Mobile Phone No" := '';
        "E-Mail" := '';
        "Payroll/Staff No./Farm No." := '';
        "ID No." := '';
        "Passport No." := '';
        "Date of Birth" := 0D;
        "Marital Status" := "marital status"::" ";


        "Signing Instructions" := '';
        Evaluate("FD Duration", '0D');
        "FD Maturity Date" := 0D;
        "Fixed Deposit Amount" := 0;
        "Fixed Deposit cert. no" := '';
        "Fixed Deposit Status" := "fixed deposit status"::" ";
        "Fixed Deposit Type" := '';
        "Neg. Interest Rate" := 0;
        "Savings Account No." := '';

        "Birth Certificate No." := '';
        "Parent Account No." := '';
        "Tax Exempted" := false;


        "Product Type" := '';
        "Product Name" := '';
        "Product Category" := "product category"::" ";

        "Group Account No." := '';
        "Company Registration No." := '';


        "Group Account No." := '';
        "Group Type" := "group type"::" ";
        "Nature of Business" := '';
        "Company Registration No." := '';
        "Date of Business Reg." := 0D;
        "Business/Group Location" := '';
        "Plot/Bldg/Street/Road" := '';
        "Type of Business" := "type of business"::" ";
        "Ownership Type" := "ownership type"::" ";
        "Other Business Type" := '';
        ;

        "Post Code" := '';
        City := '';
        Nationality := '';
        County := '';
        "Phone No." := '';
        "Mobile Phone No" := '';
        "E-Mail" := '';
        "Current Address" := '';

        "Employer Code" := '';
        "Global Dimension 1 Code" := '';
        "Global Dimension 2 Code" := '';
        "Recruited By" := '';
        "Electrol Zone" := '';
        "Area Service Center" := '';

        "Bank Code" := '';
        "Branch Code" := '';
        "Bank Account No." := '';

        "Administrative Location" := '';
        "Administrative Sub-Location" := '';
        "Administrative Village" := '';
        "Electrol Zone Descr." := '';
        Acreage := '';
        Unit := '';


    end;


    procedure Tracker(CustMembr: Record Members)
    var
        ReactivateDeactivateHeader: Record "Reactivate/Deactivate Header";
    begin
        ReactivateDeactivateHeader.Reset;
        ReactivateDeactivateHeader.SetRange(ReactivateDeactivateHeader."No.", "No.");
        if ReactivateDeactivateHeader.Find('-') then begin
            if CustMembr.Get("Account No.") then begin

                if xRec."Reactivated By" <> "Reactivated By" then
                    CustMembr.Validate(CustMembr."Reactivated By", "Reactivated By");
                if xRec."First Name" <> "First Name" then
                    CustMembr.Validate(CustMembr."First Name", "First Name");
                if xRec."Reactivated By Type" <> "Reactivated By Type" then
                    CustMembr.Validate(CustMembr."Reactivated by Type", "Reactivated By Type");
                if xRec."Reactivated by Name" <> "Reactivated by Name" then
                    CustMembr.Validate(CustMembr."Reactivated By Name", "Reactivated by Name");
                if xRec."Second Name" <> "Second Name" then
                    CustMembr.Validate(CustMembr."Second Name", "Second Name");
                if xRec."Last Name" <> "Last Name" then
                    CustMembr.Validate(CustMembr."Last Name", "Last Name");
                if xRec.Name <> Name then
                    CustMembr.Validate(CustMembr.Name, Name);
                if xRec."P.I.N Number" <> "P.I.N Number" then
                    CustMembr.Validate(CustMembr."P.I.N Number", "P.I.N Number");
                if xRec."Account Status" <> "Account Status" then
                    CustMembr.Validate(CustMembr.Status, "Account Status");
                if xRec.Blocked <> Blocked then
                    CustMembr.Validate(CustMembr.Blocked, Blocked);
                if xRec."Member Segment" <> "Member Segment" then
                    CustMembr.Validate(CustMembr."Member Segment", "Member Segment");
                if xRec."Member Category" <> "Member Category" then
                    CustMembr.Validate(CustMembr."Member Category", "Member Category");
                if xRec."Relationship Manager" <> "Relationship Manager" then
                    CustMembr.Validate(CustMembr."Relationship Manager", "Relationship Manager");
                if xRec."Mobile Phone No" <> "Mobile Phone No" then
                    CustMembr.Validate(CustMembr."Mobile Phone No", "Mobile Phone No");
                if xRec."Payroll/Staff No./Farm No." <> "Payroll/Staff No./Farm No." then
                    CustMembr.Validate(CustMembr."Payroll/Staff No./Farm No.", "Payroll/Staff No./Farm No.");
                if xRec."ID No." <> "ID No." then
                    CustMembr.Validate(CustMembr."ID No.", "ID No.");
                if xRec."Passport No." <> "Passport No." then
                    CustMembr.Validate(CustMembr."Passport No.", "Passport No.");
                if xRec."Date of Birth" <> "Date of Birth" then
                    CustMembr.Validate(CustMembr."Date of Birth", "Date of Birth");
                if xRec."Marital Status" <> "Marital Status" then
                    CustMembr.Validate(CustMembr."Marital Status", "Marital Status");
                if xRec."Group Account No." <> "Group Account No." then
                    CustMembr.Validate(CustMembr."Group Account No.", "Group Account No.");

                if xRec."Group Type" <> "Group Type" then
                    CustMembr.Validate(CustMembr."Group Type", "Group Type");
                if xRec."Nature of Business" <> "Nature of Business" then
                    CustMembr.Validate(CustMembr."Nature of Business", "Nature of Business");
                if xRec."Company Registration No." <> "Company Registration No." then
                    CustMembr.Validate(CustMembr."Company Registration No.", "Company Registration No.");
                if xRec."Date of Business Reg." <> "Date of Business Reg." then
                    CustMembr.Validate(CustMembr."Date of Business Reg.", "Date of Business Reg.");
                if xRec."Business/Group Location" <> "Business/Group Location" then
                    CustMembr.Validate(CustMembr."Business/Group Location", "Business/Group Location");
                if xRec."Plot/Bldg/Street/Road" <> "Plot/Bldg/Street/Road" then
                    CustMembr.Validate(CustMembr."Plot/Bldg/Street/Road", "Plot/Bldg/Street/Road");
                if xRec."Type of Business" <> "Type of Business" then
                    CustMembr.Validate(CustMembr."Type of Business", "Type of Business");
                if xRec."Ownership Type" <> "Ownership Type" then
                    CustMembr.Validate(CustMembr."Ownership Type", "Ownership Type");
                if xRec."Other Business Type" <> "Other Business Type" then
                    CustMembr.Validate(CustMembr."Other Business Type", "Other Business Type");

                if xRec."Post Code" <> "Post Code" then
                    CustMembr.Validate(CustMembr."Post Code", "Post Code");
                if xRec.City <> City then
                    CustMembr.Validate(CustMembr.City, City);
                if xRec.Nationality <> Nationality then
                    CustMembr.Validate(CustMembr.Nationality, Nationality);
                if xRec.County <> County then
                    CustMembr.Validate(CustMembr.County, County);
                if xRec."Phone No." <> "Phone No." then
                    CustMembr.Validate(CustMembr."Phone No.", "Phone No.");
                if xRec."E-Mail" <> "E-Mail" then
                    CustMembr.Validate(CustMembr."E-Mail", "E-Mail");
                if xRec."Current Address" <> "Current Address" then
                    CustMembr.Validate(CustMembr."Current Address", "Current Address");
                if xRec.Gender <> Gender then
                    CustMembr.Validate(CustMembr.Gender, Gender);
                if xRec."Employer Code" <> "Employer Code" then
                    CustMembr.Validate(CustMembr."Employer Code", "Employer Code");
                if xRec."Global Dimension 1 Code" <> "Global Dimension 1 Code" then
                    CustMembr.Validate(CustMembr."Global Dimension 1 Code", "Global Dimension 1 Code");
                if xRec."Global Dimension 2 Code" <> "Global Dimension 2 Code" then
                    CustMembr.Validate(CustMembr."Global Dimension 2 Code", "Global Dimension 2 Code");
                if xRec.County <> County then
                    CustMembr.Validate(CustMembr.County, County);
                if xRec."Recruited by Type" <> "Recruited by Type" then
                    CustMembr.Validate(CustMembr."Recruited by Type", "Recruited by Type");
                if xRec."Recruited By" <> "Recruited By" then
                    CustMembr.Validate(CustMembr."Recruited By", "Recruited By");
                if xRec."Electrol Zone" <> "Electrol Zone" then
                    CustMembr.Validate(CustMembr."Electrol Zone", "Electrol Zone");
                if xRec."Area Service Center" <> "Area Service Center" then
                    CustMembr.Validate(CustMembr."Area Service Center", "Area Service Center");
                if xRec."Dividend Payment Method" <> "Dividend Payment Method" then
                    CustMembr."Dividend Payment Method" := "Dividend Payment Method";
                if xRec."Terms of Employment" <> "Terms of Employment" then
                    CustMembr."Terms of Employment" := "Terms of Employment";
                //hide
                if xRec.Hide <> Hide then
                    CustMembr.Hide := Hide;

                if xRec."Bank Code" <> "Bank Code" then
                    CustMembr.Validate(CustMembr."Bank Code", "Bank Code");
                if xRec."Branch Code" <> "Branch Code" then
                    CustMembr.Validate(CustMembr."Branch Code", "Branch Code");
                if xRec."Tax Exempted" <> "Tax Exempted" then
                    CustMembr.Validate("Tax Exempted", "Tax Exempted");
                if xRec."Bank Account No." <> "Bank Account No." then
                    CustMembr.Validate(CustMembr."Bank Account No.", "Bank Account No.");
                if xRec.insider <> insider then
                    CustMembr.Validate(CustMembr.insider, insider);
                CustMembr.Modify;
                if Blocked = Blocked::" " then begin
                    if CustMembr.Get("Account No.") then begin
                        CustMembr.Blocked := Blocked;
                        CustMembr.Modify;
                    end;
                end;
                //

                NextOfKinApp.Reset;
                NextOfKinApp.SetRange(NextOfKinApp."Account No", "No.");
                if NextOfKinApp.Find('-') then begin

                    NextOfKin.Reset;
                    NextOfKin.SetRange("Account No", CustMembr."No.");
                    if NextOfKin.Find('-') then
                        NextOfKin.DeleteAll;
                    repeat

                        NextOfKin.Init;
                        NextOfKin."Entry No." := NextOfKinApp."Entry No.";
                        NextOfKin."Account No" := CustMembr."No.";
                        NextOfKin.Name := NextOfKinApp.Name;
                        NextOfKin.Relationship := NextOfKinApp.Relationship;
                        NextOfKin.Beneficiary := NextOfKinApp.Beneficiary;
                        NextOfKin."Date of Birth" := NextOfKinApp."Date of Birth";
                        NextOfKin.Address := NextOfKinApp.Address;
                        NextOfKin.Telephone := NextOfKinApp.Telephone;
                        NextOfKin.Fax := NextOfKinApp.Fax;
                        NextOfKin.Email := NextOfKinApp.Email;
                        NextOfKin."ID No." := NextOfKinApp."ID No.";
                        NextOfKin."%Allocation" := NextOfKinApp."%Allocation";
                        NextOfKin.Type := NextOfKinApp.Type;
                        NextOfKin."BBF Entitlement" := NextOfKinApp."BBF Entitlement";
                        NextOfKin."BBF Entitlement Code" := NextOfKinApp."BBF Entitlement Code";
                        NextOfKin.Insert;
                    until NextOfKinApp.Next = 0;
                end;
                ImageData.Reset;
                ImageData.SetRange(ImageData."Member No", CustMembr."No.");
                if ImageData.Find('-') then
                    ImageData.DeleteAll;
                ImageData.Init;
                CalcFields(Picture, Signature);
                ImageData."ID Number" := CustMembr."ID No.";
                ImageData.Picture := Picture;
                ImageData.Signature := Signature;
                // ImageData."Sketch Map":="Sketch Map";
                ImageData."Member No" := CustMembr."No.";
                ImageData.Insert(true);

                AccountSignApp.Reset;
                AccountSignApp.SetRange(AccountSignApp."Account No", "No.");
                if AccountSignApp.Find('-') then begin
                    AccountSign.Reset;
                    AccountSign.SetRange("Account No", CustMembr."No.");
                    if AccountSign.Find('-') then
                        AccountSign.DeleteAll;
                    repeat

                        AccountSign.Init;
                        AccountSign."Entry No" := AccountSignApp."Entry No";
                        AccountSign."Account No" := CustMembr."No.";
                        AccountSign.Names := AccountSignApp.Names;
                        AccountSign."Date Of Birth" := AccountSignApp."Date Of Birth";
                        AccountSign."Staff/Payroll" := AccountSignApp."Staff/Payroll";
                        AccountSign."ID Number" := AccountSignApp."ID Number";
                        AccountSign.Signatory := AccountSignApp.Signatory;
                        AccountSign."Must Sign" := AccountSignApp."Must Sign";
                        AccountSign."Must be Present" := AccountSignApp."Must be Present";
                        AccountSignApp.CalcFields(AccountSignApp.Signature, AccountSignApp.Picture);
                        AccountSign.Picture := AccountSignApp.Picture;
                        AccountSign.Signature := AccountSignApp.Signature;
                        AccountSign."Expiry Date" := AccountSignApp."Expiry Date";
                        AccountSign.Type := AccountSignApp.Type;
                        AccountSign."Phone No" := AccountSignApp."Phone No";
                        AccountSign.Insert;

                        if AccountSignApp.Picture.Hasvalue then begin
                            Clear(AccountSignApp.Signature);
                            AccountSignApp.Modify;
                        end;

                        if AccountSignApp.Signature.Hasvalue then begin
                            Clear(AccountSignApp.Signature);
                            AccountSignApp.Modify;
                        end;
                    until AccountSignApp.Next = 0;
                end;

                //MEMBER AUTHORIZATIONS
                AccountAuthApp.Reset;
                AccountAuthApp.SetRange(AccountAuthApp."Account No", "No.");
                if AccountAuthApp.Find('-') then begin
                    AccountAuth.Reset;
                    AccountAuth.SetRange("Account No", CustMembr."No.");
                    if AccountAuth.Find('-') then
                        AccountAuth.DeleteAll;
                    if AccountAuthApp.UnAuthorize = true then
                        AccountAuthApp.Delete
                    else
                        repeat

                            AccountAuth.Init;
                            AccountAuth."Entry No" := AccountAuthApp."Entry No";
                            AccountAuth."Account No" := CustMembr."No.";
                            AccountAuth.Names := AccountAuthApp.Names;
                            AccountAuth."Date Of Birth" := AccountAuthApp."Date Of Birth";
                            AccountAuth."Apply Loans" := AccountAuthApp."Apply Loans";
                            AccountAuth."ID Number" := AccountAuthApp."ID Number";
                            AccountAuth."Make Withdrawals" := AccountAuthApp."Make Withdrawals";
                            AccountAuthApp.CalcFields(AccountAuthApp.Signature, AccountAuthApp.Picture);
                            AccountAuth.Picture := AccountAuthApp.Picture;
                            AccountAuth.Signature := AccountAuthApp.Signature;
                            AccountAuth.Insert;
                            if AccountAuthApp.Picture.Hasvalue then begin
                                Clear(AccountAuthApp.Signature);
                                AccountAuthApp.Modify;
                            end;

                            if AccountAuthApp.Signature.Hasvalue then begin
                                Clear(AccountAuthApp.Signature);
                                AccountAuthApp.Modify;
                            end;
                        until AccountAuthApp.Next = 0;
                end;
                //END MEMBER AUTHORIZATIONS


            end;
        end;
    end;


    procedure TrackerII(SavingsAccounts: Record "Savings Accounts")
    var
        GenJournalLine: Record "Gen. Journal Line";
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        JBatch: Code[20];
        LineNo: Integer;
        TCharges: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        STCharges: Decimal;
        STransactionCharges: Record "Transaction Charges";
        SChargeAmount: Decimal;
        STariffDetails: Record "Tiered Charges Lines";
        Gensetup: Record "General Set-Up";
        ChequeBookApplication: Record "Cheque Book Application";
    begin
        ReactivateDeactivateHeader.Reset;
        ReactivateDeactivateHeader.SetRange(ReactivateDeactivateHeader."No.", "No.");
        if ReactivateDeactivateHeader.Find('-') then begin
            if SavingsAccounts.Get("Account No.") then begin

                if xRec.Name <> Name then
                    SavingsAccounts.Validate(SavingsAccounts.Name, Name);
                if xRec."Account Status" <> "Account Status" then
                    SavingsAccounts.Status := "Account Status";//Allen 13/01/2025 SavingsAccounts.VALIDATE(SavingsAccounts.Status, "Account Status");
                if xRec.Blocked <> Blocked then
                    SavingsAccounts.Blocked := Blocked;//Allen 13/01/2025 SavingsAccounts.VALIDATE(SavingsAccounts.Blocked, Blocked);
                if xRec."Relationship Manager" <> "Relationship Manager" then
                    SavingsAccounts.Validate(SavingsAccounts."Relationship Manager", "Relationship Manager");
                if xRec."Mobile Phone No" <> "Mobile Phone No" then
                    SavingsAccounts.Validate(SavingsAccounts."Mobile Phone No", "Mobile Phone No");
                if xRec."Payroll/Staff No./Farm No." <> "Payroll/Staff No./Farm No." then
                    SavingsAccounts.Validate(SavingsAccounts."Payroll/Staff No./Farm No.", "Payroll/Staff No./Farm No.");
                if xRec."ID No." <> "ID No." then
                    SavingsAccounts.Validate(SavingsAccounts."ID No.", "ID No.");
                if xRec."Passport No." <> "Passport No." then
                    SavingsAccounts.Validate(SavingsAccounts."Passport No.", "Passport No.");
                if xRec."Date of Birth" <> "Date of Birth" then
                    SavingsAccounts.Validate(SavingsAccounts."Date of Birth", "Date of Birth");
                if xRec."Marital Status" <> "Marital Status" then
                    SavingsAccounts.Validate(SavingsAccounts."Marital Status", "Marital Status");
                if xRec."Group Account No." <> "Group Account No." then
                    SavingsAccounts.Validate(SavingsAccounts."Group Account No", "Group Account No.");
                if xRec."Pledge Amount" <> "Pledge Amount" then
                    SavingsAccounts.Validate(SavingsAccounts."Pledge Amount", "Pledge Amount");

                if xRec."Company Registration No." <> "Company Registration No." then
                    SavingsAccounts.Validate(SavingsAccounts."Company Registration No.", "Company Registration No.");
                if xRec."Signing Instructions" <> "Signing Instructions" then
                    SavingsAccounts."Signing Instructions" := "Signing Instructions";
                if xRec."FD Duration" <> "FD Duration" then
                    SavingsAccounts."FD Duration" := "FD Duration";
                if xRec."FD Maturity Date" <> "FD Maturity Date" then
                    SavingsAccounts."FD Maturity Date" := "FD Maturity Date";
                if xRec."Fixed Deposit Amount" <> "Fixed Deposit Amount" then
                    SavingsAccounts."Fixed Deposit Amount" := "Fixed Deposit Amount";
                if xRec."Fixed Deposit cert. no" <> "Fixed Deposit cert. no" then
                    SavingsAccounts."Fixed Deposit cert. no" := "Fixed Deposit cert. no";
                if xRec."Fixed Deposit Status" <> "Fixed Deposit Status" then
                    SavingsAccounts."Fixed Deposit Status" := "Fixed Deposit Status";
                if xRec."Fixed Deposit Type" <> "Fixed Deposit Type" then
                    SavingsAccounts."Fixed Deposit Type" := "Fixed Deposit Type";
                if xRec."Neg. Interest Rate" <> "Neg. Interest Rate" then
                    SavingsAccounts."Neg. Interest Rate" := "Neg. Interest Rate";
                if xRec."Savings Account No." <> "Savings Account No." then
                    SavingsAccounts."Savings Account No." := "Savings Account No.";

                if xRec."Birth Certificate No." <> "Birth Certificate No." then
                    SavingsAccounts."Birth Certificate No." := "Birth Certificate No.";
                if xRec."Parent Account No." <> "Parent Account No." then
                    SavingsAccounts."Parent Account No." := "Parent Account No.";

                if xRec."Product Type" <> "Product Type" then
                    SavingsAccounts."Product Type" := "Product Type";
                if xRec."Product Name" <> "Product Name" then
                    SavingsAccounts."Product Name" := "Product Name";
                if xRec."Product Category" <> "Product Category" then
                    SavingsAccounts."Product Category" := "Product Category";

                if xRec."Group Account No." <> "Group Account No." then
                    SavingsAccounts."Group Account No" := "Group Account No.";
                if xRec."Company Registration No." <> "Company Registration No." then
                    SavingsAccounts."Company Registration No." := "Company Registration No.";

                if xRec.Hide <> Hide then
                    SavingsAccounts.Hide := Hide;
                if xRec."Enable Sweeping" <> "Enable Sweeping" then
                    SavingsAccounts."Enable Sweeping" := "Enable Sweeping";
                //    IF xRec."Bank Account No."<>"Bank Account No." THEN
                //      SavingsAccounts."External Account No":="Bank Account No.";
                //    IF xRec."Branch Code"<>"Branch Code" THEN
                //      SavingsAccounts."Bank Code":="Branch Code";

                if xRec.Occupation <> Occupation then
                    SavingsAccounts.Occupation := Occupation;

                if xRec."Business Location" <> "Business Location" then
                    SavingsAccounts."Business Location" := "Business Location";
                if xRec."Business Postal Address" <> "Business Postal Address" then
                    SavingsAccounts."Business Postal Address" := "Business Postal Address";
                if xRec."Signing Instructions" <> "Signing Instructions" then
                    SavingsAccounts."Signing Instructions" := "Signing Instructions";

                if xRec."License No" <> "License No" then
                    SavingsAccounts."License No" := "License No";
                if xRec."Signature Authority/Mandate" <> "Signature Authority/Mandate" then
                    SavingsAccounts."Signature Authority/Mandate" := "Signature Authority/Mandate";


                if xRec."Post Code" <> "Post Code" then
                    SavingsAccounts.Validate(SavingsAccounts."Post Code", "Post Code");
                if xRec.City <> City then
                    SavingsAccounts.Validate(SavingsAccounts.City, City);
                if xRec.County <> County then
                    SavingsAccounts.Validate(SavingsAccounts.County, County);
                if xRec."Phone No." <> "Phone No." then
                    SavingsAccounts.Validate(SavingsAccounts."Phone No.", "Phone No.");
                if xRec."E-Mail" <> "E-Mail" then
                    SavingsAccounts.Validate(SavingsAccounts."E-Mail", "E-Mail");
                if xRec."Current Address" <> "Current Address" then
                    SavingsAccounts.Validate(SavingsAccounts."Current Address", "Current Address");

                if xRec."Employer Code" <> "Employer Code" then
                    SavingsAccounts.Validate(SavingsAccounts."Employer Code", "Employer Code");
                if xRec."Global Dimension 1 Code" <> "Global Dimension 1 Code" then
                    SavingsAccounts.Validate(SavingsAccounts."Global Dimension 1 Code", "Global Dimension 1 Code");
                if xRec."Global Dimension 2 Code" <> "Global Dimension 2 Code" then
                    SavingsAccounts.Validate(SavingsAccounts."Global Dimension 2 Code", "Global Dimension 2 Code");
                if xRec.County <> County then
                    SavingsAccounts.Validate(SavingsAccounts.County, County);
                if xRec."Recruited by Type" <> "Recruited by Type" then
                    SavingsAccounts.Validate(SavingsAccounts."Recruited by Type", "Recruited by Type");
                if xRec."Recruited By" <> "Recruited By" then
                    SavingsAccounts.Validate(SavingsAccounts."Recruited By", "Recruited By");
                if xRec."Block Reason" <> "Block Reason" then
                    SavingsAccounts.Validate(SavingsAccounts."Block Reason", "Block Reason");
                if xRec."Signature Authority/Mandate" <> "Signature Authority/Mandate" then
                    SavingsAccounts.Validate(SavingsAccounts."Signature Authority/Mandate", "Signature Authority/Mandate");


                //IF (xRec."Account Status"=xRec."Account Status"::Dormant) AND ("Account Status"="Account Status"::Active) THEN
                //      BEGIN
                //           //Destination Charges
                //MESSAGE('Here');
                //Charges

                if "Charege Transaction Type" <> '' then begin
                    TCharges := 0;
                    ChargeAmount := 0;
                    Temp.Get(UserId);
                    Temp.TestField("Cashier Journal Batch");
                    Temp.TestField("Cashier Journal Template");
                    Jtemplate := Temp."Cashier Journal Template";
                    JBatch := Temp."Cashier Journal Batch";

                    TransactionCharges.Reset;
                    TransactionCharges.SetRange(TransactionCharges."Transaction Type", "Charege Transaction Type");
                    if TransactionCharges.Find('-') then begin

                        LineNo := LineNo + 10000;
                        ChargeAmount := 0;
                        ChargeAmount := TransactionCharges."Charge Amount";
                    end;
                    //ERROR(FORMAT(ChargeAmount));
                    LineNo := LineNo + 10000;
                    GenJournalLine.Init;
                    GenJournalLine."Journal Template Name" := Jtemplate;
                    GenJournalLine."Journal Batch Name" := JBatch;
                    GenJournalLine."Document No." := CopyStr(Rec."No.", 1, 14);
                    GenJournalLine."Line No." := LineNo;
                    GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                    GenJournalLine."Account No." := "Account No.";
                    //GenJournalLine."External Document No.":="ID No";
                    GenJournalLine.Validate(GenJournalLine."Account No.");
                    GenJournalLine."Posting Date" := Today;
                    GenJournalLine.Description := TransactionCharges.Description;
                    GenJournalLine.Validate(GenJournalLine."Currency Code");
                    GenJournalLine.Amount := ChargeAmount;
                    GenJournalLine.Validate(GenJournalLine.Amount);
                    GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                    GenJournalLine."Bal. Account No." := TransactionCharges."G/L Account";
                    GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                    if UserSetup.Get(UserId) then begin
                        GenJournalLine."Shortcut Dimension 1 Code" := UserSetup."Global Dimension 1 Code";
                    end;
                    //GenJournalLine."Shortcut Dimension 1 Code":="Global Dimension 1 Code";
                    GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                    GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                    if GenJournalLine.Amount <> 0 then
                        GenJournalLine.Insert;

                    if (TransactionCharges."Recover Excise Dutys" = true) then begin
                        //Excise Duty
                        //   ERROR(FORMAT(ChargeAmount));
                        Gensetup.Get();
                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := CopyStr("No.", 1, 14);
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                        GenJournalLine."Account No." := "Account No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'Excise Duty';
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := (ChargeAmount * Gensetup."Excise Duty (%)") * 0.01;
                        //MESSAGE(FORMAT(GenJournalLine.Amount));
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        //GenJournalLine."Bal. Account No.":=Gensetup."Excise Duty G/L";
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        if UserSetup.Get(UserId) then begin
                            GenJournalLine."Shortcut Dimension 1 Code" := UserSetup."Global Dimension 1 Code";
                        end;
                        // GenJournalLine."Shortcut Dimension 1 Code":="Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Document No." := CopyStr("No.", 1, 14);
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Account Type" := GenJournalLine."account type"::Vendor;
                        GenJournalLine."Account No." := 'VEND0108';//"Account No.";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'Excise Duty';
                        GenJournalLine.Validate(GenJournalLine."Currency Code");
                        GenJournalLine.Amount := -(ChargeAmount * Gensetup."Excise Duty (%)") * 0.01;
                        //MESSAGE(FORMAT(GenJournalLine.Amount));
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                        // GenJournalLine."Bal. Account No.":=Gensetup."Excise Duty G/L";
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := "Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := "Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                    end;
                    //end of destination charges
                    GenJournalLine.Reset;
                    GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                    GenJournalLine.SetRange("Journal Batch Name", JBatch);
                    if GenJournalLine.Find('-') then begin
                        Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                    end;
                end;
                SavingsAccounts.Modify;
                if Blocked = Blocked::" " then begin
                    if SavingsAccounts.Get("Account No.") then begin
                        SavingsAccounts.Blocked := Blocked;
                        SavingsAccounts.Modify;
                    end;
                end;
            end;
        end;
    end;

    local procedure GetSignatory()
    begin
        SignatoryApplication.Reset;
        SignatoryApplication.SetRange("Account No", "No.");
        if SignatoryApplication.Find('-') then
            SignatoryApplication.DeleteAll;


        AccountSignatories.Reset;
        AccountSignatories.SetRange(AccountSignatories."Account No", "Member No.");
        if AccountSignatories.Find('-') then begin
            repeat
                EntryNo += 1;
                SignatoryApplication.Init;
                SignatoryApplication."Account No" := "No.";
                SignatoryApplication."Entry No" := EntryNo;
                SignatoryApplication."Member No." := "Member No.";
                SignatoryApplication."ID Number" := AccountSignatories."ID Number";
                SignatoryApplication."Phone No" := AccountSignatories."Phone No";
                SignatoryApplication."Date Of Birth" := AccountSignatories."Date Of Birth";
                SignatoryApplication.Signatory := AccountSignatories.Signatory;
                AccountSignatories.CalcFields(AccountSignatories.Signature, AccountSignatories.Picture);
                SignatoryApplication.Signature := AccountSignatories.Signature;
                SignatoryApplication.Picture := AccountSignatories.Picture;
                SignatoryApplication."Must be Present" := AccountSignatories."Must be Present";
                SignatoryApplication."Must Sign" := AccountSignatories."Must Sign";
                SignatoryApplication.Names := AccountSignatories.Names;
                SignatoryApplication."Staff/Payroll" := AccountSignatories."Staff/Payroll";
                SignatoryApplication.Type := AccountSignatories.Type;
                SignatoryApplication."Expiry Date" := AccountSignatories."Expiry Date";
                SignatoryApplication.Insert;

            until AccountSignatories.Next = 0;
        end;
    end;


    procedure GetNextofkin()
    begin
        NextOfKinApp.Reset;
        NextOfKinApp.SetRange("Account No", "No.");
        if NextOfKinApp.Find('-') then
            NextOfKinApp.DeleteAll;

        NextOfKin.Reset;
        NextOfKin.SetRange(NextOfKin."Account No", "Member No.");
        if NextOfKin.Find('-') then begin
            repeat

                NextOfKinApp.Init;
                NextOfKinApp."Entry No." := NextOfKin."Entry No.";
                NextOfKinApp."Account No" := "No.";
                NextOfKinApp.Name := NextOfKin.Name;
                NextOfKinApp.Relationship := NextOfKin.Relationship;
                NextOfKinApp.Beneficiary := NextOfKin.Beneficiary;
                NextOfKinApp."Date of Birth" := NextOfKin."Date of Birth";
                NextOfKinApp.Address := NextOfKin.Address;
                NextOfKinApp.Telephone := NextOfKin.Telephone;
                NextOfKinApp.Fax := NextOfKin.Fax;
                NextOfKinApp.Email := NextOfKin.Email;
                NextOfKinApp."ID No." := NextOfKin."ID No.";
                NextOfKinApp."%Allocation" := NextOfKin."%Allocation";
                NextOfKinApp.Type := NextOfKin.Type;
                NextOfKinApp."BBF Entitlement" := NextOfKin."BBF Entitlement";
                NextOfKinApp."BBF Entitlement Code" := NextOfKin."BBF Entitlement Code";
                NextOfKinApp.Insert;
            until NextOfKin.Next = 0;
        end;
    end;

    local procedure GetMemberAuthorisations()
    begin
        AccountAuthApp.Reset;
        AccountAuthApp.SetRange("Account No", "No.");
        if AccountAuthApp.Find('-') then
            AccountAuthApp.DeleteAll;


        AccountAuth.Reset;
        AccountAuth.SetRange(AccountAuth."Account No", "Member No.");
        if AccountAuth.Find('-') then begin
            repeat
                EntryNo += 1;
                AccountAuthApp.Init;
                AccountAuthApp."Entry No" := AccountAuth."Entry No";
                AccountAuthApp."Account No" := "No.";
                AccountAuthApp.Names := UpperCase(AccountAuth.Names);
                AccountAuthApp."Date Of Birth" := AccountAuth."Date Of Birth";
                AccountAuthApp."ID Number" := AccountAuth."ID Number";
                AccountAuthApp."Apply Loans" := AccountAuth."Apply Loans";
                AccountAuthApp."Make Withdrawals" := AccountAuth."Make Withdrawals";
                AccountAuth.CalcFields(AccountAuth.Signature, AccountAuth.Picture);
                AccountAuthApp.Picture := AccountAuth.Picture;
                AccountAuthApp.Signature := AccountAuth.Signature;
                AccountAuthApp.Insert;
            until AccountAuth.Next = 0;
        end;
    end;
}
