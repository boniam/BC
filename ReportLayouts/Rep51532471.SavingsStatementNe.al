
report 51532471 "Savings Statement New"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    RDLCLayout = '.alpackages/ReportLayouts/Savings Statement New.rdl';

    dataset
    {
        dataitem(SavingsAccounts; "Savings Accounts")
        {
            RequestFilterFields = "Member No.", "No.";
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
            // column(PayrollStaffNo_SavingsAccounts; SavingsAccounts."Payroll/Staff No.")
            // {
            // }
            column(ProductType_SavingsAccounts; SavingsAccounts."Product Type")
            {
            }
            column(BalanceBF; BalanceBF)
            {
            }
            // column(Total_Loan; "Total Loan")
            // {

            // }
            dataitem(SavingsLedgerEntry; "Savings Ledger Entry")
            {
                DataItemLink = "Customer No." = FIELD("No.");
                DataItemTableView = SORTING("Customer No.", "Posting Date", "Currency Code.")
                                    WHERE(Reversed = CONST(false));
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

                trigger OnAfterGetRecord();
                begin
                    SRBalance += -SavingsLedgerEntry."Amount (LCY)";
                    SavingsAccountRunBal := SRBalance + BalanceBF;
                end;

                trigger OnPreDataItem();
                begin
                    SavingsLedgerEntry.SetFilter("Posting Date", DateFilter);
                    SavingsAccountRunBal := 0;
                    SRBalance := 0;
                end;
            }

            trigger OnAfterGetRecord();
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

                // SavingsAccounts.SETRANGE(SavingsAccounts."Date Filter", 0D, CALCDATE('-1D', StartDate));
                SavingsAccounts.CALCFIELDS(SavingsAccounts."Balance (LCY)");
                BalanceBF := SavingsAccounts."Balance (LCY)";

                // SavingsAccounts.SETRANGE(SavingsAccounts."Date Filter", StartDate, EndDate);
                SavingsAccountName := SavingsAccounts."Product Type" + '-' + SavingsAccounts."Product Name";

                IF StatementCharge THEN BEGIN
                    AvailableBal := 0;
                    SavingsAccounts.SETFILTER(SavingsAccounts.Blocked, '%1', SavingsAccounts.Blocked::" ");
                    SavingsAccounts.CALCFIELDS(SavingsAccounts."Balance (LCY)", SavingsAccounts."Authorised Over Draft",
                                               SavingsAccounts."Uncleared Cheques", SavingsAccounts."ATM Transactions");

                    IF ProductFactory.GET(SavingsAccounts."Product Type") THEN
                        ProductFactory.TESTFIELD(ProductFactory."Statement Charge");
                    AvailableBal := (SavingsAccounts."Balance (LCY)" + SavingsAccounts."Authorised Over Draft") -
                                   (SavingsAccounts."Uncleared Cheques" + SavingsAccounts."ATM Transactions" +
                                    ProductFactory."Minimum Balance");

                    TCharges := 0;
                    TransactionCharges.RESET;
                    TransactionCharges.SETRANGE(TransactionCharges."Transaction Type", ProductFactory."Statement Charge");
                    IF TransactionCharges.FIND('-') THEN BEGIN
                        REPEAT
                            ChargeAmount := 0;
                            IF TransactionCharges."Charge Type" = TransactionCharges."Charge Type"::"% of Amount" THEN
                                ChargeAmount := (AvailableBal * TransactionCharges."Percentage of Amount") * 0.01
                            ELSE
                                ChargeAmount := TransactionCharges."Charge Amount";

                            IF TransactionCharges."Charge Type" = TransactionCharges."Charge Type"::Staggered THEN BEGIN
                                TransactionCharges.TESTFIELD(TransactionCharges."Staggered Charge Code");

                                TariffDetails.RESET;
                                TariffDetails.SETRANGE(TariffDetails.Code, TransactionCharges."Staggered Charge Code");
                                IF TariffDetails.FIND('-') THEN BEGIN
                                    REPEAT
                                        IF (AvailableBal >= TariffDetails."Lower Limit") AND
                                           (AvailableBal <= TariffDetails."Upper Limit") THEN BEGIN
                                            IF TariffDetails."Use Percentage" THEN
                                                ChargeAmount := AvailableBal * TariffDetails.Percentage * 0.01
                                            ELSE
                                                ChargeAmount := TariffDetails."Charge Amount";
                                        END;
                                    UNTIL TariffDetails.NEXT = 0;
                                END;
                            END;

                            TChargeAmount += ChargeAmount;
                        UNTIL TransactionCharges.NEXT = 0;
                    END;
                    TCharges := TChargeAmount;

                    Temp.GET(USERID);
                    Temp.TESTFIELD(Temp."Cashier Journal Template");
                    Temp.TESTFIELD(Temp."Cashier Journal Batch");
                    Jtemplate := Temp."Cashier Journal Template";
                    JBatch := Temp."Cashier Journal Batch";

                    GenJLine.RESET;
                    GenJLine.SETRANGE(GenJLine."Journal Template Name", Temp."Cashier Journal Template");
                    GenJLine.SETRANGE(GenJLine."Journal Batch Name", Temp."Cashier Journal Batch");
                    GenJLine.DELETEALL;

                    IF AvailableBal >= TCharges THEN BEGIN
                        LineN += 1;
                        GenJLine.INIT;
                        GenJLine."Journal Template Name" := Temp."Cashier Journal Template";
                        GenJLine."Journal Batch Name" := Temp."Cashier Journal Batch";
                        GenJLine."Line No." := LineN;
                        GenJLine."Posting Date" := TODAY;
                        GenJLine."Document No." := 'S-FEE';
                        GenJLine."External Document No." := SavingsAccounts."Member No.";
                        GenJLine."Account Type" := GenJLine."Account Type"::Savings;
                        GenJLine.VALIDATE(GenJLine."Account No.", SavingsAccounts."No.");
                        GenJLine.Description := TransactionCharges.Description;
                        GenJLine.VALIDATE(GenJLine.Amount, TCharges);
                        GenJLine."Bal. Account Type" := GenJLine."Bal. Account Type"::"G/L Account";
                      //  GenJLine.VALIDATE(GenJLine."Bal. Account No.", TransactionCharges."Account No.");
                        GenJLine.VALIDATE(GenJLine."Shortcut Dimension 1 Code", SavingsAccounts."Global Dimension 1 Code");
                        GenJLine.VALIDATE(GenJLine."Shortcut Dimension 2 Code", SavingsAccounts."Global Dimension 2 Code");
                        IF GenJLine.Amount <> 0 THEN
                            GenJLine.INSERT;

                        GenJLine.RESET;
                        GenJLine.SETRANGE(GenJLine."Journal Template Name", Temp."Cashier Journal Template");
                        GenJLine.SETRANGE(GenJLine."Journal Batch Name", Temp."Cashier Journal Batch");
                        CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJLine);

                    END;

                END;
            end;

            trigger OnPreDataItem();
            begin
                SavingsAccountName := '';
                BalanceBF := 0;
                SavingsAccounts.SetFilter("Date Filter", DateFilter)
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
                    }
                    field("End Date:"; EndDate)
                    {
                    }
                }
                group(" ")
                {
                    field("Charge "; StatementCharge)
                    {
                    }
                    field("Lien Printing"; AccountwithLien)
                    {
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

    trigger OnPreReport();
    begin
        IF CompanyInformation.GET THEN
            CompanyInformation.CALCFIELDS(CompanyInformation.Picture);
        CompanyAddress := CompanyInformation.Address + ' -Post Code: ' + CompanyInformation."Post Code" + ' -City:' + CompanyInformation.City + ' Region: ' + CompanyInformation."Country/Region Code";
        CompanyTelephone := 'Tel: ' + CompanyInformation."Phone No." + ' -Office Tel: ' + CompanyInformation."Phone No. 2";
        CommunicationOnline := 'E-mail: ' + CompanyInformation."E-Mail" + '- Website: ' + CompanyInformation."Home Page";

        SavingsAccounts.CALCFIELDS(SavingsAccounts."Lien Placed");
        IF SavingsAccounts."Lien Placed" > 0 THEN BEGIN
            IF NOT AccountwithLien THEN
                ERROR(LienErrorTxt);
        END;

        IF NOT GUIALLOWED THEN BEGIN
            StartDate := SavingsAccounts.GETRANGEMIN("Date Filter");
            EndDate := SavingsAccounts.GETRANGEMAX("Date Filter");
        END;

        IF (StartDate <> 0D) AND (EndDate <> 0D) then
            DateFilter := STRSUBSTNO('%1..%2', StartDate, EndDate);
        IF (StartDate = 0D) AND (EndDate <> 0D) then
            DateFilter := STRSUBSTNO('..%1', EndDate);
        IF (StartDate <> 0D) AND (EndDate = 0D) then
            DateFilter := STRSUBSTNO('%1..', StartDate);
        IF (StartDate = 0D) AND (EndDate = 0D) then
            DateFilter := STRSUBSTNO('..%1', Today);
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
        LienErrorTxt: Label 'This account has lien attached to it.';
        AccountwithLien: Boolean;
        DateFilter: Text;

    procedure PostStatementCharge();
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
}

