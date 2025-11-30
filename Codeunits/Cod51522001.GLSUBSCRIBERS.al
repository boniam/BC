codeunit 51522001 "GL SUBSCRIBERS"
{
    EventSubscriberInstance = StaticAutomatic;

    var
        NextTransactionNo: Integer;
        NextEntryNo: Integer;

    local procedure PostCredit(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GenJournalLine: Record "Gen. Journal Line"; Balancing: Boolean)
    var
        myInt: Integer;
        CreditAcc: Record "Credit Accounts";
        LoanApps: Record Loans;
        Loantypes: Record "Product Factory";
        ReceivablesAccount: Code[20];
        CreditLedgerEntry: Record "Credit Ledger Entry";
    begin
        CreditAcc.Get(GenJournalLine."Account No.");
#pragma warning disable AL0603
        CreditAcc.CheckBlockedCustOnJnls(CreditAcc, GenJournalLine."Document Type", TRUE);
#pragma warning restore AL0603
        LoanApps.Reset();
        LoanApps.SetRange("Loan No.", GenJournalLine."Loan No");
        if LoanApps.Find('-') then begin
            // LoanApps.CalcFields("Current Loans Category-SASRA");
            ReceivablesAccount := Loantypes.GetReceivablesAccount(LoanApps."Loan Product Type", GenJournalLine."Transaction Type");//, LoanApps."Current Loans Category-SASRA");

        end;


        if ReceivablesAccount = '' then
            Error('Transaction Type blocked for:\ - Loan No.: %1\ - Account No. %2\ - Transaction Type %3\ - Loan Product %4',
                GenJournalLine."Loan No", GenJournalLine."Account No.", GenJournalLine."Transaction Type", LoanApps."Loan Product Type"
                + '-' + LoanApps."Loan Product Type Name");
        // if GenJournalLine."Group Code" <> LoanApps."Group Code" then
        //     GenJournalLine."Group Code" := LoanApps."Group Code";

        CreditLedgerEntry.LockTable();
        InitCreditLedgerEntry(GenJournalLine, CreditLedgerEntry);
        // CreditLedgerEntry."Posting Group" := CreditAcc."Customer Posting Group";
        CreditLedgerEntry."Currency Code" := GenJournalLine."Currency Code";
        IF GenJournalLine."Currency Code" <> '' THEN
            CreditLedgerEntry.Amount := GenJournalLine.Amount
        ELSE
            CreditLedgerEntry.Amount := GenJournalLine."Amount (LCY)";
        CreditLedgerEntry."Amount (LCY)" := GenJournalLine."Amount (LCY)";

        CreditLedgerEntry."Debit Amount" := GenJournalLine."Debit Amount";
        CreditLedgerEntry."Credit Amount" := GenJournalLine."Credit Amount";
        CreditLedgerEntry."Debit Amount (LCY)" := GenJournalLine."Debit Amount";
        CreditLedgerEntry."Credit Amount (LCY)" := GenJournalLine."Credit Amount";
        CreditLedgerEntry."Loan No" := LoanApps."Loan No.";
        CreditLedgerEntry."Transaction Type" := GenJournalLine."Transaction Type";

        CreditLedgerEntry."Member No." := LoanApps."Member No.";
        // CreditLedgerEntry."Product Type":= LoanApps."Loan Product Type";
        // CreditLedgerEntry."Member Name":=GenJournalLine."Member Name";;

        CreditLedgerEntry.Open := GenJournalLine.Amount <> 0;
        CreditLedgerEntry."Remaining Amount" := CreditLedgerEntry.Amount;
        CreditLedgerEntry.Positive := GenJournalLine.Amount > 0;
        CreditLedgerEntry.INSERT(TRUE);
        Sender.CreateGLEntryBalAcc(
            GenJournalLine, ReceivablesAccount, GenJournalLine."Amount (LCY)", GenJournalLine."Source Currency Amount",
           GenJournalLine."Bal. Account Type", GenJournalLine."Bal. Account No.");
        // GenJnlPost.DeferralPosting("Deferral Code", "Source Code", ReceivablesAccount, GenJournalLine, Balancing);
        OnMoveGenJournalLine(GenJournalLine, CreditLedgerEntry.RECORDID);
    end;

    local procedure InitCreditLedgerEntry(var GenJnlLine: Record "Gen. Journal Line"; var CustLedgEntry: Record "Credit Ledger Entry")
    begin
        CustLedgEntry.INIT;
        CustLedgEntry.CopyFromGenJnlLine(GenJnlLine);
        CustLedgEntry."Entry No." := NextEntryNo;
        CustLedgEntry."Transaction No." := NextTransactionNo;

        //OnAfterInitCreditLedgEntry(CustLedgEntry,GenJnlLine);
    end;

    local procedure PostSavings(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GenJournalLine: Record "Gen. Journal Line"; Balancing: Boolean)
    var
        LineFeeNoteOnReportHist: Record "Line Fee Note on Report Hist.";
        Cust: Record "Savings Accounts";
        CustPostingGr: Record "Customer Posting Group";
        CustLedgEntry: Record "Savings Ledger Entry";
        CVLedgEntryBuf: Record "CV Ledger Entry Buffer";
        TempDtldCVLedgEntryBuf: Record "Detailed CV Ledg. Entry Buffer" temporary;
        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        ReceivablesAccount: Code[20];
        DtldLedgEntryInserted: Boolean;
        members: Record Members;
    //GenJnlPost: Codeunit "Gen. Jnl.-Post Line";

    begin
        Cust.GET(GenJournalLine."Account No.");
#pragma warning disable AL0603
        Cust.CheckBlockedCustOnJnls(Cust, GenJournalLine."Document Type", TRUE);
#pragma warning restore AL0603

        IF GenJournalLine."Posting Group" = '' THEN BEGIN
            Cust.TESTFIELD("Customer Posting Group");
            GenJournalLine."Posting Group" := Cust."Customer Posting Group";
        END;

        CustPostingGr.GET(GenJournalLine."Posting Group");
        ReceivablesAccount := CustPostingGr.GetReceivablesAccount;

        CustLedgEntry.LOCKTABLE;

        InitSavingsLedgEntry(GenJournalLine, CustLedgEntry);
        //CustLedgEntry."Posting Group" := GenJournalLine."Posting Group";

        CustLedgEntry."Member No." := GenJournalLine."Member No.";
        //CustLedgEntry."Member Name":=
        //CustLedgEntry."Currency Code." := Cust."Currency Code";
        IF Cust."Currency Code" <> '' THEN
            CustLedgEntry.Amount := GenJournalLine.Amount
        ELSE
            CustLedgEntry.Amount := GenJournalLine."Amount (LCY)";
        CustLedgEntry."Amount (LCY)" := GenJournalLine."Amount (LCY)";
        CustLedgEntry.Open := GenJournalLine.Amount <> 0;
        CustLedgEntry."Remaining Amount" := CustLedgEntry.Amount;
        CustLedgEntry."Credit Amount" := GenJournalLine."Credit Amount";
        CustLedgEntry."Debit Amount (LCY)" := GenJournalLine."Debit Amount";
        CustLedgEntry."Credit Amount (LCY)" := GenJournalLine."Credit Amount";


        CustLedgEntry."Debit Amount" := GenJournalLine."Debit Amount";
        CustLedgEntry.Positive := GenJournalLine.Amount > 0;
        //CustLedgEntry.UpdateDebitCredit(Correction);
        CustLedgEntry.INSERT(TRUE);
        Sender.CreateGLEntryBalAcc(
            GenJournalLine, ReceivablesAccount, GenJournalLine."Amount (LCY)", GenJournalLine."Source Currency Amount",
           GenJournalLine."Bal. Account Type", GenJournalLine."Bal. Account No.");
        // GenJnlPost.DeferralPosting("Deferral Code", "Source Code", ReceivablesAccount, GenJournalLine, Balancing);
        OnMoveGenJournalLine(GenJournalLine, CustLedgEntry.RECORDID);
    end;

    local procedure InitSavingsLedgEntry(var GenJournalLine: Record "Gen. Journal Line"; var CustLedgEntry: Record "Savings Ledger Entry")

    begin
        CustLedgEntry.INIT;
        CustLedgEntry.CopyFromGenJnlLine(GenJournalLine);
        CustLedgEntry."Entry No." := NextEntryNo;
        CustLedgEntry."Transaction No." := NextTransactionNo;
    end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnBeforePostGenJnlLine', '', false, false)]
    local procedure OnBeforePostGenJnlLine(var Sender: Codeunit "Gen. Jnl.-Post Line"; var GenJournalLine: Record "Gen. Journal Line"; Balancing: Boolean);
    begin
        NextEntryNo := Sender.GetNextEntryNo();
        NextTransactionNo := Sender.GetNextTransactionNo();

        case GenJournalLine."Account Type" of
            GenJournalLine."Account Type"::Savings:
                begin
                    PostSavings(Sender, GenJournalLine, true);
                end;
            GenJournalLine."Account Type"::Credit:
                begin
                    PostCredit(Sender, GenJournalLine, true);
                end;

        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnPostBankAccOnBeforeBankAccLedgEntryInsert', '', false, false)]
    local procedure OnPostBankAccOnBeforeBankAccLedgEntryInsert(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry"; var GenJournalLine: Record "Gen. Journal Line"; BankAccount: Record "Bank Account"; var TempGLEntryBuf: Record "G/L Entry" temporary; var NextTransactionNo: Integer)
    begin
        BankAccountLedgerEntry."Statement Difference" := GenJournalLine.Amount;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", 'OnMoveGenJournalLine', '', false, false)]
    local procedure OnMoveGenJournalLine(var GenJournalLine: Record "Gen. Journal Line"; ToRecordID: RecordID)
    begin

    end;

    [EventSubscriber(ObjectType::Page, Page::Navigate, 'OnAfterNavigateFindRecords', '', false, false)]


    local procedure OnAfterNavigateFindRecords(var Sender: Page Navigate; var DocumentEntry: Record "Document Entry"; DocNoFilter: Text; PostingDateFilter: Text)
    var
        SavingAccLedgEntry: Record "Savings Ledger Entry";
        CreditAccLedgeEntry: Record "Credit Ledger Entry";
    begin

        IF SavingAccLedgEntry.READPERMISSION THEN BEGIN
            SavingAccLedgEntry.RESET;
            SavingAccLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            SavingAccLedgEntry.SETFILTER("Document No.", DocNoFilter);
            SavingAccLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            Sender.InsertIntoDocEntry(DocumentEntry, DATABASE::"Savings Ledger Entry", SavingAccLedgEntry.TABLECAPTION, SavingAccLedgEntry.COUNT);
        END;


        IF CreditAccLedgeEntry.READPERMISSION THEN BEGIN
            CreditAccLedgeEntry.RESET;
            CreditAccLedgeEntry.SETCURRENTKEY("Document No.", "Posting Date");
            CreditAccLedgeEntry.SETFILTER("Document No.", DocNoFilter);
            CreditAccLedgeEntry.SETFILTER("Posting Date", PostingDateFilter);
            Sender.InsertIntoDocEntry(DocumentEntry, DATABASE::"Credit Ledger Entry", CreditAccLedgeEntry.TABLECAPTION, CreditAccLedgeEntry.COUNT);
        END;
    end;

    [EventSubscriber(ObjectType::Page, Page::Navigate, 'OnBeforeNavigateShowRecords', '', false, false)]
    local procedure OnBeforeNavigateShowRecords(TableID: Integer; DocNoFilter: Text; PostingDateFilter: Text; ItemTrackingSearch: Boolean; var TempDocumentEntry: Record "Document Entry" temporary; var IsHandled: Boolean; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var PurchInvHeader: Record "Purch. Inv. Header"; var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr."; var ServiceInvoiceHeader: Record "Service Invoice Header"; var ServiceCrMemoHeader: Record "Service Cr.Memo Header"; var SOSalesHeader: Record "Sales Header"; var SISalesHeader: Record "Sales Header"; var SCMSalesHeader: Record "Sales Header"; var SROSalesHeader: Record "Sales Header"; var GLEntry: Record "G/L Entry"; var VATEntry: Record "VAT Entry"; var VendLedgEntry: Record "Vendor Ledger Entry"; var WarrantyLedgerEntry: Record "Warranty Ledger Entry")
    var
        SavingsLedgerEntry: Record "Savings Ledger Entry";
        CreditLedgerEntry: Record "Credit Ledger Entry";
    begin
        case TableID of
            DATABASE::"Savings Ledger Entry":
                begin
                    SavingsLedgerEntry.Reset();
                    SavingsLedgerEntry.SetFilter("Posting Date", PostingDateFilter);
                    SavingsLedgerEntry.SetFilter("Document No.", DocNoFilter);
                    if SavingsLedgerEntry.Find('-') then
                        PAGE.Run(0, SavingsLedgerEntry);
                end;
            DATABASE::"Credit Ledger Entry":
                begin
                    CreditLedgerEntry.Reset();
                    CreditLedgerEntry.SetFilter("Posting Date", PostingDateFilter);
                    CreditLedgerEntry.SetFilter("Document No.", DocNoFilter);
                    if CreditLedgerEntry.Find('-') then
                        PAGE.Run(0, CreditLedgerEntry);
                end;
        end;
    end;



    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Batch", 'OnAfterPostGenJournalLine', '', false, false)]
    local procedure OnAfterPostGenJournalLine(var GenJournalLine: Record "Gen. Journal Line"; var Result: Boolean)
    var
        Jnls: Record "Gen. Journal Line";
    // JLE: Record "Journal Log Entries";
    begin
        // JLE.InitEntry(GenJournalLine);
        /* Jnls.Reset();
         Jnls.SetRange("Journal Template Name", GenJournalLine."Journal Template Name");
         Jnls.SetRange("Journal Batch Name", GenJournalLine."Journal Batch Name");
         if Jnls.FindSet() then
             repeat
                 JLE.InitEntry(Jnls);
             until Jnls.Next() = 0;*/
    end;

}


