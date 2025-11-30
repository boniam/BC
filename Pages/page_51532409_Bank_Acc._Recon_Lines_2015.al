#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532409 "Bank Acc. Recon Lines 2015"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = ListPart;
    SourceTable = "Bank Acc. Reconciliation Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                    //TODO StyleExpr = StyleTxt;
                }
                field("Value Date"; Rec."Value Date")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                }
                field("Check No."; Rec."Check No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        //TODO SetUserInteractions;
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    //TODO StyleExpr = StyleTxt;
                }
                field("Statement Amount"; Rec."Statement Amount")
                {
                    ApplicationArea = All;
                    //TODO StyleExpr = StyleTxt;

                    trigger OnValidate()
                    begin
                        if Rec.Suggested = true then Error('You can not modify a suggested entry');
                    end;
                }
                field("Applied Amount"; Rec."Applied Amount")
                {
                    ApplicationArea = All;
                }
                field(Difference; Rec.Difference)
                {
                    ApplicationArea = All;
                }
                field("Applied Entries"; Rec."Applied Entries")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Payer Information"; Rec."Payer Information")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Transaction Information"; Rec."Transaction Information")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Debit Amount"; Rec."Debit Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Credit Amount"; Rec."Credit Amount")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Reconciled; Rec.Reconciled)
                {
                    ApplicationArea = All;
                }
                field("Date Cleared"; Rec."Date Cleared")
                {
                    ApplicationArea = All;
                }
                field("External Document No"; Rec."External Document No")
                {
                    ApplicationArea = All;
                }
            }
            group(Control16)
            {
                label(Control13)
                {
                    ApplicationArea = All;
                }
                //TODO field(Balance; Balance + Rec."Statement Amount")
                // {
                //     ApplicationArea = All;
                //     AutoFormatExpression = REC.GetCurrencyCode;
                //     AutoFormatType = 1;
                //     Caption = 'Balance';
                //     Editable = false;
                //     Enabled = BalanceEnable;
                // }
                // field(TotalBalance; TotalBalance + Rec."Statement Amount")
                // {
                //     ApplicationArea = All;
                //     AutoFormatExpression = REC.GetCurrencyCode;
                //     AutoFormatType = 1;
                //     Caption = 'Total Balance';
                //     Editable = false;
                //     Enabled = TotalBalanceEnable;
                // }
                // field(TotalDiff; TotalDiff + Rec.Difference)
                // {
                //     ApplicationArea = All;
                //     AutoFormatExpression = REC.GetCurrencyCode;
                //     AutoFormatType = 1;
                //     Caption = 'Total Difference';
                //     Editable = false;
                //     Enabled = TotalDiffEnable;
                // }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ShowStatementLineDetails)
            {
                ApplicationArea = All;
                Caption = 'Details';
                RunObject = Page "Bank Statement Line Details";
                //TODO RunPageLink = "Data Exch. No." = field("Posting Exch. Entry No."),
                //               "Line No." = field("Posting Exch. Line No.");
            }
            action(SHOWDETAILS2)
            {
                ApplicationArea = All;
                Caption = 'Line Details';
                //TODO RunObject = Page "Bank Acc. Recon. Line Details";
                //TODO RunPageLink = "Statement Type" = field("Statement Type"),
                //               "Bank Account No." = field("Bank Account No."),
                //               "Statement No." = field("Statement No."),
                //               "Statement Line No." = field("Statement Line No.");
            }
            action(NARKSELECTEDRECORDS)
            {
                ApplicationArea = All;
                Caption = 'Mark Selected Records as Reconciled';

                trigger OnAction()
                begin
                    //TODO   Mark_SelectedRecords(Rec."Bank Account No.");
                end;
            }
            Action(UNMARKSELECTEDRECORDS)
            {
                ApplicationArea = All;
                Caption = '&Apply Entries...';
                Enabled = ApplyEntriesAllowed;
                Image = ApplyEntries;

                trigger OnAction()
                begin
                    ApplyEntries;
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if Rec."Statement Line No." <> 0 then
            CalcBalance(Rec."Statement Line No.");
        SetUserInteractions;
    end;

    trigger OnAfterGetRecord()
    begin
        SetUserInteractions;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        SetUserInteractions;
    end;

    trigger OnInit()
    begin
        BalanceEnable := true;
        TotalBalanceEnable := true;
        TotalDiffEnable := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if BelowxRec then
            CalcBalance(xRec."Statement Line No.")
        else
            CalcBalance(xRec."Statement Line No." - 1);
    end;

    var
        BankAccRecon: Record "Bank Acc. Reconciliation";
        StyleTxt: Text;
        TotalDiff: Decimal;
        Balance: Decimal;
        TotalBalance: Decimal;
        [InDataSet]
        TotalDiffEnable: Boolean;
        [InDataSet]
        TotalBalanceEnable: Boolean;
        [InDataSet]
        BalanceEnable: Boolean;
        ApplyEntriesAllowed: Boolean;

    local procedure CalcBalance(BankAccReconLineNo: Integer)
    var
        TempBankAccReconLine: Record "Bank Acc. Reconciliation Line";
    begin
        BankAccRecon.Get(Rec."Statement Type", Rec."Bank Account No.", Rec."Statement No.");

        TempBankAccReconLine.Copy(Rec);

        TotalDiff := -Rec.Difference;
        if TempBankAccReconLine.CalcSums(Difference) then begin
            TotalDiff := TotalDiff + TempBankAccReconLine.Difference;
            TotalDiffEnable := true;
        end else
            TotalDiffEnable := false;

        TotalBalance := BankAccRecon."Balance Last Statement" - Rec."Statement Amount";
        if TempBankAccReconLine.CalcSums("Statement Amount") then begin
            TotalBalance := TotalBalance + TempBankAccReconLine."Statement Amount";
            TotalBalanceEnable := true;
        end else
            TotalBalanceEnable := false;

        Balance := BankAccRecon."Balance Last Statement" - Rec."Statement Amount";
        TempBankAccReconLine.SetRange("Statement Line No.", 0, BankAccReconLineNo);
        if TempBankAccReconLine.CalcSums("Statement Amount") then begin
            Balance := Balance + TempBankAccReconLine."Statement Amount";
            BalanceEnable := true;
        end else
            BalanceEnable := false;
    end;

    local procedure ApplyEntries()
    var
    //TODO  BankAccReconApplyEntries: Codeunit "Bank Acc. Recon. Apply Entries";
    begin
        Rec."Ready for Application" := true;
        CurrPage.SaveRecord;
        Commit;
        //TODO  BankAccReconApplyEntries.ApplyEntries(Rec);
    end;


    procedure GetSelectedRecords(var TempBankAccReconciliationLine: Record "Bank Acc. Reconciliation Line" temporary)
    var
        BankAccReconciliationLine: Record "Bank Acc. Reconciliation Line";
    begin
        CurrPage.SetSelectionFilter(BankAccReconciliationLine);
        if BankAccReconciliationLine.FindSet then
            repeat
                TempBankAccReconciliationLine := BankAccReconciliationLine;
                TempBankAccReconciliationLine.Insert;
            until BankAccReconciliationLine.Next = 0;
    end;

    local procedure SetUserInteractions()
    begin
        //StyleTxt := GetStyle;
        //TODO   ApplyEntriesAllowed := Rec.Type = Rec.Type::"Check Ledger Entry";
    end;


    procedure ToggleMatchedFilter(SetFilterOn: Boolean)
    begin
        if SetFilterOn then
            Rec.SetFilter(Rec.Difference, '<>%1', 0)
        else
            Rec.Reset;
        CurrPage.Update;
    end;


    procedure Mark_SelectedRecords(CurrBankAC: Code[20])
    var
        BRecLine_2: Record "Bank Acc. Reconciliation Line";
        CFM_003: label 'Do you want to mark as Reconciled [ %1 ] Lines for bank account [ %2 ]?';
    begin
        CurrPage.SetSelectionFilter(BRecLine_2);

        if Confirm(CFM_003, false, BRecLine_2.Count, CurrBankAC) = false then Error('Aborted');

        if BRecLine_2.FindSet(true) then begin
            repeat
                BRecLine_2.Reconciled := true;
                BRecLine_2.Modify;
            until BRecLine_2.Next = 0;
        end;
    end;


    procedure "Un-Mark_SelectedRecords"(CurrBankAC: Code[20])
    var
        BRecLine_2: Record "Bank Acc. Reconciliation Line";
        CFM_004: label 'Do you want to Un-Mark as Reconciled [ %1 ] Lines for bank account [ %2 ]?';
    begin
        CurrPage.SetSelectionFilter(BRecLine_2);

        if Confirm(CFM_004, false, BRecLine_2.Count, CurrBankAC) = false then Error('Aborted');

        if BRecLine_2.FindSet(true) then begin
            repeat
                BRecLine_2.Reconciled := false;
                BRecLine_2.Modify;
            until BRecLine_2.Next = 0;
        end;
    end;
}

