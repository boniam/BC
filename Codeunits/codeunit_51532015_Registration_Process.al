#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Codeunit 51532015 "Registration Process"
{

    trigger OnRun()
    begin
    end;

    var
        EntrNo: Integer;
        DocumentType: Option;
        SingleMultiple: Option;
        SavingsAccounts: Record "Savings Accounts";
        SendSMS: Codeunit SendSms;
        SourceType: Option "New Member","New Account","Loan Account Approval","Deposit Confirmation","Cash Withdrawal Confirm","Loan Application","Loan Appraisal","Loan Guarantors","Loan Rejected","Loan Posted","Loan defaulted","Salary Processing","Teller Cash Deposit"," Teller Cash Withdrawal","Teller Cheque Deposit","Fixed Deposit Maturity","InterAccount Transfer","Account Status","Status Order","EFT Effected"," ATM Application Failed","ATM Collection",MSACCO,"Member Changes";
        Text002: label 'You have been approved as a member at  ';
        Text003: label 'Your Member No. is  ';
        Text004: label 'Your application has been approved by  ';
        Text005: label 'Your Account No. is  ';
        Text006: label 'This application has not been approved.';
        Text007: label 'Are you sure you want to convert this application to membership?';
        Text008: label 'Member No. %1 created successfully.';
        Cust: Record Members;
        PeriodInteg: Integer;
        POSTJOURNAL: Codeunit "Journal Posting";
        OptionTransactionTypes: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        OptionsAccounts: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        OptionsAccounts1: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;


    procedure MemberRegistration(MemberApplication: Record "Member Application")
    var
        LineNo: Integer;
        EntrNo: Integer;
        UserId: Text[50];
        Cust: Record Members;
        Accounts: Record Vendor;
        NextOfKinApp: Record "Next of KIN Application";
        NextOfKin: Record "Next of KIN";
        AccountSignApp: Record "Signatory Application";
        AccountSign: Record "Account Signatories";
        GenSetUp: Record "General Set-Up";
        ImageData: Record "Image Data";
        DefaultSavAccReg: Record "Savings Account Registration";
        SavingsAcc: Record "Savings Accounts";
        ProductFactory: Record "Product Factory";
        IDNumber: Code[20];
        CustMembrDocuments: Record "Application Documents";
        Suffix: Integer;
        SuffixText: Text;
        CustSocialListenSite: Record "Social Listening Sites App.";
        CompanyInformation: Record "Company Information";
        GeneralSetUp: Record "General Set-Up";
        Factory: Record "Product Factory";
        GenJournalLine: Record "Gen. Journal Line";
        Temp: Record "Banking User Template";
        Jtemplate: Code[30];
        JBatch: Code[30];
        UserSetup: Record "User Setup";
        Text0001: Label 'Ensure the Cashier Journal Template is set up in Banking User Setup';
        Text0002: Label 'Ensure the Cashier Journal Batch is set up in Banking User Setup';
        AccountNo: Code[50];
        MemberCategory: Record "Member Category";
        IncrementNo: Code[50];
        CustNoS: Code[50];
        VirtualRegistrations: Record "Agency Virtual Registrations";
        AgentBiometricData: Record "Agent Biometric Data";
        Text0003: Label 'Kindly wait for IPRS approval,IPRS status is %1.';
        // IPRS posting helpers
        IPRSGLAccNo: Code[50];
        IPRSVendorNo: Code[50];
        AmountIPRS: Decimal;
    begin
        // get current user id for reading posting template/batch
        UserId := USERID;

        // Load general setup once
        GeneralSetUp.Get();
        CompanyInformation.Get();

        // --- CUSTOMER CREATION (unchanged, copied from original) ---
        CustNoS := '';
        Cust."Single Party/Multiple" := MemberApplication."Single Party/Multiple/Business";
        Cust."Old Member No." := Cust."Old Member No.";
        Cust."Associated Member No." := MemberApplication."Associated Member No.";
        Cust."First Name" := UpperCase(MemberApplication."First Name");
        Cust."Second Name" := UpperCase(MemberApplication."Second Name");
        Cust."Last Name" := UpperCase(MemberApplication."Last Name");
        Cust.Name := UpperCase(MemberApplication.Name);
        Cust."Registration Date" := Today;
        Cust."ID No." := MemberApplication."ID No.";
        Cust."Passport No." := MemberApplication."Passport No.";
        Cust.County := MemberApplication.City;
        Cust."Phone No." := MemberApplication."Phone No.";
        Cust."Mobile Phone No" := MemberApplication."Mobile Phone No";
        Cust."Current Address" := MemberApplication."Current Address";
        Cust."Post Code" := MemberApplication."Post Code";
        Cust.City := MemberApplication.City;
        Cust."Recruited by Type" := MemberApplication."Recruited by Type";
        Cust."Recruited By Name" := MemberApplication."Recruited By Name";
        Cust."Relationship Manager" := MemberApplication."Relationship Manager";
        Cust.Nationality := MemberApplication.Nationality;
        Cust."Date of Birth" := MemberApplication."Date of Birth";
        Cust."Birth Certificate No." := MemberApplication."Birth Certificate No.";
        Cust."Marital Status" := MemberApplication."Marital Status";
        Cust."Member Segment" := MemberApplication."Member Segment";
        Cust."Member Category" := MemberApplication."Member Category";
        Cust.Status := Cust.Status::Active;
        Cust."Electrol Zone" := MemberApplication."Electrol Zone";
        Cust."Electrol Zone Descr." := MemberApplication."Electrol Zone Descr.";
        Cust."Area Service Center" := MemberApplication."Area Service Center";
        Cust."Responsibility Center" := MemberApplication."Responsibility Center";
        Cust."Employer Code" := MemberApplication."Employer Code";
        Cust."Home Address" := MemberApplication."Home Address";
        Cust."Payroll/Staff No./Farm No." := MemberApplication."Payroll/Staff No./Farm No.";
        Cust."Recruited By" := MemberApplication."Recruited By";
        Cust."Marital Status" := MemberApplication."Marital Status";
        Cust."Customer Type" := MemberApplication."Customer Type";
        Cust.Gender := MemberApplication.Gender;
        Cust."Dividend Payment Method" := MemberApplication."Dividend Payment Method";
        Cust."Type of Business" := MemberApplication."Type of Business";
        Cust."Other Business Type" := MemberApplication."Other Business Type";
        Cust."No Group Members" := MemberApplication."No of members";
        Cust."Ownership Type" := MemberApplication."Ownership Type";
        Cust."Other Account Type" := MemberApplication."Other Account Type";
        Cust."Nature of Business" := MemberApplication."Nature of Business";
        Cust."Company Registration No." := MemberApplication."Company Registration No.";
        Cust."Date of Business Reg." := MemberApplication."Date of Business Reg.";
        Cust."Business/Group Location" := MemberApplication."Business/Group Location";
        Cust."Employer Type" := MemberApplication."Employer Type";
        Cust."Nature of Business" := MemberApplication."Nature of Business";
        Cust."Business Location" := MemberApplication."Business Location";
        Cust."Type of Farming" := MemberApplication."Type of Farming";
        Cust."Account Amount" := MemberApplication."Account Amount";
        Cust."Plot/Bldg/Street/Road" := MemberApplication."Plot/Bldg/Street/Road";
        Cust."Group Account" := MemberApplication."Group Account";
        Cust."Group Type" := MemberApplication."Group Type";
        Cust.Type := MemberApplication.Type;
        Cust."Group Account No." := MemberApplication."Group Account No.";
        Cust."Bank Code" := MemberApplication."Bank Code";
        Cust."Branch Code" := MemberApplication."Branch Code";
        Cust."Single Party/Multiple" := MemberApplication."Single Party/Multiple/Business";
        Cust."Bank Account No." := MemberApplication."Bank Account No.";
        Cust."Application No." := MemberApplication."No.";
        Cust."Global Dimension 1 Code" := MemberApplication."Global Dimension 1 Code";
        Cust."Global Dimension 2 Code" := MemberApplication."Global Dimension 2 Code";
        Cust."Tax Exempted" := MemberApplication."Tax Exempted";
        Cust."Created By" := MemberApplication."Created By";
        Cust."E-Mail" := MemberApplication."E-Mail";
        Cust.Salutation := MemberApplication.Salutation;
        Cust."Nearest Land Mark" := MemberApplication."Nearest Land Mark";
        Cust."Buying Centre" := MemberApplication."Buying Centre";
        Cust."Buying Centre Name" := MemberApplication."Buying Centre Name";
        Cust."Account Category" := MemberApplication."Account Category";
        Cust."Read/Write" := MemberApplication."Read/Write";
        Cust."Appointment Date" := MemberApplication."Appointment Date";
        Cust."Terms of Employment" := MemberApplication."Terms of Employment";
        Cust.Factory := MemberApplication.Factory;
        Cust."Factory Name" := MemberApplication."Factory Name";
        Cust."Administrative Location" := MemberApplication."Administrative Location";
        Cust."Administrative Sub-Location" := MemberApplication."Administrative Sub-Location";
        Cust."Administrative Village" := MemberApplication."Administrative Village";
        Cust.Unit := MemberApplication.Unit;
        Cust.Acreage := MemberApplication.Acreage;
        Cust."Business/Group Location" := MemberApplication."Business/Group Location";
        Cust."Business Address" := MemberApplication."Business Address";
        Cust."Business Email Address" := MemberApplication."Business Email Address";
        Cust."Business Licence No." := MemberApplication."Business Licence No.";
        Cust."Business Name" := MemberApplication."Business Name";
        Cust."Business Phone No." := MemberApplication."Business Phone No.";
        Cust."Business PIN No." := MemberApplication."Business PIN No.";
        Cust."Type of Business" := MemberApplication."Type of Business";

        if MemberApplication.Source = MemberApplication.Source::Agency then begin
            Cust."BSS Registered" := true;
            if VirtualRegistrations.Get(MemberApplication."ID No.") then begin
                Cust."ID No." := VirtualRegistrations."ID/Passport";
                Cust.Name := VirtualRegistrations."Full Names";
                case VirtualRegistrations.Gender of
                    VirtualRegistrations.Gender::Male:
                        Cust.Gender := Cust.Gender::Male;
                    VirtualRegistrations.Gender::Female:
                        Cust.Gender := Cust.Gender::Female;
                end;
                Cust."First Name" := VirtualRegistrations."First Name";
                Cust."Second Name" := VirtualRegistrations."Second Name";
                Cust."Last Name" := VirtualRegistrations."Last Name";
                Cust."Date of Birth" := VirtualRegistrations."IPRS Date Of Birth";
            end;
        end;

        Cust.Insert(true);
        //.

        MemberApplication.CalcFields(Signature, Picture, "Sketch Map");

        case MemberApplication."Single Party/Multiple/Business" of
            MemberApplication."single party/multiple/business"::Single:
                begin
                    if MemberApplication."ID No." = '' then
                        IDNumber := MemberApplication."Passport No."
                    else
                        IDNumber := MemberApplication."ID No.";

                    ImageData."ID Number" := IDNumber;
                    ImageData.Picture := MemberApplication.Picture;
                    ImageData.Signature := MemberApplication.Signature;
                    ImageData."Sketch Map" := MemberApplication."Sketch Map";
                    ImageData."Member No" := Cust."No.";
                    if MemberApplication.Source = MemberApplication.Source::Agency then
                        if AgentBiometricData.Get(IDNumber) then begin
                            AgentBiometricData.CalcFields(FingerFour, FingerOne, FingerThree, FingerTwo);
                            ImageData.FingerOne := AgentBiometricData.FingerOne;
                            ImageData.FingerTwo := AgentBiometricData.FingerTwo;
                            ImageData.FingerThree := AgentBiometricData.FingerThree;
                            ImageData.FingerFour := AgentBiometricData.FingerFour;
                        end;
                    ImageData.Insert(true);
                end;

            MemberApplication."single party/multiple/business"::Multiple, MemberApplication."single party/multiple/business"::Business:
                begin
                    if MemberApplication."Company Registration No." = '' then
                        IDNumber := MemberApplication."P.I.N Number"
                    else
                        IDNumber := MemberApplication."Company Registration No.";

                    ImageData."ID Number" := IDNumber;
                    ImageData.Picture := MemberApplication.Picture;
                    ImageData.Signature := MemberApplication.Signature;
                    ImageData."Sketch Map" := MemberApplication."Sketch Map";
                    ImageData."Member No" := Cust."No.";
                    ImageData.Insert(true);
                end;
        end;

        if MemberApplication.Picture.Hasvalue then begin
            Clear(MemberApplication.Picture);
            MemberApplication.Modify;
        end;

        if MemberApplication.Signature.Hasvalue then begin
            Clear(MemberApplication.Signature);
            MemberApplication.Modify;
        end;

        if MemberApplication."Sketch Map".Hasvalue then begin
            Clear(MemberApplication."Sketch Map");
            MemberApplication.Modify;
        end;

        NextOfKinApp.Reset;
        NextOfKinApp.SetRange(NextOfKinApp."Account No", MemberApplication."No.");
        if NextOfKinApp.Find('-') then begin
            repeat
                NextOfKin.Init;
                NextOfKin."Entry No." := NextOfKinApp."Entry No.";
                NextOfKin."Account No" := Cust."No.";
                NextOfKin.Name := UpperCase(NextOfKinApp.Name);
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

        AccountSignApp.Reset;
        AccountSignApp.SetRange(AccountSignApp."Account No", MemberApplication."No.");
        if AccountSignApp.Find('-') then begin
            repeat
                AccountSign.Init;
                AccountSign."Entry No" := AccountSignApp."Entry No";
                AccountSign."Account No" := Cust."No.";
                AccountSign.Names := UpperCase(AccountSignApp.Names);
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
                AccountSign."Phone No" := AccountSignApp."Phone No";
                AccountSign.Type := AccountSignApp.Type;

                AccountSign."Can Apply Loan" := AccountSignApp."Can Apply Loan";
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
        Temp.Get(Database.UserId);
        // if Temp.find('-') then begin

        Jtemplate := Temp."Accrual. Fee.Journal Template";
        JBatch := Temp."Accrual. Fee. Journal Batch";
        if Jtemplate = '' then
            Error(Text0001);
        if JBatch = '' then
            Error(Text0002);
        // end else begin
        Jtemplate := 'GENERAL';
        JBatch := 'DEFAULT';
        GenJournalLine.Reset;
        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
        GenJournalLine.SetRange("Journal Batch Name", JBatch);
        GenJournalLine.DeleteAll;
        DefaultSavAccReg.Reset;
        DefaultSavAccReg.SetRange(DefaultSavAccReg."No.", MemberApplication."No.");
        if DefaultSavAccReg.Find('-') then begin

            repeat
                if ProductFactory.Get(DefaultSavAccReg."Product Type") then
                    SavingsAcc.Init;
                SuffixText := ProductFactory."Account No. Suffix" + Format(Suffix);
                if StrLen(SuffixText) = 3 then
                    SuffixText := CopyStr(SuffixText, 2);
                if StrLen(SuffixText) = 4 then
                    SuffixText := CopyStr(SuffixText, 3);
                if StrLen(SuffixText) = 5 then
                    SuffixText := CopyStr(SuffixText, 4);
                SavingsAcc."No." := ProductFactory."Account No. Prefix" + Cust."No." + ProductFactory."Account No. Suffix";
                SavingsAcc.Validate(SavingsAcc.Name, Cust.Name);
                SavingsAcc."ID No." := MemberApplication."ID No.";
                SavingsAcc."Passport No." := MemberApplication."Passport No.";
                SavingsAcc."Pledge Amount" := DefaultSavAccReg."Pledge Amount";
                SavingsAcc."Customer Posting Group" := ProductFactory."Product Posting Group";
                SavingsAcc.County := MemberApplication.City;
                SavingsAcc."Phone No." := MemberApplication."Phone No.";
                SavingsAcc."Mobile Phone No" := MemberApplication."Mobile Phone No";
                SavingsAcc."Current Address" := MemberApplication."Current Address";
                SavingsAcc."Post Code" := MemberApplication."Post Code";
                SavingsAcc.City := MemberApplication.City;
                SavingsAcc.Status := SavingsAcc.Status::Active;
                SavingsAcc."Country/Region Code" := MemberApplication.Nationality;
                SavingsAcc."Home Address" := MemberApplication."Home Address";
                SavingsAcc."Registration Date" := Today;
                SavingsAcc."Recruited by Type" := MemberApplication."Recruited by Type";
                SavingsAcc."Signature Authority/Mandate" := MemberApplication."Signature Authority/Mandate";
                SavingsAcc."Relationship Manager" := MemberApplication."Relationship Manager";
                SavingsAcc."Date of Birth" := MemberApplication."Date of Birth";
                SavingsAcc."Birth Certificate No." := MemberApplication."Birth Certificate No.";
                SavingsAcc."Payroll/Staff No./Farm No." := MemberApplication."Payroll/Staff No./Farm No.";
                SavingsAcc."Recruited By" := MemberApplication."Recruited By";
                SavingsAcc.Gender := MemberApplication.Gender;
                SavingsAcc."Member Category" := MemberApplication."Member Category";
                SavingsAcc."Marital Status" := MemberApplication."Marital Status";
                SavingsAcc."Old Member No." := MemberApplication."Old Member No.";
                SavingsAcc."Associated Member No." := MemberApplication."Associated Member No.";
                SavingsAcc."Responsibility Center" := MemberApplication."Responsibility Center";
                SavingsAcc."Company Registration No." := MemberApplication."Company Registration No.";
                SavingsAcc."Employer Code" := MemberApplication."Employer Code";
                SavingsAcc."Single Party/Multiple/Business" := MemberApplication."Single Party/Multiple/Business";
                SavingsAcc."Global Dimension 1 Code" := MemberApplication."Global Dimension 1 Code";
                SavingsAcc."Global Dimension 2 Code" := MemberApplication."Global Dimension 2 Code";
                SavingsAcc."Group Account No" := MemberApplication."Group Account No.";
                SavingsAcc."Created By" := MemberApplication."Created By";
                if ProductFactory.Get(DefaultSavAccReg."Product Type") then begin
                    if not ProductFactory."Loan Disbursement Account" then
                        SavingsAcc."Loan Disbursement Account" := false
                    else
                        SavingsAcc."Loan Disbursement Account" := true;
                    SavingsAcc."Product Category" := ProductFactory."Product Category";
                    SavingsAcc."Can Guarantee Loan" := ProductFactory."Can Guarantee Loan";
                end;
                SavingsAcc."Product Type" := DefaultSavAccReg."Product Type";
                SavingsAcc."Product Name" := DefaultSavAccReg."Product Name";
                SavingsAcc."Member No." := Cust."No.";
                SavingsAcc.Insert;

                // ---------------------------
                // Prepare user posting template/batch (always do this before creating lines)
                // ---------------------------
                /// Temp.Reset();

                // end;
                // --- Accrue Registration Fee (existing logic) ---
                if CompanyInformation."Accrue Registration Fee" = true then begin
                    if ProductFactory."Product Category" = ProductFactory."product category"::"Registration Fee" then begin
                        // Clear any existing lines in the chosen template/batch (original behaviour)


                        AccountNo := SavingsAcc."No.";
                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Document No." := AccountNo;
                        GenJournalLine."Account Type" := GenJournalLine."Account Type"::Savings;
                        GenJournalLine."Account No." := AccountNo;
                        GenJournalLine."External Document No." := AccountNo;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'Registration Fee ' + AccountNo;
                        GenJournalLine.Amount := GeneralSetUp."Registration Fee";
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."Bal. Account Type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := ProductFactory."Accrual Fee Acc. (Income)";
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := MemberApplication."Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := MemberApplication."Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;


                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Document No." := AccountNo;
                        GenJournalLine."Account Type" := GenJournalLine."Account Type"::"G/L Account";
                        GenJournalLine."Account No." := ProductFactory."Accrual Fee Acc. (Income)";//AccountNo;
                        GenJournalLine."External Document No." := AccountNo;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'Registration Fee ' + AccountNo;
                        GenJournalLine.Amount := -GeneralSetUp."Registration Fee";
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Bal. Account Type" := GenJournalLine."Bal. Account Type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := ProductFactory."Accrual Fee Acc. (Income)";
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := MemberApplication."Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := MemberApplication."Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;
                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                        GenJournalLine.SetRange("Journal Batch Name", JBatch);
                        IF GenJournalLine.FIND('-') THEN BEGIN
                            // Using existing wrapper to post
                            IF (Jtemplate <> '') AND (JBatch <> '') THEN begin
                                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                            END;
                        END;
                    end;
                end;

                // ---------------------------
                // IPRS Registered Members Charge (safe & balanced)
                // ---------------------------
                if DefaultSavAccReg."Product Type" = 'SAVINGS' then begin
                    if (MemberApplication."Processed Status" = MemberApplication."processed status"::Processed) then begin
                        // Ensure posting template/batch is available (already loaded above, but re-checking is harmless)
                        // Temp.Reset();
                        Temp.Get(Database.UserId);
                        //if Temp.find('-') then begin
                        Jtemplate := Temp."Accrual. Fee.Journal Template";
                        JBatch := Temp."Accrual. Fee. Journal Batch";
                        if Jtemplate = '' then
                            Error(Text0001);
                        if JBatch = '' then
                            Error(Text0002);
                        // end else begin
                        Jtemplate := 'GENERAL';
                        JBatch := 'DEFAULT';
                        // end;
                        // remove prior lines if intended (matches original behavior)
                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                        GenJournalLine.SetRange("Journal Batch Name", JBatch);
                        GenJournalLine.DeleteAll;

                        // read IPRS config
                        GeneralSetUp.TestField("IPRS Charge Account");
                        AmountIPRS := GeneralSetUp."IPRS Charge";
                        IPRSGLAccNo := GeneralSetUp."IPRS Charge Account";
                        IPRSVendorNo := GeneralSetUp."IPRS Vendor Account";
                        IF IPRSVendorNo = '' THEN
                            IPRSVendorNo := 'VEND0123'; // fallback if you rely on this legacy value

                        AccountNo := SavingsAcc."No.";

                        // --- SAFE PATTERN: create ONE line with Bal. Account -> BC will create counterpart automatically.
                        // 1) Charge member (Savings) and balance to IPRS G/L accrual account
                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Document No." := AccountNo;
                        GenJournalLine."Account Type" := GenJournalLine."Account Type"::Savings;
                        GenJournalLine."Account No." := AccountNo;
                        GenJournalLine."External Document No." := AccountNo;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'IPRS Charge: ' + AccountNo;
                        GenJournalLine.Amount := AmountIPRS; // positive amount (debit the savings)
                        //GenJournalLine.Validate(GenJournalLine.Amount);
                        // Balance to G/L accrual account (must not be empty)
                        GenJournalLine."Bal. Account Type" := GenJournalLine."Bal. Account Type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := IPRSGLAccNo;
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := SavingsAcc."Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := SavingsAcc."Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        IF GenJournalLine.Amount <> 0 THEN
                            GenJournalLine.Insert;
                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := Jtemplate;
                        GenJournalLine."Journal Batch Name" := JBatch;
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Document No." := AccountNo;
                        GenJournalLine."Account Type" := GenJournalLine."Account Type"::"G/L Account";
                        GenJournalLine."Account No." := IPRSGLAccNo;//AccountNo;
                        GenJournalLine."External Document No." := AccountNo;
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Today;
                        GenJournalLine.Description := 'IPRS Charge: ' + AccountNo;
                        GenJournalLine.Amount := -AmountIPRS; // positive amount (debit the savings)
                                                              // GenJournalLine.Validate(GenJournalLine.Amount);
                                                              // Balance to G/L accrual account (must not be empty)
                        GenJournalLine."Bal. Account Type" := GenJournalLine."Bal. Account Type"::"G/L Account";
                        GenJournalLine."Bal. Account No." := IPRSGLAccNo;
                        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
                        GenJournalLine."Shortcut Dimension 1 Code" := SavingsAcc."Global Dimension 1 Code";
                        GenJournalLine."Shortcut Dimension 2 Code" := SavingsAcc."Global Dimension 2 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        IF GenJournalLine.Amount <> 0 THEN
                            GenJournalLine.Insert;

                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", Jtemplate);
                        //JENJOurnalLine.SETFIL
                        GenJournalLine.SetRange("Journal Batch Name", JBatch);
                        IF GenJournalLine.FIND('-') THEN BEGIN
                            // Using existing wrapper to post
                            IF (Jtemplate <> '') AND (JBatch <> '') THEN begin
                                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                            END;
                        END;
                        // NOTE:
                        // If you want vendor-payable instead of G/L accrual, replace the above single balanced line
                        // with an explicit Vendor line (Account Type = Vendor, Account No = IPRSVendorNo) and set
                        // Bal. Account Type = Savings, Bal. Account No = AccountNo (or create both lines explicitly).
                    end;
                end;

            until DefaultSavAccReg.Next = 0;

            // Post only if there are lines in the batch

        end;

        // DOCUMENTS / SOCIAL SITES / MESSAGES / DEPOSIT (unchanged)
        CustMembrDocuments.Reset;
        CustMembrDocuments.SetRange(CustMembrDocuments."Reference No.", MemberApplication."No.");
        if CustMembrDocuments.Find('-') then begin
            repeat
                EntrNo += 1;
                ApplicationDocuments(EntrNo, CustMembrDocuments."Document Type", CustMembrDocuments."Document No.", CustMembrDocuments.Description, CustMembrDocuments."Single Party/Multiple",
                                     Cust."No.", CustMembrDocuments."Product ID", CustMembrDocuments."Product Name", CustMembrDocuments.Provided);
            until CustMembrDocuments.Next = 0;
        end;

        CustSocialListenSite.Reset;
        CustSocialListenSite.SetRange(CustSocialListenSite."Account No.", MemberApplication."No.");
        if CustSocialListenSite.Find('-') then begin
            repeat
                EntrNo += 1;
                SocialSiteListening(EntrNo, Cust."No.", CustSocialListenSite.Address);
            until CustSocialListenSite.Next = 0;
        end;

        SendSMS.SendSms(Sourcetype::"New Member", MemberApplication."Mobile Phone No", Text002 +
                        COMPANYNAME + ', ' + Text003 + Cust."No.", MemberApplication."No.", Cust."No.", false);

        // PostRegistrationDeposit(Cust."No.", MemberApplication."Agent Doc No", 'SAVINGS', 0);

        Message(Text008, Cust."No.");
        MemberApplication.Status := MemberApplication.Status::Created;
        MemberApplication.Modify;
    end;


    procedure AccountRegistration(AccountApplication: Record "Savings Account Application")
    var
        SavingsAcc: Record "Savings Accounts";
        AccountSignApp: Record "Signatory Application";
        AccountSign: Record "Account Signatories";
        GenSetUp: Record "General Set-Up";
        ProductFactory: Record "Product Factory";
        Suffix: Integer;
        SuffixText: Text;
        PeriodicAcc: Codeunit "Periodic Activities";
        IDNumber: Code[20];
        ImageData: Record "Image Data";
        SavingsAccounts: Record "Savings Accounts";
        CustMembrDocuments: Record "Application Documents";
        Text001: label 'This application has not been approved.';
        Text002: label 'Are you sure you want to convert this application to Account?';
        Text003: label 'Account No. %1 created successfully.';
    begin
        if StrLen(AccountApplication."Transaction Mobile No") < 15 then begin
            AccountApplication."Transaction Mobile No" := '';
            AccountApplication.Modify;
        end;

        //IF NOT CONFIRM(Text002) =TRUE THEN EXIT;

        //check if member has same type of product account and add a suffix if the product factory allows multiple accounts
        SavingsAcc.Reset;
        SavingsAcc.SetRange(SavingsAcc."Member No.", AccountApplication."Member No.");
        SavingsAcc.SetRange(SavingsAcc."Product Type", AccountApplication."Product Type");
        Suffix := SavingsAcc.Count;

        SavingsAcc.Init;
        if ProductFactory.Get(AccountApplication."Product Type") then
            /*IF Suffix  < 10 THEN
             SuffixText := ProductFactory."Account No. Suffix" + FORMAT(Suffix)
            ELSE
             SuffixText := FORMAT(Suffix);*/
            SuffixText := ProductFactory."Account No. Suffix";// + FORMAT(Suffix);
                                                              /*IF STRLEN(SuffixText) = 3 THEN
                                                               SuffixText:=COPYSTR(SuffixText,2);
                                                              IF STRLEN(SuffixText) = 4 THEN
                                                               SuffixText:=COPYSTR(SuffixText,3);
                                                              IF STRLEN(SuffixText) = 5 THEN
                                                               SuffixText:=COPYSTR(SuffixText,4);*/
        SavingsAcc."No." := ProductFactory."Account No. Prefix" + AccountApplication."Member No." +/*+'-'+*/SuffixText;
        SavingsAcc."Product Type" := AccountApplication."Product Type";
        SavingsAcc."Product Name" := ProductFactory."Product Description";
        SavingsAcc."Member No." := AccountApplication."Member No.";
        SavingsAcc.Validate(SavingsAcc.Name, AccountApplication.Name);
        SavingsAcc."ID No." := AccountApplication."ID No.";
        SavingsAcc."Passport No." := AccountApplication."Passport No.";
        SavingsAcc."Customer Posting Group" := ProductFactory."Product Posting Group";
        SavingsAcc.County := AccountApplication.City;
        SavingsAcc."Pledge Amount" := AccountApplication."Pledge Amount";
        SavingsAcc."Phone No." := AccountApplication."Phone No.";
        SavingsAcc."Mobile Phone No" := AccountApplication."Mobile Phone No";
        SavingsAcc."Current Address" := AccountApplication."Current Address";
        SavingsAcc."Post Code" := AccountApplication."Post Code";
        SavingsAcc.City := AccountApplication.City;
        SavingsAcc."Member Category" := AccountApplication."Member Category";
        SavingsAcc.Status := SavingsAcc.Status::Active;
        SavingsAcc."Parent Account No." := AccountApplication."Parent Account No.";
        SavingsAcc."Country/Region Code" := AccountApplication."Country/Region Code";
        SavingsAcc."Home Address" := AccountApplication."Home Address";
        SavingsAcc."Registration Date" := Today;
        SavingsAcc."Signature Authority/Mandate" := AccountApplication."Signature Authority/Mandate";
        SavingsAcc."Date of Birth" := AccountApplication."Date of Birth";
        SavingsAcc."Birth Certificate No." := AccountApplication."Birth Certificate No.";
        SavingsAcc."Payroll/Staff No./Farm No." := AccountApplication."Payroll/Staff No.";
        SavingsAcc."Recruited By" := AccountApplication."Recruited By";
        SavingsAcc.Gender := AccountApplication.Gender;
        SavingsAcc."Recruited by Type" := AccountApplication."Recruited by Type";
        SavingsAcc."Relationship Manager" := AccountApplication."Relationship Manager";
        SavingsAcc."Marital Status" := AccountApplication."Marital Status";
        SavingsAcc."Responsibility Center" := AccountApplication."Responsibility Center";
        SavingsAcc."Company Registration No." := AccountApplication."Company Registration No.";
        SavingsAcc."Employer Code" := AccountApplication."Employer Code";
        SavingsAcc."Old Member No." := AccountApplication."Old Member No.";
        SavingsAcc."Associated Member No." := AccountApplication."Associated Member No.";
        SavingsAcc."Global Dimension 1 Code" := AccountApplication."Global Dimension 1 Code";
        SavingsAcc."Global Dimension 2 Code" := AccountApplication."Global Dimension 2 Code";
        SavingsAcc."Group Account No" := AccountApplication."Group Account No";
        SavingsAcc."Created By" := AccountApplication."Created By";
        SavingsAcc."Savings Account No." := AccountApplication."Savings Account No.";
        SavingsAcc."Fixed Deposit Type" := AccountApplication."Fixed Deposit Type";
        SavingsAcc."Product Category" := AccountApplication."Product Category";
        if SavingsAcc."Product Category" = SavingsAcc."product category"::"Fixed Deposit" then
            SavingsAcc."Fixed Deposit Status" := AccountApplication."fixed deposit status"::Active;
        SavingsAcc."FD Maturity Date" := AccountApplication."FD Maturity Date";
        SavingsAcc."Neg. Interest Rate" := AccountApplication."Neg. Interest Rate";
        SavingsAcc."FD Duration" := AccountApplication."FD Duration";
        SavingsAcc."FD Maturity Instructions" := AccountApplication."FD Maturity Instructions";
        SavingsAcc."Fixed Deposit cert. no" := AccountApplication."Fixed Deposit cert. no";
        SavingsAcc."Fixed Deposit Amount" := AccountApplication."Fixed Deposit Amount";
        SavingsAcc."Signing Instructions" := AccountApplication."Signing Instructions";
        SavingsAcc."Loan Disbursement Account" := ProductFactory."Loan Disbursement Account";
        SavingsAcc."Can Guarantee Loan" := ProductFactory."Can Guarantee Loan";




        SavingsAcc.Occupation := AccountApplication.Occupation;
        SavingsAcc."Business Location" := AccountApplication."Business Location";
        SavingsAcc."Business Postal Address" := AccountApplication."Business Postal Address";
        SavingsAcc."Signing Instructions" := AccountApplication."Signing Instructions";
        SavingsAcc."License No" := AccountApplication."License No";
        SavingsAcc."Signature Authority/Mandate" := AccountApplication."Signature Authority/Mandate";



        SavingsAcc.Insert;

        case AccountApplication."Product Category" of
            AccountApplication."product category"::"Junior Savings":
                begin
                    AccountApplication.CalcFields(AccountApplication.Picture, AccountApplication.Signature);
                    if (AccountApplication."Birth Certificate No." = '') and (AccountApplication."Passport No." <> '') then
                        IDNumber := AccountApplication."Passport No.";
                    if (AccountApplication."Birth Certificate No." <> '') and (AccountApplication."Passport No." = '') then
                        IDNumber := AccountApplication."Birth Certificate No.";
                    if (AccountApplication."Birth Certificate No." <> '') and (AccountApplication."Passport No." <> '') then
                        IDNumber := AccountApplication."Birth Certificate No.";

                    AccountApplication.CalcFields(AccountApplication.Picture, AccountApplication.Signature);

                    ImageData."ID Number" := IDNumber;
                    ImageData.Picture := AccountApplication.Picture;
                    ImageData.Signature := AccountApplication.Signature;
                    ImageData."Member No" := SavingsAcc."No.";
                    ImageData.Insert(true);

                    if AccountApplication.Picture.Hasvalue then begin
                        Clear(AccountApplication.Picture);
                        AccountApplication.Modify;
                    end;

                    if AccountApplication.Signature.Hasvalue then begin
                        Clear(AccountApplication.Signature);
                        AccountApplication.Modify;
                    end;

                end;
        end;

        CustMembrDocuments.Reset;
        CustMembrDocuments.SetRange(CustMembrDocuments."Reference No.", SavingsAcc."Member No.");
        if CustMembrDocuments.Find('-') then begin
            repeat
                EntrNo += 1;
                ApplicationDocuments(EntrNo, CustMembrDocuments."Document Type", CustMembrDocuments."Document No.", CustMembrDocuments.Description, CustMembrDocuments."Single Party/Multiple",
                                     SavingsAcc."Member No.", CustMembrDocuments."Product ID", CustMembrDocuments."Product Name", CustMembrDocuments.Provided);
            until CustMembrDocuments.Next = 0;
        end;


        //Advice
        if SavingsAccounts.Get(SavingsAcc."No.") then begin
            SavingsAccounts.Validate(SavingsAccounts."Pledge Amount");
        end;
        //******

        SendSMS.SendSms(Sourcetype::"New Account", SavingsAcc."Mobile Phone No", Text004 +
                       COMPANYNAME + ', ' + Text005 + SavingsAccounts."No.", SavingsAcc."No.", SavingsAccounts."No.", false);

        PostRegistrationDeposit(AccountApplication."Member No.", AccountApplication."Agent Code", AccountApplication."Product Type", 1);
        AccountApplication.Status := AccountApplication.Status::Created;
        AccountApplication.Modify;
        Message(Text003, SavingsAcc."No.");

    end;


    procedure DeactivateReactive(DeactivateReactivateHeader: Record "Reactivate/Deactivate Header")
    var
        SAccounts: Record "Savings Accounts";
        MAccount: Record Members;
        SuccessfullyChanged: label 'Successfully changed.';
        MSstatus: Option " ",New,Active,Dormant,Frozen,"Withdrawal Application",Withdrawn,Deceased,Defaulter,Closed;
        StartTxt: label 'You application to adjust account information as been received by ';
        EndTxt: label 'on Member No. ';
    begin
        DeactivateReactivateHeader.SetRange(DeactivateReactivateHeader."No.", DeactivateReactivateHeader."No.");
        DeactivateReactivateHeader.SetCurrentkey("No.", "Application Date");
        if DeactivateReactivateHeader.Find('-') then begin
            MSstatus := DeactivateReactivateHeader."Account Status";

            if DeactivateReactivateHeader."Account Type" = DeactivateReactivateHeader."account type"::Member then begin

                MAccount.Reset;
                MAccount.SetRange(MAccount."No.", DeactivateReactivateHeader."Account No.");
                if MAccount.Find('-') then begin
                    DeactivateReactivateHeader.Tracker(MAccount);
                end;
            end;

            if DeactivateReactivateHeader."Account Type" = DeactivateReactivateHeader."account type"::Savings then begin
                if SAccounts.Get(DeactivateReactivateHeader."Account No.") then begin
                    DeactivateReactivateHeader.TrackerII(SavingsAccounts);
                end;
            end;
            /*
            IF Cust.GET(DeactivateReactivateHeader."Member No.") THEN BEGIN
             IF DeactivateReactivateHeader."Member No." <> '' THEN
             SendSMS.SendSms(SourceType::"Member Changes",Cust."Mobile Phone No",StartTxt +
                             COMPANYNAME +', '+ EndTxt + Cust."No.",DeactivateReactivateHeader."No.",
                             Cust."No.",FALSE);
            END;*/

            DeactivateReactivateHeader.Status := DeactivateReactivateHeader.Status::Processed;
            DeactivateReactivateHeader.Modify;

            Message(SuccessfullyChanged);

        end;

    end;


    procedure ApplicationDocuments(EntrNo: Integer; DocumentType: Option; DocumentNo: Code[20]; Description: Text; SingleMultiple: Option; ReferenceNo: Code[20]; ProductID: Code[20]; ProductName: Text; DocProvided: Option " ",No,Yes)
    var
        MemberDocuments: Record "Member Documents";
    begin
        //MemberDocuments.SETCURRENTKEY("Entry No.");
        //MemberDocuments.FINDLAST;//ckigen
        //EntrNo:=MemberDocuments."Entry No."+1;
        MemberDocuments.Init;
        //MemberDocuments."Entry No."+=EntrNo;
        MemberDocuments."Document Type" := DocumentType;
        MemberDocuments."Document No." := DocumentNo;
        MemberDocuments.Description := Description;
        MemberDocuments."Single Party/Multiple" := SingleMultiple;
        MemberDocuments."Reference No." := ReferenceNo;
        MemberDocuments."Product ID" := ProductID;
        MemberDocuments."Product Name" := ProductName;
        MemberDocuments.Provided := DocProvided;
        //MemberDocuments.INSERT;
    end;


    procedure DormancyP(PeriodFilter: Date; SavingsAccounts: Record "Savings Accounts")
    var
        ProductFactory: Record "Product Factory";
        DormancyPeriod: DateFormula;
        LastTransDate: Date;
        Members: Record Members;
    begin
        if PeriodFilter = 0D then
            PeriodFilter := Today;
        LastTransDate := 0D;
        begin
            if Members.Get(SavingsAccounts."Member No.") then begin
                SavingsAccounts.SetFilter(SavingsAccounts.Status, '%1', SavingsAccounts.Status::Active);
                //SETFILTER(Blocked,'%1',Blocked::" ");
                SavingsAccounts.CalcFields(SavingsAccounts."Last Transaction Date");
                LastTransDate := SavingsAccounts."Last Transaction Date";
                if LastTransDate = 0D then LastTransDate := SavingsAccounts."Registration Date";
                if LastTransDate = 0D then LastTransDate := Members."Registration Date";
                if LastTransDate = 0D then LastTransDate := 20170101D;

                if LastTransDate <> 0D then begin
                    //MESSAGE(FORMAT("No." +'-'+ Name+'-'+ProductFactory."Product ID"+'-'+ProductFactory."Product Description"));
                    ProductFactory.Reset;
                    ProductFactory.SetFilter(ProductFactory."Dormancy Period", '<>%1', DormancyPeriod);
                    ProductFactory.SetRange("Product ID", SavingsAccounts."Product Type");
                    if ProductFactory.Find('-') then begin
                        if ProductFactory."Product Category" = ProductFactory."product category"::"Deposit Contribution" then begin
                            if CalcDate(ProductFactory."Dormancy Period", LastTransDate) <
                                        PeriodFilter then begin
                                Members.Status := Members.Status::Dormant;/*Members.Blocked:=Members.Blocked::Debit;*/
                                Members.Modify;
                                SavingsAccounts.Status := SavingsAccounts.Status::Dormant/*; SavingsAccounts.Blocked:=SavingsAccounts.Blocked::Debit */;
                                SavingsAccounts."Date of Dormancy" := Today;
                                SavingsAccounts.Modify;
                            end;
                        end else begin
                            if CalcDate(ProductFactory."Dormancy Period", LastTransDate) <
                                 PeriodFilter then begin
                                SavingsAccounts.Status := SavingsAccounts.Status::Dormant;
                                SavingsAccounts."Date of Dormancy" := Today;/* Blocked:=Blocked::Debit ;*/
                                SavingsAccounts.Modify;
                            end;
                        end;
                    end;
                end;
            end;
        end;

    end;


    procedure SocialSiteListening(EntrN: Integer; AccountNo: Code[20]; AccountAddr: Text)
    var
        SocialListeningSites: Record "Social Listening Sites";
    begin
        SocialListeningSites.Init;
        SocialListeningSites."Entry No." := EntrN;
        SocialListeningSites."Account No." := AccountNo;
        SocialListeningSites.Address := AccountAddr;
        SocialListeningSites.Insert;
    end;


    procedure CreateProduct(ProductFactoryApplication: Record "Product Factory Application")
    var
        ProductFactory: Record "Product Factory";
        RelatedProductApplication: Record "Related Product Application";
        RelatedProduct: Record "Related Product";
        LoanProductChargeAppl: Record "Loan Product Charge Appl.";
        LoanProductCharge: Record "Loan Product Charges";
        DCSParameterMatrixAppl: Record "DCS Parameter Matrix Appl.";
        DCSParameterMatrix: Record "DCS Parameter Matrix";
        ProductApplicationDocuments: Record "Product Application Documents";
        ProductDocuments: Record "Product Documents";
    begin
        ProductFactory.Init;
        ProductFactory."Product ID" := ProductFactoryApplication."Product ID";
        ProductFactory."Product Description" := ProductFactoryApplication."Product Description";
        ProductFactory."Product Class Type" := ProductFactoryApplication."Product Class Type";
        ProductFactory."Min. Customer Age" := ProductFactoryApplication."Min. Customer Age";
        ProductFactory."Max. Member Age" := ProductFactoryApplication."Max.Customer Age";
        ProductFactory."Interest Rate (Min.)" := ProductFactoryApplication."Interest Rate (Min.)";
        ProductFactory."Interest Rate (Max.)" := ProductFactoryApplication."Interest Rate (Max.)";
        ProductFactory."Dormancy Period" := ProductFactoryApplication."Dormancy Period";
        ProductFactory."Customer Segment" := ProductFactoryApplication."Customer Segment";
        ProductFactory."Closure Fee" := ProductFactoryApplication."Closure Fee";
        ProductFactory."Account No. Prefix" := ProductFactoryApplication."Account No. Prefix";
        ProductFactory."Account No. Suffix" := ProductFactoryApplication."Account No. Suffix";

        ProductFactory.Currency := ProductFactoryApplication.Currency;
        ProductFactory."Product Posting Group" := ProductFactoryApplication."Product Posting Group";
        ProductFactory."Loan  Account [G/L]" := ProductFactoryApplication."Loan  Account [G/L]";
        ProductFactory."Loan Receivable Account[G/L]" := ProductFactoryApplication."Loan Receivable Account[G/L]";
        ProductFactory."Loan Interest Account [G/L]" := ProductFactoryApplication."Loan Interest Account [G/L]";
        ProductFactory."Bill Account Due" := ProductFactoryApplication."Bill Account";
        ProductFactory."Bill Account Paid" := ProductFactoryApplication."Billed Account";
        ProductFactory."Penalty Paid Account" := ProductFactoryApplication."Penalty Paid Account";
        ProductFactory."Withholding Tax Account" := ProductFactoryApplication."Withholding Tax Account";
        ProductFactory."Over Draft Interest Account" := ProductFactoryApplication."Over Draft Interest Account";
        ProductFactory."Interest Calc Min Balance" := ProductFactoryApplication."Interest Calc Min Balance";
        ProductFactory."Interest Expense Account" := ProductFactoryApplication."Interest Expense Account";
        ProductFactory."Interest Payable Account" := ProductFactoryApplication."Interest Payable Account";
        ProductFactory."Suspend Interest Account [G/L]" := ProductFactoryApplication."Suspend Interest Account [G/L]";

        ProductFactory."Loan Disbursement Account" := ProductFactoryApplication."Loan Disbursement Account";
        ProductFactory."Product Category" := ProductFactoryApplication."Product Category";
        ProductFactory."Auto Open Account" := ProductFactoryApplication."Auto Open Account";
        ProductFactory."Loan Security Inclination" := ProductFactoryApplication."Loan Security Inclination";
        ProductFactory."Allow Multiple Accounts" := ProductFactoryApplication."Allow Multiple Accounts";
        ProductFactory."Minimum Contribution" := ProductFactoryApplication."Minimum Contribution";
        ProductFactory."Minimum Balance" := ProductFactoryApplication."Minimum Balance";
        ProductFactory.Notice := ProductFactoryApplication.Notice;
        ProductFactory."Maximum Deposit Contribution" := ProductFactoryApplication."Minimum Deposit Contribution";
        ProductFactory."Minimum Dep. Contribution %" := ProductFactoryApplication."Minimum Dep. Contribution %";
        ProductFactory."Withdrawal Interval" := ProductFactoryApplication."Withdrawal Interval";
        ProductFactory."Maximum No. of Withdrawal" := ProductFactoryApplication."Maximum No. of Withdrawal";
        ProductFactory."Earns Interest" := ProductFactoryApplication."Earns Interest";
        ProductFactory."WithHolding Tax" := ProductFactoryApplication."WithHolding Tax";
        ProductFactory."Allow Over Draft" := ProductFactoryApplication."Allow Over Draft";
        ProductFactory."Credit Limit(Overdraft)" := ProductFactoryApplication."Credit Limit(Overdraft)";
        ProductFactory."Allow Multiple Over Draft" := ProductFactoryApplication."Allow Multiple Over Draft";
        ProductFactory."Over Draft Interest %" := ProductFactoryApplication."Over Draft Interest %";

        ProductFactory."Minimum Guarantors" := ProductFactoryApplication."Minimum Guarantors";
        ProductFactory."Maximum Guarantors" := ProductFactoryApplication."Maximum Guarantors";
        ProductFactory."Interest Calculation Method" := ProductFactoryApplication."Interest Calculation Method";
        ProductFactory."Min. Re-application Period" := ProductFactoryApplication."Min. Re-application Period";
        ProductFactory."Minimum Loan Amount" := ProductFactoryApplication."Minimum Loan Amount";
        ProductFactory."Maximum Loan Amount" := ProductFactoryApplication."Maximum Loan Amount";
        ProductFactory."Prefferential Default installm" := ProductFactoryApplication."Prefferential Default installm";
        ProductFactory."Ordinary Default Intallments" := ProductFactoryApplication."Ordinary Default Intallments";
        ProductFactory."Repay Mode" := ProductFactoryApplication."Repay Mode";
        ProductFactory."Use Cycle" := ProductFactoryApplication."Use Cycle";
        ProductFactory."Grace Period - Principle" := ProductFactoryApplication."Grace Period - Principle";
        ProductFactory."Grace Period - Interest" := ProductFactoryApplication."Grace Period - Interest";
        ProductFactory."Installment Repayment Interval" := ProductFactoryApplication."Installment Repayment Interval";
        ProductFactory."Compute Interest Due on Postin" := ProductFactoryApplication."Compute Interest Due on Postin";
        ProductFactory."Fixed Loan Term" := ProductFactoryApplication."Fixed Loan Term";
        ProductFactory."Preferential Dep. Multiplier" := ProductFactoryApplication."Preferential Share Multiplier";
        ProductFactory."Ordinary Deposits Multiplier" := ProductFactoryApplication."Ordinary Share Multiplier";
        ProductFactory."Loan Span" := ProductFactoryApplication."Loan Span";
        ProductFactory."Recovery Priority" := ProductFactoryApplication."Recovery Priority";
        ProductFactory."Source of Funds" := ProductFactoryApplication."Source of Funds";
        ProductFactory."Source Of Funds No." := ProductFactoryApplication."Source Of Funds No.";
        ProductFactory."Salary Period" := ProductFactoryApplication."Salary Period";
        ProductFactory."No. of Salary Times" := ProductFactoryApplication."No. of Salary Times";
        //ProductFactory."Search Code":=ProductFactoryApplication.."Search Code";
        //ProductFactory."Nature of Loan Type":=ProductFactoryApplication."Nature of Loan Type";
        //ProductFactory."Type of Discounting":=ProductFactoryApplication.."Type of Discounting";
        ProductFactory."Computation %" := ProductFactoryApplication."Computation %";
        ProductFactory.Insert;


        RelatedProductApplication.Reset;
        RelatedProductApplication.SetRange(RelatedProductApplication."Document No.", ProductFactoryApplication."No.");
        if RelatedProductApplication.Find('-') then begin
            repeat
                RelatedProduct.Init;
                RelatedProduct."Product Code" := ProductFactoryApplication."Product ID";
                RelatedProduct."Related Product Code" := RelatedProductApplication."Related Product Code";
                RelatedProduct."Related Product Desc" := RelatedProductApplication."Related Product Desc";
                RelatedProduct.Insert;
            until RelatedProductApplication.Next = 0;
        end;

        LoanProductChargeAppl.Reset;
        LoanProductChargeAppl.SetRange(LoanProductChargeAppl."Document No.", ProductFactoryApplication."No.");
        if LoanProductChargeAppl.Find('-') then begin
            repeat
                LoanProductCharge.Init;
                LoanProductCharge."Charge Code" := LoanProductChargeAppl."Charge Code";
                LoanProductCharge."Charge Description" := LoanProductChargeAppl."Charge Description";
                LoanProductCharge."Charge Amount" := LoanProductChargeAppl."Charge Amount";
                LoanProductCharge."Use Percentage" := LoanProductChargeAppl."Use Percentage";
                LoanProductCharge.Percentage := LoanProductChargeAppl.Percentage;
                LoanProductCharge."Charge Type" := LoanProductChargeAppl."Charge Type";
                LoanProductCharge."Charging Option" := LoanProductChargeAppl."Charging Option";
                LoanProductCharge."Product Code" := ProductFactoryApplication."Product ID";
                LoanProductCharge."Charges G_L Account" := LoanProductChargeAppl."Charges G_L Account";
                LoanProductCharge.Minimum := LoanProductChargeAppl.Minimum;
                LoanProductCharge.Maximum := LoanProductChargeAppl.Maximum;
                LoanProductCharge."Additional Charge %" := LoanProductChargeAppl."Additional Conditional Charge";
                LoanProductCharge.Insert;
            until LoanProductChargeAppl.Next = 0;
        end;

        DCSParameterMatrixAppl.Reset;
        DCSParameterMatrixAppl.SetRange(DCSParameterMatrixAppl."Document No.", ProductFactoryApplication."No.");
        if DCSParameterMatrixAppl.Find('-') then begin
            repeat
                DCSParameterMatrix.Init;
                DCSParameterMatrix."Loan Product Code" := ProductFactoryApplication."Product ID";
                DCSParameterMatrix."Parameter Code" := DCSParameterMatrixAppl."Parameter Code";
                DCSParameterMatrix."Parameter Desc" := DCSParameterMatrixAppl."Parameter Desc";
                DCSParameterMatrix.Factor := DCSParameterMatrixAppl.Factor;
                DCSParameterMatrix."Contributes To Score As" := DCSParameterMatrixAppl."Contributes To Score As";
                DCSParameterMatrix."Parameter Base" := DCSParameterMatrixAppl."Parameter Base";
                DCSParameterMatrix."Application Priority" := DCSParameterMatrixAppl."Application Priority";
                DCSParameterMatrix.Formula := DCSParameterMatrixAppl.Formula;
                DCSParameterMatrix."Parameter Base Unit" := DCSParameterMatrixAppl."Parameter Base Unit";
                DCSParameterMatrix."Success Default Value" := DCSParameterMatrixAppl."Success Default Value";
                DCSParameterMatrix."Parameter Scope" := DCSParameterMatrixAppl."Parameter Scope";
                DCSParameterMatrix."Failure Response" := DCSParameterMatrixAppl."Failure Response";
                DCSParameterMatrix."Date Formula" := DCSParameterMatrixAppl."Date Formula";
                DCSParameterMatrix."Data Source" := DCSParameterMatrixAppl."Data Source";
                DCSParameterMatrix."Computation Method" := DCSParameterMatrixAppl."Computation Method";
                DCSParameterMatrix."Fall Back Parameter" := DCSParameterMatrixAppl."Fall Back Parameter";
                DCSParameterMatrix.Insert;
            until DCSParameterMatrixAppl.Next = 0;
        end;

        ProductApplicationDocuments.Reset;
        ProductApplicationDocuments.SetRange(ProductApplicationDocuments."Document No.", ProductFactoryApplication."No.");
        if ProductApplicationDocuments.Find('-') then begin
            repeat
                ProductDocuments.Init;
                ProductDocuments."Entry No." := ProductApplicationDocuments."Entry No.";
                ProductDocuments."Document Type" := ProductApplicationDocuments."Document Type";
                ProductDocuments."Document No." := ProductApplicationDocuments."Document No.";
                ProductDocuments.Description := ProductApplicationDocuments.Description;
                ProductDocuments."Single Party/Multiple" := ProductApplicationDocuments."Single Party/Multiple";
                ProductDocuments."Product ID" := ProductFactoryApplication."Product ID";
                ProductDocuments."Product Name" := ProductFactoryApplication."Product Description";
                ProductDocuments.Insert;
            until ProductApplicationDocuments.Next = 0;
        end;
    end;


    procedure SendSMS1(FieldSupplied: Text; CodeUsed: Text; FormatedText: Text; SavingsAccounts: Record "Savings Accounts")
    var
        PeriodicActivities: Codeunit "Periodic Activities";
        MessageBody: Text[130];
        ComposedMessage: Text[160];
        SendSms: Codeunit SendSms;
        SMSSetup: Record "SMS Setup";
        Charged: Boolean;
        SMSSeries: Record "SMS Series";
        SmsSource: Code[10];
        RecRef: RecordRef;
        Variant: Variant;
        TableName: Text;
        SavingsAccountApplication: Record "Savings Account Application";
    begin
        begin
            SMSSetup.Get;

            if SavingsAccounts.FieldName("No.") = FieldSupplied then begin
                MessageBody := PeriodicActivities.Token(FormatedText, '[');
                ComposedMessage := MessageBody + SavingsAccounts."No.";
                Message(ComposedMessage);

                SavingsAccounts.TestField(SavingsAccounts."Phone No.");
                if SMSSetup."Subscription Type" = SMSSetup."subscription type"::Push then
                    Charged := false
                else
                    Charged := true;

                SMSSetup.TestField(SMSSetup."Member Creation");
                if SMSSeries.Get(SMSSetup."Member Creation") then
                    SmsSource := SMSSeries.Code;

                //Send SMS
                SendSms.SendSms(SavingsAccounts.Source, SavingsAccounts."Phone No.", ComposedMessage, SavingsAccounts."No.", SavingsAccounts."No.", Charged)
            end;

        end;
    end;


    procedure CreateDelegates(DelegateGroupsApplicationss: Record "Delegate Groups Applicationss")
    var
        DelegateGroupss: Record "Delegate Groupss";
        DelegateMembersApplicationss: Record "Delegate Members Applicationss";
        DelegateMemberss: Record "Delegate Memberss";
        RegistrationProcess: Codeunit "Registration Process";
        GroupCreated: label 'Group Created No.: %1, Name: %2';
    begin
        DelegateGroupss.Init;
        DelegateGroupss.Code := '';
        DelegateGroupss.County := DelegateGroupsApplicationss.County;
        DelegateGroupss."County Name" := DelegateGroupsApplicationss."County Name";
        DelegateGroupss."Sub-County" := DelegateGroupsApplicationss."Sub-County";
        DelegateGroupss."Sub-County Name" := DelegateGroupsApplicationss."Sub-County Name";
        DelegateGroupss."Delegate Group Description" := DelegateGroupsApplicationss."Delegate Group Description";
        DelegateGroupss."Electoral Zone" := DelegateGroupsApplicationss."Electoral Zone";
        DelegateGroupss."Electoral Zone Name" := DelegateGroupsApplicationss."Electoral Zone Name";
        DelegateGroupss."Global Dimension 1 Code" := DelegateGroupsApplicationss."Global Dimension 1 Code";
        DelegateGroupss."Global Dimension 2 Code" := DelegateGroupsApplicationss."Global Dimension 2 Code";
        DelegateGroupss.Insert(true);

        DelegateMembersApplicationss.Reset;
        DelegateMembersApplicationss.SetRange(Code, DelegateGroupsApplicationss.Code);
        if DelegateMembersApplicationss.Find('-') then begin
            repeat
                DelegateMemberss.Init;
                DelegateMemberss.Code := DelegateGroupss.Code;
                DelegateMemberss."Delegate MNO." := DelegateMembersApplicationss."Delegate MNO.";
                DelegateMemberss."Delegate Name" := DelegateMembersApplicationss."Delegate Name";
                DelegateMemberss."Job Tittle" := DelegateMembersApplicationss."Job Tittle";
                DelegateMemberss.Position := DelegateMembersApplicationss.Position;
                DelegateMemberss.Status := DelegateMembersApplicationss.Status;
                DelegateMemberss."Electoral Zone" := DelegateGroupsApplicationss."Electoral Zone";
                DelegateMemberss."Electoral Zone Name" := DelegateGroupsApplicationss."Electoral Zone Name";
                DelegateMemberss.Insert(true);
            until DelegateMembersApplicationss.Next = 0;
        end;
        Message(GroupCreated, DelegateGroupss.Code, DelegateGroupss."Delegate Group Description");
        DelegateGroupsApplicationss.Created := true;
        DelegateGroupsApplicationss."Created By" := UserId;
        DelegateGroupsApplicationss.Modify;
    end;

    local procedure PostRegistrationDeposit(MemberNo: Code[30]; AgentDocNo: Code[20]; ProductType: Code[10]; Source: Option MemberReg,AccountOpen)
    var
        JTemplate: Code[20];
        JBatch: Code[20];
        Agentcomm: Decimal;
        SaccoComm: Decimal;
        Vendorcomm: Decimal;
        Totalcomm: Decimal;
        AgentAccount: Code[20];
        SaccoCommAcc: Code[20];
        VendorCommAcc: Code[20];
        GlobalDim1: Text;
        GlobalDim2: Text[49];
        JournalPosting: Codeunit "Journal Posting";
        AgentCommAcc: Code[20];
        ExciseDutyAcc: Code[20];
        OptionsAccounts: Option "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset","IC Partner",Savings,Credit;
        ExciseDutyPercentage: Decimal;
        AgentTransactionDescription: Text[50];
        LoanTransactionType: Option " ",Loan,Repayment,"Interest Due","Interest Paid",Bills;
        ChargeExciseDuty: Boolean;
        ChargeFromExternalAmount: Boolean;
        ProductFactory: Record "Product Factory";
        AgentTrans: Record "Agent Transactions Two";
        LineNo: Integer;
        Sav: Record "Savings Accounts";
        Text101: label 'New Account Deposit via %1';
        GeneralSetUp: Record "General Set-Up";
        GenJournalLine: Record "Gen. Journal Line";
        AccNo: Code[20];
        AgentApp: Record "Agent Applications Two";
    begin
        AgentTrans.Reset;
        AgentTrans.SetRange("Document No.", AgentDocNo);
        if AgentTrans.FindFirst then begin
            if AgentTrans.Amount <= 0 then exit;

            Sav.Reset;
            Sav.SetRange("Member No.", MemberNo);
            Sav.SetRange("Product Type", ProductType);
            if not Sav.FindFirst then exit;

            GeneralSetUp.Get;
            GeneralSetUp.TestField("Agency Control Account");
            GeneralSetUp.TestField("Agency Batch Name");
            GeneralSetUp.TestField("Agency Template Name");

            JBatch := GeneralSetUp."Agency Batch Name";
            JTemplate := GeneralSetUp."Agency Template Name";
            JournalPosting.ClearJournalLines(JTemplate, JBatch);

            OptionsAccounts := Optionsaccounts::"G/L Account";
            AccNo := GeneralSetUp."Agency Control Account";
            if Source = Source::AccountOpen then begin
                AgentApp.Get(AgentTrans."Agent Code");
                OptionsAccounts := Optionsaccounts::Savings;
                AccNo := AgentApp.Account;
                if AgentApp."Internal Agent" then begin
                    OptionsAccounts := Optionsaccounts::"Bank Account";
                    AccNo := AgentApp."Internal Float Account";
                end;
            end;
            LineNo += 1000;
            JournalPosting.PostJournal(JTemplate, JBatch, LineNo, OptionsAccounts, AgentTrans."Document No.", StrSubstNo(Text101, AgentTrans."Agent Code"), AgentTrans.Amount
               , AccNo, Today, Optionsaccounts::"G/L Account", '', AgentTrans."Document No.", Sav."Global Dimension 1 Code", Sav."Global Dimension 2 Code", 0, '', '', '', 0, '', 0);
            LineNo += 1000;
            JournalPosting.PostJournal(JTemplate, JBatch, LineNo, Optionsaccounts::Savings, AgentTrans."Document No.", StrSubstNo(Text101, AgentTrans."Agent Code"), -AgentTrans.Amount
               , Sav."No.", Today, Optionsaccounts::"G/L Account", '', AgentTrans."Document No.", Sav."Global Dimension 1 Code", Sav."Global Dimension 2 Code", 0, '', '', '', 0, '', 0);


            GenJournalLine.Reset;
            GenJournalLine.SetRange("Journal Template Name", JTemplate);
            GenJournalLine.SetRange("Journal Batch Name", JBatch);
            if GenJournalLine.FindFirst then
                Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);


        end;
    end;
}
