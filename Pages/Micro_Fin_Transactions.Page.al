#pragma warning disable AA0005, AA0008, AA0018, AA0021, AA0072, AA0137, AA0201, AA0204, AA0206, AA0218, AA0228, AL0254, AL0424, AS0011, AW0006 // ForNAV settings
Page 51532695 Micro_Fin_Transactions
{
    DeleteAllowed = false;
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Reports,Approval,Budgetary Control,Cancellation,Category7_caption,Category8_caption,Category9_caption,Category10_caption';
    SourceTable = Micro_Fin_Transactions;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Date"; Rec."Transaction Date")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Transaction Time"; Rec."Transaction Time")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Cashier; Rec.Cashier)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Group Code"; Rec."Group Code")
                {
                    ApplicationArea = All;
                }
                field("Group Name"; Rec."Group Name")
                {
                    ApplicationArea = All;
                }
                field("Account Type"; Rec."Account Type")
                {
                    ApplicationArea = All;
                }
                field("Account No"; Rec."Account No")
                {
                    ApplicationArea = All;
                }
                field("Account Name"; Rec."Account Name")
                {
                    ApplicationArea = All;
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Total Amount Received"; Rec."Total Amount Received")
                {
                    ApplicationArea = All;
                }
                field("Date Banked"; Rec."Date Banked")
                {
                    ApplicationArea = All;
                }
                field("Bank Branch/Agent"; Rec."Bank Branch/Agent")
                {
                    ApplicationArea = All;
                }
                field(Posted; Rec.Posted)
                {
                    ApplicationArea = All;
                }
                field("Posted By"; Rec."Posted By")
                {
                    ApplicationArea = All;
                }
                field("Transacting Branch"; Rec."Transacting Branch")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
            }
            part(Control6; Micro_Fin_Schedule)
            {
                SubPageLink = "No." = field("No.");
            }
        }
    }

    actions
    {
        area(creation)
        {
            group(ActionGroup1102755015)
            {
                action(Post)
                {
                    ApplicationArea = All;
                    Image = Post;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        if Rec.Posted then
                            Error('The transaction %1 is already posted', Rec."No.");
                        if Rec."Account Type" = Rec."account type"::"G/L Account" then
                            Error('You cant post from a G/L Account ');

                        if Rec.Amount = 0 then
                            Error('Amount must not be 0');

                        //Prevent Double Posting
                        GlEnty.Reset;
                        GlEnty.SetRange(GlEnty."Document No.", Rec."No.");
                        if GlEnty.Find('-') then begin
                            Rec.Posted := true;
                            Rec."Posted By" := UserId;
                            Rec.Modify;
                            Message('The Document Posted.');
                        end;
                        Rec.TestField(Rec."Transacting Branch");
                        Rec.TestField(Rec."Date Banked");
                        Rec.TestField(Rec."Bank Branch/Agent");


                        GenJournalLine.Reset;
                        GenJournalLine.SetRange("Journal Template Name", 'PURCHASES');
                        GenJournalLine.SetRange("Journal Batch Name", 'MICRO');
                        GenJournalLine.DeleteAll;
                        //end of deletion

                        DefaultBatch.Reset;
                        DefaultBatch.SetRange(DefaultBatch."Journal Template Name", 'PURCHASES');
                        DefaultBatch.SetRange(DefaultBatch.Name, 'MICRO');
                        if DefaultBatch.Find('-') = false then begin
                            DefaultBatch.Init;
                            DefaultBatch."Journal Template Name" := 'PURCHASES';
                            DefaultBatch.Name := 'MICRO';
                            DefaultBatch.Description := 'MICRO Repayment Journal';
                            DefaultBatch.Validate(DefaultBatch."Journal Template Name");
                            DefaultBatch.Validate(DefaultBatch.Name);
                            DefaultBatch.Insert;
                        end;




                        Rec.TestField(Rec."Account No");

                        LineNo := LineNo + 10000;
                        GenJournalLine.Init;
                        GenJournalLine."Journal Template Name" := 'PURCHASES';
                        GenJournalLine."Journal Batch Name" := 'MICRO';
                        GenJournalLine."Document No." := Rec."No.";
                        GenJournalLine."Line No." := LineNo;
                        GenJournalLine."Group Code" := Rec."Group Code";
                        GenJournalLine."Account Type" := Rec."Account Type";
                        GenJournalLine."Account No." := Rec."Account No";
                        GenJournalLine.Validate(GenJournalLine."Account No.");
                        GenJournalLine."Posting Date" := Rec."Date Banked";
                        GenJournalLine.Description := 'Cash Receipt';
                        GenJournalLine.Amount := Rec.Amount;
                        GenJournalLine.Validate(GenJournalLine.Amount);
                        GenJournalLine."Loan No" := Transact."Loan No.";
                        GenJournalLine."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                        GenJournalLine."Shortcut Dimension 2 Code" := Bcode;
                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                        //GenJournalLine."Group Name":="Group Name";
                        //GenJournalLine.VALIDATE(GenJournalLine."Group Name");
                        GenJournalLine."Posting Date" := Rec."Date Banked";
                        GenJournalLine."Shortcut Dimension 2 Code" := Rec."Bank Branch/Agent";
                        GenJournalLine."Document Date" := Rec."Date Banked";
                        if GenJournalLine.Amount <> 0 then
                            GenJournalLine.Insert;

                        Transact.Reset;
                        Transact.SetRange(Transact."No.", Rec."No.");
                        if Transact.Find('-') then begin
                            repeat
                                //REPAYMENT
                                //Transact.CALCFIELDS(Transact."Expected Principle Amount");
                                if Transact."Expected Principle Amount" > 0 then begin
                                    grouptrans.Reset;
                                    grouptrans.SetRange(grouptrans."Transactions number", Transact."No.");
                                    grouptrans.SetRange(grouptrans."Member Number", Transact."Account Number");
                                    if grouptrans.Find('-') then begin
                                        repeat
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := 'PURCHASES';
                                            GenJournalLine."Journal Batch Name" := 'MICRO';
                                            GenJournalLine."Document No." := Rec."No.";
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::Repayment;
                                            GenJournalLine."Group Code" := Transact."Group Code";
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Transact."Account Number";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Posting Date" := Rec."Date Banked";
                                            GenJournalLine.Description := 'Loan Repayment';
                                            GenJournalLine.Amount := -grouptrans.Principal;
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := grouptrans."Loan Number";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine."Shortcut Dimension 2 Code" := Bcode;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            //GenJournalLine."Group Name":="Group Name";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Rec."Bank Branch/Agent";
                                            GenJournalLine."Document Date" := Rec."Date Banked";
                                            //GenJournalLine.VALIDATE(GenJournalLine."Group Name");

                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                        until grouptrans.Next = 0;
                                    end;
                                end;
                                //interest
                                //Transact.CALCFIELDS(Transact."Expected Interest");
                                if Transact."Expected Interest" > 0 then begin
                                    grouptrans.Reset;
                                    grouptrans.SetRange(grouptrans."Transactions number", Transact."No.");
                                    grouptrans.SetRange(grouptrans."Member Number", Transact."Account Number");
                                    if grouptrans.Find('-') then begin
                                        repeat
                                            LineNo := LineNo + 10000;
                                            GenJournalLine.Init;
                                            GenJournalLine."Journal Template Name" := 'PURCHASES';
                                            GenJournalLine."Journal Batch Name" := 'MICRO';
                                            GenJournalLine."Document No." := Rec."No.";
                                            GenJournalLine."Line No." := LineNo;
                                            GenJournalLine."Transaction Type" := GenJournalLine."transaction type"::"Interest Paid";
                                            GenJournalLine."Group Code" := Transact."Group Code";
                                            GenJournalLine."Account Type" := GenJournalLine."account type"::Credit;
                                            GenJournalLine."Account No." := Transact."Account Number";
                                            GenJournalLine.Validate(GenJournalLine."Account No.");
                                            GenJournalLine."Posting Date" := Rec."Date Banked";
                                            GenJournalLine.Description := 'Interest paid';
                                            GenJournalLine.Amount := -grouptrans."Interest Amount";
                                            GenJournalLine.Validate(GenJournalLine.Amount);
                                            GenJournalLine."Loan No" := grouptrans."Loan Number";
                                            GenJournalLine."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                            GenJournalLine."Shortcut Dimension 2 Code" := Bcode;
                                            GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                            //GenJournalLine."Group Name":="Group Name";
                                            //GenJournalLine."Date Banked":="Date Banked";
                                            GenJournalLine."Shortcut Dimension 2 Code" := Rec."Bank Branch/Agent";
                                            GenJournalLine."Document Date" := Rec."Date Banked";
                                            //GenJournalLine.VALIDATE(GenJournalLine."Group Name");

                                            if GenJournalLine.Amount <> 0 then
                                                GenJournalLine.Insert;
                                        until grouptrans.Next = 0;
                                    end;
                                end;

                                // deposit
                                if Transact."Deposit Savings" > 0 then begin
                                    SavAcc.Reset;
                                    SavAcc.SetRange(SavAcc."Member No.", Transact."Account Number");
                                    SavAcc.SetRange(SavAcc."Product Category", SavAcc."product category"::"Deposit Contribution");
                                    if SavAcc.Find('-') then begin
                                        LineNo := LineNo + 10000;
                                        GenJournalLine.Init;
                                        GenJournalLine."Journal Template Name" := 'PURCHASES';
                                        GenJournalLine."Journal Batch Name" := 'MICRO';
                                        GenJournalLine."Document No." := Rec."No.";
                                        GenJournalLine."Line No." := LineNo;
                                        GenJournalLine."Group Code" := Transact."Group Code";
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                        GenJournalLine."Account No." := SavAcc."No.";
                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date" := Rec."Date Banked";
                                        GenJournalLine.Description := 'Deposit Contribution';
                                        GenJournalLine.Amount := -Transact."Deposit Savings";
                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                        GenJournalLine."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine."Shortcut Dimension 2 Code" := Bcode;
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                        GenJournalLine."Document Date" := Rec."Date Banked";

                                        if GenJournalLine.Amount <> 0 then
                                            GenJournalLine.Insert;
                                    end else
                                        Error('This member %1 does not have a Deposit account', Transact."Account Number");
                                end;

                                //Share Capital
                                // deposit
                                if Transact."Shares Capital" > 0 then begin
                                    SavAcc.Reset;
                                    SavAcc.SetRange(SavAcc."Member No.", Transact."Account Number");
                                    SavAcc.SetRange(SavAcc."Product Category", SavAcc."product category"::"Share Capital");
                                    if SavAcc.Find('-') then begin
                                        LineNo := LineNo + 10000;
                                        GenJournalLine.Init;
                                        GenJournalLine."Journal Template Name" := 'PURCHASES';
                                        GenJournalLine."Journal Batch Name" := 'MICRO';
                                        GenJournalLine."Document No." := Rec."No.";
                                        GenJournalLine."Line No." := LineNo;
                                        GenJournalLine."Group Code" := Transact."Group Code";
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                        GenJournalLine."Account No." := SavAcc."No.";
                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date" := Rec."Date Banked";
                                        GenJournalLine.Description := 'Share Capital Contribution';
                                        GenJournalLine.Amount := -Transact."Shares Capital";
                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                        GenJournalLine."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine."Shortcut Dimension 2 Code" := Bcode;
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                        GenJournalLine."Document Date" := Rec."Date Banked";

                                        if GenJournalLine.Amount <> 0 then
                                            GenJournalLine.Insert;
                                    end else
                                        Error('This member %1 does not have a Share Capital account', Transact."Account Number");
                                end;

                                //Registration Fee
                                if Transact."Registration Fee" > 0 then begin
                                    SavAcc.Reset;
                                    SavAcc.SetRange(SavAcc."Member No.", Transact."Account Number");
                                    SavAcc.SetRange(SavAcc."Product Category", SavAcc."product category"::"Registration Fee");
                                    if SavAcc.Find('-') then begin
                                        LineNo := LineNo + 10000;
                                        GenJournalLine.Init;
                                        GenJournalLine."Journal Template Name" := 'PURCHASES';
                                        GenJournalLine."Journal Batch Name" := 'MICRO';
                                        GenJournalLine."Document No." := Rec."No.";
                                        GenJournalLine."Line No." := LineNo;
                                        GenJournalLine."Group Code" := Transact."Group Code";
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                        GenJournalLine."Account No." := SavAcc."No.";
                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date" := Rec."Date Banked";
                                        GenJournalLine.Description := 'Registration Fee';
                                        GenJournalLine.Amount := -Transact."Registration Fee";
                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                        GenJournalLine."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine."Shortcut Dimension 2 Code" := Bcode;
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                        GenJournalLine."Document Date" := Rec."Date Banked";

                                        if GenJournalLine.Amount <> 0 then
                                            GenJournalLine.Insert;
                                    end else
                                        Error('This member %1 does not have a Registration Fee account', Transact."Account Number");
                                end;

                                //Withdrawable Savings
                                if Transact."Withdrawable Savings" > 0 then begin
                                    SavAcc.Reset;
                                    SavAcc.SetRange(SavAcc."Member No.", Transact."Account Number");
                                    SavAcc.SetRange(SavAcc."Loan Disbursement Account", true);
                                    if SavAcc.Find('-') then begin
                                        LineNo := LineNo + 10000;
                                        GenJournalLine.Init;
                                        GenJournalLine."Journal Template Name" := 'PURCHASES';
                                        GenJournalLine."Journal Batch Name" := 'MICRO';
                                        GenJournalLine."Document No." := Rec."No.";
                                        GenJournalLine."Line No." := LineNo;
                                        GenJournalLine."Group Code" := Transact."Group Code";
                                        GenJournalLine."Account Type" := GenJournalLine."account type"::Savings;
                                        GenJournalLine."Account No." := SavAcc."No.";
                                        GenJournalLine.Validate(GenJournalLine."Account No.");
                                        GenJournalLine."Posting Date" := Rec."Date Banked";
                                        GenJournalLine.Description := 'Withdrawable Savings Deposits';
                                        GenJournalLine.Amount := -Transact."Withdrawable Savings";
                                        GenJournalLine.Validate(GenJournalLine.Amount);
                                        GenJournalLine."Shortcut Dimension 1 Code" := Rec."Global Dimension 1 Code";
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
                                        GenJournalLine."Shortcut Dimension 2 Code" := Bcode;
                                        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
                                        GenJournalLine."Document Date" := Rec."Date Banked";

                                        if GenJournalLine.Amount <> 0 then
                                            GenJournalLine.Insert;

                                    end else
                                        Error('This member %1 does not have a savings account', Transact."Account Number");
                                end;


                            until Transact.Next = 0;
                        end;



                        //post
                        GenJournalLine.Reset;
                        GenJournalLine.SetRange(GenJournalLine."Journal Template Name", 'PURCHASES');
                        GenJournalLine.SetRange(GenJournalLine."Journal Batch Name", 'MICRO');
                        Codeunit.Run(Codeunit::"Gen. Jnl.-Post", GenJournalLine);


                        Rec."Posted By" := UserId;
                        if Post then
                            Rec."Posted By" := UserId;
                        Rec.Posted := true;
                        Rec.Modify;

                        Transact.Reset;
                        Transact.SetRange(Transact."No.", Rec."No.");
                        Report.Run(39004355, false, true, Transact);
                    end;
                }
                action(Print_Schedule)
                {
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = "Report";

                    trigger OnAction()
                    begin
                        // IF Posted=FALSE THEN ERROR('Post the receipt before printing.');
                        Transact.Reset;
                        Transact.SetRange(Transact."No.", Rec."No.");
                        Report.Run(39004355, true, true, Transact);
                    end;
                }
            }
            group(Approvals)
            {
                action(Approval)
                {
                    ApplicationArea = All;
                    Caption = 'Approvals';
                    Image = Approval;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;

                    trigger OnAction()
                    var
                        ApprovalEntries: Page "Approval Entries";
                    begin
                        DocumentType := Documenttype::MicroTrans;
                        ApprovalEntries.SetRecordFilters(Database::"Delegates Payment", DocumentType, Rec."No.");
                        ApprovalEntries.Run;
                    end;
                }
                action("Send Approval Request")
                {
                    ApplicationArea = All;
                    Caption = 'Send Approval Request';
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;

                    trigger OnAction()
                    var
                        Text001: label 'This request is already pending approval';
                        Text002: label 'Branch Code and Date Banked Must Filled';
                    begin
                        //IF Status<>Status::Open THEN
                        //ERROR(Text001);
                        //End allocate batch number
                        //IF Approvalmgt.SendMICROApprovalRequest(Rec) THEN;
                    end;
                }
                action("Cancel Approval Request")
                {
                    ApplicationArea = All;
                    Caption = 'Cancel Approval Request';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Category4;
                    Visible = false;

                    trigger OnAction()
                    begin

                        //IF Approvalmgt.CancelMICROApprovalRequest(Rec,TRUE,TRUE) THEN;
                    end;
                }
                action("Suggest Member Deductions")
                {
                    ApplicationArea = All;
                    Image = SuggestLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        if not Confirm(MSGConfirm) then exit;
                        Micro_Fin_Schedules.Reset;
                        Micro_Fin_Schedules.SetRange(Micro_Fin_Schedules."No.", Rec."No.");
                        if Micro_Fin_Schedules.Find('-') then begin
                            Micro_Fin_Schedules.DeleteAll;
                        end;
                        Members.Reset;
                        Members.SetRange(Members."Group Account No.", Rec."Group Code");
                        if Members.Find('-') then begin
                            repeat
                                Micro_Fin_Schedules.Init;
                                Micro_Fin_Schedules."No." := Rec."No.";
                            //Micro_Fin_Schedules."Account Number":=
                            until Members.Next = 0
                        end;
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Cashier := UserId;


        if Rec.Posted = true then begin
            CurrPage.Editable := false;
        end;

        if Rec.Posted = false then begin
            Rec.SetRange(Rec.Cashier, UserId)
        end;
    end;

    var
        GenJournalLine: Record "Gen. Journal Line";
        Transact: Record Micro_Fin_Schedules;
        LineNo: Integer;
        DefaultBatch: Record "Gen. Journal Batch";
        BranchCode: Code[30];
        Bank: Record "Bank Account";
        Group: Code[30];
        MTrans: Record Micro_Fin_Transactions;
        Bcode: Code[30];
        DocumentType: Option Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","None",JV,"Member Closure","Account Opening",Batches,"Payment Voucher","Petty Cash",Requisition,Loan,Interbank,Imprest,Checkoff,"FOSA Account Opening",StandingOrder,HRJob,HRLeave,"HRTransport Request",HRTraining,"HREmp Requsition",MicroTrans;
        grouptrans: Record "Group Transactions";
        UserSetup: Record "Banking User Template";
        GlEnty: Record "Bank Account Ledger Entry";
        Post: Boolean;
        MSGConfirm: label 'Are you sure you want to suugest member deductions?';
        Micro_Fin_Schedules: Record Micro_Fin_Schedules;
        Members: Record Members;
        SavAcc: Record "Savings Accounts";
}

