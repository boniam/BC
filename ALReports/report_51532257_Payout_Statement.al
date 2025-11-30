#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Report 51532257 "Payout Statement"
{
    DefaultLayout = RDLC;
    RDLCLayout = './Layouts/Payout Statement.rdlc';
    UsageCategory = ReportsandAnalysis;

    dataset
    {
        dataitem("Savings Accounts"; "Savings Accounts")
        {
            DataItemTableView = sorting("No.") order(ascending) where("Loan Disbursement Account" = const(true));
            RequestFilterFields = "No.", "Global Dimension 2 Code";
            column(ReportForNavId_2; 2)
            {
            }
            column(No_SavingsAccounts; "Savings Accounts"."No.")
            {
            }
            column(MemberName; MemberName)
            {
            }
            column(Name_SavingsAccounts; "Savings Accounts".Name)
            {
            }
            column(GlobalDimension2Code_SavingsAccounts; Section)
            {
            }
            column(Section; Section)
            {
            }
            dataitem(SavingsLedgerEntry; "Savings Ledger Entry")
            {
                DataItemLink = "Customer No." = field("No.");
                DataItemTableView = sorting("Customer No.", "Posting Date", "Currency Code.") where(Reversed = const(false));
                RequestFilterFields = "Document No.", "Customer No.", "Member No.";
                column(ReportForNavId_3; 3)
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
                    DocumentNo := SavingsLedgerEntry.GetFilter(SavingsLedgerEntry."Document No.");// THEN
                    if DocumentNo = '' then Error('Kindly specify The payout Document No');

                    Section := '';
                    if SavingsAccounts.Get(SavingsLedgerEntry."Customer No.") then begin
                        MemberName := SavingsAccounts.Name;

                        DimensionValue.Reset;
                        DimensionValue.SetRange(Code, SavingsAccounts."Global Dimension 2 Code");
                        if DimensionValue.Find('-') then begin
                            Section := DimensionValue.Name;
                        end;

                    end;

                    SavingsLedgerEntrys.Reset;
                    SavingsLedgerEntrys.SetRange(SavingsLedgerEntrys."Document No.", DocumentNo);
                    if not SavingsLedgerEntrys.Find('-') then begin
                        CurrReport.Skip;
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
                    field(DocumentNo; DocumentNo)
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

    trigger OnPreReport()
    begin
        if CompanyInformation.Get then
            CompanyInformation.CalcFields(CompanyInformation.Picture);
        CompanyAddress := CompanyInformation.Address + ' -Post Code: ' + CompanyInformation."Post Code" + ' -City:' + CompanyInformation.City + ' Region: ' + CompanyInformation."Country/Region Code";
        CompanyTelephone := 'Tel: ' + CompanyInformation."Phone No." + ' -Office Tel: ' + CompanyInformation."Phone No. 2";
        CommunicationOnline := 'E-mail: ' + CompanyInformation."E-Mail" + '- Website: ' + CompanyInformation."Home Page";
        if DocumentNo = '' then Error('Kindly specify The payout Document No');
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
        Members: Record Members;
        MemberName: Text;
        DocumentNo: Code[50];
        SavingsLedgerEntrys: Record "Savings Ledger Entry";
        Section: Text;
        ElectrolZonesAreaSvrCenter: Record "Electrol Zones/Area Svr Center";
        DimensionValue: Record "Dimension Value";
        SavingsAccounts: Record "Savings Accounts";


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
    end;
}
