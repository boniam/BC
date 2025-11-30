#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532222 "Savings Statement"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Savings Statement.rdlc';
    ProcessingOnly = false;

    dataset
    {
        dataitem(SavingsAccounts; "Savings Accounts")
        {
            CalcFields = "Lien Placed", "Uncleared Cheques";
            RequestFilterFields = "No.";
            column(ReportForNavId_2; 2)
            {
            }
            column(namez; namez)
            {
            }
            column(CompanyInformation_Name; CompanyInformation.Name)
            {
            }
            column(CompanyInformation_Picture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyAddress)
            {
            }
            column(CompanyTelephone; CompanyTelephone)
            {
            }
            column(CommunicationOnline; CommunicationOnline)
            {
            }
            column(No_SavingsAccounts; SavingsAccounts."No.")
            {
            }
            column(Name_SavingsAccounts; SavingsAccounts.Name)
            {
            }
            column(MemberNo_SavingsAccounts; SavingsAccounts."Member No.")
            {
            }
            column(SavingsAccountName; SavingsAccountName)
            {
            }
            column(IDNumber_SavingsAccounts; SavingsAccounts."ID No.")
            {
            }
            column(MobilePhoneNo_SavingsAccounts; SavingsAccounts."Mobile Phone No")
            {
            }
            column(County_SavingsAccounts; SavingsAccounts.County)
            {
            }
            column(EMail_SavingsAccounts; SavingsAccounts."E-Mail")
            {
            }
            column(PayrollStaffNo_SavingsAccounts; SavingsAccounts."Payroll/Staff No./Farm No.")
            {
            }
            column(ProductType_SavingsAccounts; SavingsAccounts."Product Type")
            {
            }
            column(BalanceBF; BalanceBF)
            {
            }
            column(UnclearedCheques_SavingsAccounts; SavingsAccounts."Uncleared Cheques")
            {
            }
            column(LienPlaced_SavingsAccounts; SavingsAccounts."Lien Placed")
            {
            }
            column(AccountBal; AccountBal)
            {
            }
            dataitem(SavingsLedgerEntry; "Savings Ledger Entry")
            {
                DataItemLink = "Customer No." = field("No."), "Posting Date" = field("Date Filter");
                DataItemTableView = sorting("Customer No.", "Posting Date", "Currency Code.") where(Reversed = const(false));
                RequestFilterFields = "Document No.";
                column(ReportForNavId_3; 3)
                {
                }
                column(MemberNo_SavingsLedgerEntry; SavingsLedgerEntry."Member No.")
                {
                }
                column(CustomerNo_SavingsLedgerEntry; SavingsLedgerEntry."Customer No.")
                {
                }
                column(PostingDate_SavingsLedgerEntry; SavingsLedgerEntry."Posting Date")
                {
                }
                column(DocumentNo_SavingsLedgerEntry; SavingsLedgerEntry."Document No.")
                {
                }
                column(Description_SavingsLedgerEntry; SavingsLedgerEntry.Description)
                {
                }
                column(DebitAmountLCY_SavingsLedgerEntry; SavingsLedgerEntry."Debit Amount (LCY)")
                {
                }
                column(CreditAmountLCY_SavingsLedgerEntry; SavingsLedgerEntry."Credit Amount (LCY)")
                {
                }
                column(AmountLCY_SavingsLedgerEntry; SavingsLedgerEntry."Amount (LCY)")
                {
                }
                column(SavingsAccountRunBal; SavingsAccountRunBal)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if viewstatement.Get(UserId) then// BEGIN
                        if viewstatement."View/Print Statement" = true then begin
                            CurrReport.PrintonlyIfDetail := true;//viewstatement."View/Print Statement":=TRUE;
                                                                 //ERROR('You do not have permission to view or print.');

                        end;
                    SRBalance += -SavingsLedgerEntry."Amount (LCY)";
                    SavingsAccountRunBal := SRBalance + BalanceBF;
                end;

                trigger OnPreDataItem()
                begin
                    SavingsAccountRunBal := 0;
                    SRBalance := 0;
                end;
            }

            trigger OnAfterGetRecord()
            var
                ProductFactory: Record "Product Factory";
                AvailableBal: Decimal;
                TransactionCharges: Record "Transaction Charges";
                ChargeAmount: Decimal;
                TChargeAmount: Decimal;
                TariffDetails: Record "Tiered Charges Lines";
                TCharges: Decimal;
                Temp: Record "Banking User Template";
                Jtemplate: Code[20];
                JBatch: Code[20];
                LineN: Integer;
                GenJLine: Record "Gen. Journal Line";
                JournalPosting: Codeunit "Journal Posting";
            begin

                if viewstatement.Get(UserId) then// BEGIN
                    if viewstatement."View/Print Statement" = true then begin
                        CurrReport.PrintonlyIfDetail := true;//viewstatement."View/Print Statement":=TRUE;
                                                             //ERROR('You do not have permission to view or print.');

                    end;
                UserSetup.Reset;
                UserSetup.SetRange("User Name", UserId);
                if UserSetup.Find('-') then begin
                    namez := UserSetup."Full Name";
                end;
                if StartDate = 0D then StartDate :=/*20900101D*/ CalcDate('-1Y', Today);
                if EndDate = 0D then EndDate := Today;
                AccountBal := 0;
                SavingsAccounts.SetRange(SavingsAccounts."Date Filter", 0D, CalcDate('-1D', StartDate));
                SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                BalanceBF := SavingsAccounts."Balance (LCY)";

                SavingsAccounts.SetRange(SavingsAccounts."Date Filter", StartDate, EndDate);
                SavingsAccountName := SavingsAccounts."Product Type" + '-' + SavingsAccounts."Product Name";
                //Get Account Ballance
                SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)", SavingsAccounts."Authorised Over Draft",
                                           SavingsAccounts."Uncleared Cheques", SavingsAccounts."ATM Transactions", SavingsAccounts."Lien Placed");

                if ProductFac.Get(SavingsAccounts."Product Type") then begin
                    AccountBal := (SavingsAccounts."Balance (LCY)" + SavingsAccounts."Authorised Over Draft") -
                                   (SavingsAccounts."Uncleared Cheques" + SavingsAccounts."ATM Transactions" +
                                    ProductFac."Minimum Balance" + SavingsAccounts."Lien Placed");
                end;
                if StatementCharge then begin
                    AvailableBal := 0;
                    SavingsAccounts.SetFilter(SavingsAccounts.Blocked, '%1', SavingsAccounts.Blocked::" ");
                    SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)", SavingsAccounts."Authorised Over Draft",
                                               SavingsAccounts."Uncleared Cheques", SavingsAccounts."ATM Transactions", SavingsAccounts."Lien Placed");

                    if ProductFactory.Get(SavingsAccounts."Product Type") then begin
                        ProductFactory.TestField(ProductFactory."Statement Charge");
                        AvailableBal := (SavingsAccounts."Balance (LCY)" + SavingsAccounts."Authorised Over Draft") -
                                       (SavingsAccounts."Uncleared Cheques" + SavingsAccounts."ATM Transactions" +
                                        ProductFactory."Minimum Balance");
                        AccountBal := (SavingsAccounts."Balance (LCY)" + SavingsAccounts."Authorised Over Draft") -
                                       (SavingsAccounts."Uncleared Cheques" + SavingsAccounts."ATM Transactions" +
                                        ProductFactory."Minimum Balance" + SavingsAccounts."Lien Placed");
                    end;

                    TCharges := 0;
                    TransactionCharges.Reset;
                    TransactionCharges.SetRange(TransactionCharges."Transaction Type", ProductFactory."Statement Charge");
                    if TransactionCharges.Find('-') then begin
                        repeat
                            ChargeAmount := 0;
                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::"% of Amount" then
                                ChargeAmount := (AvailableBal * TransactionCharges."Percentage of Amount") * 0.01
                            else
                                ChargeAmount := TransactionCharges."Charge Amount";

                            if TransactionCharges."Charge Type" = TransactionCharges."charge type"::Staggered then begin
                                TransactionCharges.TestField(TransactionCharges."Staggered Charge Code");

                                TariffDetails.Reset;
                                TariffDetails.SetRange(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                if TariffDetails.Find('-') then begin
                                    repeat
                                        if (AvailableBal >= TariffDetails."Lower Limit") and
                                           (AvailableBal <= TariffDetails."Upper Limit") then begin
                                            if TariffDetails."Use Percentage" then
                                                ChargeAmount := AvailableBal * TariffDetails.Percentage * 0.01
                                            else
                                                ChargeAmount := TariffDetails."Charge Amount";
                                        end;
                                    until TariffDetails.Next = 0;
                                end;
                            end;

                            TChargeAmount += ChargeAmount;
                        until TransactionCharges.Next = 0;
                    end;
                    TCharges := TChargeAmount;

                    Temp.Get(UserId);
                    Temp.TestField(Temp."Cashier Journal Template");
                    Temp.TestField(Temp."Cashier Journal Batch");
                    Jtemplate := Temp."Cashier Journal Template";
                    JBatch := Temp."Cashier Journal Batch";

                    GenJLine.Reset;
                    GenJLine.SetRange(GenJLine."Journal Template Name", Temp."Cashier Journal Template");
                    GenJLine.SetRange(GenJLine."Journal Batch Name", Temp."Cashier Journal Batch");
                    GenJLine.DeleteAll;

                    if AvailableBal >= TCharges then begin
                        LineN += 1;
                        GenJLine.Init;
                        GenJLine."Journal Template Name" := Temp."Cashier Journal Template";
                        GenJLine."Journal Batch Name" := Temp."Cashier Journal Batch";
                        GenJLine."Line No." := LineN;
                        GenJLine."Posting Date" := Today;
                        GenJLine."Document No." := 'S-FEE';
                        GenJLine."External Document No." := SavingsAccounts."Member No.";
                        GenJLine."Account Type" := GenJLine."account type"::Savings;
                        GenJLine.Validate(GenJLine."Account No.", SavingsAccounts."No.");
                        GenJLine.Description := TransactionCharges.Description;
                        GenJLine.Validate(GenJLine.Amount, TCharges);
                        GenJLine."Bal. Account Type" := GenJLine."bal. account type"::"G/L Account";
                        GenJLine.Validate(GenJLine."Bal. Account No.", TransactionCharges."G/L Account");
                        GenJLine.Validate(GenJLine."Shortcut Dimension 1 Code", SavingsAccounts."Global Dimension 1 Code");
                        GenJLine.Validate(GenJLine."Shortcut Dimension 2 Code", SavingsAccounts."Global Dimension 2 Code");
                        if GenJLine.Amount <> 0 then
                            GenJLine.Insert;

                        GenJLine.Reset;
                        GenJLine.SetRange(GenJLine."Journal Template Name", Temp."Cashier Journal Template");
                        GenJLine.SetRange(GenJLine."Journal Batch Name", Temp."Cashier Journal Batch");
                        Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJLine);

                    end;

                end;

            end;

            trigger OnPreDataItem()
            begin
                SavingsAccountName := '';
                BalanceBF := 0;
                //now
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group("Date Filter")
                {
                    field("Start Date:"; StartDate)
                    {
                        ApplicationArea = All;
                    }
                    field("End Date:"; EndDate)
                    {
                        ApplicationArea = All;
                    }
                    field("Pages to Charge"; pages)
                    {
                        ApplicationArea = All;
                    }
                }
                group(Control5)
                {
                    field("Charge "; StatementCharge)
                    {
                        ApplicationArea = All;
                    }
                    field("Lien Printing"; AccountwithLien)
                    {
                        ApplicationArea = All;
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        if viewstatement.Get(UserId) then
            if viewstatement."charge statement" = true then begin
                Chargestatement()

            end;
        if viewstatement.Get(UserId) then// BEGIN
            if viewstatement."View/Print Statement" = true then begin
                CurrReport.PrintonlyIfDetail := true;//viewstatement."View/Print Statement":=TRUE;
                                                     //ERROR('You do not have permission to view or print.');

            end;
    end;

    trigger OnPreReport()
    begin
        if CompanyInformation.Get then
            CompanyInformation.CalcFields(CompanyInformation.Picture);
        CompanyAddress := CompanyInformation.Address + ' -Post Code: ' + CompanyInformation."Post Code" + ' -City:' + CompanyInformation.City + ' Region: ' + CompanyInformation."Country/Region Code";
        CompanyTelephone := 'Tel: ' + CompanyInformation."Phone No." + ' -Office Tel: ' + CompanyInformation."Phone No. 2";
        CommunicationOnline := 'E-mail: ' + CompanyInformation."E-Mail" + '- Website: ' + CompanyInformation."Home Page";

        SavingsAccounts.CalcFields(SavingsAccounts."Lien Placed");
        if SavingsAccounts."Lien Placed" > 0 then begin
            if not AccountwithLien then
                Error(LienErrorTxt);
        end;
        if viewstatement.Get(UserId) then// BEGIN
            if viewstatement."View/Print Statement" = true then begin
                CurrReport.PrintonlyIfDetail := true;//viewstatement."View/Print Statement":=TRUE;
                Error('You do not have permission to view or print.');

            end;
    end;

    var
        BalanceBF: Decimal;
        SavingsAccountName: Text;
        SRBalance: Decimal;
        SavingsAccountRunBal: Decimal;
        CompanyInformation: Record "Company Information";
        CompanyAddress: Text;
        CompanyTelephone: Text;
        CommunicationOnline: Text;
        StartDate: Date;
        EndDate: Date;
        StatementCharge: Boolean;
        LienErrorTxt: label 'This account has lien attached to it.';
        AccountwithLien: Boolean;
        AccountBal: Decimal;
        ProductFac: Record "Product Factory";
        UserSetup: Record User;
        namez: Text[100];
        AccountTypes: Record "Product Factory";
        Charges: Record "Transaction Charges";
        GenJournalLine: Record "Gen. Journal Line";
        ch: Decimal;
        pages: Option " ","1","2","3","4","5";
        Availablebal12: Decimal;
        Sacco: Record "Savings Accounts";
        LineNo: Integer;
        GeneralSetUp: Record "General Set-Up";
        BankingUserTemplate: Record "Banking User Template";
        viewstatement: Record "User Setup";


    procedure PostStatementCharge()
    var
        ProductFactory: Record "Product Factory";
        AvailableBal: Decimal;
        TransactionCharges: Record "Transaction Charges";
        ChargeAmount: Decimal;
        TChargeAmount: Decimal;
        TariffDetails: Record "Tiered Charges Lines";
        TCharges: Decimal;
        Temp: Record "Banking User Template";
        Jtemplate: Code[20];
        JBatch: Code[20];
        LineN: Integer;
        GenJLine: Record "Gen. Journal Line";
        JournalPosting: Codeunit "Journal Posting";
    begin
        /*
        AvailableBal:=0;
        SavingsAccounts.SETFILTER(SavingsAccounts.Blocked,'%1',SavingsAccounts.Blocked::" ");
        SavingsAccounts.CALCFIELDS(SavingsAccounts."Balance (LCY)",SavingsAccounts."Authorised Over Draft",
                                   SavingsAccounts."Uncleared Cheques",SavingsAccounts."ATM Transactions");
        
        IF ProductFactory.GET(SavingsAccounts."Product Type") THEN
        ProductFactory.TESTFIELD(ProductFactory."Statement Charge");
        AvailableBal:= (SavingsAccounts."Balance (LCY)" + SavingsAccounts."Authorised Over Draft") -
                       (SavingsAccounts."Uncleared Cheques" + SavingsAccounts."ATM Transactions" +
                        ProductFactory."Minimum Balance");
        
        TCharges:=0;
        TransactionCharges.RESET;
        TransactionCharges.SETRANGE(TransactionCharges."Transaction Type",ProductFactory."Statement Charge");
        IF TransactionCharges.FIND('-') THEN BEGIN
         REPEAT
         ChargeAmount:=0;
         IF TransactionCharges."Charge Type"=TransactionCharges."Charge Type"::"% of Amount" THEN
          ChargeAmount:=(AvailableBal*TransactionCharges."Percentage of Amount")*0.01
         ELSE
          ChargeAmount:=TransactionCharges."Charge Amount";
        
         IF TransactionCharges."Charge Type" = TransactionCharges."Charge Type"::Staggered THEN BEGIN
          TransactionCharges.TESTFIELD(TransactionCharges."Staggered Charge Code");
        
         TariffDetails.RESET;
         TariffDetails.SETRANGE(TariffDetails.Code,TransactionCharges."Staggered Charge Code");
         IF TariffDetails.FIND('-') THEN BEGIN
          REPEAT
          IF (AvailableBal >= TariffDetails."Lower Limit") AND
             (AvailableBal <= TariffDetails."Upper Limit") THEN BEGIN
           IF TariffDetails."Use Percentage" THEN
            ChargeAmount:=AvailableBal*TariffDetails.Percentage*0.01
           ELSE
            ChargeAmount := TariffDetails."Charge Amount";
          END;
          UNTIL TariffDetails.NEXT =0;
         END;
        END;
        
        TChargeAmount+=ChargeAmount;
        UNTIL TransactionCharges.NEXT = 0;
        END;
          TCharges:=TChargeAmount;
        
        
        
          Temp.GET(USERID);
          Temp.TESTFIELD(Temp."Cashier Journal Template"); Temp.TESTFIELD(Temp."Cashier Journal Batch");
          Jtemplate:=Temp."Cashier Journal Template"; JBatch:=Temp."Cashier Journal Batch";
        
          GenJLine.RESET;
          GenJLine.SETRANGE(GenJLine."Journal Template Name",Jtemplate);
          GenJLine.SETRANGE(GenJLine."Journal Batch Name",JBatch);
          GenJLine.DELETEALL;
        
        IF AvailableBal >= TCharges THEN BEGIN
          LineN+=1;
          GenJLine.INIT;
          GenJLine."Journal Template Name":=Jtemplate;
          GenJLine."Journal Batch Name":=JBatch;
          GenJLine."Line No.":=LineN;
          GenJLine."Posting Date":=TODAY;
          GenJLine."Document No.":='S-FEE';
          GenJLine."External Document No.":=SavingsAccounts."Member No.";
          GenJLine."Account Type":=GenJLine."Account Type"::Savings;
          GenJLine.VALIDATE(GenJLine."Account No.",SavingsAccounts."No.");
          GenJLine.Description:=TransactionCharges.Description;
          GenJLine.VALIDATE(GenJLine.Amount,TCharges);
          GenJLine."Bal. Account Type":=GenJLine."Bal. Account Type"::"G/L Account";
          GenJLine.VALIDATE(GenJLine."Bal. Account No.",TransactionCharges."G/L Account");
          GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code",SavingsAccounts."Global Dimension 1 Code");
          GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code",SavingsAccounts."Global Dimension 2 Code");
          IF GenJLine.Amount<>0 THEN
          GenJLine.INSERT;
          END ELSE
          EXIT;
        */

    end;


    procedure Chargestatement()
    begin
        if Confirm('Are you sure you want to charge statement fee?', false) = false then
            exit;

        if pages = Pages::" " then Error('No pages to charge!');
        SavingsAccounts.CalcFields("Balance (LCY)", "ATM Transactions");



        AccountTypes.Reset;
        AccountTypes.SetRange(AccountTypes."Product ID", SavingsAccounts."Product Type");
        if AccountTypes.Find('-') then begin

            //Closure charges
            if pages <> Pages::" " then GeneralSetUp.Get;
            begin

                /*IF pages=pages::"1" THEN Charges.GET('BNKSTMT 1-PAGE');//BNKSTMT 1-PAGE
                IF pages=pages::"2" THEN Charges.GET('BNKSTMT 2-PAGE');
                IF pages=pages::"3" THEN Charges.GET('BNKSTMT 3-PAGE');
                IF pages=pages::"4" THEN Charges.GET('BNKSTMT 3-PAGE');
                IF pages=pages::"5" THEN Charges.GET('BNKSTMT MAX');*/

                // Charges.RESET;
                //Charges.SETRANGE(Charges."Transaction Type",AccountTypes."Statement Charge");
                // IF Charges.FIND('-') THEN BEGIN
                if BankingUserTemplate.Get(UserId) then
                    GenJournalLine.Reset;
                GenJournalLine.SetRange(GenJournalLine."Journal Template Name", BankingUserTemplate."Cashier Journal Template");//'PURCHASES');
                GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", BankingUserTemplate."Cashier Journal Batch");//'FTRANS');
                if GenJournalLine.Find('-') then
                    GenJournalLine.DeleteAll;

                //now
                ch := pages * GeneralSetUp."Statement charge";

                SavingsAccounts.CalcFields(Balance);
                Sacco.Reset;
                Sacco.SetRange("Member No.", SavingsAccounts."Member No.");
                Sacco.SetRange("Product Type", 'SAVINGS');
                if Sacco.Find('-') then
                    Sacco.CalcFields(Balance);
                // MESSAGE('charge%1balance%2account no%3',ch,SavingsAccounts.Balance,SavingsAccounts."No.");
                Availablebal12 := Sacco.Balance;//Sacco.GetAvailableBalance();
                if SavingsAccounts."Product Type" = 'GP' then Availablebal12 := SavingsAccounts.Balance;
                if Availablebal12 -/*"ATM Transactions"-*/ch <= 0 then
                    Error('This Account does not have sufficient funds');
                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                if BankingUserTemplate.Get(UserId) then
                    GenJournalLine."Journal Template Name" := BankingUserTemplate."Cashier Journal Template";//'PURCHASES';
                GenJournalLine."Journal Batch Name" := BankingUserTemplate."Cashier Journal Batch";//'FTRANS';
                GenJournalLine."Document No." := Sacco."No." + '-STM';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                GenJournalLine."Account No." := GeneralSetUp."Statement Charge G/L";//Sacco."No.";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'Statement charge ' + Sacco."No.";//Charges.Description;
                GenJournalLine.Validate(GenJournalLine."Currency Code");
                GenJournalLine.Amount := -ch;
                GenJournalLine.Validate(GenJournalLine.Amount);
                //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                // GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                //  GenJournalLine."Bal. Account No.":=GeneralSetUp."Statement Charge G/L";
                //// GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;


                //excise
                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := BankingUserTemplate."Cashier Journal Template";//'PURCHASES';
                GenJournalLine."Journal Batch Name" := BankingUserTemplate."Cashier Journal Batch";//'FTRANS';
                GenJournalLine."Document No." := Sacco."No." + '-STM';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::"G/L Account";
                GenJournalLine."Account No." := GeneralSetUp."Excise Duty G/L";//Sacco."No.";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'Excise Duty';
                GenJournalLine.Validate(GenJournalLine."Currency Code");
                if GeneralSetUp.Get then begin
                    GenJournalLine.Amount := -(ch * GeneralSetUp."Excise Duty (%)") * 0.01;
                end;
                GenJournalLine.Validate(GenJournalLine.Amount);
                //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                //  GenJournalLine."Bal. Account No.":=GeneralSetUp."Excise Duty G/L";
                // GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := BankingUserTemplate."Cashier Journal Template";//'PURCHASES';
                GenJournalLine."Journal Batch Name" := BankingUserTemplate."Cashier Journal Batch";//'FTRANS';
                GenJournalLine."Document No." := Sacco."No." + '-STM';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                GenJournalLine."Account No." := SavingsAccounts."No.";//Sacco."No.";//GeneralSetUp."Statement Charge G/L"
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'Statement charge';
                GenJournalLine.Validate(GenJournalLine."Currency Code");
                if GeneralSetUp.Get then begin
                    GenJournalLine.Amount := (ch);
                end;
                GenJournalLine.Validate(GenJournalLine.Amount);
                //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                // GenJournalLine."Bal. Account No.":=GeneralSetUp."Excise Duty G/L";
                // GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;

                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                GenJournalLine."Journal Template Name" := BankingUserTemplate."Cashier Journal Template";//'PURCHASES';
                GenJournalLine."Journal Batch Name" := BankingUserTemplate."Cashier Journal Batch";//'FTRANS';
                GenJournalLine."Document No." := Sacco."No." + '-STM';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                GenJournalLine."Account No." := SavingsAccounts."No.";//Sacco."No.";//GeneralSetUp."Statement Charge G/L"
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'Excise Duty';
                GenJournalLine.Validate(GenJournalLine."Currency Code");
                if GeneralSetUp.Get then begin
                    GenJournalLine.Amount := ((ch * GeneralSetUp."Excise Duty (%)") * 0.01);
                end;
                GenJournalLine.Validate(GenJournalLine.Amount);
                //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                // GenJournalLine."Bal. Account No.":=GeneralSetUp."Excise Duty G/L";
                // GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
                if GenJournalLine.Amount <> 0 then
                    GenJournalLine.Insert;


                //excise
                //Post New
                GenJournalLine.Reset;
                GenJournalLine.SetRange("Journal Template Name", BankingUserTemplate."Cashier Journal Template");//'PURCHASES');
                GenJournalLine.SetRange("Journal Batch Name", BankingUserTemplate."Cashier Journal Batch");//'FTRANS');
                if GenJournalLine.Find('-') then begin
                    Codeunit.Run(Codeunit::"Gen. Jnl.-Post New", GenJournalLine);
                    // CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post B",GenJournalLine);
                end;
                //Post New
            end;
            //Closure charge
        end;
        //END;
        //END;
        //END;


    end;
}
