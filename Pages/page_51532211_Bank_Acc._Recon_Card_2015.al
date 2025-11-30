#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532211 "Bank Acc. Recon Card 2015"
{
    Caption = 'Bank Acc. Reconciliation';
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Bank,Matching,Selection';
    SaveValues = false;
    SourceTable = "Bank Acc. Reconciliation";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Bank Account No."; Rec."Bank Account No.")
                {
                    ApplicationArea = All;
                }
                field("Statement No."; Rec."Statement No.")
                {
                    ApplicationArea = All;
                }
                field("Statement Date"; Rec."Statement Date")
                {
                    ApplicationArea = All;
                }
                field("Balance Last Statement"; Rec."Balance Last Statement")
                {
                    ApplicationArea = All;
                    Editable = true;
                }
                field("Statement Ending Balance"; Rec."Statement Ending Balance")
                {
                    ApplicationArea = All;
                }
            }
            group(Control11)
            {
                part(StmtLine; "Bank Acc. Recon Lines 2015")
                {
                    Caption = 'Bank Statement Lines';
                    SubPageLink = "Bank Account No." = field("Bank Account No."),
                                  "Statement No." = field("Statement No.");
                }
                part(ApplyBankLedgerEntries; "Apply Bank Acc. Ledger Entries")
                {
                    Caption = 'Bank Account Ledger Entries';
                    SubPageLink = "Bank Account No." = field("Bank Account No."),
                                  Open = const(true),
                                  "Statement Status" = filter(Open | "Bank Acc. Entry Applied" | "Check Entry Applied");
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5; Links)
            {
                Visible = false;
            }
            systempart(Control2; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Recon.")
            {
                Caption = '&Recon.';
                Image = BankAccountRec;
                action("&Card")
                {
                    ApplicationArea = All;
                    Caption = '&Card';
                    Image = EditLines;
                    RunObject = Page "Bank Account Card";
                    RunPageLink = "No." = field("Bank Account No.");
                    ShortCutKey = 'Shift+F7';
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action(SuggestLines)
                {
                    ApplicationArea = All;
                    Caption = 'Suggest Lines';
                    Ellipsis = true;
                    Image = SuggestLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    //TODO trigger OnAction()
                    // begin
                    //     SuggestBankAccStatement.SetStmt(Rec);
                    //     SuggestBankAccStatement.RunModal;
                    //     Clear(SuggestBankAccStatement);
                    // end;
                }
                action("Transfer to General Journal")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer to General Journal';
                    Ellipsis = true;
                    Image = TransferToGeneralJournal;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        TransferToGLJnl.SetBankAccRecon(Rec);
                        TransferToGLJnl.Run;
                    end;
                }
            }
            group("Ba&nk")
            {
                Caption = 'Ba&nk';
                action(ImportBankStatement)
                {
                    ApplicationArea = All;
                    Caption = 'Import Bank Statement';
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.ImportBankStatement;
                    end;
                }
            }
            group("M&atching")
            {
                Caption = 'M&atching';
                action(MatchAutomatically)
                {
                    ApplicationArea = All;
                    Caption = 'Match Automatically';
                    Image = MapAccounts;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.SetRange(Rec."Statement Type", Rec."Statement Type");
                        Rec.SetRange(Rec."Bank Account No.", Rec."Bank Account No.");
                        Rec.SetRange(Rec."Statement No.", Rec."Statement No.");
                        //TODO   Report.Run(Report::"Match Bank Entries", true, true, Rec);
                    end;
                }
                action(MatchManually)
                {
                    ApplicationArea = All;
                    Caption = 'Match Manually';
                    Image = CheckRulesSyntax;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    //TODO trigger OnAction()
                    // var
                    //     TempBankAccReconciliationLine: Record "Bank Acc. Reconciliation Line" temporary;
                    //     TempBankAccountLedgerEntry: Record "Bank Account Ledger Entry" temporary;
                    //     MatchBankRecLines: Codeunit "Match Bank Rec. Lines";
                    // begin
                    //     CurrPage.StmtLine.Page.GetSelectedRecords(TempBankAccReconciliationLine);
                    //     CurrPage.ApplyBankLedgerEntries.Page.GetSelectedRecords(TempBankAccountLedgerEntry);
                    //     MatchBankRecLines.MatchManually(TempBankAccReconciliationLine, TempBankAccountLedgerEntry);
                    // end;
                }
                action(RemoveMatch)
                {
                    ApplicationArea = All;
                    Caption = 'Remove Match';
                    Image = RemoveContacts;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    //TODO     trigger OnAction()
                    //     var
                    //         TempBankAccReconciliationLine: Record "Bank Acc. Reconciliation Line" temporary;
                    //         TempBankAccountLedgerEntry: Record "Bank Account Ledger Entry" temporary;
                    //         MatchBankRecLines: Codeunit "Match Bank Rec. Lines";
                    //     begin
                    //         CurrPage.StmtLine.Page.GetSelectedRecords(TempBankAccReconciliationLine);
                    //         CurrPage.ApplyBankLedgerEntries.Page.GetSelectedRecords(TempBankAccountLedgerEntry);
                    //         MatchBankRecLines.RemoveMatch(TempBankAccReconciliationLine, TempBankAccountLedgerEntry);
                    //     end;
                }
                action(All)
                {
                    ApplicationArea = All;
                    Caption = 'Show All';
                    Image = AddWatch;

                    trigger OnAction()
                    begin
                        // CurrPage.StmtLine.Page.ToggleMatchedFilter(false);
                        //TODO CurrPage.ApplyBankLedgerEntries.Page.ToggleMatchedFilter(false);
                    end;
                }
                action(NotMatched)
                {
                    ApplicationArea = All;
                    Caption = 'Show Nonmatched';
                    Image = AddWatch;

                    trigger OnAction()
                    begin
                        // CurrPage.StmtLine.Page.ToggleMatchedFilter(true);
                        //TODO CurrPage.ApplyBankLedgerEntries.Page.ToggleMatchedFilter(true);
                    end;
                }
            }
            group("P&osting")
            {
                Caption = 'P&osting';
                Image = Post;
                action(BankRec)
                {
                    ApplicationArea = All;
                    Caption = '&Bank Reconciliation';
                    Ellipsis = true;
                    Image = TestReport;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin

                        //TODO ReconReport.getbankRec(Rec, Rec."Statement Ending Balance");
                        // ReconReport.Run;
                    end;
                }
                action("Bank Reconciliation Report")
                {
                    ApplicationArea = All;
                    Caption = 'Bank Reconciliation Report';
                    Ellipsis = true;
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                    //TODO BankReconReport: Report "Bank Acc. Recononciliation";
                    begin

                        //TODO BankReconReport.getbankRec(Rec, Rec."Statement Ending Balance");
                        // BankReconReport.Run;
                    end;
                }
                action(Post)
                {
                    ApplicationArea = All;
                    Caption = 'P&ost';
                    Image = PostOrder;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Codeunit "Bank Acc. Recon. Post (Yes/No)";
                    ShortCutKey = 'F9';
                }
                action(PostAndPrint)
                {
                    ApplicationArea = All;
                    Caption = 'Post and &Print';
                    Image = PostPrint;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Codeunit "Bank Acc. Recon. Post+Print";
                    ShortCutKey = 'Shift+F9';
                }
            }
            group(ActionGroup34)
            {
                action("Mark All")
                {
                    ApplicationArea = All;
                    Image = RegisteredDocs;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        CFM_001: label 'Do you want to mark all Lines as Reconciled for Bank [ %1 ]';
                    begin
                        if Confirm(CFM_001, false, Rec."Bank Account No.") = false then Error('Aborted');

                        BankRecLine.Reset;
                        BankRecLine.SetRange("Bank Account No.", Rec."Bank Account No.");
                        BankRecLine.SetFilter(Type, '<>%1', BankRecLine.Type::Difference);
                        if BankRecLine.Find('-') then begin
                            repeat
                                BankRecLine.Reconciled := true;
                                BankRecLine.Modify;
                            until BankRecLine.Next = 0;
                        end;
                    end;
                }
                action("Un-Mark All")
                {
                    ApplicationArea = All;
                    Image = DeleteAllBreakpoints;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        CFM_002: label 'Do you want to Un-Mark all Lines as Reconciled for Bank [ %1 ]';
                    begin
                        if Confirm(CFM_002, false, Rec."Bank Account No.") = false then Error('Aborted');

                        BankRecLine.Reset;
                        BankRecLine.SetRange("Bank Account No.", Rec."Bank Account No.");
                        BankRecLine.SetFilter(Type, '<>%1', BankRecLine.Type::Difference);
                        if BankRecLine.Find('-') then begin
                            repeat
                                BankRecLine.Reconciled := false;
                                BankRecLine.Modify;
                            until BankRecLine.Next = 0;
                        end;
                    end;
                }
                action("Mark Selected ")
                {
                    ApplicationArea = All;
                    Image = ImplementPriceChange;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        BankRecLine_2: Record "Bank Acc. Reconciliation Line";
                    begin

                        //TODO CurrPage.StmtLine.Page.Mark_SelectedRecords(Rec."Bank Account No.");
                    end;
                }
                action("Un-Mark Selected ")
                {
                    ApplicationArea = All;
                    Image = VoidChecks;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        BankRecLine_2: Record "Bank Acc. Reconciliation Line";
                    begin

                        //TODO CurrPage.StmtLine.Page."Un-Mark_SelectedRecords"(Rec."Bank Account No.");
                    end;
                }
                action("Import Bank Reconciliation Diffrences")
                {
                    ApplicationArea = All;
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;
                    RunObject = XMLport "Import Members Names";
                }
            }
        }
    }

    var
        //TODO SuggestBankAccStatement: Report "Suggest Bank Acc. Recon. Lines";
        TransferToGLJnl: Report "Trans. Bank Rec. to Gen. Jnl.";
        ReportPrint: Codeunit "Test Report-Print";
        BankAccStmtLine2: Record "Bank Acc. Reconciliation";
        BankRecLine: Record "Bank Acc. Reconciliation Line";
        BankRec: Record "Bank Acc. Reconciliation";
    //TODO ReconReport: Report "Bank Acc. Recon 2015";
}

