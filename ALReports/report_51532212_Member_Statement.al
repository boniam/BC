#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532212 "Member Statement"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Member Statement.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem(Members; Members)
        {
            RequestFilterFields = "No.";
            column(ReportForNavId_1; 1)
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
            column(No_Members; Members."No.")
            {
            }
            column(Name_Members; Members.Name)
            {
            }
            column(IDNumber_Members; Members."ID No.")
            {
            }
            column(MobilePhoneNo_Members; Members."Mobile Phone No")
            {
            }
            column(County_Members; Members.County)
            {
            }
            column(EMail_Members; Members."E-Mail")
            {
            }
            column(PayrollStaffNo_Members; Members."Payroll/Staff No./Farm No.")
            {
            }
            dataitem(SavingsAccounts; "Savings Accounts")
            {
                DataItemLink = "Member No." = field("No."), "Date Filter" = field("Date Filter");
                DataItemTableView = sorting("No.");
                column(ReportForNavId_2; 2)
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
                column(BalanceBF; BalanceBF)
                {
                }
                dataitem(SavingsLedgerEntry; "Savings Ledger Entry")
                {
                    DataItemLink = "Customer No." = field("No."), "Posting Date" = field("Date Filter");
                    DataItemTableView = sorting("Customer No.", "Posting Date", "Currency Code.") where(Reversed = filter(false));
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

                        SavingsAccountRunBal += -SavingsLedgerEntry."Amount (LCY)";
                    end;

                    trigger OnPreDataItem()
                    begin
                        //SavingsAccountRunBal:=0;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if (StartDate <> 0D) and (EndDate <> 0D) then begin
                        SavingsAccounts.SetRange(SavingsAccounts."Date Filter", 0D, CalcDate('-1D', StartDate));
                        SavingsAccounts.CalcFields(SavingsAccounts."Balance (LCY)");
                        BalanceBF := SavingsAccounts."Balance (LCY)";

                        SavingsAccounts.SetRange(SavingsAccounts."Date Filter", StartDate, EndDate);
                        SavingsAccountName := SavingsAccounts."Product Type" + '-' + SavingsAccounts."Product Name";
                        SavingsAccountRunBal := BalanceBF;
                    end else
                        SavingsAccountRunBal := 0;
                end;

                trigger OnPreDataItem()
                begin
                    SavingsAccountName := '';
                    BalanceBF := 0;
                end;
            }
            dataitem(CreditAccounts; "Credit Accounts")
            {
                DataItemLink = "Member No." = field("No."), "Date Filter" = field("Date Filter");
                DataItemTableView = sorting("No.");
                column(ReportForNavId_37; 37)
                {
                }
                column(No_CreditAccounts; CreditAccounts."No.")
                {
                }
                column(Name_CreditAccounts; CreditAccounts.Name)
                {
                }
                column(MemberNo_CreditAccounts; CreditAccounts."Member No.")
                {
                }
                column(CreditAccountName; CreditAccountName)
                {
                }
                dataitem(CreditLedgerEntry; "Credit Ledger Entry")
                {
                    DataItemLink = "Customer No." = field("No."), "Posting Date" = field("Date Filter");
                    DataItemTableView = sorting("Customer No.", "Posting Date", "Currency Code") where(Reversed = filter(false), "Transaction Type" = filter(<> Bills));
                    column(ReportForNavId_32; 32)
                    {
                    }
                    column(MemberNo_CreditLedgerEntry; CreditLedgerEntry."Member No.")
                    {
                    }
                    column(CustomerNo_CreditLedgerEntry; CreditLedgerEntry."Customer No.")
                    {
                    }
                    column(PostingDate_CreditLedgerEntry; CreditLedgerEntry."Posting Date")
                    {
                    }
                    column(DocumentNo_CreditLedgerEntry; CreditLedgerEntry."Document No.")
                    {
                    }
                    column(Description_CreditLedgerEntry; CreditLedgerEntry.Description)
                    {
                    }
                    column(SASRAStatus; CreditLedgerEntry."SASRA Loan Status")
                    {
                    }
                    column(DebitAmountLCY_CreditLedgerEntry; CreditLedgerEntry."Debit Amount (LCY)")
                    {
                    }
                    column(CreditAmountLCY_CreditLedgerEntry; CreditLedgerEntry."Credit Amount (LCY)")
                    {
                    }
                    column(AmountLCY_CreditLedgerEntry; CreditLedgerEntry."Amount (LCY)")
                    {
                    }
                    column(CreditAccountRunBal; CreditAccountRunBal)
                    {
                    }
                    column(TransactionType_CreditLedgerEntry; CreditLedgerEntry."Transaction Type")
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin

                        CreditAccountRunBal += CreditLedgerEntry."Amount (LCY)";
                    end;

                    trigger OnPreDataItem()
                    begin
                        CreditAccountRunBal := 0;
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    if (StartDate <> 0D) and (EndDate <> 0D) then begin
                        CreditAccounts.SetRange(CreditAccounts."Date Filter", 0D, CalcDate('-1D', StartDate));
                        CreditAccounts.CalcFields(CreditAccounts."Balance (LCY)");
                        BalanceBF := CreditAccounts."Balance (LCY)";

                        CreditAccounts.SetRange(CreditAccounts."Date Filter", StartDate, EndDate);
                        CreditAccountName := CreditAccounts."Product Type" + '-' + CreditAccounts."Product Name";

                        CreditAccountRunBal := BalanceBF;
                    end else
                        CreditAccountRunBal := 0;
                end;

                trigger OnPreDataItem()
                begin
                    CreditAccountName := '';
                    BalanceBF := 0;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                UserSetup.Reset;
                UserSetup.SetRange("User Name", UserId);
                if UserSetup.Find('-') then begin
                    namez := UserSetup."Full Name";
                end;
                if StartDate = 0D then StartDate := 20900101D;
                if EndDate = 0D then EndDate := Today;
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
                    field("Pages To Charge"; pages)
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
        Chargestatement
    end;

    trigger OnPreReport()
    begin
        if CompanyInformation.Get then
            CompanyInformation.CalcFields(CompanyInformation.Picture);
        CompanyAddress := CompanyInformation.Address + ' -Post Code: ' + CompanyInformation."Post Code" + ' -City:' + CompanyInformation.City + ' Region: ' + CompanyInformation."Country/Region Code";
        CompanyTelephone := 'Tel: ' + CompanyInformation."Phone No." + ' -Office Tel: ' + CompanyInformation."Phone No. 2";
        CommunicationOnline := 'E-mail: ' + CompanyInformation."E-Mail" + '- Website: ' + CompanyInformation."Home Page";
        if VIEWSTATEMENT.Get(UserId) then// BEGIN
            if VIEWSTATEMENT."View/Print Statement" = true then begin
                CurrReport.PrintonlyIfDetail := true;//viewstatement."View/Print Statement":=TRUE;
                Error('You do not have permission to view or print.');

            end;
    end;

    var
        BalanceBF: Decimal;
        SavingsAccountName: Text;
        SavingsAccountRunBal: Decimal;
        CreditAccountName: Text;
        CreditAccountRunBal: Decimal;
        CompanyInformation: Record "Company Information";
        CompanyAddress: Text;
        CompanyTelephone: Text;
        CommunicationOnline: Text;
        StartDate: Date;
        EndDate: Date;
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
        VIEWSTATEMENT: Record "User Setup";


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
                //  MESSAGE('charge%1balance%2account no%3',ch,SavingsAccounts.Balance,SavingsAccounts."No.");
                Availablebal12 := Sacco.Balance;//Sacco.GetAvailableBalance();
                if Availablebal12 -/*"ATM Transactions"-*/ch <= 0 then
                    Error('This Account does not have sufficient funds');
                LineNo := LineNo + 10000;

                GenJournalLine.Init;
                if BankingUserTemplate.Get(UserId) then
                    GenJournalLine."Journal Template Name" := BankingUserTemplate."Cashier Journal Template";//'PURCHASES';
                GenJournalLine."Journal Batch Name" := BankingUserTemplate."Cashier Journal Batch";//'FTRANS';
                GenJournalLine."Document No." := Sacco."No." + '-STM';
                GenJournalLine."Line No." := LineNo;
                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                GenJournalLine."Account No." := Sacco."No.";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'Statement charge ' + Sacco."No.";//Charges.Description;
                GenJournalLine.Validate(GenJournalLine."Currency Code");
                GenJournalLine.Amount := ch;
                GenJournalLine.Validate(GenJournalLine.Amount);
                //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                // GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                GenJournalLine."Bal. Account No." := GeneralSetUp."Statement Charge G/L";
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
                GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                GenJournalLine."Account No." := Sacco."No.";
                GenJournalLine.Validate(GenJournalLine."Account No.");
                GenJournalLine."Posting Date" := Today;
                GenJournalLine.Description := 'Excise Duty';
                GenJournalLine.Validate(GenJournalLine."Currency Code");
                if GeneralSetUp.Get then begin
                    GenJournalLine.Amount := (ch * GeneralSetUp."Excise Duty (%)") * 0.01;
                end;
                GenJournalLine.Validate(GenJournalLine.Amount);
                //GenJournalLine."Shortcut Dimension 1 Code":=DActivity;
                //GenJournalLine."Shortcut Dimension 2 Code":=DBranch;
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
                // GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
                GenJournalLine."Bal. Account Type" := GenJournalLine."bal. account type"::"G/L Account";
                GenJournalLine."Bal. Account No." := GeneralSetUp."Excise Duty G/L";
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
